import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b624Words : Array Nat := word_file% "Words15/b624.bin"
noncomputable def b624 : Data 15 := ⟨fun k => b624Words[3+k.val]!, b624Words[0]!, b624Words[1]!, fun r => b624Words[18+r.val]!⟩
theorem b624OK : Valid A b624 := to_valid (wide := b624Words[2]!) (by decide) (by decide +kernel)
noncomputable def b625Words : Array Nat := word_file% "Words15/b625.bin"
noncomputable def b625 : Data 15 := ⟨fun k => b625Words[3+k.val]!, b625Words[0]!, b625Words[1]!, fun r => b625Words[18+r.val]!⟩
theorem b625OK : Valid A b625 := to_valid (wide := b625Words[2]!) (by decide) (by decide +kernel)
noncomputable def b626Words : Array Nat := word_file% "Words15/b626.bin"
noncomputable def b626 : Data 15 := ⟨fun k => b626Words[3+k.val]!, b626Words[0]!, b626Words[1]!, fun r => b626Words[18+r.val]!⟩
theorem b626OK : Valid A b626 := to_valid (wide := b626Words[2]!) (by decide) (by decide +kernel)
noncomputable def b627Words : Array Nat := word_file% "Words15/b627.bin"
noncomputable def b627 : Data 15 := ⟨fun k => b627Words[3+k.val]!, b627Words[0]!, b627Words[1]!, fun r => b627Words[18+r.val]!⟩
theorem b627OK : Valid A b627 := to_valid (wide := b627Words[2]!) (by decide) (by decide +kernel)
noncomputable def b628Words : Array Nat := word_file% "Words15/b628.bin"
noncomputable def b628 : Data 15 := ⟨fun k => b628Words[3+k.val]!, b628Words[0]!, b628Words[1]!, fun r => b628Words[18+r.val]!⟩
theorem b628OK : Valid A b628 := to_valid (wide := b628Words[2]!) (by decide) (by decide +kernel)
noncomputable def b629Words : Array Nat := word_file% "Words15/b629.bin"
noncomputable def b629 : Data 15 := ⟨fun k => b629Words[3+k.val]!, b629Words[0]!, b629Words[1]!, fun r => b629Words[18+r.val]!⟩
theorem b629OK : Valid A b629 := to_valid (wide := b629Words[2]!) (by decide) (by decide +kernel)
noncomputable def b630Words : Array Nat := word_file% "Words15/b630.bin"
noncomputable def b630 : Data 15 := ⟨fun k => b630Words[3+k.val]!, b630Words[0]!, b630Words[1]!, fun r => b630Words[18+r.val]!⟩
theorem b630OK : Valid A b630 := to_valid (wide := b630Words[2]!) (by decide) (by decide +kernel)
noncomputable def b631Words : Array Nat := word_file% "Words15/b631.bin"
noncomputable def b631 : Data 15 := ⟨fun k => b631Words[3+k.val]!, b631Words[0]!, b631Words[1]!, fun r => b631Words[18+r.val]!⟩
theorem b631OK : Valid A b631 := to_valid (wide := b631Words[2]!) (by decide) (by decide +kernel)
noncomputable def b632Words : Array Nat := word_file% "Words15/b632.bin"
noncomputable def b632 : Data 15 := ⟨fun k => b632Words[3+k.val]!, b632Words[0]!, b632Words[1]!, fun r => b632Words[18+r.val]!⟩
theorem b632OK : Valid A b632 := to_valid (wide := b632Words[2]!) (by decide) (by decide +kernel)
noncomputable def b633Words : Array Nat := word_file% "Words15/b633.bin"
noncomputable def b633 : Data 15 := ⟨fun k => b633Words[3+k.val]!, b633Words[0]!, b633Words[1]!, fun r => b633Words[18+r.val]!⟩
theorem b633OK : Valid A b633 := to_valid (wide := b633Words[2]!) (by decide) (by decide +kernel)
noncomputable def b634Words : Array Nat := word_file% "Words15/b634.bin"
noncomputable def b634 : Data 15 := ⟨fun k => b634Words[3+k.val]!, b634Words[0]!, b634Words[1]!, fun r => b634Words[18+r.val]!⟩
theorem b634OK : Valid A b634 := to_valid (wide := b634Words[2]!) (by decide) (by decide +kernel)
noncomputable def b635Words : Array Nat := word_file% "Words15/b635.bin"
noncomputable def b635 : Data 15 := ⟨fun k => b635Words[3+k.val]!, b635Words[0]!, b635Words[1]!, fun r => b635Words[18+r.val]!⟩
theorem b635OK : Valid A b635 := to_valid (wide := b635Words[2]!) (by decide) (by decide +kernel)
noncomputable def b636Words : Array Nat := word_file% "Words15/b636.bin"
noncomputable def b636 : Data 15 := ⟨fun k => b636Words[3+k.val]!, b636Words[0]!, b636Words[1]!, fun r => b636Words[18+r.val]!⟩
theorem b636OK : Valid A b636 := to_valid (wide := b636Words[2]!) (by decide) (by decide +kernel)
noncomputable def b637Words : Array Nat := word_file% "Words15/b637.bin"
noncomputable def b637 : Data 15 := ⟨fun k => b637Words[3+k.val]!, b637Words[0]!, b637Words[1]!, fun r => b637Words[18+r.val]!⟩
theorem b637OK : Valid A b637 := to_valid (wide := b637Words[2]!) (by decide) (by decide +kernel)
noncomputable def b638Words : Array Nat := word_file% "Words15/b638.bin"
noncomputable def b638 : Data 15 := ⟨fun k => b638Words[3+k.val]!, b638Words[0]!, b638Words[1]!, fun r => b638Words[18+r.val]!⟩
theorem b638OK : Valid A b638 := to_valid (wide := b638Words[2]!) (by decide) (by decide +kernel)
noncomputable def b639Words : Array Nat := word_file% "Words15/b639.bin"
noncomputable def b639 : Data 15 := ⟨fun k => b639Words[3+k.val]!, b639Words[0]!, b639Words[1]!, fun r => b639Words[18+r.val]!⟩
theorem b639OK : Valid A b639 := to_valid (wide := b639Words[2]!) (by decide) (by decide +kernel)
noncomputable def b640Words : Array Nat := word_file% "Words15/b640.bin"
noncomputable def b640 : Data 15 := ⟨fun k => b640Words[3+k.val]!, b640Words[0]!, b640Words[1]!, fun r => b640Words[18+r.val]!⟩
theorem b640OK : Valid A b640 := to_valid (wide := b640Words[2]!) (by decide) (by decide +kernel)
noncomputable def b641Words : Array Nat := word_file% "Words15/b641.bin"
noncomputable def b641 : Data 15 := ⟨fun k => b641Words[3+k.val]!, b641Words[0]!, b641Words[1]!, fun r => b641Words[18+r.val]!⟩
theorem b641OK : Valid A b641 := to_valid (wide := b641Words[2]!) (by decide) (by decide +kernel)
noncomputable def b642Words : Array Nat := word_file% "Words15/b642.bin"
noncomputable def b642 : Data 15 := ⟨fun k => b642Words[3+k.val]!, b642Words[0]!, b642Words[1]!, fun r => b642Words[18+r.val]!⟩
theorem b642OK : Valid A b642 := to_valid (wide := b642Words[2]!) (by decide) (by decide +kernel)
noncomputable def b643Words : Array Nat := word_file% "Words15/b643.bin"
noncomputable def b643 : Data 15 := ⟨fun k => b643Words[3+k.val]!, b643Words[0]!, b643Words[1]!, fun r => b643Words[18+r.val]!⟩
theorem b643OK : Valid A b643 := to_valid (wide := b643Words[2]!) (by decide) (by decide +kernel)
noncomputable def b644Words : Array Nat := word_file% "Words15/b644.bin"
noncomputable def b644 : Data 15 := ⟨fun k => b644Words[3+k.val]!, b644Words[0]!, b644Words[1]!, fun r => b644Words[18+r.val]!⟩
theorem b644OK : Valid A b644 := to_valid (wide := b644Words[2]!) (by decide) (by decide +kernel)
noncomputable def b645Words : Array Nat := word_file% "Words15/b645.bin"
noncomputable def b645 : Data 15 := ⟨fun k => b645Words[3+k.val]!, b645Words[0]!, b645Words[1]!, fun r => b645Words[18+r.val]!⟩
theorem b645OK : Valid A b645 := to_valid (wide := b645Words[2]!) (by decide) (by decide +kernel)
noncomputable def b646Words : Array Nat := word_file% "Words15/b646.bin"
noncomputable def b646 : Data 15 := ⟨fun k => b646Words[3+k.val]!, b646Words[0]!, b646Words[1]!, fun r => b646Words[18+r.val]!⟩
theorem b646OK : Valid A b646 := to_valid (wide := b646Words[2]!) (by decide) (by decide +kernel)
noncomputable def b647Words : Array Nat := word_file% "Words15/b647.bin"
noncomputable def b647 : Data 15 := ⟨fun k => b647Words[3+k.val]!, b647Words[0]!, b647Words[1]!, fun r => b647Words[18+r.val]!⟩
theorem b647OK : Valid A b647 := to_valid (wide := b647Words[2]!) (by decide) (by decide +kernel)
noncomputable def b648Words : Array Nat := word_file% "Words15/b648.bin"
noncomputable def b648 : Data 15 := ⟨fun k => b648Words[3+k.val]!, b648Words[0]!, b648Words[1]!, fun r => b648Words[18+r.val]!⟩
theorem b648OK : Valid A b648 := to_valid (wide := b648Words[2]!) (by decide) (by decide +kernel)
noncomputable def b649Words : Array Nat := word_file% "Words15/b649.bin"
noncomputable def b649 : Data 15 := ⟨fun k => b649Words[3+k.val]!, b649Words[0]!, b649Words[1]!, fun r => b649Words[18+r.val]!⟩
theorem b649OK : Valid A b649 := to_valid (wide := b649Words[2]!) (by decide) (by decide +kernel)
noncomputable def b650Words : Array Nat := word_file% "Words15/b650.bin"
noncomputable def b650 : Data 15 := ⟨fun k => b650Words[3+k.val]!, b650Words[0]!, b650Words[1]!, fun r => b650Words[18+r.val]!⟩
theorem b650OK : Valid A b650 := to_valid (wide := b650Words[2]!) (by decide) (by decide +kernel)
noncomputable def b651Words : Array Nat := word_file% "Words15/b651.bin"
noncomputable def b651 : Data 15 := ⟨fun k => b651Words[3+k.val]!, b651Words[0]!, b651Words[1]!, fun r => b651Words[18+r.val]!⟩
theorem b651OK : Valid A b651 := to_valid (wide := b651Words[2]!) (by decide) (by decide +kernel)
noncomputable def b652Words : Array Nat := word_file% "Words15/b652.bin"
noncomputable def b652 : Data 15 := ⟨fun k => b652Words[3+k.val]!, b652Words[0]!, b652Words[1]!, fun r => b652Words[18+r.val]!⟩
theorem b652OK : Valid A b652 := to_valid (wide := b652Words[2]!) (by decide) (by decide +kernel)
noncomputable def b653Words : Array Nat := word_file% "Words15/b653.bin"
noncomputable def b653 : Data 15 := ⟨fun k => b653Words[3+k.val]!, b653Words[0]!, b653Words[1]!, fun r => b653Words[18+r.val]!⟩
theorem b653OK : Valid A b653 := to_valid (wide := b653Words[2]!) (by decide) (by decide +kernel)
noncomputable def b654Words : Array Nat := word_file% "Words15/b654.bin"
noncomputable def b654 : Data 15 := ⟨fun k => b654Words[3+k.val]!, b654Words[0]!, b654Words[1]!, fun r => b654Words[18+r.val]!⟩
theorem b654OK : Valid A b654 := to_valid (wide := b654Words[2]!) (by decide) (by decide +kernel)
noncomputable def b655Words : Array Nat := word_file% "Words15/b655.bin"
noncomputable def b655 : Data 15 := ⟨fun k => b655Words[3+k.val]!, b655Words[0]!, b655Words[1]!, fun r => b655Words[18+r.val]!⟩
theorem b655OK : Valid A b655 := to_valid (wide := b655Words[2]!) (by decide) (by decide +kernel)
noncomputable def b656Words : Array Nat := word_file% "Words15/b656.bin"
noncomputable def b656 : Data 15 := ⟨fun k => b656Words[3+k.val]!, b656Words[0]!, b656Words[1]!, fun r => b656Words[18+r.val]!⟩
theorem b656OK : Valid A b656 := to_valid (wide := b656Words[2]!) (by decide) (by decide +kernel)
noncomputable def b657Words : Array Nat := word_file% "Words15/b657.bin"
noncomputable def b657 : Data 15 := ⟨fun k => b657Words[3+k.val]!, b657Words[0]!, b657Words[1]!, fun r => b657Words[18+r.val]!⟩
theorem b657OK : Valid A b657 := to_valid (wide := b657Words[2]!) (by decide) (by decide +kernel)
noncomputable def b658Words : Array Nat := word_file% "Words15/b658.bin"
noncomputable def b658 : Data 15 := ⟨fun k => b658Words[3+k.val]!, b658Words[0]!, b658Words[1]!, fun r => b658Words[18+r.val]!⟩
theorem b658OK : Valid A b658 := to_valid (wide := b658Words[2]!) (by decide) (by decide +kernel)
noncomputable def b659Words : Array Nat := word_file% "Words15/b659.bin"
noncomputable def b659 : Data 15 := ⟨fun k => b659Words[3+k.val]!, b659Words[0]!, b659Words[1]!, fun r => b659Words[18+r.val]!⟩
theorem b659OK : Valid A b659 := to_valid (wide := b659Words[2]!) (by decide) (by decide +kernel)
noncomputable def b660Words : Array Nat := word_file% "Words15/b660.bin"
noncomputable def b660 : Data 15 := ⟨fun k => b660Words[3+k.val]!, b660Words[0]!, b660Words[1]!, fun r => b660Words[18+r.val]!⟩
theorem b660OK : Valid A b660 := to_valid (wide := b660Words[2]!) (by decide) (by decide +kernel)
noncomputable def b661Words : Array Nat := word_file% "Words15/b661.bin"
noncomputable def b661 : Data 15 := ⟨fun k => b661Words[3+k.val]!, b661Words[0]!, b661Words[1]!, fun r => b661Words[18+r.val]!⟩
theorem b661OK : Valid A b661 := to_valid (wide := b661Words[2]!) (by decide) (by decide +kernel)
noncomputable def b662Words : Array Nat := word_file% "Words15/b662.bin"
noncomputable def b662 : Data 15 := ⟨fun k => b662Words[3+k.val]!, b662Words[0]!, b662Words[1]!, fun r => b662Words[18+r.val]!⟩
theorem b662OK : Valid A b662 := to_valid (wide := b662Words[2]!) (by decide) (by decide +kernel)
noncomputable def b663Words : Array Nat := word_file% "Words15/b663.bin"
noncomputable def b663 : Data 15 := ⟨fun k => b663Words[3+k.val]!, b663Words[0]!, b663Words[1]!, fun r => b663Words[18+r.val]!⟩
theorem b663OK : Valid A b663 := to_valid (wide := b663Words[2]!) (by decide) (by decide +kernel)
noncomputable def b664Words : Array Nat := word_file% "Words15/b664.bin"
noncomputable def b664 : Data 15 := ⟨fun k => b664Words[3+k.val]!, b664Words[0]!, b664Words[1]!, fun r => b664Words[18+r.val]!⟩
theorem b664OK : Valid A b664 := to_valid (wide := b664Words[2]!) (by decide) (by decide +kernel)
noncomputable def b665Words : Array Nat := word_file% "Words15/b665.bin"
noncomputable def b665 : Data 15 := ⟨fun k => b665Words[3+k.val]!, b665Words[0]!, b665Words[1]!, fun r => b665Words[18+r.val]!⟩
theorem b665OK : Valid A b665 := to_valid (wide := b665Words[2]!) (by decide) (by decide +kernel)
noncomputable def b666Words : Array Nat := word_file% "Words15/b666.bin"
noncomputable def b666 : Data 15 := ⟨fun k => b666Words[3+k.val]!, b666Words[0]!, b666Words[1]!, fun r => b666Words[18+r.val]!⟩
theorem b666OK : Valid A b666 := to_valid (wide := b666Words[2]!) (by decide) (by decide +kernel)
noncomputable def b667Words : Array Nat := word_file% "Words15/b667.bin"
noncomputable def b667 : Data 15 := ⟨fun k => b667Words[3+k.val]!, b667Words[0]!, b667Words[1]!, fun r => b667Words[18+r.val]!⟩
theorem b667OK : Valid A b667 := to_valid (wide := b667Words[2]!) (by decide) (by decide +kernel)
noncomputable def b668Words : Array Nat := word_file% "Words15/b668.bin"
noncomputable def b668 : Data 15 := ⟨fun k => b668Words[3+k.val]!, b668Words[0]!, b668Words[1]!, fun r => b668Words[18+r.val]!⟩
theorem b668OK : Valid A b668 := to_valid (wide := b668Words[2]!) (by decide) (by decide +kernel)
noncomputable def b669Words : Array Nat := word_file% "Words15/b669.bin"
noncomputable def b669 : Data 15 := ⟨fun k => b669Words[3+k.val]!, b669Words[0]!, b669Words[1]!, fun r => b669Words[18+r.val]!⟩
theorem b669OK : Valid A b669 := to_valid (wide := b669Words[2]!) (by decide) (by decide +kernel)
noncomputable def b670Words : Array Nat := word_file% "Words15/b670.bin"
noncomputable def b670 : Data 15 := ⟨fun k => b670Words[3+k.val]!, b670Words[0]!, b670Words[1]!, fun r => b670Words[18+r.val]!⟩
theorem b670OK : Valid A b670 := to_valid (wide := b670Words[2]!) (by decide) (by decide +kernel)
noncomputable def b671Words : Array Nat := word_file% "Words15/b671.bin"
noncomputable def b671 : Data 15 := ⟨fun k => b671Words[3+k.val]!, b671Words[0]!, b671Words[1]!, fun r => b671Words[18+r.val]!⟩
theorem b671OK : Valid A b671 := to_valid (wide := b671Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece13 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 648 then (if i < 636 then (if i < 630 then (if i < 627 then (if i < 625 then ⟨b624,b624OK⟩ else (if i < 626 then ⟨b625,b625OK⟩ else ⟨b626,b626OK⟩)) else (if i < 628 then ⟨b627,b627OK⟩ else (if i < 629 then ⟨b628,b628OK⟩ else ⟨b629,b629OK⟩))) else (if i < 633 then (if i < 631 then ⟨b630,b630OK⟩ else (if i < 632 then ⟨b631,b631OK⟩ else ⟨b632,b632OK⟩)) else (if i < 634 then ⟨b633,b633OK⟩ else (if i < 635 then ⟨b634,b634OK⟩ else ⟨b635,b635OK⟩)))) else (if i < 642 then (if i < 639 then (if i < 637 then ⟨b636,b636OK⟩ else (if i < 638 then ⟨b637,b637OK⟩ else ⟨b638,b638OK⟩)) else (if i < 640 then ⟨b639,b639OK⟩ else (if i < 641 then ⟨b640,b640OK⟩ else ⟨b641,b641OK⟩))) else (if i < 645 then (if i < 643 then ⟨b642,b642OK⟩ else (if i < 644 then ⟨b643,b643OK⟩ else ⟨b644,b644OK⟩)) else (if i < 646 then ⟨b645,b645OK⟩ else (if i < 647 then ⟨b646,b646OK⟩ else ⟨b647,b647OK⟩))))) else (if i < 660 then (if i < 654 then (if i < 651 then (if i < 649 then ⟨b648,b648OK⟩ else (if i < 650 then ⟨b649,b649OK⟩ else ⟨b650,b650OK⟩)) else (if i < 652 then ⟨b651,b651OK⟩ else (if i < 653 then ⟨b652,b652OK⟩ else ⟨b653,b653OK⟩))) else (if i < 657 then (if i < 655 then ⟨b654,b654OK⟩ else (if i < 656 then ⟨b655,b655OK⟩ else ⟨b656,b656OK⟩)) else (if i < 658 then ⟨b657,b657OK⟩ else (if i < 659 then ⟨b658,b658OK⟩ else ⟨b659,b659OK⟩)))) else (if i < 666 then (if i < 663 then (if i < 661 then ⟨b660,b660OK⟩ else (if i < 662 then ⟨b661,b661OK⟩ else ⟨b662,b662OK⟩)) else (if i < 664 then ⟨b663,b663OK⟩ else (if i < 665 then ⟨b664,b664OK⟩ else ⟨b665,b665OK⟩))) else (if i < 669 then (if i < 667 then ⟨b666,b666OK⟩ else (if i < 668 then ⟨b667,b667OK⟩ else ⟨b668,b668OK⟩)) else (if i < 670 then ⟨b669,b669OK⟩ else (if i < 671 then ⟨b670,b670OK⟩ else ⟨b671,b671OK⟩))))))
end Numerics15
