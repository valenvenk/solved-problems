import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Basic.Real.Basic
import Mathlib.Data.List.Chain
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Geometric vertices and edges from finite halfspace incidence data

At a listed point, one neighbor per active row gives a diagonal matrix of
displacements evaluated on those rows. In the ambient space of the same
dimension, the displacements generate the cone of feasible directions.
This identifies all geometric edge endpoints. A separating functional
also rules out points outside the convex hull of the finite list.
-/

namespace OpenMath.Polytope

open Set
open scoped BigOperators

section ActiveRows

variable {ι : Type*} [Fintype ι]

section AtVertex

variable (p : ι → (ι → ℝ) →ₗ[ℝ] ℝ) (u : ι → ℝ) (q : ι → (ι → ℝ))
  (tight : ∀ i, p i u = 1)
  (drop : ∀ i, p i (q i) < 1)
  (keep : ∀ i j, i ≠ j → p i (q j) = 1)

include tight keep in
private theorem eval_sum (c : ι → ℝ) (i : ι) :
    p i (∑ j, c j • (q j - u)) = c i * (p i (q i) - 1) := by
  classical
  rw [map_sum, Finset.sum_eq_single i]
  · simp [map_sub, tight]
  · intro j _ hji
    simp [map_sub, keep i j (Ne.symm hji), tight]
  · simp

include tight drop keep in
/-- Surjectivity follows from the diagonal evaluation matrix of the displacements.
The active row map has equal finite-dimensional domain and codomain. -/
theorem active_injective : Function.Injective (fun x : ι → ℝ ↦ fun i ↦ p i x) := by
  let A := LinearMap.pi p
  change Function.Injective A
  apply LinearMap.injective_iff_surjective.mpr
  intro y
  refine ⟨∑ j, (y j / (p j (q j) - 1)) • (q j - u), ?_⟩
  funext i
  change p i _ = y i
  rw [eval_sum p u q tight keep, div_mul_cancel₀ _ (sub_ne_zero.mpr (drop i).ne)]

end AtVertex

/-- If every feasible displacement from every listed point belongs to the cone
of displacements to other listed points, their convex hull is the entire set. -/
theorem eq_convexHull_of_tangent {V : Type*} [Finite V] [Nonempty V]
    (P : Set (ι → ℝ)) (hP : Convex ℝ P) (u : V → (ι → ℝ)) (hu : ∀ n, u n ∈ P)
    (q : V → ι → V)
    (cone : ∀ n v, v ∈ P →
      ∃ c : ι → ℝ, (∀ i, 0 ≤ c i) ∧ v - u n = ∑ i, c i • (u (q n i) - u n)) :
    P = convexHull ℝ (range u) := by
  classical
  refine Subset.antisymm (fun v hv ↦ ?_) (convexHull_min (Set.range_subset_iff.mpr hu) hP)
  by_contra outside
  obtain ⟨f, a, ha, hav⟩ := geometric_hahn_banach_closed_point
    (convex_convexHull ℝ (range u)) ((finite_range u).isClosed_convexHull ℝ) outside
  let _ := Fintype.ofFinite V
  obtain ⟨n, _, hn⟩ := Finset.exists_max_image Finset.univ (fun n ↦ f (u n)) Finset.univ_nonempty
  obtain ⟨c, hc, heq⟩ := cone n v hv
  have hdiff := congrArg f heq
  rw [map_sub, map_sum] at hdiff
  have hsum : (∑ i, f (c i • (u (q n i) - u n))) ≤ 0 := by
    apply Finset.sum_nonpos
    intro i _
    simpa using mul_nonpos_of_nonneg_of_nonpos (hc i)
      (sub_nonpos.mpr (hn (q n i) (Finset.mem_univ _)))
  have hna := ha (u n) (subset_convexHull ℝ _ (mem_range_self n))
  linarith

end ActiveRows

section ExtremeSegments

variable {E ι : Type*} [AddCommGroup E] [Module ℝ E] [Fintype ι]

