/-
The explicit 15-dimensional polytope with 30 facets: a check by computation.

Rough version (AGENTS.md rule 8). Plain Lean 4 with its standard library
(`Std`), no Mathlib. Written by Claude in the Spark session, 2026-11-26.

The claim (row "The polytope itself" in `STATEMENT.md`): the 30 inequalities
p_i . y <= 1 of `certs/codex_polytope15_facets.txt` define a simple polytope of
dimension 15 with 30 facets and 49,056 vertices, and its vertices e_15 and
-e_15 are 16 edges apart.

PLAIN DEFINITIONS (written from `STATEMENT.md` and the task in `JOBS.md`):
* `isVertex B`: B is a set of 15 rows with independent normals, and the point
  y with p_i . y = 1 for i in B satisfies p_i . y < 1 for the other 15 rows.
  Such a vertex has exactly 15 tight rows, so it is simple.
* Two vertices are adjacent when their sets have 14 rows in common.
* `top` and `bottom`: the rows whose last coordinate is +1, resp. -1. Their
  points are e_15 and -e_15 (theorems `top_point`, `bottom_point`).

FAST FUNCTION: `fastNeighbors B` finds the neighbours of a vertex by the ratio
test (one edge for each row of B), and `layers` is a breadth-first search
from `top` with it.

What is proved here:
* `top_is_vertex`, `bottom_is_vertex`, `top_point`, `bottom_point`: the two
  sets are vertices, with the points e_15 and -e_15 (kernel only).
* `bounded`: the positive weights of the certificate give a positive linear
  dependence sum w_i p_i = 0 of the 30 normals (kernel only).
* `distance_at_most_16`, `walk_is_walk`: a walk of 16 steps from `top` to
  `bottom` in the plain graph (kernel only).
* `closure_check_ok`, the one computed fact behind the lower bound: the
  layers of the search contain `top` in layer 0 and `bottom` in no layer up to
  15; and for every set B in a layer k <= 14 and every exchange of one row of
  B (225 sets), if the new set is a vertex (plain) then it lies in a layer up
  to k + 1.
* `every_walk_has_16_steps`, proved from `closure_check_ok` without further
  computation: every walk in the plain graph from `top` to `bottom` has at
  least 16 steps.
* `distance_is_16`: so the distance between `top` and `bottom` in the plain
  graph is exactly 16.
* `search_facts`: the search finds 49,056 sets in 17 layers with the
  expected sizes; every set it finds is a vertex (plain, hence simple); every
  row is tight at some vertex found.

The plain graph has the vertices of `isVertex` and the adjacency `exch` (one
row exchanged). For two sets of 15 rows, `exch` is the same as having 14
rows in common.

What is NOT proved here:
* That the plain vertices and edges are those of the polytope
  {y : p_i . y <= 1 for all i}, that the positive dependence makes it bounded,
  and that the 30 inequalities are its facets. These are standard facts of
  polytope theory.
* That the 49,056 sets are all the vertices. `search_facts` counts what the
  search reaches, and the connectedness of the graph of a polytope gives the
  rest. The distance claim does not use this.
* Santos's theorem and the construction from `certs/prismatoid20.txt`; this
  file is about the 30 inequalities only.

Axioms: `distance_is_16` uses the three standard axioms (`propext`,
`Classical.choice`, `Quot.sound`) and one axiom from the compiler,
`closure_check_ok._native.native_decide.ax_1_1`, which is the one computed
fact. `search_facts` has its own `native_decide` axiom. All other theorems are
proved by `decide +kernel` or by proofs without computation, with the standard
axioms only. `README.md` has the output of the `#print axioms` lines at the
end.
-/

import Std.Data.HashSet
open Std

namespace Polytope15

