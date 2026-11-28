/-
A 5-prismatoid with 20 vertices and width 6: a check by computation.

Rough version (AGENTS.md rule 8). Plain Lean 4, no Mathlib.

The points are the 20 rows of `certs/prismatoid20.txt`. The first four
coordinates are multiplied by 10^4 (a common positive scaling of these
coordinates does not change the face structure); the fifth coordinate is the
height, 1 or -1.

What this file defines, all by computable functions:
* a FACET is the set of all input points on a supporting hyperplane that passes
  through five affinely independent input points. Every facet of the convex
  hull of a finite full-dimensional point set in dimension 5 arises this way,
  and every such set is a facet. That fact of polytope theory is used, not
  proved, here.
* two facets are ADJACENT when they have at least four common points. This is
  the right notion here because every facet other than the two bases is a
  simplex with exactly five points (`lateral_facets_are_simplices`): four
  common points of a simplex facet are affinely independent, so the common
  face has dimension 3, which is a ridge.
* the WIDTH is the distance between the two bases in the graph of facets.

What this file proves about these definitions, for the 20 points:
190 facets, both bases are facets, all 20 points are vertices, every other
facet is a simplex, and the width is 6.

What it does not prove: that these definitions agree with the usual ones for
convex polytopes (see above), and Santos's theorem, which turns a 5-prismatoid
with n vertices and width 6 into a counterexample to the Hirsch conjecture in
dimension n - 5.

Axioms: `base_sizes` is proved by `decide` and uses only the standard axioms.
The other five theorems use `native_decide`, which trusts the Lean compiler.
In Lean 4.36.0 each `native_decide` proof adds its own axiom; for
`width_is_six` it is `width_is_six._native.native_decide.ax_1_1`. Older
versions of Lean name `Lean.ofReduceBool` instead. The `#print axioms` lines at
the end list the axioms of every theorem; `README.md` has their output.
-/

namespace Prismatoid20

/-- The 20 points: x1..x4 times 10^4, then the height. Points 0..9 have height 1. -/
def pts : List (List Int) := [
  [979, -1440, -14891, -300, 1],
  [1408, 273, 2086, 3752, 1],
  [1135, -868, -1412, -9556, 1],
  [1295, 946, 1188, 3908, 1],
  [-2031, 2182, 4820, -4924, 1],
  [-42, 994, 9333, 3815, 1],
  [622, -1858, -14509, 3417, 1],
  [1520, -2906, -398, -8737, 1],
  [1300, -188, -5112, 3770, 1],
  [-3244, 1726, 11275, 1722, 1],
  [-1550, 8880, 3191, 1859, -1],
  [5152, -1393, -2658, -1260, -1],
  [3457, -18411, 3472, -3512, -1],
  [4275, 5609, -3511, -169, -1],
  [-4434, 5371, 2437, 1982, -1],
  [-40, -11009, 398, -1532, -1],
  [-3807, 9310, 5584, 2358, -1],
  [-3561, -2062, -2527, 523, -1],
  [-3556, -1855, -2623, 351, -1],
  [4161, 5445, -3645, -634, -1]
]

/-- Homogeneous coordinates: a leading 1. -/
def hpts : List (List Int) := pts.map (fun p => 1 :: p)

/-- Determinant of a square matrix (list of rows) by expansion along the first
row. The first argument bounds the size. -/
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _, [] => 1
  | fuel + 1, r :: rs =>
    (List.range r.length).foldl (fun acc j =>
      let sign : Int := if j % 2 == 0 then 1 else -1
      acc + sign * r.getD j 0 * det fuel (rs.map (fun row => row.eraseIdx j))) 0

def dot (a b : List Int) : Int := (List.zipWith (fun x y => x * y) a b).foldl (fun s x => s + x) 0

/-- Coefficients c with c . (1, x) = 0 on five given points (homogeneous rows of length 6). -/
def hyperplane (rows : List (List Int)) : List Int :=
  (List.range 6).map (fun j =>
    let sign : Int := if j % 2 == 0 then 1 else -1
    sign * det 6 (rows.map (fun r => r.eraseIdx j)))

/-- All sublists of length k, in order. -/
def subsets : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _ + 1, [] => []
  | k + 1, x :: xs => (subsets k xs).map (fun s => x :: s) ++ subsets (k + 1) xs

def supporting (c : List Int) : Bool :=
  let vals := hpts.map (dot c)
  !(vals.any (fun v => decide (v > 0)) && vals.any (fun v => decide (v < 0)))

/-- Bit i is set when point i lies on the hyperplane. -/
def maskOf (c : List Int) : Nat :=
  (List.range hpts.length).foldl
    (fun m i => if dot c (hpts.getD i []) == 0 then m ||| (1 <<< i) else m) 0

def facetOf (s : List Nat) : Option Nat :=
  let c := hyperplane (s.map (fun i => hpts.getD i []))
  if c.all (fun v => v == 0) then none
  else if supporting c then some (maskOf c) else none

/-- All facets, as bit masks of the points on them. -/
def facets : List Nat := ((subsets 5 (List.range 20)).filterMap facetOf).eraseDups

def popcount : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n == 0 then 0 else n % 2 + popcount fuel (n / 2)

def heightMask (h : Int) : Nat :=
  (List.range pts.length).foldl
    (fun m i => if (pts.getD i []).getD 4 0 == h then m ||| (1 <<< i) else m) 0

def basePlus : Nat := heightMask 1
def baseMinus : Nat := heightMask (-1)

/-- Point i is a vertex when the facets through it have only i in common. -/
def isVertex (i : Nat) : Bool :=
  let through := facets.filter (fun f => f &&& (1 <<< i) != 0)
  !through.isEmpty && through.foldl (fun a f => a &&& f) (2 ^ 20 - 1) == 1 <<< i

def vertexCount : Nat := ((List.range 20).filter isVertex).length

def lateralSimplices : Bool :=
  facets.all (fun f => f == basePlus || f == baseMinus || popcount 20 f == 5)

def adjacent (f g : Nat) : Bool := f != g && decide (popcount 20 (f &&& g) ≥ 4)

/-- Breadth-first search from a frontier; returns the distance to `baseMinus`. -/
def bfs : Nat → List Nat → List Nat → Nat → Option Nat
  | 0, _, _, _ => none
  | fuel + 1, frontier, visited, depth =>
    if frontier.contains baseMinus then some depth
    else
      let next := facets.filter (fun g => !visited.contains g && frontier.any (fun f => adjacent f g))
      if next.isEmpty then none else bfs fuel next (visited ++ next) (depth + 1)

def width : Option Nat := bfs 200 [basePlus] [basePlus] 0

theorem base_sizes : popcount 20 basePlus = 10 ∧ popcount 20 baseMinus = 10 := by decide
theorem facet_count : facets.length = 190 := by native_decide
theorem bases_are_facets : (facets.contains basePlus && facets.contains baseMinus) = true := by native_decide
theorem all_points_are_vertices : vertexCount = 20 := by native_decide
theorem lateral_facets_are_simplices : lateralSimplices = true := by native_decide
theorem width_is_six : width = some 6 := by native_decide

#print axioms base_sizes
#print axioms facet_count
#print axioms bases_are_facets
#print axioms all_points_are_vertices
#print axioms lateral_facets_are_simplices
#print axioms width_is_six

end Prismatoid20
