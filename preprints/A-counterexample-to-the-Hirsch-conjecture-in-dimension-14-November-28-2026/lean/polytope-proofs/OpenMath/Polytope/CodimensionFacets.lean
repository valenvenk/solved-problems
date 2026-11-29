import OpenMath.Polytope.FaceSpan
import OpenMath.Polytope.FacetDimension

namespace OpenMath.Polytope
open Set
variable {E I : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
variable [Fintype I] [Nonempty I] (A : I → E →ₗ[ℝ] ℝ)
    (hirr : ∀ i, ∃ y, 1 < A i y ∧ ∀ j ≠ i, A j y ≤ 1)

include hirr

/-- For full-dimensional polyhedra in dimension at least two, the order and dimension
definitions of facets agree. Here the dimension of a set is the rank of its affine span. -/
theorem facet_iff_codim_one (hd : 2 ≤ Module.finrank ℝ E)
    (hfull : (affineSpan ℝ (halfspaces A)).direction = ⊤) (F : Set E) :
    IsFacet (halfspaces A) F ↔ Convex ℝ F ∧ IsExtreme ℝ (halfspaces A) F ∧
      Module.finrank ℝ (affineSpan ℝ F).direction + 1 = Module.finrank ℝ E := by
  refine ⟨fun h => ⟨h.1, h.2.1, facet_codim_one A hirr h⟩, ?_⟩
  rintro ⟨hc, he, hrank⟩
  have hne : F.Nonempty := by
    by_contra! hempty
    rw [hempty, direction_affineSpan, vectorSpan_empty, finrank_bot] at hrank
    omega
  have hp : F ≠ halfspaces A := by
    intro h
    rw [h, hfull, finrank_top] at hrank
    omega
  obtain ⟨i, hi⟩ := proper_face_subset_section A hc he hp
  have hfacet : IsFacet (halfspaces A) (rowSection A i) := by
    change rowSection A i ∈ {G | IsFacet (halfspaces A) G}
    rw [facets_eq_rowSections A hirr]
    exact ⟨i, rfl⟩
  have hs := affineSpan_mono ℝ hi
  have hr := facet_codim_one A hirr hfacet
  have heq := AffineSubspace.eq_of_direction_eq_of_nonempty_of_le
    (Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hs) (by omega))
    (hne.mono (subset_affineSpan ℝ F)) hs
  have hFeq : F = rowSection A i := by
    refine Subset.antisymm hi (fun y hy => mem_face_of_mem_affineSpan hc he hne hy.1 ?_)
    exact heq ▸ subset_affineSpan ℝ _ hy
  exact hFeq ▸ hfacet

end OpenMath.Polytope