/-- The 30 rows p_0 .. p_29 of `certs/codex_polytope15_facets.txt`, in file
order, without the right-hand side 1. Row i stands for p_i . y <= 1. -/
def rows : Array (Array Int) := #[
  #[1841, -1078, -13083, 2524, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1],
  #[2270, 635, 3894, 6576, 0, 0, 0, -4096, 0, 0, 0, 0, 0, 0, 1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, -4096, 0, 0, 1],
  #[2157, 1308, 2996, 6732, 0, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4096, 1],
  #[820, 1356, 11141, 6639, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, -256, 0, 0, 0, 0, 1],
  #[2382, -2544, 1410, -5913, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1],
  #[2162, 174, -3304, 6594, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-2382, 2088, 13083, 4546, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -1],
  #[4793, 3158, -3627, -683, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, -256, 0, 0, 0, 0, 0, -1],
  #[3916, 10160, -4480, 408, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, -1],
  #[-399, -6458, -571, -955, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-4166, 13861, 4615, 2935, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, -1],
  #[-3920, 2489, -3496, 1100, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-3915, 2696, -3592, 928, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, -1],
  #[3802, 9996, -4614, -57, 0, 0, -256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-399, -6458, -571, -955, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2157, 1308, 2996, 6732, 0, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[3802, 9996, -4614, -57, 0, 0, 256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2270, 635, 3894, 6576, 0, 0, 0, 4096, 0, 0, 0, 0, 0, 0, 1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, 256, 0, 0, 0, 0, 0, -1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, 256, 0, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, 256, 0, 0, 0, -1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, 4096, 0, 0, 1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, 256, 0, -1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4096, 1]
]

def row (i : Nat) : Array Int := rows[i]!

/-- p . y for an integer row p and a rational point y. -/
def dot (p : Array Int) (y : Array Rat) : Rat :=
  (List.range 15).foldl (fun s k => s + Rat.ofInt p[k]! * y[k]!) 0

/-- A set of rows is a bit mask over 0..29. -/
def members (m : Nat) : List Nat := (List.range 30).filter (fun i => m.testBit i)

def maskOf (l : List Nat) : Nat := l.foldl (fun m i => m ||| (1 <<< i)) 0

/-- Gauss-Jordan elimination over Q on the first `n` columns of a matrix with
`n` rows. `none` if some column has no pivot, i.e. the first `n` columns are
linearly dependent. Otherwise the first `n` columns become the identity. -/
def gaussJordan (n : Nat) (a0 : Array (Array Rat)) : Option (Array (Array Rat)) := Id.run do
  let mut a := a0
  for c in [0:n] do
    let mut piv : Option Nat := none
    for r in [c:n] do
      if piv.isNone && a[r]![c]! != 0 then piv := some r
    match piv with
    | none => return none
    | some r =>
      let rr := a[r]!
      a := (a.set! r a[c]!).set! c rr
      let p := a[c]![c]!
      let rc := a[c]!.map (· / p)
      a := a.set! c rc
      for i in [0:n] do
        if i != c then
          let f := a[i]![c]!
          if f != 0 then
            a := a.set! i ((a[i]!.zip rc).map (fun (x, y) => x - f * y))
  return some a

/-- The solution y of p_i . y = 1 for the rows i of the list, if the rows are
independent. -/
def solve (S : List Nat) : Option (Array Rat) :=
  let a : Array (Array Rat) := (S.map (fun i => ((row i).map Rat.ofInt).push 1)).toArray
  (gaussJordan 15 a).map (fun m => m.map (fun r => r[15]!))

/-- PLAIN DEFINITION. A vertex is a set B of 15 rows with independent normals
such that the point y with p_i . y = 1 for i in B satisfies p_i . y < 1 for the
other 15 rows. (The equalities are checked again on the computed y.) -/
def isVertex (B : Nat) : Bool :=
  let S := members B
  S.length == 15 &&
  match solve S with
  | none => false
  | some y => S.all (fun i => dot (row i) y == 1) &&
              (List.range 30).all (fun i => B.testBit i || decide (dot (row i) y < 1))

