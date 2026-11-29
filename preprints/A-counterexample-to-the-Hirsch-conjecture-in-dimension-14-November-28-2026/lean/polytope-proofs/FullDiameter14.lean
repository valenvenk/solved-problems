import Hirsch14
import Diam14Core
import Answer14
import PairTotal14

namespace Hirsch14

theorem paper_diameter : DiameterConclusion :=
  of_profiles cert rfl top_eq bottom_eq Answer14.z rfl Answer14.hC Answer14.core
    Answer14.pairs Answer14.covered (fun _ _ => Iff.rfl)

#print axioms distinct_unordered_pair_count
#print axioms paper_diameter
end Hirsch14
