import Paper14Core
import Combine14
import Numerics14
import SharedRows

namespace Hirsch14
open Polytope14Geometry
noncomputable def cert : GeoTable.Certificate t where
  A := Numerics14.A
  block := Numerics14.block
  lane := Numerics14.lane
  safe := Numerics14.safe
  valid := Numerics14.ok
  aligned := Numerics14.aligned
  facts := Full14.facts

set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
private theorem start_data : ∀ j : Fin 14, Columns.num (Numerics14.block 0) (Numerics14.lane 0) j =
    if j = 13 then (1 : Int) * (Columns.den (Numerics14.block 0) (Numerics14.lane 0) : Int) else 0 := by
  decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
private theorem goal_data : ∀ j : Fin 14, Columns.num (Numerics14.block 27967) (Numerics14.lane 27967) j =
    if j = 13 then (-1 : Int) * (Columns.den (Numerics14.block 27967) (Numerics14.lane 27967) : Int) else 0 := by
  decide +kernel

theorem top_eq : GeoTable.q cert 0 = e14 := by
  simpa [e14] using GeoTable.pole cert 0 13 1 start_data

theorem bottom_eq : GeoTable.q cert 27967 = -e14 := by
  simpa [e14] using GeoTable.pole cert 27967 13 (-1) goal_data

theorem paper_polytope : Conclusion := by
  apply of_certificate cert (by rfl) top_eq bottom_eq (fun v => Layer14.level v.val) _ Layer14.first Layer14.last
    Layer14.path _ Layer14.path_head Layer14.path_end Layer14.path_len
  · intro v i
    exact Layer14.next_level v i
  · exact List.IsChain.imp (fun {a b} ⟨i,h⟩ => ⟨i,Fin.ext h⟩) Layer14.path_chain

theorem adjacent_iff_shared_rows (x y : P.extremePoints ℝ) :
    (GeoTable.graph P).Adj x y ↔ {r | rowEval r x = 1 ∧ rowEval r y = 1}.ncard = 13 := by
  have hr (r x) : GeoTable.evalRow cert r x = rowEval r x := rfl
  have hp : GeoTable.P cert = P := rfl
  exact GeoTable.adjacent_iff_printed_rows cert (hp ▸ P_convex) hp rowEval hr (by decide) x y

#print axioms paper_polytope
#print axioms adjacent_iff_shared_rows
end Hirsch14