def top : Nat := maskOf ((List.range 30).filter (fun i => (row i)[14]! == 1))
def bottom : Nat := maskOf ((List.range 30).filter (fun i => (row i)[14]! == -1))

/-- FAST FUNCTION. The 15 neighbours of a vertex B by the ratio test, or `none`
if the test fails (an unbounded edge, or a tie, which means a degenerate
vertex). The inverse of the 15 x 15 matrix of B gives the edge directions: for
the j-th row of B, d = -(column j of the inverse) keeps the other 14 rows of B
tight and lowers p_(B_j) . y. Along y + t d, t >= 0, the first row outside B to
become tight enters, and B_j leaves. -/
def fastNeighbors (B : Nat) : Option (List Nat) := Id.run do
  let S := (members B).toArray
  if S.size != 15 then return none
  let mut a : Array (Array Rat) := #[]
  for k in [0:15] do
    let unit : Array Rat := (Array.range 15).map (fun j => if j == k then (1 : Rat) else 0)
    a := a.push (((row S[k]!).map Rat.ofInt) ++ unit)
  match gaussJordan 15 a with
  | none => return none
  | some m =>
    let inv : Array (Array Rat) := m.map (fun r => r.extract 15 30)
    let y : Array Rat := inv.map (fun r => r.foldl (· + ·) 0)
    let mut out : List Nat := []
    for j in [0:15] do
      let d : Array Rat := inv.map (fun r => - r[j]!)
      let mut best : Option (Nat × Rat) := none
      let mut tie := false
      for i in [0:30] do
        if !B.testBit i then
          let rate := dot (row i) d
          if rate > 0 then
            let t := (1 - dot (row i) y) / rate
            match best with
            | none => best := some (i, t)
            | some (_, tb) =>
              if t < tb then
                best := some (i, t)
                tie := false
              else if t == tb then
                tie := true
      match best with
      | none => return none
      | some (i, _) =>
        if tie then return none
        out := (B ^^^ (1 <<< S[j]!) ^^^ (1 <<< i)) :: out
    return some out.reverse

/-- Layers of the breadth-first search from `top` with `fastNeighbors`, up to
and including the first layer that contains `bottom` (at most `fuel` steps).
`none` if a ratio test fails. -/
def layers (fuel : Nat) : Option (List (List Nat)) := Id.run do
  let mut seen : HashSet Nat := ({} : HashSet Nat).insert top
  let mut frontier : List Nat := [top]
  let mut acc : List (List Nat) := [[top]]
  for _ in [0:fuel] do
    if frontier.contains bottom then return some acc.reverse
    let mut next : List Nat := []
    for B in frontier do
      match fastNeighbors B with
      | none => return none
      | some ns =>
        for C in ns do
          if !seen.contains C then
            seen := seen.insert C
            next := C :: next
    if next.isEmpty then return some acc.reverse
    frontier := next
    acc := next :: acc
  return some acc.reverse

/-- The positive weights of the line `# weights` of the certificate. -/
def weights : List Nat := [1269462473181675520, 634886200271646070, 634886200271646070, 634886200271646070, 72640511314450141939, 1269462473181675520, 28992073774743179456, 1269462473181675520, 1269462473181675520, 1269462473181675520, 637210655483770720, 1269462473181675520, 637210655483770720, 46004159666706079744, 637210655483770720, 73430180928068410742, 11613823075405103104, 1269462473181675520, 1269462473181675520, 637210655483770720, 73429871000706794122, 634576272910029450, 632251817697904800, 634576272910029450, 632251817697904800, 28946707278354878272, 632251817697904800, 634576272910029450, 632251817697904800, 72629279830156512525]

/-- The walk printed by `verify/check_polar15.py`: 16 exchanges (row that
leaves, row that enters), rows numbered from 1. -/
def exchanges : List (Nat × Nat) :=
  [(1, 15), (2, 27), (3, 25), (4, 21), (6, 20), (9, 13), (8, 16), (25, 18),
   (7, 19), (5, 29), (10, 17), (26, 25), (22, 12), (24, 14), (30, 23), (28, 11)]

