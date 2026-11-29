import OpenMath.Polytope.Facets
namespace OpenMath.Polytope
open Set
variable {E I : Type*} [AddCommGroup E] [Module ℝ E] [Fintype I] [Nonempty I]
variable (A : I → E →ₗ[ℝ] ℝ) (hirr : ∀ i, ∃ y, 1 < A i y ∧ ∀ j ≠ i, A j y ≤ 1)
include hirr

theorem ncard_facets_through {x : E} (hx : x ∈ halfspaces A) :
    {F | IsFacet (halfspaces A) F ∧ x ∈ F}.ncard = {r | A r x = 1}.ncard := by
  have heq : {F | IsFacet (halfspaces A) F ∧ x ∈ F} = rowSection A '' {r | A r x = 1} := by
    ext F
    constructor
    · rintro ⟨hF, hxF⟩
      have h : F ∈ range (rowSection A) := facets_eq_rowSections A hirr ▸ hF
      obtain ⟨i,rfl⟩ := h
      exact ⟨i,hxF.2,rfl⟩
    · rintro ⟨i, hi, rfl⟩
      refine ⟨?_, hx, hi⟩
      change rowSection A i ∈ {G | IsFacet (halfspaces A) G}
      rw [facets_eq_rowSections A hirr]
      exact ⟨i,rfl⟩
  rw [heq, Set.ncard_image_of_injective]
  apply Set.injOn_univ.mp
  apply Set.injOn_of_ncard_image_eq
  rw [Set.image_univ, ← facets_eq_rowSections A hirr, facet_count A hirr, Set.ncard_univ, Nat.card_eq_fintype_card]
  exact Set.finite_univ
end OpenMath.Polytope
