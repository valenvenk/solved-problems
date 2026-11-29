import Numerics15Piece0
import Numerics15Piece1
import Numerics15Piece2
import Numerics15Piece3
import Numerics15Piece4
import Numerics15Piece5
import Numerics15Piece6
import Numerics15Piece7
import Numerics15Piece8
import Numerics15Piece9
import Numerics15Piece10
import Numerics15Piece11
import Numerics15Piece12
import Numerics15Piece13
import Numerics15Piece14
import Numerics15Piece15
import Data15
open Columns Packed Inc
namespace Numerics15
set_option maxRecDepth 20000
set_option maxHeartbeats 0
noncomputable def select (i : Nat) : {b : Data 15 // Valid A b} :=
  if i < 48 then piece0 i else
  if i < 96 then piece1 i else
  if i < 144 then piece2 i else
  if i < 192 then piece3 i else
  if i < 240 then piece4 i else
  if i < 288 then piece5 i else
  if i < 336 then piece6 i else
  if i < 384 then piece7 i else
  if i < 432 then piece8 i else
  if i < 480 then piece9 i else
  if i < 528 then piece10 i else
  if i < 576 then piece11 i else
  if i < 624 then piece12 i else
  if i < 672 then piece13 i else
  if i < 720 then piece14 i else
  piece15 i
noncomputable def block (v : Fin 49056) := (select (v.val/64)).val
def lane (v : Fin 49056) : Fin 64 := ⟨v.val%64,Nat.mod_lt _ (by decide)⟩
theorem ok (v : Fin 49056) : Valid A (block v) := (select _).property
theorem masks_agree : ∀ k : Fin 767, (select k.val).val.masks = Data15.masks.get k := by decide +kernel
theorem aligned (v : Fin 49056) : Columns.maskAt (block v) (lane v) = Data15.table.mask v.val := by
  have h := masks_agree ⟨v.val/64, by have := v.isLt; omega⟩
  change (select (v.val/64)).val.masks / (2^(32*(v.val%64))) % (2^32) = _
  rw [h]
  simp [Table.mask, col, field, Nat.shiftRight_eq_div_pow, Data15.table]
#print axioms aligned
#print axioms ok
end Numerics15