def walk : List Nat :=
  exchanges.foldl (fun acc (a, b) => acc ++ [acc.getLast! ^^^ (1 <<< (a - 1)) ^^^ (1 <<< (b - 1))]) [top]

def searchFacts : Bool :=
  match layers 20 with
  | none => false
  | some L =>
    L.map List.length == [1, 15, 102, 474, 1593, 3831, 5504, 10144, 9856, 6208, 3072,
                          3837, 3203, 1016, 184, 15, 1] &&
    L.getD 16 [] == [bottom] &&
    (L.take 16).all (fun l => !l.contains bottom) &&
    L.all (fun l => l.all isVertex) &&
    (List.range 30).all (fun i => L.any (fun l => l.any (fun B => B.testBit i)))

def boundedOK : Bool :=
  weights.length == 30 && weights.all (· > 0) &&
  (List.range 15).all (fun k =>
    (List.range 30).foldl (fun s i => s + Int.ofNat (weights.getD i 0) * (row i)[k]!) 0 == 0)

def e15 (s : Int) : Array Rat := (Array.range 15).map (fun k => if k == 14 then Rat.ofInt s else 0)

/-! ## Closing the gap: plain exchanges -/

/-- The exchange of row `i` (in B) for row `j` (not in B). -/
def ex (B i j : Nat) : Nat := B ^^^ (1 <<< i) ^^^ (1 <<< j)

/-- PLAIN ADJACENCY: C arises from B by one exchange (a row i of B leaves, a
row j outside B enters). For two sets of 15 rows this is the same as having
14 rows in common. -/
def exch (B C : Nat) : Bool :=
  (List.range 30).any (fun i => (List.range 30).any (fun j =>
    B.testBit i && !B.testBit j && C == ex B i j))

/-- A WALK in the plain graph: every set on it is a vertex (plain), and
consecutive sets are related by one exchange. -/
def IsWalk : List Nat → Prop
  | [] => True
  | [B] => isVertex B = true
  | B :: C :: w => isVertex B = true ∧ exch B C = true ∧ IsWalk (C :: w)

/-- C lies in one of the layers 0 .. m of `Ls`. -/
def upto (Ls : List (List Nat)) (m C : Nat) : Bool :=
  (List.range (m + 1)).reverse.any (fun k => (Ls.getD k []).contains C)

/-- Every exchange of B that is a vertex (plain) lies in a layer up to k + 1. -/
def closedAt (Ls : List (List Nat)) (k B : Nat) : Bool :=
  (List.range 30).all (fun i => (List.range 30).all (fun j =>
    !(B.testBit i && !B.testBit j) || !isVertex (ex B i j) || upto Ls (k + 1) (ex B i j)))

/-- The check of `closedAt` for all sets of layers 0 .. 14. Each layer is checked
in a task of its own; `Task.spawn` does not change the value
(`(Task.spawn f).get = f ()` by definition). -/
def allClosed (Ls : List (List Nat)) : Bool :=
  ((List.range 15).map (fun k => Task.spawn (fun _ => (Ls.getD k []).all (closedAt Ls k)))).all Task.get

/-- THE COMPUTED FACT: the search's layers contain `top` in layer 0, do not
contain `bottom` in layers 0 .. 15, and are closed under plain exchanges in the
sense of `closedAt`, for every set of layers 0 .. 14. -/
def closureCheck : Bool :=
  match layers 20 with
  | none => false
  | some Ls => (Ls.getD 0 []).contains top && !upto Ls 15 bottom && allClosed Ls

