import Numerics14Piece0
import Numerics14Piece1
import Numerics14Piece2
import Numerics14Piece3
import Numerics14Piece4
import Numerics14Piece5
import Numerics14Piece6
import Numerics14Piece7
import Numerics14Piece8
import Numerics14Piece9
import Data14
open Columns Packed Inc
namespace Numerics14
set_option maxRecDepth 20000
set_option maxHeartbeats 0
noncomputable def select (i : Nat) : {b : Data 14 // Valid A b} :=
  if i < 48 then piece0 i else
  if i < 96 then piece1 i else
  if i < 144 then piece2 i else
  if i < 192 then piece3 i else
  if i < 240 then piece4 i else
  if i < 288 then piece5 i else
  if i < 336 then piece6 i else
  if i < 384 then piece7 i else
  if i < 432 then piece8 i else
  piece9 i
noncomputable def block (v : Fin 27968) := (select (v.val/64)).val
def lane (v : Fin 27968) : Fin 64 := ⟨v.val%64,Nat.mod_lt _ (by decide)⟩
theorem ok (v : Fin 27968) : Valid A (block v) := (select _).property
theorem masks_agree : ∀ k : Fin 437, (select k.val).val.masks = Data14.masks.get k := by decide +kernel
theorem aligned (v : Fin 27968) : Columns.maskAt (block v) (lane v) = Data14.table.mask v.val := by
  have h := masks_agree ⟨v.val/64, by have := v.isLt; omega⟩
  change (select (v.val/64)).val.masks / (2^(32*(v.val%64))) % (2^32) = _
  rw [h]
  simp [Table.mask, col, field, Nat.shiftRight_eq_div_pow, Data14.table]
#print axioms aligned
#print axioms ok
end Numerics14
