import Upper20
import Coverage20
import Width20
open Set HirschPrism
namespace HirschPrism.Example20
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem every_geometric_facet (F : Set R5) (hF : Facet Q F) : ∃ m ∈ facetMasks, ∀ i < 20, pn i ∈ F ↔ m.testBit i = true :=
  complete (fun i => pts[i]!) (r := 10000) (by norm_num) facetMasks all_checked Q hull_eq dimension_five F hF
theorem geometric_width_six : FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) 6 ∧
  ∀ k, FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) k → 6 ≤ k := by
  refine ⟨six_geometric_steps,?_⟩
  rw [bases.1,bases.2]
  intro k w
  have bounds : facetMasks.all (fun m => decide (m < 2^20)) = true := by decide +kernel
  have small := project_walk hull_eq every_geometric_facet (fun m hm => of_decide_eq_true (List.all_eq_true.mp bounds m hm)) w (a := 1023) (b := 1047552) (by decide +kernel) item1023.2 (by decide +kernel) item1047552.2
  apply width_six.2 k
  rw [enumerate_facets]
  exact small
#print axioms geometric_width_six