-- Proved by the kernel (`decide +kernel`): standard axioms only.
theorem top_is_vertex : isVertex top = true := by decide +kernel
theorem bottom_is_vertex : isVertex bottom = true := by decide +kernel
theorem top_point : solve (members top) = some (e15 1) := by decide +kernel
theorem bottom_point : solve (members bottom) = some (e15 (-1)) := by decide +kernel
theorem bounded : boundedOK = true := by decide +kernel

theorem walk_vertex_0 : isVertex (walk.getD 0 0) = true := by decide +kernel
theorem walk_vertex_1 : isVertex (walk.getD 1 0) = true := by decide +kernel
theorem walk_vertex_2 : isVertex (walk.getD 2 0) = true := by decide +kernel
theorem walk_vertex_3 : isVertex (walk.getD 3 0) = true := by decide +kernel
theorem walk_vertex_4 : isVertex (walk.getD 4 0) = true := by decide +kernel
theorem walk_vertex_5 : isVertex (walk.getD 5 0) = true := by decide +kernel
theorem walk_vertex_6 : isVertex (walk.getD 6 0) = true := by decide +kernel
theorem walk_vertex_7 : isVertex (walk.getD 7 0) = true := by decide +kernel
theorem walk_vertex_8 : isVertex (walk.getD 8 0) = true := by decide +kernel
theorem walk_vertex_9 : isVertex (walk.getD 9 0) = true := by decide +kernel
theorem walk_vertex_10 : isVertex (walk.getD 10 0) = true := by decide +kernel
theorem walk_vertex_11 : isVertex (walk.getD 11 0) = true := by decide +kernel
theorem walk_vertex_12 : isVertex (walk.getD 12 0) = true := by decide +kernel
theorem walk_vertex_13 : isVertex (walk.getD 13 0) = true := by decide +kernel
theorem walk_vertex_14 : isVertex (walk.getD 14 0) = true := by decide +kernel
theorem walk_vertex_15 : isVertex (walk.getD 15 0) = true := by decide +kernel
theorem walk_vertex_16 : isVertex (walk.getD 16 0) = true := by decide +kernel

theorem walk_all_vertices : ∀ k, k < 17 → isVertex (walk.getD k 0) = true := by
  intro k hk
  match k, hk with
  | 0, _ => exact walk_vertex_0
  | 1, _ => exact walk_vertex_1
  | 2, _ => exact walk_vertex_2
  | 3, _ => exact walk_vertex_3
  | 4, _ => exact walk_vertex_4
  | 5, _ => exact walk_vertex_5
  | 6, _ => exact walk_vertex_6
  | 7, _ => exact walk_vertex_7
  | 8, _ => exact walk_vertex_8
  | 9, _ => exact walk_vertex_9
  | 10, _ => exact walk_vertex_10
  | 11, _ => exact walk_vertex_11
  | 12, _ => exact walk_vertex_12
  | 13, _ => exact walk_vertex_13
  | 14, _ => exact walk_vertex_14
  | 15, _ => exact walk_vertex_15
  | 16, _ => exact walk_vertex_16
  | _ + 17, h => omega

/-- The plain distance from `top` to `bottom` is at most 16: a walk of 17
vertices from `top` to `bottom` in which consecutive sets have 14 rows in
common. Standard axioms only. -/
theorem distance_at_most_16 :
    walk.length = 17 ∧ walk.head? = some top ∧ walk.getLast? = some bottom ∧
    (walk.zip walk.tail).all (fun (B, C) => (members (B &&& C)).length == 14) = true ∧
    (∀ k, k < 17 → isVertex (walk.getD k 0) = true) :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, walk_all_vertices⟩

-- Proved with `native_decide` (trusts the Lean compiler): the search.
theorem search_facts : searchFacts = true := by native_decide

-- Proved with `native_decide` (trusts the Lean compiler): the exchange closure.
theorem closure_check_ok : closureCheck = true := by native_decide

/-! ## From the computed fact to every walk, without computation -/

