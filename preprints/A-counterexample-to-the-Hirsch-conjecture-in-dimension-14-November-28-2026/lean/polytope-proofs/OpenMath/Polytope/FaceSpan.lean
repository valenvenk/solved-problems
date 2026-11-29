import Mathlib.Analysis.Convex.Intrinsic
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Tactic

namespace OpenMath.Polytope
open Set Filter
open scoped Topology

/-- Within its affine span a nonempty convex face contains a relative interior point.
Consequently the face contains every feasible point of its affine span. -/
theorem mem_face_of_mem_affineSpan {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {P F : Set E} (hc : Convex ℝ F) (he : IsExtreme ℝ P F)
    (hne : F.Nonempty) {y : E} (hy : y ∈ P) (hys : y ∈ affineSpan ℝ F) : y ∈ F := by
  obtain ⟨_, x, hx, rfl⟩ := hne.intrinsicInterior hc
  let z (t : ℝ) : affineSpan ℝ F := ⟨AffineMap.lineMap y (x : E) (1 + t),
    AffineMap.lineMap_mem _ hys x.property⟩
  have hcont : Continuous z := by
    apply Continuous.subtype_mk
    change Continuous fun t : ℝ => (1+t) • ((x : E)-y) + y
    fun_prop
  have hz₀ : z 0 = x := by ext; simp [z]
  have hmem : ∀ᶠ t in 𝓝[>] (0 : ℝ), (z t : E) ∈ F := by
    apply mem_nhdsWithin_of_mem_nhds
    change z ⁻¹' ((Subtype.val : affineSpan ℝ F → E) ⁻¹' F) ∈ 𝓝 0
    apply hcont.continuousAt.preimage_mem_nhds
    rw [hz₀]
    exact mem_interior_iff_mem_nhds.mp hx
  obtain ⟨t, ht, htpos⟩ := (hmem.and (self_mem_nhdsWithin : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t)).exists
  have hxf : x ∈ ((Subtype.val : affineSpan ℝ F → E) ⁻¹' F) := interior_subset hx
  apply he.left_mem_of_mem_openSegment hy (he.subset ht) hxf
  refine ⟨t/(1+t),1/(1+t),by positivity,by positivity,?_,?_⟩
  · field_simp; ring
  · change _ + _ • (AffineMap.lineMap y (x : E) (1+t)) = (x : E)
    rw [AffineMap.lineMap_apply_module]
    match_scalars <;> field_simp; ring

end OpenMath.Polytope
