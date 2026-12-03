# polymake script: a polytope given by inequalities a.x <= rhs, one per line (a_1 ... a_d rhs; # starts a comment).
#   polymake --script polytope.pl FACETS_FILE              about 3 minutes for the 14-dimensional polytope
#   polymake --script polytope.pl FACETS_FILE diameter     also the exact diameter from polymake (much slower)
# polymake computes boundedness, the dimension, the facets, the vertices, simplicity and the graph.
# The script then walks through polymake's graph from the vertex e_d = (0, ..., 0, 1), breadth first, and
# prints how many edge steps the farthest vertex needs. Two vertices that need more than
# (facets - dimension) steps are a counterexample to the Hirsch conjecture; the exact diameter is not needed
# for that. The script ends with an error if the solution set is not a bounded polytope of full dimension, or
# if the two poles are not that far apart.
use application "polytope";
use Math::BigRat;                             # a module of Perl itself: exact fractions of any size

# One number of the input file, exactly: an integer, a decimal such as -0.125, or a fraction p/q. The script
# stops at any other form (an exponent, for example), so that no number passes through floating point.
sub exact {
    my ($t) = @_;
    my ($sign, $num, $den);
    if ($t =~ /^([+-]?)(\d+)$/) { ($sign, $num, $den) = ($1, $2, "1"); }
    elsif ($t =~ /^([+-]?)(\d*)\.(\d+)$/) { ($sign, $num, $den) = ($1, "$2$3", "1" . ("0" x length($3))); }
    elsif ($t =~ /^([+-]?)(\d+)\/(\d*[1-9]\d*)$/) { ($sign, $num, $den) = ($1, $2, $3); }
    else { die "FAIL: cannot read the number '$t' exactly (write an integer, a decimal without exponent, or p/q)\n"; }
    return Math::BigRat->new(($sign eq "-" ? "-" : "") . "$num/$den");
}

# The matrix of polymake for rows of exact numbers. polymake reads each number from its text p/q, and the
# script then requires that polymake prints every entry as that same text.
sub exact_matrix {
    my ($rows) = @_;
    my @text = map { [ map { $_->bstr() } @$_ ] } @$rows;
    my $m = new Matrix<Rational>(\@text);
    for my $i (0 .. $#text) {
        die "FAIL: a row with " . scalar(@{$text[$i]}) . " numbers; the first row has " . scalar(@{$text[0]}) . "\n"
            unless @{$text[$i]} == @{$text[0]};
        for my $j (0 .. $#{$text[$i]}) {
            my $seen = "" . $m->elem($i, $j);
            die "FAIL: polymake holds $seen where the file has $text[$i][$j] (row " . ($i + 1) . ")\n"
                unless $seen eq $text[$i][$j];
        }
    }
    return $m;
}

my $file = shift @ARGV or die "usage: polymake --script polytope.pl FACETS_FILE [diameter]\n";
my $want_diameter = (@ARGV && $ARGV[0] eq "diameter");
open(my $in, "<", $file) or die "cannot read $file\n";
my @ineq;
while (my $line = <$in>) {
    $line =~ s/#.*//;
    my @f = split ' ', $line;
    next unless @f;
    my $rhs = exact(pop @f);
    push @ineq, [$rhs, map { exact($_)->bneg() } @f];        # polymake's form: rhs - a.x >= 0
}
close $in;
die "FAIL: no inequalities in $file\n" unless @ineq;
$| = 1;
my $p = new Polytope<Rational>(INEQUALITIES => exact_matrix(\@ineq));
my $d = $p->DIM;
die "FAIL: the solution set has dimension $d, not the dimension " . $p->AMBIENT_DIM . " of the space\n"
    unless $d == $p->AMBIENT_DIM;
my $bounded = $p->BOUNDED;
die "FAIL: the solution set is not bounded\n" unless $bounded;       # what follows is for polytopes only
my $bound = $p->N_FACETS - $d;
print "inequalities given: ", scalar(@ineq), "\n";
print "bounded: yes\n";
print "dimension: $d\n";
print "facets: ", $p->N_FACETS, "\n";
print "vertices: ", $p->N_VERTICES, "\n";
print "simple: ", ($p->SIMPLE ? "yes" : "no"), "\n";
print "edges: ", $p->GRAPH->N_EDGES, "\n";
print "Hirsch bound (facets - dimension): $bound\n";

# The two poles e_d and -e_d among polymake's vertices (rows 1 x_1 ... x_d).
my $V = $p->VERTICES;
my ($north, $south);
for my $v (0 .. $p->N_VERTICES - 1) {
    my $zeros = 1;
    for my $j (1 .. $d - 1) { if ($V->elem($v, $j) != 0) { $zeros = 0; last; } }
    next unless $zeros;
    $north = $v if $V->elem($v, $d) == 1;
    $south = $v if $V->elem($v, $d) == -1;
}
die "FAIL: e_d and -e_d are not both vertices\n" unless defined($north) && defined($south);

my $g = $p->GRAPH->ADJACENCY;
my %dist = ($north => 0);
my @queue = ($north);
my $far = 0;
while (@queue) {
    my $v = shift @queue;
    for my $w (@{$g->adjacent_nodes($v)}) {
        next if exists $dist{$w};
        $dist{$w} = $dist{$v} + 1;
        $far = $dist{$w} if $dist{$w} > $far;
        push @queue, $w;
    }
}
die "FAIL: the graph is not connected\n" unless scalar(keys %dist) == $p->N_VERTICES;
print "edge steps from e_d to -e_d: $dist{$south}\n";
print "edge steps from e_d to the farthest vertex: $far\n";
my $diam;
if ($want_diameter) {
    $diam = $p->GRAPH->DIAMETER;
    print "graph diameter (polymake): $diam\n";
}
die "FAIL: no counterexample found from e_d: the poles are $dist{$south} edge steps apart, and the bound is $bound\n"
    unless $dist{$south} > $bound;
print "RESULT: two vertices need more steps than the Hirsch bound\n";
