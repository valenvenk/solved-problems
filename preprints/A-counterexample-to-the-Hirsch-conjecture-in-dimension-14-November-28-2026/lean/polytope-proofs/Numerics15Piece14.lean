import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b672Words : Array Nat := word_file% "Words15/b672.bin"
noncomputable def b672 : Data 15 := ⟨fun k => b672Words[3+k.val]!, b672Words[0]!, b672Words[1]!, fun r => b672Words[18+r.val]!⟩
theorem b672OK : Valid A b672 := to_valid (wide := b672Words[2]!) (by decide) (by decide +kernel)
noncomputable def b673Words : Array Nat := word_file% "Words15/b673.bin"
noncomputable def b673 : Data 15 := ⟨fun k => b673Words[3+k.val]!, b673Words[0]!, b673Words[1]!, fun r => b673Words[18+r.val]!⟩
theorem b673OK : Valid A b673 := to_valid (wide := b673Words[2]!) (by decide) (by decide +kernel)
noncomputable def b674Words : Array Nat := word_file% "Words15/b674.bin"
noncomputable def b674 : Data 15 := ⟨fun k => b674Words[3+k.val]!, b674Words[0]!, b674Words[1]!, fun r => b674Words[18+r.val]!⟩
theorem b674OK : Valid A b674 := to_valid (wide := b674Words[2]!) (by decide) (by decide +kernel)
noncomputable def b675Words : Array Nat := word_file% "Words15/b675.bin"
noncomputable def b675 : Data 15 := ⟨fun k => b675Words[3+k.val]!, b675Words[0]!, b675Words[1]!, fun r => b675Words[18+r.val]!⟩
theorem b675OK : Valid A b675 := to_valid (wide := b675Words[2]!) (by decide) (by decide +kernel)
noncomputable def b676Words : Array Nat := word_file% "Words15/b676.bin"
noncomputable def b676 : Data 15 := ⟨fun k => b676Words[3+k.val]!, b676Words[0]!, b676Words[1]!, fun r => b676Words[18+r.val]!⟩
theorem b676OK : Valid A b676 := to_valid (wide := b676Words[2]!) (by decide) (by decide +kernel)
noncomputable def b677Words : Array Nat := word_file% "Words15/b677.bin"
noncomputable def b677 : Data 15 := ⟨fun k => b677Words[3+k.val]!, b677Words[0]!, b677Words[1]!, fun r => b677Words[18+r.val]!⟩
theorem b677OK : Valid A b677 := to_valid (wide := b677Words[2]!) (by decide) (by decide +kernel)
noncomputable def b678Words : Array Nat := word_file% "Words15/b678.bin"
noncomputable def b678 : Data 15 := ⟨fun k => b678Words[3+k.val]!, b678Words[0]!, b678Words[1]!, fun r => b678Words[18+r.val]!⟩
theorem b678OK : Valid A b678 := to_valid (wide := b678Words[2]!) (by decide) (by decide +kernel)
noncomputable def b679Words : Array Nat := word_file% "Words15/b679.bin"
noncomputable def b679 : Data 15 := ⟨fun k => b679Words[3+k.val]!, b679Words[0]!, b679Words[1]!, fun r => b679Words[18+r.val]!⟩
theorem b679OK : Valid A b679 := to_valid (wide := b679Words[2]!) (by decide) (by decide +kernel)
noncomputable def b680Words : Array Nat := word_file% "Words15/b680.bin"
noncomputable def b680 : Data 15 := ⟨fun k => b680Words[3+k.val]!, b680Words[0]!, b680Words[1]!, fun r => b680Words[18+r.val]!⟩
theorem b680OK : Valid A b680 := to_valid (wide := b680Words[2]!) (by decide) (by decide +kernel)
noncomputable def b681Words : Array Nat := word_file% "Words15/b681.bin"
noncomputable def b681 : Data 15 := ⟨fun k => b681Words[3+k.val]!, b681Words[0]!, b681Words[1]!, fun r => b681Words[18+r.val]!⟩
theorem b681OK : Valid A b681 := to_valid (wide := b681Words[2]!) (by decide) (by decide +kernel)
noncomputable def b682Words : Array Nat := word_file% "Words15/b682.bin"
noncomputable def b682 : Data 15 := ⟨fun k => b682Words[3+k.val]!, b682Words[0]!, b682Words[1]!, fun r => b682Words[18+r.val]!⟩
theorem b682OK : Valid A b682 := to_valid (wide := b682Words[2]!) (by decide) (by decide +kernel)
noncomputable def b683Words : Array Nat := word_file% "Words15/b683.bin"
noncomputable def b683 : Data 15 := ⟨fun k => b683Words[3+k.val]!, b683Words[0]!, b683Words[1]!, fun r => b683Words[18+r.val]!⟩
theorem b683OK : Valid A b683 := to_valid (wide := b683Words[2]!) (by decide) (by decide +kernel)
noncomputable def b684Words : Array Nat := word_file% "Words15/b684.bin"
noncomputable def b684 : Data 15 := ⟨fun k => b684Words[3+k.val]!, b684Words[0]!, b684Words[1]!, fun r => b684Words[18+r.val]!⟩
theorem b684OK : Valid A b684 := to_valid (wide := b684Words[2]!) (by decide) (by decide +kernel)
noncomputable def b685Words : Array Nat := word_file% "Words15/b685.bin"
noncomputable def b685 : Data 15 := ⟨fun k => b685Words[3+k.val]!, b685Words[0]!, b685Words[1]!, fun r => b685Words[18+r.val]!⟩
theorem b685OK : Valid A b685 := to_valid (wide := b685Words[2]!) (by decide) (by decide +kernel)
noncomputable def b686Words : Array Nat := word_file% "Words15/b686.bin"
noncomputable def b686 : Data 15 := ⟨fun k => b686Words[3+k.val]!, b686Words[0]!, b686Words[1]!, fun r => b686Words[18+r.val]!⟩
theorem b686OK : Valid A b686 := to_valid (wide := b686Words[2]!) (by decide) (by decide +kernel)
noncomputable def b687Words : Array Nat := word_file% "Words15/b687.bin"
noncomputable def b687 : Data 15 := ⟨fun k => b687Words[3+k.val]!, b687Words[0]!, b687Words[1]!, fun r => b687Words[18+r.val]!⟩
theorem b687OK : Valid A b687 := to_valid (wide := b687Words[2]!) (by decide) (by decide +kernel)
noncomputable def b688Words : Array Nat := word_file% "Words15/b688.bin"
noncomputable def b688 : Data 15 := ⟨fun k => b688Words[3+k.val]!, b688Words[0]!, b688Words[1]!, fun r => b688Words[18+r.val]!⟩
theorem b688OK : Valid A b688 := to_valid (wide := b688Words[2]!) (by decide) (by decide +kernel)
noncomputable def b689Words : Array Nat := word_file% "Words15/b689.bin"
noncomputable def b689 : Data 15 := ⟨fun k => b689Words[3+k.val]!, b689Words[0]!, b689Words[1]!, fun r => b689Words[18+r.val]!⟩
theorem b689OK : Valid A b689 := to_valid (wide := b689Words[2]!) (by decide) (by decide +kernel)
noncomputable def b690Words : Array Nat := word_file% "Words15/b690.bin"
noncomputable def b690 : Data 15 := ⟨fun k => b690Words[3+k.val]!, b690Words[0]!, b690Words[1]!, fun r => b690Words[18+r.val]!⟩
theorem b690OK : Valid A b690 := to_valid (wide := b690Words[2]!) (by decide) (by decide +kernel)
noncomputable def b691Words : Array Nat := word_file% "Words15/b691.bin"
noncomputable def b691 : Data 15 := ⟨fun k => b691Words[3+k.val]!, b691Words[0]!, b691Words[1]!, fun r => b691Words[18+r.val]!⟩
theorem b691OK : Valid A b691 := to_valid (wide := b691Words[2]!) (by decide) (by decide +kernel)
noncomputable def b692Words : Array Nat := word_file% "Words15/b692.bin"
noncomputable def b692 : Data 15 := ⟨fun k => b692Words[3+k.val]!, b692Words[0]!, b692Words[1]!, fun r => b692Words[18+r.val]!⟩
theorem b692OK : Valid A b692 := to_valid (wide := b692Words[2]!) (by decide) (by decide +kernel)
noncomputable def b693Words : Array Nat := word_file% "Words15/b693.bin"
noncomputable def b693 : Data 15 := ⟨fun k => b693Words[3+k.val]!, b693Words[0]!, b693Words[1]!, fun r => b693Words[18+r.val]!⟩
theorem b693OK : Valid A b693 := to_valid (wide := b693Words[2]!) (by decide) (by decide +kernel)
noncomputable def b694Words : Array Nat := word_file% "Words15/b694.bin"
noncomputable def b694 : Data 15 := ⟨fun k => b694Words[3+k.val]!, b694Words[0]!, b694Words[1]!, fun r => b694Words[18+r.val]!⟩
theorem b694OK : Valid A b694 := to_valid (wide := b694Words[2]!) (by decide) (by decide +kernel)
noncomputable def b695Words : Array Nat := word_file% "Words15/b695.bin"
noncomputable def b695 : Data 15 := ⟨fun k => b695Words[3+k.val]!, b695Words[0]!, b695Words[1]!, fun r => b695Words[18+r.val]!⟩
theorem b695OK : Valid A b695 := to_valid (wide := b695Words[2]!) (by decide) (by decide +kernel)
noncomputable def b696Words : Array Nat := word_file% "Words15/b696.bin"
noncomputable def b696 : Data 15 := ⟨fun k => b696Words[3+k.val]!, b696Words[0]!, b696Words[1]!, fun r => b696Words[18+r.val]!⟩
theorem b696OK : Valid A b696 := to_valid (wide := b696Words[2]!) (by decide) (by decide +kernel)
noncomputable def b697Words : Array Nat := word_file% "Words15/b697.bin"
noncomputable def b697 : Data 15 := ⟨fun k => b697Words[3+k.val]!, b697Words[0]!, b697Words[1]!, fun r => b697Words[18+r.val]!⟩
theorem b697OK : Valid A b697 := to_valid (wide := b697Words[2]!) (by decide) (by decide +kernel)
noncomputable def b698Words : Array Nat := word_file% "Words15/b698.bin"
noncomputable def b698 : Data 15 := ⟨fun k => b698Words[3+k.val]!, b698Words[0]!, b698Words[1]!, fun r => b698Words[18+r.val]!⟩
theorem b698OK : Valid A b698 := to_valid (wide := b698Words[2]!) (by decide) (by decide +kernel)
noncomputable def b699Words : Array Nat := word_file% "Words15/b699.bin"
noncomputable def b699 : Data 15 := ⟨fun k => b699Words[3+k.val]!, b699Words[0]!, b699Words[1]!, fun r => b699Words[18+r.val]!⟩
theorem b699OK : Valid A b699 := to_valid (wide := b699Words[2]!) (by decide) (by decide +kernel)
noncomputable def b700Words : Array Nat := word_file% "Words15/b700.bin"
noncomputable def b700 : Data 15 := ⟨fun k => b700Words[3+k.val]!, b700Words[0]!, b700Words[1]!, fun r => b700Words[18+r.val]!⟩
theorem b700OK : Valid A b700 := to_valid (wide := b700Words[2]!) (by decide) (by decide +kernel)
noncomputable def b701Words : Array Nat := word_file% "Words15/b701.bin"
noncomputable def b701 : Data 15 := ⟨fun k => b701Words[3+k.val]!, b701Words[0]!, b701Words[1]!, fun r => b701Words[18+r.val]!⟩
theorem b701OK : Valid A b701 := to_valid (wide := b701Words[2]!) (by decide) (by decide +kernel)
noncomputable def b702Words : Array Nat := word_file% "Words15/b702.bin"
noncomputable def b702 : Data 15 := ⟨fun k => b702Words[3+k.val]!, b702Words[0]!, b702Words[1]!, fun r => b702Words[18+r.val]!⟩
theorem b702OK : Valid A b702 := to_valid (wide := b702Words[2]!) (by decide) (by decide +kernel)
noncomputable def b703Words : Array Nat := word_file% "Words15/b703.bin"
noncomputable def b703 : Data 15 := ⟨fun k => b703Words[3+k.val]!, b703Words[0]!, b703Words[1]!, fun r => b703Words[18+r.val]!⟩
theorem b703OK : Valid A b703 := to_valid (wide := b703Words[2]!) (by decide) (by decide +kernel)
noncomputable def b704Words : Array Nat := word_file% "Words15/b704.bin"
noncomputable def b704 : Data 15 := ⟨fun k => b704Words[3+k.val]!, b704Words[0]!, b704Words[1]!, fun r => b704Words[18+r.val]!⟩
theorem b704OK : Valid A b704 := to_valid (wide := b704Words[2]!) (by decide) (by decide +kernel)
noncomputable def b705Words : Array Nat := word_file% "Words15/b705.bin"
noncomputable def b705 : Data 15 := ⟨fun k => b705Words[3+k.val]!, b705Words[0]!, b705Words[1]!, fun r => b705Words[18+r.val]!⟩
theorem b705OK : Valid A b705 := to_valid (wide := b705Words[2]!) (by decide) (by decide +kernel)
noncomputable def b706Words : Array Nat := word_file% "Words15/b706.bin"
noncomputable def b706 : Data 15 := ⟨fun k => b706Words[3+k.val]!, b706Words[0]!, b706Words[1]!, fun r => b706Words[18+r.val]!⟩
theorem b706OK : Valid A b706 := to_valid (wide := b706Words[2]!) (by decide) (by decide +kernel)
noncomputable def b707Words : Array Nat := word_file% "Words15/b707.bin"
noncomputable def b707 : Data 15 := ⟨fun k => b707Words[3+k.val]!, b707Words[0]!, b707Words[1]!, fun r => b707Words[18+r.val]!⟩
theorem b707OK : Valid A b707 := to_valid (wide := b707Words[2]!) (by decide) (by decide +kernel)
noncomputable def b708Words : Array Nat := word_file% "Words15/b708.bin"
noncomputable def b708 : Data 15 := ⟨fun k => b708Words[3+k.val]!, b708Words[0]!, b708Words[1]!, fun r => b708Words[18+r.val]!⟩
theorem b708OK : Valid A b708 := to_valid (wide := b708Words[2]!) (by decide) (by decide +kernel)
noncomputable def b709Words : Array Nat := word_file% "Words15/b709.bin"
noncomputable def b709 : Data 15 := ⟨fun k => b709Words[3+k.val]!, b709Words[0]!, b709Words[1]!, fun r => b709Words[18+r.val]!⟩
theorem b709OK : Valid A b709 := to_valid (wide := b709Words[2]!) (by decide) (by decide +kernel)
noncomputable def b710Words : Array Nat := word_file% "Words15/b710.bin"
noncomputable def b710 : Data 15 := ⟨fun k => b710Words[3+k.val]!, b710Words[0]!, b710Words[1]!, fun r => b710Words[18+r.val]!⟩
theorem b710OK : Valid A b710 := to_valid (wide := b710Words[2]!) (by decide) (by decide +kernel)
noncomputable def b711Words : Array Nat := word_file% "Words15/b711.bin"
noncomputable def b711 : Data 15 := ⟨fun k => b711Words[3+k.val]!, b711Words[0]!, b711Words[1]!, fun r => b711Words[18+r.val]!⟩
theorem b711OK : Valid A b711 := to_valid (wide := b711Words[2]!) (by decide) (by decide +kernel)
noncomputable def b712Words : Array Nat := word_file% "Words15/b712.bin"
noncomputable def b712 : Data 15 := ⟨fun k => b712Words[3+k.val]!, b712Words[0]!, b712Words[1]!, fun r => b712Words[18+r.val]!⟩
theorem b712OK : Valid A b712 := to_valid (wide := b712Words[2]!) (by decide) (by decide +kernel)
noncomputable def b713Words : Array Nat := word_file% "Words15/b713.bin"
noncomputable def b713 : Data 15 := ⟨fun k => b713Words[3+k.val]!, b713Words[0]!, b713Words[1]!, fun r => b713Words[18+r.val]!⟩
theorem b713OK : Valid A b713 := to_valid (wide := b713Words[2]!) (by decide) (by decide +kernel)
noncomputable def b714Words : Array Nat := word_file% "Words15/b714.bin"
noncomputable def b714 : Data 15 := ⟨fun k => b714Words[3+k.val]!, b714Words[0]!, b714Words[1]!, fun r => b714Words[18+r.val]!⟩
theorem b714OK : Valid A b714 := to_valid (wide := b714Words[2]!) (by decide) (by decide +kernel)
noncomputable def b715Words : Array Nat := word_file% "Words15/b715.bin"
noncomputable def b715 : Data 15 := ⟨fun k => b715Words[3+k.val]!, b715Words[0]!, b715Words[1]!, fun r => b715Words[18+r.val]!⟩
theorem b715OK : Valid A b715 := to_valid (wide := b715Words[2]!) (by decide) (by decide +kernel)
noncomputable def b716Words : Array Nat := word_file% "Words15/b716.bin"
noncomputable def b716 : Data 15 := ⟨fun k => b716Words[3+k.val]!, b716Words[0]!, b716Words[1]!, fun r => b716Words[18+r.val]!⟩
theorem b716OK : Valid A b716 := to_valid (wide := b716Words[2]!) (by decide) (by decide +kernel)
noncomputable def b717Words : Array Nat := word_file% "Words15/b717.bin"
noncomputable def b717 : Data 15 := ⟨fun k => b717Words[3+k.val]!, b717Words[0]!, b717Words[1]!, fun r => b717Words[18+r.val]!⟩
theorem b717OK : Valid A b717 := to_valid (wide := b717Words[2]!) (by decide) (by decide +kernel)
noncomputable def b718Words : Array Nat := word_file% "Words15/b718.bin"
noncomputable def b718 : Data 15 := ⟨fun k => b718Words[3+k.val]!, b718Words[0]!, b718Words[1]!, fun r => b718Words[18+r.val]!⟩
theorem b718OK : Valid A b718 := to_valid (wide := b718Words[2]!) (by decide) (by decide +kernel)
noncomputable def b719Words : Array Nat := word_file% "Words15/b719.bin"
noncomputable def b719 : Data 15 := ⟨fun k => b719Words[3+k.val]!, b719Words[0]!, b719Words[1]!, fun r => b719Words[18+r.val]!⟩
theorem b719OK : Valid A b719 := to_valid (wide := b719Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece14 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 696 then (if i < 684 then (if i < 678 then (if i < 675 then (if i < 673 then ⟨b672,b672OK⟩ else (if i < 674 then ⟨b673,b673OK⟩ else ⟨b674,b674OK⟩)) else (if i < 676 then ⟨b675,b675OK⟩ else (if i < 677 then ⟨b676,b676OK⟩ else ⟨b677,b677OK⟩))) else (if i < 681 then (if i < 679 then ⟨b678,b678OK⟩ else (if i < 680 then ⟨b679,b679OK⟩ else ⟨b680,b680OK⟩)) else (if i < 682 then ⟨b681,b681OK⟩ else (if i < 683 then ⟨b682,b682OK⟩ else ⟨b683,b683OK⟩)))) else (if i < 690 then (if i < 687 then (if i < 685 then ⟨b684,b684OK⟩ else (if i < 686 then ⟨b685,b685OK⟩ else ⟨b686,b686OK⟩)) else (if i < 688 then ⟨b687,b687OK⟩ else (if i < 689 then ⟨b688,b688OK⟩ else ⟨b689,b689OK⟩))) else (if i < 693 then (if i < 691 then ⟨b690,b690OK⟩ else (if i < 692 then ⟨b691,b691OK⟩ else ⟨b692,b692OK⟩)) else (if i < 694 then ⟨b693,b693OK⟩ else (if i < 695 then ⟨b694,b694OK⟩ else ⟨b695,b695OK⟩))))) else (if i < 708 then (if i < 702 then (if i < 699 then (if i < 697 then ⟨b696,b696OK⟩ else (if i < 698 then ⟨b697,b697OK⟩ else ⟨b698,b698OK⟩)) else (if i < 700 then ⟨b699,b699OK⟩ else (if i < 701 then ⟨b700,b700OK⟩ else ⟨b701,b701OK⟩))) else (if i < 705 then (if i < 703 then ⟨b702,b702OK⟩ else (if i < 704 then ⟨b703,b703OK⟩ else ⟨b704,b704OK⟩)) else (if i < 706 then ⟨b705,b705OK⟩ else (if i < 707 then ⟨b706,b706OK⟩ else ⟨b707,b707OK⟩)))) else (if i < 714 then (if i < 711 then (if i < 709 then ⟨b708,b708OK⟩ else (if i < 710 then ⟨b709,b709OK⟩ else ⟨b710,b710OK⟩)) else (if i < 712 then ⟨b711,b711OK⟩ else (if i < 713 then ⟨b712,b712OK⟩ else ⟨b713,b713OK⟩))) else (if i < 717 then (if i < 715 then ⟨b714,b714OK⟩ else (if i < 716 then ⟨b715,b715OK⟩ else ⟨b716,b716OK⟩)) else (if i < 718 then ⟨b717,b717OK⟩ else (if i < 719 then ⟨b718,b718OK⟩ else ⟨b719,b719OK⟩))))))
end Numerics15
