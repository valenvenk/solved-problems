import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Normed.Affine.AddTorsorBases
import Mathlib.Tactic

/-! An irredundant finite intersection of linear halfspaces with common right hand side one.
Its facets (maximal proper convex extreme subsets) are precisely its distinct row sections. -/
namespace OpenMath.Polytope
open Set Filter
open scoped Topology

variable {E I : Type*} [AddCommGroup E] [Module ℝ E]

/-- Facets ordered by inclusion are exactly the maximal proper faces.
A face is a convex extreme subset. -/
def IsFacet (P F : Set E) : Prop :=
  Convex ℝ F ∧ IsExtreme ℝ P F ∧ F ≠ P ∧
    ∀ G, Convex ℝ G → IsExtreme ℝ P G → G ≠ P → F ⊆ G → G = F

variable (A : I → E →ₗ[ℝ] ℝ)

def halfspaces : Set E := {x | ∀ i, A i x ≤ 1}
def rowSection (i : I) : Set E := {x ∈ halfspaces A | A i x = 1}

private theorem section_convex (i : I) : Convex ℝ (rowSection A i) := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hxP, hx⟩ := hx
  obtain ⟨hyP, hy⟩ := hy
  refine ⟨fun j => ?_, ?_⟩
  · simp only [map_add, map_smul, smul_eq_mul]
    have h₁ := mul_le_mul_of_nonneg_left (hxP j) ha
    have h₂ := mul_le_mul_of_nonneg_left (hyP j) hb
    linarith
  · simp [hx, hy, hab]

private theorem section_extreme (i : I) : IsExtreme ℝ (halfspaces A) (rowSection A i) := by
  refine ⟨fun _ h => h.1, ?_⟩
  rintro x hx y hy z hz ⟨a, b, ha, hb, hab, rfl⟩
  refine ⟨hx, le_antisymm (hx i) ?_⟩
  have hz' := hz.2
  simp only [map_add, map_smul, smul_eq_mul] at hz'
  by_contra! h
  have h₁ := mul_lt_mul_of_pos_left h ha
  have h₂ := mul_le_mul_of_nonneg_left (hy i) hb.le
  linarith

private theorem section_proper (i : I) : rowSection A i ≠ halfspaces A := by
  intro h
  have h₀ : (0 : E) ∈ halfspaces A := fun j => by simp
  have bad : A i 0 = 1 := (h ▸ h₀ : (0 : E) ∈ rowSection A i).2
  simp at bad

variable [Fintype I]

/-- If every inequality is strict at a point of an extreme subset, it contains all feasible
points: extend the segment from any feasible point a little beyond the strict point. -/
private theorem eq_of_strict {F : Set E} (he : IsExtreme ℝ (halfspaces A) F)
    {x : E} (hx : x ∈ F) (hs : ∀ i, A i x < 1) : F = halfspaces A := by
  apply Subset.antisymm he.subset
  intro y hy
  have near : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ i, (1 + t) * A i x - t * A i y < 1 := by
    apply Filter.eventually_all.mpr
    intro i
    have h : Continuous (fun t : ℝ => (1 + t) * A i x - t * A i y) := by fun_prop
    apply mem_nhdsWithin_of_mem_nhds
    exact h.continuousAt.eventually_lt continuousAt_const (by simpa using hs i)
  obtain ⟨t, ht, htpos⟩ := (near.and (self_mem_nhdsWithin : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t)).exists
  let z := (1 + t) • x - t • y
  have hz : z ∈ halfspaces A := by
    intro i
    simpa [z, map_sub] using (ht i).le
  apply he.left_mem_of_mem_openSegment hy hz hx
  refine ⟨t/(1+t), 1/(1+t), by positivity, by positivity, ?_, ?_⟩
  · field_simp; ring
  · dsimp [z]
    rw [smul_sub, smul_smul, smul_smul]
    have hn : 1+t ≠ 0 := by positivity
    rw [show 1 / (1+t) * (1+t) = 1 by field_simp,
      show 1 / (1+t) * t = t / (1+t) by ring, one_smul]
    abel

