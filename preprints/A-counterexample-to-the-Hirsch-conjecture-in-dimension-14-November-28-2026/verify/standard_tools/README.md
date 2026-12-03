# A check with standard polytope software (no Lean)

## In simple words

The counterexample is a list of 28 inequalities in 14 unknowns. The points
that satisfy all of them form a polytope, a body with flat sides like a cube,
but in dimension 14. The Hirsch conjecture said: from any corner of such a
body you can walk along edges to any other corner in at most
(number of sides) - (dimension) steps. Here that is 28 - 14 = 14 steps.

To check the counterexample you need no proof assistant. You need three
computations:

1. Find all corners (vertices) of the body.
2. Find which corners are joined by an edge.
3. Count the steps of the shortest walk between every two corners.

If two corners need 15 steps, the conjecture fails for this body. Step 1 is
the hard one, and programs for it have existed for decades. This directory
gives the inequalities to three of them. None of the three was written for
this paper.

## What is checked

| Object | File | Claim | Tools that confirm it here |
|---|---|---|---|
| The 14-dimensional polytope | `certs/polytope14_facets.txt` | bounded, simple, 28 facets, 27,968 vertices, 195,776 edges, diameter 15 (the bound is 14) | lrs, cdd, polymake (each one separately) |
| The 15-dimensional polytope | `certs/polytope15_facets.txt` | bounded, simple, 30 facets, 49,056 vertices, 367,920 edges, diameter 16 (the bound is 15) | lrs, cdd, polymake (each one separately) |
| A second 14-dimensional polytope | `certs/polytope14_second_facets.txt` | bounded, simple, 28 facets, 27,175 vertices, 190,225 edges, diameter 15 | lrs |
| The prismatoid with 19 vertices | `certs/prismatoid19.txt` | dimension 5, 175 facets, width 6 | polymake |
| The prismatoid with 20 vertices | `certs/prismatoid20.txt` | dimension 5, 190 facets, width 6 | polymake |

The diameter is attained by two pairs of vertices in the first polytope and
by one pair in each of the other two.

The first row alone is a counterexample to the Hirsch conjecture. The
prismatoids are where the polytopes come from; their width is a separate
claim of the paper.

## The tools

