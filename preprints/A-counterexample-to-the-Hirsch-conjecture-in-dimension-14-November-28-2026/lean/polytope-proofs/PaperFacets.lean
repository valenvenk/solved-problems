import OpenMath.Polytope.CodimensionFacets
import OpenMath.Polytope.Polytope14GeometryCore
import OpenMath.Polytope.Polytope15GeometryCore

namespace Polytope14Geometry
/-- The codimension-one convex extreme subsets of the polytope are the 28 row faces. -/
theorem codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13} =
      Set.range (OpenMath.Polytope.rowSection rowLinear) := by
  rw [← all_facets]
  ext F
  have hfull : affineSpan ℝ P = ⊤ :=
    P_convex.interior_nonempty_iff_affineSpan_eq_top.mp ⟨0, zero_interior⟩
  have dim : Module.finrank ℝ Point = 14 := Module.finrank_pi ℝ
  have h := OpenMath.Polytope.facet_iff_codim_one rowLinear irredundant (by omega)
    (by change (affineSpan ℝ P).direction = ⊤; rw [hfull, AffineSubspace.direction_top]) F
  change (_ ∧ _ ∧ _) ↔ OpenMath.Polytope.IsFacet P F
  change OpenMath.Polytope.IsFacet P F ↔ Convex ℝ F ∧ IsExtreme ℝ P F ∧
    Module.finrank ℝ (affineSpan ℝ F).direction + 1 = Module.finrank ℝ Point at h
  rw [h, dim]
  exact and_congr_right fun _ => and_congr_right fun _ => by omega

theorem number_of_codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13}.ncard = 28 := by
  rw [codimension_one_faces, ← all_facets]
  exact facet_count

#print axioms codimension_one_faces
#print axioms number_of_codimension_one_faces
end Polytope14Geometry

namespace Polytope15Geometry
/-- The codimension-one convex extreme subsets of the polytope are the 30 row faces. -/
theorem codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14} =
      Set.range (OpenMath.Polytope.rowSection rowLinear) := by
  rw [← all_facets]
  ext F
  have hfull : affineSpan ℝ P = ⊤ :=
    P_convex.interior_nonempty_iff_affineSpan_eq_top.mp ⟨0, zero_interior⟩
  have dim : Module.finrank ℝ Point = 15 := Module.finrank_pi ℝ
  have h := OpenMath.Polytope.facet_iff_codim_one rowLinear irredundant (by omega)
    (by change (affineSpan ℝ P).direction = ⊤; rw [hfull, AffineSubspace.direction_top]) F
  change (_ ∧ _ ∧ _) ↔ OpenMath.Polytope.IsFacet P F
  change OpenMath.Polytope.IsFacet P F ↔ Convex ℝ F ∧ IsExtreme ℝ P F ∧
    Module.finrank ℝ (affineSpan ℝ F).direction + 1 = Module.finrank ℝ Point at h
  rw [h, dim]
  exact and_congr_right fun _ => and_congr_right fun _ => by omega

theorem number_of_codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14}.ncard = 30 := by
  rw [codimension_one_faces, ← all_facets]
  exact facet_count

#print axioms codimension_one_faces
#print axioms number_of_codimension_one_faces
end Polytope15Geometry
