import RealMasks20
import Final20
open HirschPrism Set
namespace HirschPrism.Example20
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem real_facet_count : {F | Facet Q F}.ncard = 190 := by
  have b : facetMasks.all (fun m => decide (m < 2^20)) = true := by decide +kernel
  rw [number_of_facets hull_eq every_geometric_facet real_masks (fun m hm => of_decide_eq_true (List.all_eq_true.mp b m hm))]
  decide +kernel
#print axioms real_facet_count