| Tool | Author | What it does here | Arithmetic |
|---|---|---|---|
| [lrs](http://cgm.cs.mcgill.ca/~avis/C/lrs.html) | David Avis | all vertices from the inequalities (reverse search), and the inequalities that are tight at each vertex | rational (integers of 64 bits, then of 128 bits, then GMP) |
| [cdd](https://github.com/cddlib/cddlib) | Komei Fukuda | all vertices (double description), the tight inequalities, and the neighbours of each vertex | rational (GMP) |
| [polymake](https://polymake.org) | Ewgenij Gawrilow, Michael Joswig and the polymake team | the facets, the test for "simple", the graph and its diameter, the dual graph; it calls other libraries for the vertices and for linear programs (below) | rational |

polymake does not do every step with code of its own, and it names what it
calls. With `polytope.pl` it called the Parma Polyhedra Library (PPL,
<http://www.cs.unipr.it/ppl/>) for the list of vertices
(`ppl.convex_hull.dual`), and the linear-programming code of cddlib for
feasibility, boundedness and the dimension (`cdd.simplex`). The facets, the
test for "simple", the graph and the diameter are polymake's own code. So
the vertices of a polytope were computed three times: by lrs, by cddlib and
by PPL. With `prismatoid.pl` polymake called PPL in the other direction, for
the facets from the points (`ppl.convex_hull.primal`), and found the facets
that share a ridge with a rule of its own.

On Debian or Ubuntu: `apt-get install lrslib libcdd-tools polymake`. The
Python scripts need Python 3.9 or later and nothing outside its standard
library.

The scripts of this directory do what is left:

- `to_ine.py` writes the inequalities in the input format of lrs and cdd.
  It stops unless every data row (a line that is not empty and not a
  comment) has the same number of integers.
- `graph_check.py` reads the inequalities and the files that lrs or cdd
  wrote. For lrs this is the named output file of `lrs FILE.ine FILE.out`,
  not the text that lrs prints on the screen, which has more lines.
  It reads the whole file and stops at any line that does not have
  its place there: the list must be in the dimension of the inequalities,
  and every row of it must be a point (no ray and no line). For every
  listed point it computes with exact integers which inequalities hold with
  equality, requires that none is violated, and requires that the tool
  lists the same ones. It requires exactly d of them at every point, and
  different ones at different points. Then it joins two points when they
  share all but one of their tight inequalities, and requires that every
  point has exactly one such partner for each of its d inequalities. For
  cdd it also reads the neighbours that cdd lists and requires that they
  are the same. Then it runs a breadth-first search from every vertex.
- `polytope.pl` and `prismatoid.pl` are scripts for polymake. In
  `polytope.pl` polymake computes the vertices, the facets and the graph.
  The script then counts the edge steps from the vertex (0, ..., 0, 1) to
  the vertex (0, ..., 0, -1); with the word `diameter` after the file name,
  polymake also computes the exact diameter itself (slower).
  `prismatoid.pl` asks polymake for the facets and for the facets that share
  a ridge, and then counts the steps between the two bases. Both scripts
  read each number of the input file as an exact fraction (with
  `Math::BigRat`, a module of Perl itself) and stop at a spelling that they
  do not know, such as an exponent. They then require that polymake holds
  exactly these numbers. `polytope.pl` ends with an error unless the two
  poles are more edge steps apart than the number of facets minus the
  dimension; `prismatoid.pl` ends with an error unless the two bases are
  more steps apart than the dimension.
- `run.py` calls the above. A report is what one command writes to its
  standard output: `graph_check.py` for one polytope and one tool, or
  polymake with one of its two scripts. The command must end without an
  error, and the report must be exactly the expected lines, in order, and
  nothing else. Each expected line is one check. (One line is fixed in
  part only: of the numbers of pairs by distance, `run.py` fixes the
  number at distance 1, which is the number of edges, and the number at
  the diameter.) `run.py` counts the checks that passed, and compares the
  reports that it checked with a list of the reports of its mode. It
  decides all of this itself, in Python, with no helper program. Each call
  of lrs or `scdd_gmp` works in a new directory that holds only its input
  file. When the tool has ended without an error, the files that
  `graph_check.py` reads must be there and must not be empty: `FILE.out` of
  lrs; `FILE.ext`, `FILE.ead` and `FILE.ecd` of `scdd_gmp` (which also
  writes `FILE.iad` and `FILE.icd`; nothing reads these two).

These scripts use no checker elsewhere in `verify/`.

## Run it

From the directory that has `certs/` and `verify/`:

```bash
python3 -B verify/standard_tools/run.py
```

This runs lrs on the three polytopes and polymake on both prismatoids
(about three minutes). It needs lrs, polymake and Python. The last line
must be `ALL 35 CHECKS PASSED`. `run.py` prints it only if lrs and polymake
are installed, each of the 11 commands that it starts ended with exit code
0, after each of the three calls of lrs its output file was there and not
empty, the five reports are those of the five objects, and each report is
exactly its seven expected lines (35 checks). In the line with the pairs
by distance, the check is on the distances that the line names and on the
numbers at distance 1 and at the diameter. In every other case the exit
code is not 0: when the run came to its end, the last line starts with
`FAIL`, and a wrong argument gives `usage: run.py [all]` and exit code 2.
(The argument `quick` is the same as no argument.)

```bash
python3 -B verify/standard_tools/run.py all
```

This also runs cdd (`scdd_gmp`) and polymake on the 14-dimensional and the
15-dimensional polytope: 71 checks, and the last line must be
`ALL 71 CHECKS PASSED`. It takes much longer; see the times below. In this
mode polymake gives the number of edge steps between the two poles; for the
exact diameter from polymake itself, run `polytope.pl` with the word
`diameter` as shown below.

By hand, for the 14-dimensional polytope:

```bash
python3 verify/standard_tools/to_ine.py certs/polytope14_facets.txt lrs > p14.ine
```

```bash
lrs p14.ine p14.out
```

```bash
python3 verify/standard_tools/graph_check.py lrs certs/polytope14_facets.txt p14.out
```

After the second command the file `p14.out` has this line of lrs near its
end:

```
*Totals: vertices=27968 rays=0 bases=27968 integer_vertices=2
```

The third command prints:

```
route: lrs
input: 28 inequalities in dimension 14
vertices 27968, each on exactly 14 inequalities and with 14 neighbours; edges 195776
facets 28 (every inequality is tight at some vertex)
pairs by distance: 1:195776 2:1324844 3:5740886 4:17799964 5:41577474 6:73621128 7:95599665 8:85707230 9:49263237 10:16837657 11:3139561 12:274041 13:8917 14:146 15:2
diameter 15, attained by 2 pairs; Hirsch bound 28 - 14 = 14
PASS: the diameter exceeds the Hirsch bound
```

The same with cdd in place of lrs (`scdd_gmp` writes `p14c.ext`,
`p14c.ead` and `p14c.ecd`, in about 10 minutes):

```bash
python3 verify/standard_tools/to_ine.py certs/polytope14_facets.txt cdd > p14c.ine
```

```bash
scdd_gmp p14c.ine
```

```bash
python3 verify/standard_tools/graph_check.py cdd certs/polytope14_facets.txt p14c.ext p14c.ead p14c.ecd
```

With polymake alone, the polytope (about 3 minutes; about 12 minutes with
`diameter`):

```bash
polymake --script verify/standard_tools/polytope.pl certs/polytope14_facets.txt diameter
```

```
inequalities given: 28
bounded: yes
dimension: 14
facets: 28
vertices: 27968
simple: yes
edges: 195776
Hirsch bound (facets - dimension): 14
edge steps from e_d to -e_d: 15
edge steps from e_d to the farthest vertex: 15
graph diameter (polymake): 15
RESULT: two vertices need more steps than the Hirsch bound
```

With polymake alone, a prismatoid (one second):

```bash
polymake --script verify/standard_tools/prismatoid.pl certs/prismatoid19.txt
```

```
points given: 19; vertices: 19
dimension: 5
facets: 175
bases: two facets, at heights -1 and 1, with 9 and 10 vertices; every vertex is in one of them
other facets: 173, of which simplices: 173
width (steps between the two bases in the dual graph): 6
RESULT: the width exceeds the dimension 5
```

## Why these numbers prove the claim

Write d = 14 for the dimension and n = 28 for the number of inequalities.
For the routes with lrs and cdd, the argument uses the tool only as a
source of candidate points, and rests on the checks in the Python scripts.
The last bullet, on the width of a prismatoid, uses polymake.

- **The points fit the inequalities.** For every listed point
  `graph_check.py` computes the slack rhs - a.x of all n inequalities,
  multiplied by a positive common denominator of the coordinates, in exact
  integers. None is negative, and the ones that are zero are the
  inequalities that the tool lists for this point. There are exactly d of
  them at every point, and no two points have the same d.
- **Every listed point is a vertex.** Let v be a listed point and i one of
  its d tight inequalities. `graph_check.py` requires exactly one other
  listed point w that is tight for the other d - 1. Inequality i is strict
  at w, because w has only d tight inequalities and they are not those of
  v. So the step from v to w keeps d - 1 of the tight inequalities tight
  and moves off the last one. There is such a step for each of the d tight
  inequalities; hence their d normal vectors are independent, and so are
  the d steps. So v is the only solution of its d equations: a vertex.
- **The list is complete, and the solution set is bounded.** Let x be any
  solution. Write x - v as a combination of the d steps from v. The
  coefficient of the step that moves off inequality i is the slack of x in
  that inequality divided by the slack of w; it is not negative. So, seen
  from v, the whole solution set lies in the cone of the d steps. Now take
  any linear function, and let v be a listed point where it is largest
  among the listed points. It does not grow along any of the d steps, so it
  is nowhere larger than at v in the cone, and so nowhere in the solution
  set. Every linear function is thus largest at a listed point. Hence the
  solution set is bounded, it is the convex hull of the listed points, and
  it has no other vertex. This does not use that lrs or cdd is correct.
  The tools say the same in their own way: the list is in dimension d and
  has points only, no ray and no line (`graph_check.py` requires that too).
- **Full dimension, simple.** A listed point and its d partners span a
  simplex of dimension d inside the solution set. And every vertex lies on
  exactly d inequalities, so the polytope is simple.
- **Edges.** The segment from v to a partner w lies in the polytope and on
  d - 1 of the tight hyperplanes, whose normals are independent: it is an
  edge. A vertex of a simple polytope has exactly d edges, so these are
  all. Two vertices are joined by an edge exactly when they share d - 1
  tight inequalities. For cdd the neighbours that cdd lists are the same.
- **Facets.** Every one of the n inequalities is tight at some vertex. Near
  a vertex with d independent tight inequalities, each of them holds with
  equality on a piece of the boundary of dimension d - 1, so each is a
  facet, and different inequalities give different facets. Every facet
  comes from an inequality. So there are exactly n facets. (An inequality
  that only touches the polytope would give a vertex with more than d tight
  inequalities, and `graph_check.py` would stop.)
- **Diameter.** The breadth-first search gives the distance between every
  two vertices. The largest distance is 15, and 15 > 28 - 14.
- **Width of a prismatoid.** `prismatoid.pl` requires exactly two facets on
  which the height is constant, and that every vertex lies in one of them:
  these are the two bases. The width is the number of steps from one base
  to the other, where a step goes from a facet to a facet that shares a
  ridge with it. polymake gives the facets and the pairs that share a ridge
  (the dual graph); the script counts the steps by a breadth-first search.
  A 5-dimensional prismatoid with n vertices and width greater than 5 gives
  a counterexample of dimension n - 5 by the strong d-step theorem of
  Santos. This directory checks the polytopes of the paper directly, and
  does not use that theorem.

## What you trust

- For the routes with lrs and cdd: `graph_check.py`, the function
  `read_inequalities` of `to_ine.py`, which reads the file of inequalities
  for it, and Python with its integers. lrs or cdd supplies candidate
  points. The checks of the section above (every point satisfies the
  inequalities, exactly d are tight, different points have different tight
  sets, and every set of d - 1 from a point has exactly one partner) prove
  that the listed points are exactly the vertices. A wrong list from the
  tool is refused; a list that passes is right whoever wrote it. The files
  need not come from the tool: `graph_check.py` reads the list of points,
  the numbers of the tight inequalities and the counts, and ignores the
  other fields that lrs prints on a record. The tight-set families of lrs
  and of cdd agree for the 27,968 vertices of the first 14-dimensional
  polytope and for the 49,056 vertices of the 15-dimensional polytope (the
  same SHA-256 of the sorted list, printed with the option `--sets`), and
  the edges that cdd lists are those of `graph_check.py`.
- For the route through polymake on a polytope: polymake and what it calls
  (PPL for the vertices, the linear-programming code of cddlib) for the
  vertices, the facets, the test for "simple", the graph and its diameter;
  and `polytope.pl` for the reading of the file and the breadth-first
  search between the poles.
- For a prismatoid: polymake and PPL for the facets, polymake for the
  facets that share a ridge, and `prismatoid.pl` for the reading of the
  file, the two bases and the breadth-first search between them.
- `run.py` and Python for the comparison with the expected numbers.
- That the five files in `certs/` are the objects of the paper: the
  inequalities of the two polytopes of Appendix A, which prints them, the
  inequalities of the second 14-dimensional polytope, and the vertices of
  the two prismatoids.

## What the output of the tools means

- lrs, option `incidence`. The manual page of lrs (lrslib 0.71b) says: "For
  input H-representation, indices of all input inequalities that contain
  the vertex/ray that is about to be output." It also says "All
  computations are done in exact arithmetic" and "From version 7.1
  lrs/redund/mplrs use hybrid arithmetic with overflow checking, starting in
  64bit integers, moving to 128bit (if available) and then GMP." On the
  format of a list of vertices, which is also the format of the output:
  "n is the number of input columns and d=n-1 is dimension of the input";
  a vertex is a row 1 v_1 v_2 ... v_d; "Each ray is given in the form: 0
  r_1 r_2 ... r_d"; and on the line `linearity`: "(V-representation) The k
  rows, which should have a zero in column 1, represent lines in space
  (rather than rays)." `graph_check.py` reads the named output file that
  lrs 7.1 writes for `lrs FILE.ine FILE.out`: comment lines and at most one
  line with a name (lrs writes the name of the input there; the reader does
  not use it), `V-representation`, `begin`, the header `***** d+1 rational`,
  then for each vertex one record `V#i R#0 ...` with as many different
  inequalities as its count `I#` says and one row with the point, then
  `end` and one totals line with `rays=0`, a count of bases and the number
  of records as `vertices`. It checks this structure, the point rows, the
  numbers of the tight inequalities and the counts of vertices and rays;
  the other fields of a record and of the totals line do not enter the
  geometric check. Any other line stops it; so does the text that lrs
  prints on the screen (`lrs FILE.ine > FILE.out`), which has one more
  empty line and the name of the input more than once.
- An error of lrs 7.1 that the check catches. Take the four inequalities
  x <= m, y <= m (1 + x), x >= 0, y >= 0 with m = 1000000007 (a trapezoid);
  as lines of a file like those of `certs/` they are `1 0 1000000007`,
  `-1000000007 1 1000000007`, `-1 0 0` and `0 -1 0`. The lrs of the Ubuntu
  package prints the vertex (1000000007, 115000000056); the right second
  coordinate is 1000000015000000056. The first line of its output file
  names the arithmetic `128bit,lrslong.h` for this run. `graph_check.py`
  refuses the file ("the inequalities that are tight at point 4 are not the
  ones that lrs lists for it"), and `scdd_gmp` prints the right number.
  For the three polytopes of the paper that line names `64bit,lrsgmp.h`
  (GMP), and every listed point passes the check. This is why the argument
  above does not rest on the tool.
- cdd. The cddlib Reference Manual (version 0.94) says that the files of
  incidence (`.ecd`) and adjacency (`.ead`) give for each set "its index,
  its cardinality or the negative of the cardinality, a colon ":" and the
  elements in the set or its complements whichever is smaller."
  `graph_check.py` stops when it meets a complement (in the files of the
  two polytopes that were checked with cdd there is none). `scdd_gmp` prints
  "compiled for GMP rational arithmetic". On the generator file (`.ext`)
  the manual says: "Let P be represented by n generating points and s
  generating directions (rays) as P = conv(v1, ..., vn) + nonneg(rn+1, ...,
  rn+s)"; the file has a header "n+s d+1 numbertype", a row "1 v" for each
  point and a row "0 r" for each ray, and a line `linearity` names
  generators for which "the line generated by rk is in the polyhedron".
  `graph_check.py` requires d + 1 columns (15 for the 14-dimensional and 16
  for the 15-dimensional polytope), no `linearity` line and a first entry 1
  in every row. It also requires the titles that cdd 0.94m writes
  (`ext_file: Generators`, `ead_file: Adjacency of generators`,
  `ecd_file: Incidence of generators and inequalities`) and the headers
  `N N` of the adjacency file and `N n+1` of the incidence file, for N
  points and n inequalities. The incidence file counts one row more than
  the input has: for inequalities with a right side that is not zero, the
  source of cddlib 0.94m (`lib-src/cddio.c`) says that this number "is
  poly->m+1" and names the row "added infinity inequality (1,0,0,...,0)".
  No point lies on that row.
- The methods. The README of cddlib calls it "a C implementation of the
  Double Description Method of Motzkin et al." A paper on the convex hull
  codes in polymake (Assarf, Gawrilow, Herr, Joswig, Lorenz, Paffenholz and
  Rehn, [arXiv:1408.4653](https://arxiv.org/abs/1408.4653)) says: "The
  double description method is implemented, e.g., in cdd, ppl and porta"
  and "The reverse search method is implemented in lrs".

## Controls

Each of these must not pass, and does not: each is refused, and with the
message that belongs to its fault unless the item says otherwise. "Both
routes" means lrs and cdd, each with `graph_check.py`. The unchanged files
do pass.

- The cube with 6 inequalities: diameter 3, equal to the bound 6 - 3. Both
  routes fail with "the diameter does not exceed the Hirsch bound".
- Not simple, or an inequality that is no facet (both routes): the
  octahedron, a pyramid over a square, the cube with one more inequality
  that is redundant, that is written twice, or that only touches one
  vertex, and a square in 3-space (not full-dimensional). For the pyramid
  and for the square in 3-space the cdd route stops before that test: cdd
  writes a complement list for a point there, and `graph_check.py` does not
  read that form.
- Not bounded (both routes): three coordinate half-spaces with one more
  inequality ("lrs reports a ray"; cdd lists a row that starts with 0), a
  cone over a square with all right sides 0, and a square with a third
  coordinate that no inequality contains ("reports a linearity"). The
  14-dimensional polytope with a free fifteenth coordinate fails in
  `run.py` in the same way.
- An empty set, and an input file with lines of different lengths, with a
  number that is not an integer, or with no inequality.
- The trapezoid of the section above, for which lrs 7.1 prints a wrong
  coordinate: the lrs route is refused at that point, and the cdd route
  comes to diameter 2, which is the bound 4 - 2.
- Output that does not belong to the input: the output of the cube with the
  inequalities of a sheared cube or of a narrower box ("lists a point that
  violates inequality"), and the lrs output and the cdd files of the
  14-dimensional polytope with the inequalities of the second one.
- Changed output of lrs, each refused by the reader of the file: the text
  that lrs prints on the screen; only the vertex records and the totals;
  cut before the totals; a wrong count of vertices; one more row before
  `end`, a ray or a point (the ray also in the output of the 14-dimensional
  polytope); `begin` and `end` exchanged; one star in the header; the
  header of another dimension; an indented `linearity` line; two totals
  lines; `rays=0.5`; `rays=1`; an inequality named twice in a record, also
  with the count one higher, and then also with a zero before the number
  the second time (this last one also in the output of the 14-dimensional
  polytope); another number after `V#`; another number after `R#`; a record without the row of its point; a point row that
  starts with 2; a NUL byte in a coordinate.
- A list of lrs without one of its vertices, with the count lowered: the
  reader accepts the file, and the check of the partners refuses it ("an
  edge direction with 1 vertices on it"), for the cube and for the
  14-dimensional polytope.
- Changed files of cdd, each refused by `graph_check.py`: an adjacency file with
  a count changed, without its last line, with a record number used twice,
  with one neighbour removed, with a record after `end`, with a complement
  list, with the title of an incidence file, or with a header that
  announces 99,999 generators; an incidence file with a header that
  announces 99,999 inequalities, or that names the row that cdd adds as
  tight at a point; a generator file with a point turned into a ray. The
  two wrong headers are also refused in the files of the 14-dimensional
  polytope.
- polymake, `polytope.pl`: the octahedron (2 edge steps between the poles:
  "no counterexample found"), an unbounded region, a square with a free
  third coordinate, a square in 3-space, a number with an exponent, the
  segment given by `18446744073709551617 x <= 18446744073709551616` and
  `-x <= 1` (the point 1 is not in it; a reading through floating point
  puts it there), and a fraction as a coefficient.
- polymake, `prismatoid.pl`: the 19-vertex prismatoid with the height
  `1.000000000000000000001` at one vertex (polymake does not find two
  bases);
  the same height with `e0` at its end ("cannot read the number"; polymake
  itself reads that spelling as 1); an exponent in a coordinate; the height
  written `012`; the prismatoid without its first vertex (18 vertices,
  width 5; the control requires these two lines too).
- `run.py`, the two functions that decide a check, called directly. A
  command that prints the right line and ends with exit code 75; a command
  that does not exist; a report with a NUL byte inside a number, with a
  carriage return, a tab or an escape character, or with a byte that is
  not ASCII. A report with "99 pairs" in its diameter line; with one more
  line (a second diameter line with "99 pairs", also with a space before
  it; a line at the end; an empty line); the right report twice; a line
  missing; two lines exchanged; more text after a line; another number of
  pairs at distance 1; no line end after the last line.
- `run.py` in copies of the directory. One copy is unchanged, runs for
  real and passes. In the others `graph_check.py` prints a report of that
  run again, and one thing is changed: a `polymake` or an `lrs` that writes
  the right output and then ends with an error (28 of 35 checks); an `lrs`
  that ends without an error and writes no file, or an empty file (28 of
  35); a report
  with "99 pairs" in place of "2 pairs" (34 of 35); a report with a second
  diameter line after the right one, also with a space before it (28 of
  35); a report with a NUL byte in the diameter; a `graph_check.py` or a
  `to_ine.py` that ends with an error; a `run.py` without the second
  14-dimensional polytope in its table (28 of 35), or with the 19-vertex
  prismatoid twice and the 20-vertex one not at all (35 of 35 lines, and
  refused because the reports are not those of the mode); a machine
  without lrs; the 19-vertex prismatoid with one more point inside it (20
  points given, 19 vertices), and with every height raised by 3. Each of
  these controls also requires the line that names its own failure (the
  program with its exit code, the missing file, the line of the report that
  is not the expected one).

Separate runs of `prismatoid.pl`, which are not controls of this list, gave
width 6 for the four published prismatoids in `sources/` (48, 28, 25 and 24
vertices; 322, 274, 244 and 307 facets).

## Versions and times

Runs of 3 December 2026 on a Linux container with 4 cores (Ubuntu 24.04),
with the Ubuntu packages `lrslib 0.71b-2.1build2` (lrs 7.1), `libcdd-tools
094m-1.1build1` (cddlib 0.94m, the program `scdd_gmp`), `polymake
4.11-2build5` and `libppl14 1:1.2-8.1build5`, Python 3.13 and Perl 5.38.
Each program used one core. Other jobs ran at the same time, so the times
are approximate; for the two runs of polymake with `diameter` the table
gives the processor time.

| Step | Time |
|---|---|
| lrs, vertices of the 14-dimensional polytope | 1 s |
| `graph_check.py` on that output (27,968 vertices, all pairs) | 25 s |
| lrs, vertices of the 15-dimensional polytope | 2 s |
| `graph_check.py` on that output (49,056 vertices, all pairs) | 76 s |
| cdd, vertices and neighbours of the 14-dimensional polytope | 8 min 53 s |
| `graph_check.py` on the files of cdd | 25 s |
| cdd, vertices and neighbours of the 15-dimensional polytope | 28 min 36 s |
| `graph_check.py` on the files of cdd | 80 s |
| polymake, `polytope.pl` on the 14-dimensional polytope | 3 min 5 s |
| polymake, the same with `diameter` | 11 min 46 s |
| polymake, `polytope.pl` with `diameter` on the 15-dimensional polytope | 45 min 26 s |
| polymake, `prismatoid.pl` on one prismatoid | 1 s |
| `run.py` without an argument | 2 min 20 s |
| `run.py all` | 65 min 11 s |

lrs and cdd list the same 27,968 sets of 14 tight inequalities for the
14-dimensional polytope: the SHA-256 of the sorted list is
`31cba417f10dfa7594d4d1c6726b46de879d7bf00c87d0606341cd7e98f412df` for both.
For the 15-dimensional polytope both list the same 49,056 sets of 15:
`fcfac2f43a5c37abea93a035e058a3f1e0eb4cdcc52920eb0ac56dc881cec90c`.
