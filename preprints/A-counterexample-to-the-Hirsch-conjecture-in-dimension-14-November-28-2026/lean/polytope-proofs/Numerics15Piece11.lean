import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b528Words : Array Nat := word_file% "Words15/b528.bin"
noncomputable def b528 : Data 15 := ⟨fun k => b528Words[3+k.val]!, b528Words[0]!, b528Words[1]!, fun r => b528Words[18+r.val]!⟩
theorem b528OK : Valid A b528 := to_valid (wide := b528Words[2]!) (by decide) (by decide +kernel)
noncomputable def b529Words : Array Nat := word_file% "Words15/b529.bin"
noncomputable def b529 : Data 15 := ⟨fun k => b529Words[3+k.val]!, b529Words[0]!, b529Words[1]!, fun r => b529Words[18+r.val]!⟩
theorem b529OK : Valid A b529 := to_valid (wide := b529Words[2]!) (by decide) (by decide +kernel)
noncomputable def b530Words : Array Nat := word_file% "Words15/b530.bin"
noncomputable def b530 : Data 15 := ⟨fun k => b530Words[3+k.val]!, b530Words[0]!, b530Words[1]!, fun r => b530Words[18+r.val]!⟩
theorem b530OK : Valid A b530 := to_valid (wide := b530Words[2]!) (by decide) (by decide +kernel)
noncomputable def b531Words : Array Nat := word_file% "Words15/b531.bin"
noncomputable def b531 : Data 15 := ⟨fun k => b531Words[3+k.val]!, b531Words[0]!, b531Words[1]!, fun r => b531Words[18+r.val]!⟩
theorem b531OK : Valid A b531 := to_valid (wide := b531Words[2]!) (by decide) (by decide +kernel)
noncomputable def b532Words : Array Nat := word_file% "Words15/b532.bin"
noncomputable def b532 : Data 15 := ⟨fun k => b532Words[3+k.val]!, b532Words[0]!, b532Words[1]!, fun r => b532Words[18+r.val]!⟩
theorem b532OK : Valid A b532 := to_valid (wide := b532Words[2]!) (by decide) (by decide +kernel)
noncomputable def b533Words : Array Nat := word_file% "Words15/b533.bin"
noncomputable def b533 : Data 15 := ⟨fun k => b533Words[3+k.val]!, b533Words[0]!, b533Words[1]!, fun r => b533Words[18+r.val]!⟩
theorem b533OK : Valid A b533 := to_valid (wide := b533Words[2]!) (by decide) (by decide +kernel)
noncomputable def b534Words : Array Nat := word_file% "Words15/b534.bin"
noncomputable def b534 : Data 15 := ⟨fun k => b534Words[3+k.val]!, b534Words[0]!, b534Words[1]!, fun r => b534Words[18+r.val]!⟩
theorem b534OK : Valid A b534 := to_valid (wide := b534Words[2]!) (by decide) (by decide +kernel)
noncomputable def b535Words : Array Nat := word_file% "Words15/b535.bin"
noncomputable def b535 : Data 15 := ⟨fun k => b535Words[3+k.val]!, b535Words[0]!, b535Words[1]!, fun r => b535Words[18+r.val]!⟩
theorem b535OK : Valid A b535 := to_valid (wide := b535Words[2]!) (by decide) (by decide +kernel)
noncomputable def b536Words : Array Nat := word_file% "Words15/b536.bin"
noncomputable def b536 : Data 15 := ⟨fun k => b536Words[3+k.val]!, b536Words[0]!, b536Words[1]!, fun r => b536Words[18+r.val]!⟩
theorem b536OK : Valid A b536 := to_valid (wide := b536Words[2]!) (by decide) (by decide +kernel)
noncomputable def b537Words : Array Nat := word_file% "Words15/b537.bin"
noncomputable def b537 : Data 15 := ⟨fun k => b537Words[3+k.val]!, b537Words[0]!, b537Words[1]!, fun r => b537Words[18+r.val]!⟩
theorem b537OK : Valid A b537 := to_valid (wide := b537Words[2]!) (by decide) (by decide +kernel)
noncomputable def b538Words : Array Nat := word_file% "Words15/b538.bin"
noncomputable def b538 : Data 15 := ⟨fun k => b538Words[3+k.val]!, b538Words[0]!, b538Words[1]!, fun r => b538Words[18+r.val]!⟩
theorem b538OK : Valid A b538 := to_valid (wide := b538Words[2]!) (by decide) (by decide +kernel)
noncomputable def b539Words : Array Nat := word_file% "Words15/b539.bin"
noncomputable def b539 : Data 15 := ⟨fun k => b539Words[3+k.val]!, b539Words[0]!, b539Words[1]!, fun r => b539Words[18+r.val]!⟩
theorem b539OK : Valid A b539 := to_valid (wide := b539Words[2]!) (by decide) (by decide +kernel)
noncomputable def b540Words : Array Nat := word_file% "Words15/b540.bin"
noncomputable def b540 : Data 15 := ⟨fun k => b540Words[3+k.val]!, b540Words[0]!, b540Words[1]!, fun r => b540Words[18+r.val]!⟩
theorem b540OK : Valid A b540 := to_valid (wide := b540Words[2]!) (by decide) (by decide +kernel)
noncomputable def b541Words : Array Nat := word_file% "Words15/b541.bin"
noncomputable def b541 : Data 15 := ⟨fun k => b541Words[3+k.val]!, b541Words[0]!, b541Words[1]!, fun r => b541Words[18+r.val]!⟩
theorem b541OK : Valid A b541 := to_valid (wide := b541Words[2]!) (by decide) (by decide +kernel)
noncomputable def b542Words : Array Nat := word_file% "Words15/b542.bin"
noncomputable def b542 : Data 15 := ⟨fun k => b542Words[3+k.val]!, b542Words[0]!, b542Words[1]!, fun r => b542Words[18+r.val]!⟩
theorem b542OK : Valid A b542 := to_valid (wide := b542Words[2]!) (by decide) (by decide +kernel)
noncomputable def b543Words : Array Nat := word_file% "Words15/b543.bin"
noncomputable def b543 : Data 15 := ⟨fun k => b543Words[3+k.val]!, b543Words[0]!, b543Words[1]!, fun r => b543Words[18+r.val]!⟩
theorem b543OK : Valid A b543 := to_valid (wide := b543Words[2]!) (by decide) (by decide +kernel)
noncomputable def b544Words : Array Nat := word_file% "Words15/b544.bin"
noncomputable def b544 : Data 15 := ⟨fun k => b544Words[3+k.val]!, b544Words[0]!, b544Words[1]!, fun r => b544Words[18+r.val]!⟩
theorem b544OK : Valid A b544 := to_valid (wide := b544Words[2]!) (by decide) (by decide +kernel)
noncomputable def b545Words : Array Nat := word_file% "Words15/b545.bin"
noncomputable def b545 : Data 15 := ⟨fun k => b545Words[3+k.val]!, b545Words[0]!, b545Words[1]!, fun r => b545Words[18+r.val]!⟩
theorem b545OK : Valid A b545 := to_valid (wide := b545Words[2]!) (by decide) (by decide +kernel)
noncomputable def b546Words : Array Nat := word_file% "Words15/b546.bin"
noncomputable def b546 : Data 15 := ⟨fun k => b546Words[3+k.val]!, b546Words[0]!, b546Words[1]!, fun r => b546Words[18+r.val]!⟩
theorem b546OK : Valid A b546 := to_valid (wide := b546Words[2]!) (by decide) (by decide +kernel)
noncomputable def b547Words : Array Nat := word_file% "Words15/b547.bin"
noncomputable def b547 : Data 15 := ⟨fun k => b547Words[3+k.val]!, b547Words[0]!, b547Words[1]!, fun r => b547Words[18+r.val]!⟩
theorem b547OK : Valid A b547 := to_valid (wide := b547Words[2]!) (by decide) (by decide +kernel)
noncomputable def b548Words : Array Nat := word_file% "Words15/b548.bin"
noncomputable def b548 : Data 15 := ⟨fun k => b548Words[3+k.val]!, b548Words[0]!, b548Words[1]!, fun r => b548Words[18+r.val]!⟩
theorem b548OK : Valid A b548 := to_valid (wide := b548Words[2]!) (by decide) (by decide +kernel)
noncomputable def b549Words : Array Nat := word_file% "Words15/b549.bin"
noncomputable def b549 : Data 15 := ⟨fun k => b549Words[3+k.val]!, b549Words[0]!, b549Words[1]!, fun r => b549Words[18+r.val]!⟩
theorem b549OK : Valid A b549 := to_valid (wide := b549Words[2]!) (by decide) (by decide +kernel)
noncomputable def b550Words : Array Nat := word_file% "Words15/b550.bin"
noncomputable def b550 : Data 15 := ⟨fun k => b550Words[3+k.val]!, b550Words[0]!, b550Words[1]!, fun r => b550Words[18+r.val]!⟩
theorem b550OK : Valid A b550 := to_valid (wide := b550Words[2]!) (by decide) (by decide +kernel)
noncomputable def b551Words : Array Nat := word_file% "Words15/b551.bin"
noncomputable def b551 : Data 15 := ⟨fun k => b551Words[3+k.val]!, b551Words[0]!, b551Words[1]!, fun r => b551Words[18+r.val]!⟩
theorem b551OK : Valid A b551 := to_valid (wide := b551Words[2]!) (by decide) (by decide +kernel)
noncomputable def b552Words : Array Nat := word_file% "Words15/b552.bin"
noncomputable def b552 : Data 15 := ⟨fun k => b552Words[3+k.val]!, b552Words[0]!, b552Words[1]!, fun r => b552Words[18+r.val]!⟩
theorem b552OK : Valid A b552 := to_valid (wide := b552Words[2]!) (by decide) (by decide +kernel)
noncomputable def b553Words : Array Nat := word_file% "Words15/b553.bin"
noncomputable def b553 : Data 15 := ⟨fun k => b553Words[3+k.val]!, b553Words[0]!, b553Words[1]!, fun r => b553Words[18+r.val]!⟩
theorem b553OK : Valid A b553 := to_valid (wide := b553Words[2]!) (by decide) (by decide +kernel)
noncomputable def b554Words : Array Nat := word_file% "Words15/b554.bin"
noncomputable def b554 : Data 15 := ⟨fun k => b554Words[3+k.val]!, b554Words[0]!, b554Words[1]!, fun r => b554Words[18+r.val]!⟩
theorem b554OK : Valid A b554 := to_valid (wide := b554Words[2]!) (by decide) (by decide +kernel)
noncomputable def b555Words : Array Nat := word_file% "Words15/b555.bin"
noncomputable def b555 : Data 15 := ⟨fun k => b555Words[3+k.val]!, b555Words[0]!, b555Words[1]!, fun r => b555Words[18+r.val]!⟩
theorem b555OK : Valid A b555 := to_valid (wide := b555Words[2]!) (by decide) (by decide +kernel)
noncomputable def b556Words : Array Nat := word_file% "Words15/b556.bin"
noncomputable def b556 : Data 15 := ⟨fun k => b556Words[3+k.val]!, b556Words[0]!, b556Words[1]!, fun r => b556Words[18+r.val]!⟩
theorem b556OK : Valid A b556 := to_valid (wide := b556Words[2]!) (by decide) (by decide +kernel)
noncomputable def b557Words : Array Nat := word_file% "Words15/b557.bin"
noncomputable def b557 : Data 15 := ⟨fun k => b557Words[3+k.val]!, b557Words[0]!, b557Words[1]!, fun r => b557Words[18+r.val]!⟩
theorem b557OK : Valid A b557 := to_valid (wide := b557Words[2]!) (by decide) (by decide +kernel)
noncomputable def b558Words : Array Nat := word_file% "Words15/b558.bin"
noncomputable def b558 : Data 15 := ⟨fun k => b558Words[3+k.val]!, b558Words[0]!, b558Words[1]!, fun r => b558Words[18+r.val]!⟩
theorem b558OK : Valid A b558 := to_valid (wide := b558Words[2]!) (by decide) (by decide +kernel)
noncomputable def b559Words : Array Nat := word_file% "Words15/b559.bin"
noncomputable def b559 : Data 15 := ⟨fun k => b559Words[3+k.val]!, b559Words[0]!, b559Words[1]!, fun r => b559Words[18+r.val]!⟩
theorem b559OK : Valid A b559 := to_valid (wide := b559Words[2]!) (by decide) (by decide +kernel)
noncomputable def b560Words : Array Nat := word_file% "Words15/b560.bin"
noncomputable def b560 : Data 15 := ⟨fun k => b560Words[3+k.val]!, b560Words[0]!, b560Words[1]!, fun r => b560Words[18+r.val]!⟩
theorem b560OK : Valid A b560 := to_valid (wide := b560Words[2]!) (by decide) (by decide +kernel)
noncomputable def b561Words : Array Nat := word_file% "Words15/b561.bin"
noncomputable def b561 : Data 15 := ⟨fun k => b561Words[3+k.val]!, b561Words[0]!, b561Words[1]!, fun r => b561Words[18+r.val]!⟩
theorem b561OK : Valid A b561 := to_valid (wide := b561Words[2]!) (by decide) (by decide +kernel)
noncomputable def b562Words : Array Nat := word_file% "Words15/b562.bin"
noncomputable def b562 : Data 15 := ⟨fun k => b562Words[3+k.val]!, b562Words[0]!, b562Words[1]!, fun r => b562Words[18+r.val]!⟩
theorem b562OK : Valid A b562 := to_valid (wide := b562Words[2]!) (by decide) (by decide +kernel)
noncomputable def b563Words : Array Nat := word_file% "Words15/b563.bin"
noncomputable def b563 : Data 15 := ⟨fun k => b563Words[3+k.val]!, b563Words[0]!, b563Words[1]!, fun r => b563Words[18+r.val]!⟩
theorem b563OK : Valid A b563 := to_valid (wide := b563Words[2]!) (by decide) (by decide +kernel)
noncomputable def b564Words : Array Nat := word_file% "Words15/b564.bin"
noncomputable def b564 : Data 15 := ⟨fun k => b564Words[3+k.val]!, b564Words[0]!, b564Words[1]!, fun r => b564Words[18+r.val]!⟩
theorem b564OK : Valid A b564 := to_valid (wide := b564Words[2]!) (by decide) (by decide +kernel)
noncomputable def b565Words : Array Nat := word_file% "Words15/b565.bin"
noncomputable def b565 : Data 15 := ⟨fun k => b565Words[3+k.val]!, b565Words[0]!, b565Words[1]!, fun r => b565Words[18+r.val]!⟩
theorem b565OK : Valid A b565 := to_valid (wide := b565Words[2]!) (by decide) (by decide +kernel)
noncomputable def b566Words : Array Nat := word_file% "Words15/b566.bin"
noncomputable def b566 : Data 15 := ⟨fun k => b566Words[3+k.val]!, b566Words[0]!, b566Words[1]!, fun r => b566Words[18+r.val]!⟩
theorem b566OK : Valid A b566 := to_valid (wide := b566Words[2]!) (by decide) (by decide +kernel)
noncomputable def b567Words : Array Nat := word_file% "Words15/b567.bin"
noncomputable def b567 : Data 15 := ⟨fun k => b567Words[3+k.val]!, b567Words[0]!, b567Words[1]!, fun r => b567Words[18+r.val]!⟩
theorem b567OK : Valid A b567 := to_valid (wide := b567Words[2]!) (by decide) (by decide +kernel)
noncomputable def b568Words : Array Nat := word_file% "Words15/b568.bin"
noncomputable def b568 : Data 15 := ⟨fun k => b568Words[3+k.val]!, b568Words[0]!, b568Words[1]!, fun r => b568Words[18+r.val]!⟩
theorem b568OK : Valid A b568 := to_valid (wide := b568Words[2]!) (by decide) (by decide +kernel)
noncomputable def b569Words : Array Nat := word_file% "Words15/b569.bin"
noncomputable def b569 : Data 15 := ⟨fun k => b569Words[3+k.val]!, b569Words[0]!, b569Words[1]!, fun r => b569Words[18+r.val]!⟩
theorem b569OK : Valid A b569 := to_valid (wide := b569Words[2]!) (by decide) (by decide +kernel)
noncomputable def b570Words : Array Nat := word_file% "Words15/b570.bin"
noncomputable def b570 : Data 15 := ⟨fun k => b570Words[3+k.val]!, b570Words[0]!, b570Words[1]!, fun r => b570Words[18+r.val]!⟩
theorem b570OK : Valid A b570 := to_valid (wide := b570Words[2]!) (by decide) (by decide +kernel)
noncomputable def b571Words : Array Nat := word_file% "Words15/b571.bin"
noncomputable def b571 : Data 15 := ⟨fun k => b571Words[3+k.val]!, b571Words[0]!, b571Words[1]!, fun r => b571Words[18+r.val]!⟩
theorem b571OK : Valid A b571 := to_valid (wide := b571Words[2]!) (by decide) (by decide +kernel)
noncomputable def b572Words : Array Nat := word_file% "Words15/b572.bin"
noncomputable def b572 : Data 15 := ⟨fun k => b572Words[3+k.val]!, b572Words[0]!, b572Words[1]!, fun r => b572Words[18+r.val]!⟩
theorem b572OK : Valid A b572 := to_valid (wide := b572Words[2]!) (by decide) (by decide +kernel)
noncomputable def b573Words : Array Nat := word_file% "Words15/b573.bin"
noncomputable def b573 : Data 15 := ⟨fun k => b573Words[3+k.val]!, b573Words[0]!, b573Words[1]!, fun r => b573Words[18+r.val]!⟩
theorem b573OK : Valid A b573 := to_valid (wide := b573Words[2]!) (by decide) (by decide +kernel)
noncomputable def b574Words : Array Nat := word_file% "Words15/b574.bin"
noncomputable def b574 : Data 15 := ⟨fun k => b574Words[3+k.val]!, b574Words[0]!, b574Words[1]!, fun r => b574Words[18+r.val]!⟩
theorem b574OK : Valid A b574 := to_valid (wide := b574Words[2]!) (by decide) (by decide +kernel)
noncomputable def b575Words : Array Nat := word_file% "Words15/b575.bin"
noncomputable def b575 : Data 15 := ⟨fun k => b575Words[3+k.val]!, b575Words[0]!, b575Words[1]!, fun r => b575Words[18+r.val]!⟩
theorem b575OK : Valid A b575 := to_valid (wide := b575Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece11 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 552 then (if i < 540 then (if i < 534 then (if i < 531 then (if i < 529 then ⟨b528,b528OK⟩ else (if i < 530 then ⟨b529,b529OK⟩ else ⟨b530,b530OK⟩)) else (if i < 532 then ⟨b531,b531OK⟩ else (if i < 533 then ⟨b532,b532OK⟩ else ⟨b533,b533OK⟩))) else (if i < 537 then (if i < 535 then ⟨b534,b534OK⟩ else (if i < 536 then ⟨b535,b535OK⟩ else ⟨b536,b536OK⟩)) else (if i < 538 then ⟨b537,b537OK⟩ else (if i < 539 then ⟨b538,b538OK⟩ else ⟨b539,b539OK⟩)))) else (if i < 546 then (if i < 543 then (if i < 541 then ⟨b540,b540OK⟩ else (if i < 542 then ⟨b541,b541OK⟩ else ⟨b542,b542OK⟩)) else (if i < 544 then ⟨b543,b543OK⟩ else (if i < 545 then ⟨b544,b544OK⟩ else ⟨b545,b545OK⟩))) else (if i < 549 then (if i < 547 then ⟨b546,b546OK⟩ else (if i < 548 then ⟨b547,b547OK⟩ else ⟨b548,b548OK⟩)) else (if i < 550 then ⟨b549,b549OK⟩ else (if i < 551 then ⟨b550,b550OK⟩ else ⟨b551,b551OK⟩))))) else (if i < 564 then (if i < 558 then (if i < 555 then (if i < 553 then ⟨b552,b552OK⟩ else (if i < 554 then ⟨b553,b553OK⟩ else ⟨b554,b554OK⟩)) else (if i < 556 then ⟨b555,b555OK⟩ else (if i < 557 then ⟨b556,b556OK⟩ else ⟨b557,b557OK⟩))) else (if i < 561 then (if i < 559 then ⟨b558,b558OK⟩ else (if i < 560 then ⟨b559,b559OK⟩ else ⟨b560,b560OK⟩)) else (if i < 562 then ⟨b561,b561OK⟩ else (if i < 563 then ⟨b562,b562OK⟩ else ⟨b563,b563OK⟩)))) else (if i < 570 then (if i < 567 then (if i < 565 then ⟨b564,b564OK⟩ else (if i < 566 then ⟨b565,b565OK⟩ else ⟨b566,b566OK⟩)) else (if i < 568 then ⟨b567,b567OK⟩ else (if i < 569 then ⟨b568,b568OK⟩ else ⟨b569,b569OK⟩))) else (if i < 573 then (if i < 571 then ⟨b570,b570OK⟩ else (if i < 572 then ⟨b571,b571OK⟩ else ⟨b572,b572OK⟩)) else (if i < 574 then ⟨b573,b573OK⟩ else (if i < 575 then ⟨b574,b574OK⟩ else ⟨b575,b575OK⟩))))))
end Numerics15
