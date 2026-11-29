import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b432Words : Array Nat := word_file% "Words15/b432.bin"
noncomputable def b432 : Data 15 := ⟨fun k => b432Words[3+k.val]!, b432Words[0]!, b432Words[1]!, fun r => b432Words[18+r.val]!⟩
theorem b432OK : Valid A b432 := to_valid (wide := b432Words[2]!) (by decide) (by decide +kernel)
noncomputable def b433Words : Array Nat := word_file% "Words15/b433.bin"
noncomputable def b433 : Data 15 := ⟨fun k => b433Words[3+k.val]!, b433Words[0]!, b433Words[1]!, fun r => b433Words[18+r.val]!⟩
theorem b433OK : Valid A b433 := to_valid (wide := b433Words[2]!) (by decide) (by decide +kernel)
noncomputable def b434Words : Array Nat := word_file% "Words15/b434.bin"
noncomputable def b434 : Data 15 := ⟨fun k => b434Words[3+k.val]!, b434Words[0]!, b434Words[1]!, fun r => b434Words[18+r.val]!⟩
theorem b434OK : Valid A b434 := to_valid (wide := b434Words[2]!) (by decide) (by decide +kernel)
noncomputable def b435Words : Array Nat := word_file% "Words15/b435.bin"
noncomputable def b435 : Data 15 := ⟨fun k => b435Words[3+k.val]!, b435Words[0]!, b435Words[1]!, fun r => b435Words[18+r.val]!⟩
theorem b435OK : Valid A b435 := to_valid (wide := b435Words[2]!) (by decide) (by decide +kernel)
noncomputable def b436Words : Array Nat := word_file% "Words15/b436.bin"
noncomputable def b436 : Data 15 := ⟨fun k => b436Words[3+k.val]!, b436Words[0]!, b436Words[1]!, fun r => b436Words[18+r.val]!⟩
theorem b436OK : Valid A b436 := to_valid (wide := b436Words[2]!) (by decide) (by decide +kernel)
noncomputable def b437Words : Array Nat := word_file% "Words15/b437.bin"
noncomputable def b437 : Data 15 := ⟨fun k => b437Words[3+k.val]!, b437Words[0]!, b437Words[1]!, fun r => b437Words[18+r.val]!⟩
theorem b437OK : Valid A b437 := to_valid (wide := b437Words[2]!) (by decide) (by decide +kernel)
noncomputable def b438Words : Array Nat := word_file% "Words15/b438.bin"
noncomputable def b438 : Data 15 := ⟨fun k => b438Words[3+k.val]!, b438Words[0]!, b438Words[1]!, fun r => b438Words[18+r.val]!⟩
theorem b438OK : Valid A b438 := to_valid (wide := b438Words[2]!) (by decide) (by decide +kernel)
noncomputable def b439Words : Array Nat := word_file% "Words15/b439.bin"
noncomputable def b439 : Data 15 := ⟨fun k => b439Words[3+k.val]!, b439Words[0]!, b439Words[1]!, fun r => b439Words[18+r.val]!⟩
theorem b439OK : Valid A b439 := to_valid (wide := b439Words[2]!) (by decide) (by decide +kernel)
noncomputable def b440Words : Array Nat := word_file% "Words15/b440.bin"
noncomputable def b440 : Data 15 := ⟨fun k => b440Words[3+k.val]!, b440Words[0]!, b440Words[1]!, fun r => b440Words[18+r.val]!⟩
theorem b440OK : Valid A b440 := to_valid (wide := b440Words[2]!) (by decide) (by decide +kernel)
noncomputable def b441Words : Array Nat := word_file% "Words15/b441.bin"
noncomputable def b441 : Data 15 := ⟨fun k => b441Words[3+k.val]!, b441Words[0]!, b441Words[1]!, fun r => b441Words[18+r.val]!⟩
theorem b441OK : Valid A b441 := to_valid (wide := b441Words[2]!) (by decide) (by decide +kernel)
noncomputable def b442Words : Array Nat := word_file% "Words15/b442.bin"
noncomputable def b442 : Data 15 := ⟨fun k => b442Words[3+k.val]!, b442Words[0]!, b442Words[1]!, fun r => b442Words[18+r.val]!⟩
theorem b442OK : Valid A b442 := to_valid (wide := b442Words[2]!) (by decide) (by decide +kernel)
noncomputable def b443Words : Array Nat := word_file% "Words15/b443.bin"
noncomputable def b443 : Data 15 := ⟨fun k => b443Words[3+k.val]!, b443Words[0]!, b443Words[1]!, fun r => b443Words[18+r.val]!⟩
theorem b443OK : Valid A b443 := to_valid (wide := b443Words[2]!) (by decide) (by decide +kernel)
noncomputable def b444Words : Array Nat := word_file% "Words15/b444.bin"
noncomputable def b444 : Data 15 := ⟨fun k => b444Words[3+k.val]!, b444Words[0]!, b444Words[1]!, fun r => b444Words[18+r.val]!⟩
theorem b444OK : Valid A b444 := to_valid (wide := b444Words[2]!) (by decide) (by decide +kernel)
noncomputable def b445Words : Array Nat := word_file% "Words15/b445.bin"
noncomputable def b445 : Data 15 := ⟨fun k => b445Words[3+k.val]!, b445Words[0]!, b445Words[1]!, fun r => b445Words[18+r.val]!⟩
theorem b445OK : Valid A b445 := to_valid (wide := b445Words[2]!) (by decide) (by decide +kernel)
noncomputable def b446Words : Array Nat := word_file% "Words15/b446.bin"
noncomputable def b446 : Data 15 := ⟨fun k => b446Words[3+k.val]!, b446Words[0]!, b446Words[1]!, fun r => b446Words[18+r.val]!⟩
theorem b446OK : Valid A b446 := to_valid (wide := b446Words[2]!) (by decide) (by decide +kernel)
noncomputable def b447Words : Array Nat := word_file% "Words15/b447.bin"
noncomputable def b447 : Data 15 := ⟨fun k => b447Words[3+k.val]!, b447Words[0]!, b447Words[1]!, fun r => b447Words[18+r.val]!⟩
theorem b447OK : Valid A b447 := to_valid (wide := b447Words[2]!) (by decide) (by decide +kernel)
noncomputable def b448Words : Array Nat := word_file% "Words15/b448.bin"
noncomputable def b448 : Data 15 := ⟨fun k => b448Words[3+k.val]!, b448Words[0]!, b448Words[1]!, fun r => b448Words[18+r.val]!⟩
theorem b448OK : Valid A b448 := to_valid (wide := b448Words[2]!) (by decide) (by decide +kernel)
noncomputable def b449Words : Array Nat := word_file% "Words15/b449.bin"
noncomputable def b449 : Data 15 := ⟨fun k => b449Words[3+k.val]!, b449Words[0]!, b449Words[1]!, fun r => b449Words[18+r.val]!⟩
theorem b449OK : Valid A b449 := to_valid (wide := b449Words[2]!) (by decide) (by decide +kernel)
noncomputable def b450Words : Array Nat := word_file% "Words15/b450.bin"
noncomputable def b450 : Data 15 := ⟨fun k => b450Words[3+k.val]!, b450Words[0]!, b450Words[1]!, fun r => b450Words[18+r.val]!⟩
theorem b450OK : Valid A b450 := to_valid (wide := b450Words[2]!) (by decide) (by decide +kernel)
noncomputable def b451Words : Array Nat := word_file% "Words15/b451.bin"
noncomputable def b451 : Data 15 := ⟨fun k => b451Words[3+k.val]!, b451Words[0]!, b451Words[1]!, fun r => b451Words[18+r.val]!⟩
theorem b451OK : Valid A b451 := to_valid (wide := b451Words[2]!) (by decide) (by decide +kernel)
noncomputable def b452Words : Array Nat := word_file% "Words15/b452.bin"
noncomputable def b452 : Data 15 := ⟨fun k => b452Words[3+k.val]!, b452Words[0]!, b452Words[1]!, fun r => b452Words[18+r.val]!⟩
theorem b452OK : Valid A b452 := to_valid (wide := b452Words[2]!) (by decide) (by decide +kernel)
noncomputable def b453Words : Array Nat := word_file% "Words15/b453.bin"
noncomputable def b453 : Data 15 := ⟨fun k => b453Words[3+k.val]!, b453Words[0]!, b453Words[1]!, fun r => b453Words[18+r.val]!⟩
theorem b453OK : Valid A b453 := to_valid (wide := b453Words[2]!) (by decide) (by decide +kernel)
noncomputable def b454Words : Array Nat := word_file% "Words15/b454.bin"
noncomputable def b454 : Data 15 := ⟨fun k => b454Words[3+k.val]!, b454Words[0]!, b454Words[1]!, fun r => b454Words[18+r.val]!⟩
theorem b454OK : Valid A b454 := to_valid (wide := b454Words[2]!) (by decide) (by decide +kernel)
noncomputable def b455Words : Array Nat := word_file% "Words15/b455.bin"
noncomputable def b455 : Data 15 := ⟨fun k => b455Words[3+k.val]!, b455Words[0]!, b455Words[1]!, fun r => b455Words[18+r.val]!⟩
theorem b455OK : Valid A b455 := to_valid (wide := b455Words[2]!) (by decide) (by decide +kernel)
noncomputable def b456Words : Array Nat := word_file% "Words15/b456.bin"
noncomputable def b456 : Data 15 := ⟨fun k => b456Words[3+k.val]!, b456Words[0]!, b456Words[1]!, fun r => b456Words[18+r.val]!⟩
theorem b456OK : Valid A b456 := to_valid (wide := b456Words[2]!) (by decide) (by decide +kernel)
noncomputable def b457Words : Array Nat := word_file% "Words15/b457.bin"
noncomputable def b457 : Data 15 := ⟨fun k => b457Words[3+k.val]!, b457Words[0]!, b457Words[1]!, fun r => b457Words[18+r.val]!⟩
theorem b457OK : Valid A b457 := to_valid (wide := b457Words[2]!) (by decide) (by decide +kernel)
noncomputable def b458Words : Array Nat := word_file% "Words15/b458.bin"
noncomputable def b458 : Data 15 := ⟨fun k => b458Words[3+k.val]!, b458Words[0]!, b458Words[1]!, fun r => b458Words[18+r.val]!⟩
theorem b458OK : Valid A b458 := to_valid (wide := b458Words[2]!) (by decide) (by decide +kernel)
noncomputable def b459Words : Array Nat := word_file% "Words15/b459.bin"
noncomputable def b459 : Data 15 := ⟨fun k => b459Words[3+k.val]!, b459Words[0]!, b459Words[1]!, fun r => b459Words[18+r.val]!⟩
theorem b459OK : Valid A b459 := to_valid (wide := b459Words[2]!) (by decide) (by decide +kernel)
noncomputable def b460Words : Array Nat := word_file% "Words15/b460.bin"
noncomputable def b460 : Data 15 := ⟨fun k => b460Words[3+k.val]!, b460Words[0]!, b460Words[1]!, fun r => b460Words[18+r.val]!⟩
theorem b460OK : Valid A b460 := to_valid (wide := b460Words[2]!) (by decide) (by decide +kernel)
noncomputable def b461Words : Array Nat := word_file% "Words15/b461.bin"
noncomputable def b461 : Data 15 := ⟨fun k => b461Words[3+k.val]!, b461Words[0]!, b461Words[1]!, fun r => b461Words[18+r.val]!⟩
theorem b461OK : Valid A b461 := to_valid (wide := b461Words[2]!) (by decide) (by decide +kernel)
noncomputable def b462Words : Array Nat := word_file% "Words15/b462.bin"
noncomputable def b462 : Data 15 := ⟨fun k => b462Words[3+k.val]!, b462Words[0]!, b462Words[1]!, fun r => b462Words[18+r.val]!⟩
theorem b462OK : Valid A b462 := to_valid (wide := b462Words[2]!) (by decide) (by decide +kernel)
noncomputable def b463Words : Array Nat := word_file% "Words15/b463.bin"
noncomputable def b463 : Data 15 := ⟨fun k => b463Words[3+k.val]!, b463Words[0]!, b463Words[1]!, fun r => b463Words[18+r.val]!⟩
theorem b463OK : Valid A b463 := to_valid (wide := b463Words[2]!) (by decide) (by decide +kernel)
noncomputable def b464Words : Array Nat := word_file% "Words15/b464.bin"
noncomputable def b464 : Data 15 := ⟨fun k => b464Words[3+k.val]!, b464Words[0]!, b464Words[1]!, fun r => b464Words[18+r.val]!⟩
theorem b464OK : Valid A b464 := to_valid (wide := b464Words[2]!) (by decide) (by decide +kernel)
noncomputable def b465Words : Array Nat := word_file% "Words15/b465.bin"
noncomputable def b465 : Data 15 := ⟨fun k => b465Words[3+k.val]!, b465Words[0]!, b465Words[1]!, fun r => b465Words[18+r.val]!⟩
theorem b465OK : Valid A b465 := to_valid (wide := b465Words[2]!) (by decide) (by decide +kernel)
noncomputable def b466Words : Array Nat := word_file% "Words15/b466.bin"
noncomputable def b466 : Data 15 := ⟨fun k => b466Words[3+k.val]!, b466Words[0]!, b466Words[1]!, fun r => b466Words[18+r.val]!⟩
theorem b466OK : Valid A b466 := to_valid (wide := b466Words[2]!) (by decide) (by decide +kernel)
noncomputable def b467Words : Array Nat := word_file% "Words15/b467.bin"
noncomputable def b467 : Data 15 := ⟨fun k => b467Words[3+k.val]!, b467Words[0]!, b467Words[1]!, fun r => b467Words[18+r.val]!⟩
theorem b467OK : Valid A b467 := to_valid (wide := b467Words[2]!) (by decide) (by decide +kernel)
noncomputable def b468Words : Array Nat := word_file% "Words15/b468.bin"
noncomputable def b468 : Data 15 := ⟨fun k => b468Words[3+k.val]!, b468Words[0]!, b468Words[1]!, fun r => b468Words[18+r.val]!⟩
theorem b468OK : Valid A b468 := to_valid (wide := b468Words[2]!) (by decide) (by decide +kernel)
noncomputable def b469Words : Array Nat := word_file% "Words15/b469.bin"
noncomputable def b469 : Data 15 := ⟨fun k => b469Words[3+k.val]!, b469Words[0]!, b469Words[1]!, fun r => b469Words[18+r.val]!⟩
theorem b469OK : Valid A b469 := to_valid (wide := b469Words[2]!) (by decide) (by decide +kernel)
noncomputable def b470Words : Array Nat := word_file% "Words15/b470.bin"
noncomputable def b470 : Data 15 := ⟨fun k => b470Words[3+k.val]!, b470Words[0]!, b470Words[1]!, fun r => b470Words[18+r.val]!⟩
theorem b470OK : Valid A b470 := to_valid (wide := b470Words[2]!) (by decide) (by decide +kernel)
noncomputable def b471Words : Array Nat := word_file% "Words15/b471.bin"
noncomputable def b471 : Data 15 := ⟨fun k => b471Words[3+k.val]!, b471Words[0]!, b471Words[1]!, fun r => b471Words[18+r.val]!⟩
theorem b471OK : Valid A b471 := to_valid (wide := b471Words[2]!) (by decide) (by decide +kernel)
noncomputable def b472Words : Array Nat := word_file% "Words15/b472.bin"
noncomputable def b472 : Data 15 := ⟨fun k => b472Words[3+k.val]!, b472Words[0]!, b472Words[1]!, fun r => b472Words[18+r.val]!⟩
theorem b472OK : Valid A b472 := to_valid (wide := b472Words[2]!) (by decide) (by decide +kernel)
noncomputable def b473Words : Array Nat := word_file% "Words15/b473.bin"
noncomputable def b473 : Data 15 := ⟨fun k => b473Words[3+k.val]!, b473Words[0]!, b473Words[1]!, fun r => b473Words[18+r.val]!⟩
theorem b473OK : Valid A b473 := to_valid (wide := b473Words[2]!) (by decide) (by decide +kernel)
noncomputable def b474Words : Array Nat := word_file% "Words15/b474.bin"
noncomputable def b474 : Data 15 := ⟨fun k => b474Words[3+k.val]!, b474Words[0]!, b474Words[1]!, fun r => b474Words[18+r.val]!⟩
theorem b474OK : Valid A b474 := to_valid (wide := b474Words[2]!) (by decide) (by decide +kernel)
noncomputable def b475Words : Array Nat := word_file% "Words15/b475.bin"
noncomputable def b475 : Data 15 := ⟨fun k => b475Words[3+k.val]!, b475Words[0]!, b475Words[1]!, fun r => b475Words[18+r.val]!⟩
theorem b475OK : Valid A b475 := to_valid (wide := b475Words[2]!) (by decide) (by decide +kernel)
noncomputable def b476Words : Array Nat := word_file% "Words15/b476.bin"
noncomputable def b476 : Data 15 := ⟨fun k => b476Words[3+k.val]!, b476Words[0]!, b476Words[1]!, fun r => b476Words[18+r.val]!⟩
theorem b476OK : Valid A b476 := to_valid (wide := b476Words[2]!) (by decide) (by decide +kernel)
noncomputable def b477Words : Array Nat := word_file% "Words15/b477.bin"
noncomputable def b477 : Data 15 := ⟨fun k => b477Words[3+k.val]!, b477Words[0]!, b477Words[1]!, fun r => b477Words[18+r.val]!⟩
theorem b477OK : Valid A b477 := to_valid (wide := b477Words[2]!) (by decide) (by decide +kernel)
noncomputable def b478Words : Array Nat := word_file% "Words15/b478.bin"
noncomputable def b478 : Data 15 := ⟨fun k => b478Words[3+k.val]!, b478Words[0]!, b478Words[1]!, fun r => b478Words[18+r.val]!⟩
theorem b478OK : Valid A b478 := to_valid (wide := b478Words[2]!) (by decide) (by decide +kernel)
noncomputable def b479Words : Array Nat := word_file% "Words15/b479.bin"
noncomputable def b479 : Data 15 := ⟨fun k => b479Words[3+k.val]!, b479Words[0]!, b479Words[1]!, fun r => b479Words[18+r.val]!⟩
theorem b479OK : Valid A b479 := to_valid (wide := b479Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece9 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 456 then (if i < 444 then (if i < 438 then (if i < 435 then (if i < 433 then ⟨b432,b432OK⟩ else (if i < 434 then ⟨b433,b433OK⟩ else ⟨b434,b434OK⟩)) else (if i < 436 then ⟨b435,b435OK⟩ else (if i < 437 then ⟨b436,b436OK⟩ else ⟨b437,b437OK⟩))) else (if i < 441 then (if i < 439 then ⟨b438,b438OK⟩ else (if i < 440 then ⟨b439,b439OK⟩ else ⟨b440,b440OK⟩)) else (if i < 442 then ⟨b441,b441OK⟩ else (if i < 443 then ⟨b442,b442OK⟩ else ⟨b443,b443OK⟩)))) else (if i < 450 then (if i < 447 then (if i < 445 then ⟨b444,b444OK⟩ else (if i < 446 then ⟨b445,b445OK⟩ else ⟨b446,b446OK⟩)) else (if i < 448 then ⟨b447,b447OK⟩ else (if i < 449 then ⟨b448,b448OK⟩ else ⟨b449,b449OK⟩))) else (if i < 453 then (if i < 451 then ⟨b450,b450OK⟩ else (if i < 452 then ⟨b451,b451OK⟩ else ⟨b452,b452OK⟩)) else (if i < 454 then ⟨b453,b453OK⟩ else (if i < 455 then ⟨b454,b454OK⟩ else ⟨b455,b455OK⟩))))) else (if i < 468 then (if i < 462 then (if i < 459 then (if i < 457 then ⟨b456,b456OK⟩ else (if i < 458 then ⟨b457,b457OK⟩ else ⟨b458,b458OK⟩)) else (if i < 460 then ⟨b459,b459OK⟩ else (if i < 461 then ⟨b460,b460OK⟩ else ⟨b461,b461OK⟩))) else (if i < 465 then (if i < 463 then ⟨b462,b462OK⟩ else (if i < 464 then ⟨b463,b463OK⟩ else ⟨b464,b464OK⟩)) else (if i < 466 then ⟨b465,b465OK⟩ else (if i < 467 then ⟨b466,b466OK⟩ else ⟨b467,b467OK⟩)))) else (if i < 474 then (if i < 471 then (if i < 469 then ⟨b468,b468OK⟩ else (if i < 470 then ⟨b469,b469OK⟩ else ⟨b470,b470OK⟩)) else (if i < 472 then ⟨b471,b471OK⟩ else (if i < 473 then ⟨b472,b472OK⟩ else ⟨b473,b473OK⟩))) else (if i < 477 then (if i < 475 then ⟨b474,b474OK⟩ else (if i < 476 then ⟨b475,b475OK⟩ else ⟨b476,b476OK⟩)) else (if i < 478 then ⟨b477,b477OK⟩ else (if i < 479 then ⟨b478,b478OK⟩ else ⟨b479,b479OK⟩))))))
end Numerics15