/-- If a feasible direction towards an edge endpoint is a nonnegative combination
of directions to other extreme points, the endpoint is one of those points. -/
theorem edge_eq_neighbor {P : Set E} {u v : E} (hP : Convex ℝ P)
    (huv : u ≠ v) (hf : IsExtreme ℝ P (segment ℝ u v))
    (q : ι → E) (hq : ∀ i, q i ∈ P.extremePoints ℝ) (hqu : ∀ i, q i ≠ u)
    (t : ι → ℝ) (ht : ∀ i, 0 ≤ t i)
    (he : v - u = ∑ i, t i • (q i - u)) : ∃ i, v = q i := by
  classical
  by_contra! hn
  have hu := hf.subset (left_mem_segment ℝ u v)
  have hv := hf.subset (right_mem_segment ℝ u v)
  have hout (i : ι) : q i ∈ P \ segment ℝ u v := by
    refine ⟨(hq i).1, fun h ↦ ?_⟩
    rcases (mem_extremePoints_iff_forall_segment.mp (hq i)).2 u hu v hv h with h | h
    · exact hqu i h.symm
    · exact hn i h
  let T := ∑ i, t i
  have hT : 0 < T := by
    apply lt_of_le_of_ne (Finset.sum_nonneg (fun i _ ↦ ht i))
    intro hz
    have hzero := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ ↦ ht i)).mp hz.symm
    have : v - u = 0 := he.trans (Finset.sum_eq_zero (fun i hi ↦ by simp [hzero i hi]))
    exact huv (sub_eq_zero.mp this).symm
  let x := Finset.univ.centerMass t q
  have hx : x ∈ P \ segment ℝ u v := (hf.convex_sdiff hP).centerMass_mem
    (fun i _ ↦ ht i) hT (fun i _ ↦ hout i)
  have hs : T • x = ∑ i, t i • q i := by
    dsimp [x, Finset.centerMass, T] at *
    rw [smul_smul, mul_inv_cancel₀ hT.ne', one_smul]
  have hvx : v = u + T • (x - u) := by
    rw [smul_sub, hs]
    simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul] at he
    exact (sub_eq_iff_eq_add.mp he).trans (add_comm _ _)
  let s := (T + 1)⁻¹
  have hadd : 0 < T + 1 := by linarith
  have hspos : 0 < s := inv_pos.mpr hadd
  have hst : s < 1 := by
    dsimp [s]
    exact (inv_lt_one₀ hadd).mpr (by linarith)
  have hsum : s + (1 - s) = 1 := by ring
  have hseg : (1 - s) • u + s • v ∈ segment ℝ u v :=
    ⟨1 - s, s, (sub_pos.mpr hst).le, hspos.le, by ring, rfl⟩
  apply hx.2 (hf.right_mem_of_mem_openSegment hu hx.1 hseg ?_)
  refine ⟨s, 1 - s, hspos, sub_pos.mpr hst, hsum, ?_⟩
  rw [hvx]
  dsimp [s]
  match_scalars <;> field_simp [hadd.ne'] <;> ring

/-- On a bounded-above linear functional, an interior convex combination
attaining the bound forces its first endpoint to attain it. -/
private theorem tight_of_open {P : Set E} (p : E →ₗ[ℝ] ℝ)
    (hp : ∀ x ∈ P, p x ≤ 1) {a b z : E} (ha : a ∈ P) (hb : b ∈ P)
    (hz : p z = 1) (hm : z ∈ openSegment ℝ a b) : p a = 1 := by
  obtain ⟨c, d, hc, hd, hcd, rfl⟩ := hm
  simp only [map_add, map_smul, smul_eq_mul] at hz
  have h := hp _ ha
  apply h.antisymm
  by_contra! hlt
  have h₁ := mul_pos hc (sub_pos.mpr hlt)
  have h₂ := mul_nonneg hd.le (sub_nonneg.mpr (hp _ hb))
  linarith

omit [Fintype ι] in
/-- Tight linear functionals that separate points certify extremity in P. -/
theorem vertex_of_tight_rows {P : Set E} {u : E} (hu : u ∈ P)
    (p : ι → E →ₗ[ℝ] ℝ) (hp : ∀ i, ∀ x ∈ P, p i x ≤ 1)
    (htu : ∀ i, p i u = 1) (hinj : Function.Injective (fun z : E ↦ fun i ↦ p i z)) :
    u ∈ P.extremePoints ℝ := by
  refine ⟨hu, fun a ha b hb hm ↦ hinj (funext fun i ↦ ?_)⟩
  exact (tight_of_open (p i) (hp i) ha hb (htu i) hm).trans (htu i).symm

/-- The inward neighbour directions generate every feasible displacement.
Evaluating at row i isolates coefficient i in the claimed expansion. -/
theorem cone_of_tight_rows {P : Set E} {u v : E} (hv : v ∈ P)
    (p : ι → E →ₗ[ℝ] ℝ) (hp : ∀ i, ∀ x ∈ P, p i x ≤ 1)
    (htu : ∀ i, p i u = 1) (hinj : Function.Injective (fun z : E ↦ fun i ↦ p i z))
    (q : ι → E) (hdiag : ∀ i, p i (q i) < 1) (hoff : ∀ i j, i ≠ j → p i (q j) = 1) :
    ∃ t : ι → ℝ, (∀ i, 0 ≤ t i) ∧ v - u = ∑ i, t i • (q i - u) := by
  classical
  let t (i : ι) := (1 - p i v) / (1 - p i (q i))
  refine ⟨t, fun i ↦ div_nonneg (sub_nonneg.mpr (hp i _ hv)) (sub_nonneg.mpr (hdiag i).le), ?_⟩
  apply hinj
  funext i
  change p i (v - u) = p i (∑ j, t j • (q j - u))
  simp only [map_sub, map_sum, map_smul, smul_eq_mul, htu]
  rw [Finset.sum_eq_single i]
  · dsimp [t]
    have h := sub_pos.mpr (hdiag i)
    field_simp [h.ne']
    ring
  · intro j _ hji
    simp [hoff i j hji.symm]
  · simp

/-- At a point with separating tight rows, it suffices to give one extreme
point relaxing just each row. Every geometric edge leads to such a point. -/
theorem edge_eq_neighbor_of_tight_rows {P : Set E} {u v : E} (hP : Convex ℝ P)
    (huv : u ≠ v) (hf : IsExtreme ℝ P (segment ℝ u v))
    (p : ι → E →ₗ[ℝ] ℝ) (hp : ∀ i, ∀ x ∈ P, p i x ≤ 1)
    (htu : ∀ i, p i u = 1) (hinj : Function.Injective (fun z : E ↦ fun i ↦ p i z))
    (q : ι → E) (hq : ∀ i, q i ∈ P.extremePoints ℝ)
    (hdiag : ∀ i, p i (q i) < 1) (hoff : ∀ i j, i ≠ j → p i (q j) = 1) :
    ∃ i, v = q i := by
  have hv := hf.subset (right_mem_segment ℝ u v)
  obtain ⟨t, ht, he⟩ := cone_of_tight_rows hv p hp htu hinj q hdiag hoff
  refine edge_eq_neighbor hP huv hf q hq (fun i hi ↦ ?_) t ht he
  have h := hdiag i
  simp [hi, htu] at h

omit [Fintype ι] in
/-- With one row removed, the remaining tight rows cut out the entire edge
segment. Its second endpoint is certified extreme, so a feasible point on
the same ray cannot continue beyond that endpoint. -/
theorem isExtreme_segment_of_common_rows {P : Set E} {u q : E} (hP : Convex ℝ P)
    (hu : u ∈ P) (hq : q ∈ P.extremePoints ℝ)
    (p : ι → E →ₗ[ℝ] ℝ) (hp : ∀ i, ∀ x ∈ P, p i x ≤ 1)
    (htu : ∀ i, p i u = 1) (hinj : Function.Injective (fun z : E ↦ fun i ↦ p i z))
    (k : ι) (hdiag : p k q < 1) (hoff : ∀ i, i ≠ k → p i q = 1) :
    IsExtreme ℝ P (segment ℝ u q) := by
  have hΔ := sub_pos.mpr hdiag
  have hex : u ≠ q := fun h ↦ by simp [← h, htu] at hdiag
  have hcommon {x : E} (hx : x ∈ P) (ht : ∀ i, i ≠ k → p i x = 1) :
      x ∈ segment ℝ u q := by
    let s := (1 - p k x) / (1 - p k q)
    have hs : 0 ≤ s := div_nonneg (sub_nonneg.mpr (hp k _ hx)) hΔ.le
    have hsk : s * (1 - p k q) = 1 - p k x := div_mul_cancel₀ _ hΔ.ne'
    have he : (1 - s) • u + s • q = x := by
      apply hinj
      funext i
      change p i ((1 - s) • u + s • q) = p i x
      simp only [map_add, map_smul, smul_eq_mul, htu, mul_one]
      by_cases hik : i = k
      · subst i
        linarith
      · rw [hoff i hik, ht i hik]
        ring
    have hs1 : s ≤ 1 := by
      by_contra! h
      have hop : q ∈ openSegment ℝ u x := by
        have hpos : 0 < s := zero_lt_one.trans h
        refine ⟨1 - s⁻¹, s⁻¹, sub_pos.mpr ((inv_lt_one₀ hpos).mpr h), inv_pos.mpr hpos,
          by ring, ?_⟩
        rw [← he]
        match_scalars <;> field_simp [hpos.ne']
        ring
      exact hex (hq.2 hu hx hop)
    exact ⟨1 - s, s, sub_nonneg.mpr hs1, hs, by ring, he⟩
  refine ⟨hP.segment_subset hu hq.1, fun a ha b hb z hz hm ↦ hcommon ha (fun i hik ↦ ?_)⟩
  apply tight_of_open (p i) (hp i) ha hb _ hm
  obtain ⟨c, d, _, _, hcd, rfl⟩ := hz
  simpa [htu, hoff i hik] using hcd

omit [AddCommGroup E] [Module ℝ E] in
/-- Count the tight inequalities when the supplied list contains all their
labels. The diagonal and off-diagonal inequalities rule out repeated labels. -/
theorem ncard_tight_rows {R : Type*} {n : ℕ} (row : Fin n → R) (f : R → E → ℝ)
    (u : E) (q : Fin n → E) (hall : ∀ r, f r u = 1 ↔ ∃ i, row i = r)
    (hdiag : ∀ i, f (row i) (q i) < 1) (hoff : ∀ i j, i ≠ j → f (row i) (q j) = 1) :
    {r : R | f r u = 1}.ncard = n := by
  have hinj : Function.Injective row := by
    intro i j hrow
    by_contra h
    have h₁ := hdiag j
    rw [← hrow, hoff i j h] at h₁
    exact lt_irrefl _ h₁
  have hs : {r : R | f r u = 1} = Set.range row := Set.ext (fun r ↦ hall r)
  rw [hs, Set.ncard_range_of_injective hinj]
  simp

end ExtremeSegments

section GeometricGraph

variable {V I : Type*} [Fintype I]

/-- Each listed point has one listed neighbor for each of a square set of
active rows. The neighbor relaxes that row and stays tight on the others. -/
structure Incidences (P : Set (I → ℝ)) (q : V → I → ℝ) (next : V → I → V) where
  convex : Convex ℝ P
  mem : ∀ a, q a ∈ P
  row : V → I → (I → ℝ) →ₗ[ℝ] ℝ
  le_one : ∀ a i, ∀ x ∈ P, row a i x ≤ 1
  tight : ∀ a i, row a i (q a) = 1
  drop : ∀ a i, row a i (q (next a i)) < 1
  keep : ∀ a i j, i ≠ j → row a i (q (next a j)) = 1

namespace Incidences

variable {P : Set (I → ℝ)} {q : V → I → ℝ} {next : V → I → V}
    (T : Incidences P q next)
include T

theorem injective_rows (a : V) : Function.Injective (fun x : I → ℝ ↦ fun i ↦ T.row a i x) :=
  active_injective (T.row a) (q a) (fun i ↦ q (next a i))
    (T.tight a) (T.drop a) (T.keep a)

theorem vertex (a : V) : q a ∈ P.extremePoints ℝ :=
  vertex_of_tight_rows (T.mem a) (T.row a) (T.le_one a) (T.tight a)
    (T.injective_rows a)

theorem next_edge (a : V) (i : I) :
    q a ≠ q (next a i) ∧ IsExtreme ℝ P (segment ℝ (q a) (q (next a i))) := by
  refine ⟨fun h ↦ ?_, isExtreme_segment_of_common_rows T.convex
    (T.mem a) (T.vertex _) (T.row a) (T.le_one a) (T.tight a) (T.injective_rows a)
    i (T.drop a i) (fun j hj ↦ T.keep a j i hj)⟩
  have h' := T.drop a i
  rw [← h, T.tight] at h'
  exact lt_irrefl _ h'

theorem all_neighbors (a : V) (v : I → ℝ)
    (h : q a ≠ v ∧ IsExtreme ℝ P (segment ℝ (q a) v)) : ∃ i, v = q (next a i) :=
  edge_eq_neighbor_of_tight_rows T.convex h.1 h.2
    (T.row a) (T.le_one a) (T.tight a) (T.injective_rows a) _ (fun i ↦ T.vertex (next a i))
    (T.drop a) (T.keep a)

theorem convexHull_eq [Finite V] [Nonempty V] : P = convexHull ℝ (range q) :=
  eq_convexHull_of_tangent P T.convex q T.mem next fun a _ hv ↦
    cone_of_tight_rows hv (T.row a) (T.le_one a) (T.tight a)
      (T.injective_rows a) _ (T.drop a) (T.keep a)

theorem extremePoints_eq [Finite V] [Nonempty V] : P.extremePoints ℝ = range q := by
  apply Subset.antisymm _ (range_subset_iff.mpr T.vertex)
  rw [T.convexHull_eq]
  exact extremePoints_convexHull_subset

end Incidences

section Walk

variable {X : Type*} (R : X → X → Prop) (q : V → X) (layer : V → ℕ)
  (step : ∀ a v, R (q a) v → ∃ b, v = q b ∧ layer b ≤ layer a + 1)

include step in
private theorem last_layer (a : V) (xs : List X) (w : (q a :: xs).IsChain R) :
    ∃ b, (q a :: xs).getLast? = some (q b) ∧ layer b ≤ layer a + xs.length := by
  induction xs generalizing a with
  | nil => exact ⟨a, rfl, by simp⟩
  | cons v xs ih =>
    obtain ⟨h, htail⟩ := List.isChain_cons_cons.mp w
    obtain ⟨b, rfl, hab⟩ := step a v h
    obtain ⟨b', hlast, hlen⟩ := ih b htail
    exact ⟨b', hlast, by simp only [List.length_cons]; omega⟩

include step in
/-- The layer difference bounds the number of edges in any list walk. -/
theorem length_lower_bound (start : V) (goal : X) (d : ℕ) (hs : layer start = 0)
    (hg : ∀ b, q b = goal → layer b = d) (w : List X)
    (hw : w.IsChain R) (hhead : w.head? = some (q start)) (hend : w.getLast? = some goal) :
    d ≤ w.length - 1 := by
  cases w with
  | nil => simp at hhead
  | cons x xs =>
    have hx := Option.some.inj hhead
    subst x
    obtain ⟨b, h, hb⟩ := last_layer R q layer step start xs hw
    have hgoal := hg b (Option.some.inj (h.symm.trans hend))
    simpa [hgoal, hs] using hb

end Walk

end GeometricGraph

section PathWitness

theorem map_neighbor_path {V I E : Type*} {next : V → I → V}
    {edge : E → E → Prop} {q : V → E} {start goal : V} {n : ℕ}
    (hn : ∀ a i, edge (q a) (q (next a i)))
    (path : List V) (hpath : path.IsChain (fun a b ↦ ∃ i, b = next a i))
    (hstart : path.head? = some start) (hgoal : path.getLast? = some goal)
    (hlen : path.length = n) :
    ∃ w : List E, w.IsChain edge ∧ w.head? = some (q start) ∧
      w.getLast? = some (q goal) ∧ w.length = n := by
  refine ⟨path.map q, List.isChain_map_of_isChain q ?_ hpath, by simp [hstart],
    by simp [hgoal], by simp [hlen]⟩
  rintro a _ ⟨i, rfl⟩
  exact hn a i

end PathWitness

end OpenMath.Polytope
