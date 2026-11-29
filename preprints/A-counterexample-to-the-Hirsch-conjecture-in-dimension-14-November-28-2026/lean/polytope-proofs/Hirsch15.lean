import Paper15Core
import Combine15
import Numerics15
import SharedRows

namespace Hirsch15
open Polytope15Geometry
noncomputable def cert : GeoTable.Certificate t where
  A := Numerics15.A
  block := Numerics15.block
  lane := Numerics15.lane
  safe := Numerics15.safe
  valid := Numerics15.ok
  aligned := Numerics15.aligned
  facts := Full15.facts

set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
private theorem start_data : ∀ j : Fin 15, Columns.num (Numerics15.block 0) (Numerics15.lane 0) j =
    if j = 14 then (1 : Int) * (Columns.den (Numerics15.block 0) (Numerics15.lane 0) : Int) else 0 := by
  decide +kernel

set_option maxRecDepth 12000 in
set_option maxHeartbeats 0 in
private theorem goal_data : ∀ j : Fin 15, Columns.num (Numerics15.block 49055) (Numerics15.lane 49055) j =
    if j = 14 then (-1 : Int) * (Columns.den (Numerics15.block 49055) (Numerics15.lane 49055) : Int) else 0 := by
  decide +kernel

theorem top_eq : GeoTable.q cert 0 = e15 := by
  simpa [e15] using GeoTable.pole cert 0 14 1 start_data

theorem bottom_eq : GeoTable.q cert 49055 = -e15 := by
  simpa [e15] using GeoTable.pole cert 49055 14 (-1) goal_data

theorem paper_polytope : Conclusion := by
  apply of_certificate cert (by rfl) top_eq bottom_eq (fun v => Layer15.level v.val) _ Layer15.first Layer15.last
    Layer15.path _ Layer15.path_head Layer15.path_end Layer15.path_len
  · intro v i
    exact Layer15.next_level v i
  · exact List.IsChain.imp (fun {a b} ⟨i,h⟩ => ⟨i,Fin.ext h⟩) Layer15.path_chain

theorem adjacent_iff_shared_rows (x y : P.extremePoints ℝ) :
    (GeoTable.graph P).Adj x y ↔ {r | rowEval r x = 1 ∧ rowEval r y = 1}.ncard = 14 := by
  have hr (r x) : GeoTable.evalRow cert r x = rowEval r x := rfl
  have hp : GeoTable.P cert = P := rfl
  exact GeoTable.adjacent_iff_printed_rows cert (hp ▸ P_convex) hp rowEval hr (by decide) x y

#print axioms paper_polytope
#print axioms adjacent_iff_shared_rows
end Hirsch15