variable [Nonempty I]

theorem proper_face_subset_section {F : Set E} (hc : Convex ℝ F)
    (he : IsExtreme ℝ (halfspaces A) F) (hp : F ≠ halfspaces A) : ∃ i, F ⊆ rowSection A i := by
  classical
  by_contra! h
  have hs : ∀ i, ∃ x ∈ F, A i x < 1 := by
    intro i
    obtain ⟨x, hx, hn⟩ := Set.not_subset.mp (h i)
    exact ⟨x, hx, lt_of_le_of_ne (he.subset hx i) (fun heq => hn ⟨he.subset hx, heq⟩)⟩
  choose x hx hstrict using hs
  let w := (Fintype.card I : ℝ)⁻¹
  have hw : 0 < w := by dsimp [w]; positivity
  have hw1 : ∑ _i : I, w = 1 := by simp [w, Fintype.card_ne_zero]
  have hm : (∑ i, w • x i) ∈ F := hc.sum_mem (fun _ _ => hw.le) hw1 (fun i _ => hx i)
  apply hp (eq_of_strict A he hm ?_)
  intro j
  simp only [map_sum, map_smul, smul_eq_mul]
  rw [← hw1]
  apply Finset.sum_lt_sum
  · intro i _
    simpa using mul_le_mul_of_nonneg_left (he.subset (hx i) j) hw.le
  · exact ⟨j, Finset.mem_univ _, by simpa using mul_lt_mul_of_pos_left (hstrict j) hw⟩

variable (hirr : ∀ i, ∃ y, 1 < A i y ∧ ∀ j ≠ i, A j y ≤ 1)

include hirr

omit [Fintype I] [Nonempty I] in
private theorem rowSection_antichain {i j : I} (h : rowSection A i ⊆ rowSection A j) : i = j := by
  by_contra hne
  obtain ⟨y, hy, hy'⟩ := hirr i
  let x := (A i y)⁻¹ • y
  have hpos : 0 < A i y := by linarith
  have hi : A i x = 1 := by simp [x, hpos.ne']
  have hj (k : I) (hk : k ≠ i) : A k x < 1 := by
    change A k ((A i y)⁻¹ • y) < 1
    rw [map_smul, smul_eq_mul, ← div_eq_inv_mul, div_lt_one hpos]
    exact (hy' k hk).trans_lt hy
  have hx : x ∈ rowSection A i := ⟨fun k => by
    by_cases hk : k = i
    · simpa [hk] using hi.le
    · exact (hj k hk).le, hi⟩
  exact (hj j (Ne.symm hne)).ne (h hx).2

theorem facets_eq_rowSections :
    {F | IsFacet (halfspaces A) F} = Set.range (rowSection A) := by
  ext F
  constructor
  · rintro ⟨hc, he, hp, hm⟩
    obtain ⟨i, hi⟩ := proper_face_subset_section A hc he hp
    exact ⟨i, hm _ (section_convex A i) (section_extreme A i) (section_proper A i) hi⟩
  · rintro ⟨i, rfl⟩
    refine ⟨section_convex A i, section_extreme A i, section_proper A i, ?_⟩
    intro G hc he hp hFG
    obtain ⟨j, hj⟩ := proper_face_subset_section A hc he hp
    have heq := rowSection_antichain A hirr (hFG.trans hj)
    exact Subset.antisymm (heq ▸ hj) hFG

theorem facet_count :
    {F | IsFacet (halfspaces A) F}.ncard = Fintype.card I := by
  rw [facets_eq_rowSections A hirr]
  simpa only [Nat.card_eq_fintype_card] using
    Set.ncard_range_of_injective (f := rowSection A) (fun _ _ h => rowSection_antichain A hirr h.le)

end OpenMath.Polytope
