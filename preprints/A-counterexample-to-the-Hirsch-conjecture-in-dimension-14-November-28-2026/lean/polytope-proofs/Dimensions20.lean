import Geo20
import FaceGeometry
open HirschPrism Set
namespace HirschPrism.Example20
private def gen : Fin 5 → Fin 20 := ![1,2,3,4,10]

theorem dimension_five : Module.finrank ℝ (vectorSpan ℝ (convexHull ℝ (range point))) = 5 := by
  apply le_antisymm
  · simpa using Submodule.finrank_le (vectorSpan ℝ (convexHull ℝ (range point)))
  · have inside (i : Fin 20) : point i ∈ convexHull ℝ (range point) :=
      subset_convexHull _ _ (mem_range_self i)
    apply dim_lower _ (point 0) (fun j => point (gen j)) (inside 0) (fun j => inside _) id
      (minor 10000 (rawPoint 0) (fun j => rawPoint (gen j)) id)
    · intro j k
      simp [minor, cast_ratPoint, point]
    · decide +kernel
#print axioms dimension_five
