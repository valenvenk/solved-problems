import Numerics14Base
import Fast
import WordFile
open Columns Packed
namespace Numerics14
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b432Words : Array Nat := word_file% "Words14/b432.bin"
noncomputable def b432 : Data 14 := ⟨fun k => b432Words[3+k.val]!, b432Words[0]!, b432Words[1]!, fun r => b432Words[17+r.val]!⟩
theorem b432OK : Valid A b432 := to_valid (wide := b432Words[2]!) (by decide) (by decide +kernel)
noncomputable def b433Words : Array Nat := word_file% "Words14/b433.bin"
noncomputable def b433 : Data 14 := ⟨fun k => b433Words[3+k.val]!, b433Words[0]!, b433Words[1]!, fun r => b433Words[17+r.val]!⟩
theorem b433OK : Valid A b433 := to_valid (wide := b433Words[2]!) (by decide) (by decide +kernel)
noncomputable def b434Words : Array Nat := word_file% "Words14/b434.bin"
noncomputable def b434 : Data 14 := ⟨fun k => b434Words[3+k.val]!, b434Words[0]!, b434Words[1]!, fun r => b434Words[17+r.val]!⟩
theorem b434OK : Valid A b434 := to_valid (wide := b434Words[2]!) (by decide) (by decide +kernel)
noncomputable def b435Words : Array Nat := word_file% "Words14/b435.bin"
noncomputable def b435 : Data 14 := ⟨fun k => b435Words[3+k.val]!, b435Words[0]!, b435Words[1]!, fun r => b435Words[17+r.val]!⟩
theorem b435OK : Valid A b435 := to_valid (wide := b435Words[2]!) (by decide) (by decide +kernel)
noncomputable def b436Words : Array Nat := word_file% "Words14/b436.bin"
noncomputable def b436 : Data 14 := ⟨fun k => b436Words[3+k.val]!, b436Words[0]!, b436Words[1]!, fun r => b436Words[17+r.val]!⟩
theorem b436OK : Valid A b436 := to_valid (wide := b436Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece9 (i : Nat) : {b : Data 14 // Valid A b} := (if i < 434 then (if i < 433 then ⟨b432,b432OK⟩ else ⟨b433,b433OK⟩) else (if i < 435 then ⟨b434,b434OK⟩ else (if i < 436 then ⟨b435,b435OK⟩ else ⟨b436,b436OK⟩)))
end Numerics14