theorem upto_iff (Ls : List (List Nat)) (m C : Nat) :
    upto Ls m C = true ↔ ∃ k, k ≤ m ∧ C ∈ Ls.getD k [] := by
  simp [upto, List.any_eq_true, Nat.lt_succ_iff]

theorem upto_mono {Ls : List (List Nat)} {m m' C : Nat} (h : upto Ls m C = true) (hm : m ≤ m') :
    upto Ls m' C = true := by
  rw [upto_iff] at h ⊢
  obtain ⟨k, hk, hC⟩ := h
  exact ⟨k, Nat.le_trans hk hm, hC⟩

theorem exch_spec {B C : Nat} (h : exch B C = true) :
    ∃ i, i < 30 ∧ ∃ j, j < 30 ∧ B.testBit i = true ∧ B.testBit j = false ∧ C = ex B i j := by
  simp only [exch, List.any_eq_true, List.mem_range, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨i, hi30, j, hj30, ⟨hi, hj⟩, hC⟩ := h
  exact ⟨i, hi30, j, hj30, hi, by simpa using hj, hC⟩

theorem closed_of_all {Ls : List (List Nat)} (h : allClosed Ls = true) {k B : Nat}
    (hk : k < 15) (hB : B ∈ Ls.getD k []) : closedAt Ls k B = true := by
  simp only [allClosed, List.all_map, List.all_eq_true] at h
  have := h k (List.mem_range.mpr hk)
  simp only [Function.comp] at this
  exact (List.all_eq_true.mp this) B hB

/-- One step of a walk raises the layer bound by at most one. -/
theorem step {Ls : List (List Nat)} (hc : allClosed Ls = true) {k B C : Nat} (hk : k ≤ 14)
    (hB : upto Ls k B = true) (hBC : exch B C = true) (hC : isVertex C = true) :
    upto Ls (k + 1) C = true := by
  obtain ⟨k', hk', hmem⟩ := (upto_iff Ls k B).mp hB
  have hcl := closed_of_all hc (by omega) hmem
  obtain ⟨i, hi30, j, hj30, hi, hj, rfl⟩ := exch_spec hBC
  simp only [closedAt, List.all_eq_true, List.mem_range] at hcl
  have hij := hcl i hi30 j hj30
  simp [hi, hj, hC] at hij
  exact upto_mono hij (by omega)

/-- Along a walk that starts in a layer up to n, the set after t steps lies in a
layer up to n + t (as long as n + t <= 15). -/
theorem walk_upto {Ls : List (List Nat)} (hc : allClosed Ls = true) :
    ∀ (w : List Nat) (B n : Nat), IsWalk (B :: w) → upto Ls n B = true → n + w.length ≤ 15 →
      upto Ls (n + w.length) ((B :: w).getLast (List.cons_ne_nil B w)) = true := by
  intro w
  induction w with
  | nil => intro B n _ hB _; simpa using hB
  | cons C w ih =>
    intro B n hw hB hlen
    have hw' : isVertex B = true ∧ exch B C = true ∧ IsWalk (C :: w) := hw
    have hC : isVertex C = true := by
      cases w with
      | nil => exact hw'.2.2
      | cons D w => exact hw'.2.2.1
    simp only [List.length_cons] at hlen
    have hstep := step hc (by omega) hB hw'.2.1 hC
    have h2 := ih C (n + 1) hw'.2.2 hstep (by omega)
    rw [List.getLast_cons_cons]
    simp only [List.length_cons]
    have e : n + (w.length + 1) = n + 1 + w.length := by omega
    rw [e]
    exact h2

theorem closure_facts : ∃ Ls : List (List Nat),
    (Ls.getD 0 []).contains top = true ∧ upto Ls 15 bottom = false ∧ allClosed Ls = true := by
  have h := closure_check_ok
  unfold closureCheck at h
  split at h
  · exact absurd h (by simp)
  · rename_i Ls _
    simp only [Bool.and_eq_true] at h
    exact ⟨Ls, h.1.1, by simpa using h.1.2, h.2⟩

/-- LOWER BOUND, from the one computed fact `closure_check_ok`: every walk in
the plain graph from `top` to `bottom` has at least 17 sets, i.e. at least 16
steps. -/
theorem every_walk_has_16_steps (w : List Nat) (hw : IsWalk w) (h0 : w.head? = some top)
    (h1 : w.getLast? = some bottom) : 17 ≤ w.length := by
  obtain ⟨Ls, htop, hbot, hc⟩ := closure_facts
  cases w with
  | nil => simp at h0
  | cons B rest =>
    simp only [List.head?_cons, Option.some.injEq] at h0
    subst h0
    rcases Nat.lt_or_ge (top :: rest).length 17 with hlt | hge
    · exfalso
      simp only [List.length_cons] at hlt
      have hlen : 0 + rest.length ≤ 15 := by omega
      have h0top : upto Ls 0 top = true := by
        rw [upto_iff]; exact ⟨0, Nat.le_refl 0, by simpa using htop⟩
      have h := walk_upto hc rest top 0 hw h0top hlen
      have hl : (top :: rest).getLast (List.cons_ne_nil top rest) = bottom := by
        rw [List.getLast?_eq_some_getLast (List.cons_ne_nil _ _)] at h1
        exact Option.some.inj h1
      rw [hl] at h
      have h15 := upto_mono h hlen
      rw [hbot] at h15
      exact Bool.false_ne_true h15
    · exact hge

/-- A list is a walk if its sets are vertices and consecutive sets are
related by one exchange. -/
theorem isWalk_of_getD : ∀ (w : List Nat),
    (∀ k, k < w.length → isVertex (w.getD k 0) = true) →
    (∀ k, k + 1 < w.length → exch (w.getD k 0) (w.getD (k + 1) 0) = true) → IsWalk w
  | [], _, _ => trivial
  | [B], hv, _ => hv 0 (by simp)
  | B :: C :: w, hv, he =>
    ⟨hv 0 (by simp), he 0 (by simp),
     isWalk_of_getD (C :: w) (fun k hk => hv (k + 1) (by simp at hk ⊢; omega))
       (fun k hk => he (k + 1) (by simp at hk ⊢; omega))⟩

theorem walk_exch : (List.range 16).all (fun k => exch (walk.getD k 0) (walk.getD (k + 1) 0)) = true := by
  decide +kernel

theorem walk_is_walk : IsWalk walk := by
  have hlen : walk.length = 17 := distance_at_most_16.1
  refine isWalk_of_getD walk (fun k hk => walk_all_vertices k (by omega)) (fun k hk => ?_)
  have := List.all_eq_true.mp walk_exch k (List.mem_range.mpr (by omega))
  exact this

/-- THE CLAIM, in the plain graph: `top` and `bottom` are vertices, there is a walk
of 16 steps from `top` to `bottom`, and every walk from `top` to `bottom` has at
least 16 steps. So their distance is exactly 16. -/
theorem distance_is_16 :
    isVertex top = true ∧ isVertex bottom = true ∧
    (∃ w, IsWalk w ∧ w.head? = some top ∧ w.getLast? = some bottom ∧ w.length = 17) ∧
    (∀ w, IsWalk w → w.head? = some top → w.getLast? = some bottom → 17 ≤ w.length) :=
  ⟨top_is_vertex, bottom_is_vertex,
   ⟨walk, walk_is_walk, distance_at_most_16.2.1, distance_at_most_16.2.2.1, distance_at_most_16.1⟩,
   every_walk_has_16_steps⟩

#print axioms top_is_vertex
#print axioms bottom_is_vertex
#print axioms top_point
#print axioms bottom_point
#print axioms bounded
#print axioms distance_at_most_16
#print axioms search_facts
#print axioms closure_check_ok
#print axioms every_walk_has_16_steps
#print axioms distance_is_16

end Polytope15
