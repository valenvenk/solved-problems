import RealMasks19
import Final19
open HirschPrism Set
namespace HirschPrism.Example19
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem real_facet_count : {F | Facet Q F}.ncard = 175 := by
  have b : facetMasks.all (fun m => decide (m < 2^19)) = true := by decide +kernel
  rw [number_of_facets hull_eq every_geometric_facet real_masks (fun m hm => of_decide_eq_true (List.all_eq_true.mp b m hm))]
  decide +kernel
#print axioms real_facet_count
