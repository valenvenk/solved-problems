import Hirsch15
import Diam15Core
import Answer15

namespace Hirsch15

theorem paper_diameter : DiameterConclusion :=
  of_profiles cert rfl top_eq bottom_eq Answer15.z rfl Answer15.hC Answer15.core
    Answer15.pairs Answer15.covered (fun _ _ => Iff.rfl)

#print axioms paper_diameter
end Hirsch15
