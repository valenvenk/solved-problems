# polymake script: the width of a prismatoid given by its vertices.
#   polymake --script prismatoid.pl POINTS_FILE
# POINTS_FILE: one point on each line, coordinates x_1 ... x_d; the last one is the height; # starts a comment.
# Decimals are read as exact rationals. polymake computes the convex hull, the facets and which facets share a
# ridge (the dual graph). The script then counts the steps of a shortest walk from one base facet to the other,
# and ends with an error unless that number exceeds the dimension.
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
my $file = shift @ARGV or die "usage: polymake --script prismatoid.pl POINTS_FILE\n";
open(my $in, "<", $file) or die "cannot read $file\n";
my @points;
while (my $line = <$in>) {
    $line =~ s/#.*//;
    my @f = split ' ', $line;
    next unless @f;
    push @points, [Math::BigRat->new(1), map { exact($_) } @f];
}
close $in;
die "FAIL: no points in $file\n" unless @points;
my $q = new Polytope<Rational>(POINTS => exact_matrix(\@points));
my $d = $q->DIM;
die "FAIL: the points span dimension $d, not the dimension " . $q->AMBIENT_DIM . " of the space\n"
    unless $d == $q->AMBIENT_DIM;
my $V = $q->VERTICES;
my $vif = $q->VERTICES_IN_FACETS;
my $nf = $q->N_FACETS;
my @bases;
my $simplices = 0;
for my $f (0 .. $nf - 1) {
    my %heights;
    for my $v (@{$vif->row($f)}) { $heights{"" . $V->elem($v, $d)} = 1; }
    if (scalar(keys %heights) == 1) { push @bases, $f; }
    elsif ($vif->row($f)->size == $d) { ++$simplices; }
}
print "points given: ", scalar(@points), "; vertices: ", $q->N_VERTICES, "\n";
print "dimension: $d\n";
print "facets: $nf\n";
die "FAIL: expected exactly two facets of constant height (the bases)\n" unless @bases == 2;
@bases = reverse @bases if $V->elem($vif->row($bases[0])->front, $d) > $V->elem($vif->row($bases[1])->front, $d);
my @sizes = map { $vif->row($_)->size } @bases;
die "FAIL: a vertex is in neither base\n" unless $sizes[0] + $sizes[1] == $q->N_VERTICES;
my @heights = map { "" . $V->elem($vif->row($_)->front, $d) } @bases;
print "bases: two facets, at heights $heights[0] and $heights[1], with $sizes[0] and $sizes[1] vertices; ",
      "every vertex is in one of them\n";
print "other facets: ", $nf - 2, ", of which simplices: $simplices\n";
my $g = $q->DUAL_GRAPH->ADJACENCY;
my %dist = ($bases[0] => 0);
my @queue = ($bases[0]);
while (@queue) {
    my $f = shift @queue;
    for my $h (@{$g->adjacent_nodes($f)}) {
        next if exists $dist{$h};
        $dist{$h} = $dist{$f} + 1;
        push @queue, $h;
    }
}
my $width = $dist{$bases[1]};
print "width (steps between the two bases in the dual graph): $width\n";
die "FAIL: the width does not exceed the dimension $d\n" unless $width > $d;
print "RESULT: the width exceeds the dimension $d\n";
