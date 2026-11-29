import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b720Words : Array Nat := word_file% "Words15/b720.bin"
noncomputable def b720 : Data 15 := ⟨fun k => b720Words[3+k.val]!, b720Words[0]!, b720Words[1]!, fun r => b720Words[18+r.val]!⟩
theorem b720OK : Valid A b720 := to_valid (wide := b720Words[2]!) (by decide) (by decide +kernel)
noncomputable def b721Words : Array Nat := word_file% "Words15/b721.bin"
noncomputable def b721 : Data 15 := ⟨fun k => b721Words[3+k.val]!, b721Words[0]!, b721Words[1]!, fun r => b721Words[18+r.val]!⟩
theorem b721OK : Valid A b721 := to_valid (wide := b721Words[2]!) (by decide) (by decide +kernel)
noncomputable def b722Words : Array Nat := word_file% "Words15/b722.bin"
noncomputable def b722 : Data 15 := ⟨fun k => b722Words[3+k.val]!, b722Words[0]!, b722Words[1]!, fun r => b722Words[18+r.val]!⟩
theorem b722OK : Valid A b722 := to_valid (wide := b722Words[2]!) (by decide) (by decide +kernel)
noncomputable def b723Words : Array Nat := word_file% "Words15/b723.bin"
noncomputable def b723 : Data 15 := ⟨fun k => b723Words[3+k.val]!, b723Words[0]!, b723Words[1]!, fun r => b723Words[18+r.val]!⟩
theorem b723OK : Valid A b723 := to_valid (wide := b723Words[2]!) (by decide) (by decide +kernel)
noncomputable def b724Words : Array Nat := word_file% "Words15/b724.bin"
noncomputable def b724 : Data 15 := ⟨fun k => b724Words[3+k.val]!, b724Words[0]!, b724Words[1]!, fun r => b724Words[18+r.val]!⟩
theorem b724OK : Valid A b724 := to_valid (wide := b724Words[2]!) (by decide) (by decide +kernel)
noncomputable def b725Words : Array Nat := word_file% "Words15/b725.bin"
noncomputable def b725 : Data 15 := ⟨fun k => b725Words[3+k.val]!, b725Words[0]!, b725Words[1]!, fun r => b725Words[18+r.val]!⟩
theorem b725OK : Valid A b725 := to_valid (wide := b725Words[2]!) (by decide) (by decide +kernel)
noncomputable def b726Words : Array Nat := word_file% "Words15/b726.bin"
noncomputable def b726 : Data 15 := ⟨fun k => b726Words[3+k.val]!, b726Words[0]!, b726Words[1]!, fun r => b726Words[18+r.val]!⟩
theorem b726OK : Valid A b726 := to_valid (wide := b726Words[2]!) (by decide) (by decide +kernel)
noncomputable def b727Words : Array Nat := word_file% "Words15/b727.bin"
noncomputable def b727 : Data 15 := ⟨fun k => b727Words[3+k.val]!, b727Words[0]!, b727Words[1]!, fun r => b727Words[18+r.val]!⟩
theorem b727OK : Valid A b727 := to_valid (wide := b727Words[2]!) (by decide) (by decide +kernel)
noncomputable def b728Words : Array Nat := word_file% "Words15/b728.bin"
noncomputable def b728 : Data 15 := ⟨fun k => b728Words[3+k.val]!, b728Words[0]!, b728Words[1]!, fun r => b728Words[18+r.val]!⟩
theorem b728OK : Valid A b728 := to_valid (wide := b728Words[2]!) (by decide) (by decide +kernel)
noncomputable def b729Words : Array Nat := word_file% "Words15/b729.bin"
noncomputable def b729 : Data 15 := ⟨fun k => b729Words[3+k.val]!, b729Words[0]!, b729Words[1]!, fun r => b729Words[18+r.val]!⟩
theorem b729OK : Valid A b729 := to_valid (wide := b729Words[2]!) (by decide) (by decide +kernel)
noncomputable def b730Words : Array Nat := word_file% "Words15/b730.bin"
noncomputable def b730 : Data 15 := ⟨fun k => b730Words[3+k.val]!, b730Words[0]!, b730Words[1]!, fun r => b730Words[18+r.val]!⟩
theorem b730OK : Valid A b730 := to_valid (wide := b730Words[2]!) (by decide) (by decide +kernel)
noncomputable def b731Words : Array Nat := word_file% "Words15/b731.bin"
noncomputable def b731 : Data 15 := ⟨fun k => b731Words[3+k.val]!, b731Words[0]!, b731Words[1]!, fun r => b731Words[18+r.val]!⟩
theorem b731OK : Valid A b731 := to_valid (wide := b731Words[2]!) (by decide) (by decide +kernel)
noncomputable def b732Words : Array Nat := word_file% "Words15/b732.bin"
noncomputable def b732 : Data 15 := ⟨fun k => b732Words[3+k.val]!, b732Words[0]!, b732Words[1]!, fun r => b732Words[18+r.val]!⟩
theorem b732OK : Valid A b732 := to_valid (wide := b732Words[2]!) (by decide) (by decide +kernel)
noncomputable def b733Words : Array Nat := word_file% "Words15/b733.bin"
noncomputable def b733 : Data 15 := ⟨fun k => b733Words[3+k.val]!, b733Words[0]!, b733Words[1]!, fun r => b733Words[18+r.val]!⟩
theorem b733OK : Valid A b733 := to_valid (wide := b733Words[2]!) (by decide) (by decide +kernel)
noncomputable def b734Words : Array Nat := word_file% "Words15/b734.bin"
noncomputable def b734 : Data 15 := ⟨fun k => b734Words[3+k.val]!, b734Words[0]!, b734Words[1]!, fun r => b734Words[18+r.val]!⟩
theorem b734OK : Valid A b734 := to_valid (wide := b734Words[2]!) (by decide) (by decide +kernel)
noncomputable def b735Words : Array Nat := word_file% "Words15/b735.bin"
noncomputable def b735 : Data 15 := ⟨fun k => b735Words[3+k.val]!, b735Words[0]!, b735Words[1]!, fun r => b735Words[18+r.val]!⟩
theorem b735OK : Valid A b735 := to_valid (wide := b735Words[2]!) (by decide) (by decide +kernel)
noncomputable def b736Words : Array Nat := word_file% "Words15/b736.bin"
noncomputable def b736 : Data 15 := ⟨fun k => b736Words[3+k.val]!, b736Words[0]!, b736Words[1]!, fun r => b736Words[18+r.val]!⟩
theorem b736OK : Valid A b736 := to_valid (wide := b736Words[2]!) (by decide) (by decide +kernel)
noncomputable def b737Words : Array Nat := word_file% "Words15/b737.bin"
noncomputable def b737 : Data 15 := ⟨fun k => b737Words[3+k.val]!, b737Words[0]!, b737Words[1]!, fun r => b737Words[18+r.val]!⟩
theorem b737OK : Valid A b737 := to_valid (wide := b737Words[2]!) (by decide) (by decide +kernel)
noncomputable def b738Words : Array Nat := word_file% "Words15/b738.bin"
noncomputable def b738 : Data 15 := ⟨fun k => b738Words[3+k.val]!, b738Words[0]!, b738Words[1]!, fun r => b738Words[18+r.val]!⟩
theorem b738OK : Valid A b738 := to_valid (wide := b738Words[2]!) (by decide) (by decide +kernel)
noncomputable def b739Words : Array Nat := word_file% "Words15/b739.bin"
noncomputable def b739 : Data 15 := ⟨fun k => b739Words[3+k.val]!, b739Words[0]!, b739Words[1]!, fun r => b739Words[18+r.val]!⟩
theorem b739OK : Valid A b739 := to_valid (wide := b739Words[2]!) (by decide) (by decide +kernel)
noncomputable def b740Words : Array Nat := word_file% "Words15/b740.bin"
noncomputable def b740 : Data 15 := ⟨fun k => b740Words[3+k.val]!, b740Words[0]!, b740Words[1]!, fun r => b740Words[18+r.val]!⟩
theorem b740OK : Valid A b740 := to_valid (wide := b740Words[2]!) (by decide) (by decide +kernel)
noncomputable def b741Words : Array Nat := word_file% "Words15/b741.bin"
noncomputable def b741 : Data 15 := ⟨fun k => b741Words[3+k.val]!, b741Words[0]!, b741Words[1]!, fun r => b741Words[18+r.val]!⟩
theorem b741OK : Valid A b741 := to_valid (wide := b741Words[2]!) (by decide) (by decide +kernel)
noncomputable def b742Words : Array Nat := word_file% "Words15/b742.bin"
noncomputable def b742 : Data 15 := ⟨fun k => b742Words[3+k.val]!, b742Words[0]!, b742Words[1]!, fun r => b742Words[18+r.val]!⟩
theorem b742OK : Valid A b742 := to_valid (wide := b742Words[2]!) (by decide) (by decide +kernel)
noncomputable def b743Words : Array Nat := word_file% "Words15/b743.bin"
noncomputable def b743 : Data 15 := ⟨fun k => b743Words[3+k.val]!, b743Words[0]!, b743Words[1]!, fun r => b743Words[18+r.val]!⟩
theorem b743OK : Valid A b743 := to_valid (wide := b743Words[2]!) (by decide) (by decide +kernel)
noncomputable def b744Words : Array Nat := word_file% "Words15/b744.bin"
noncomputable def b744 : Data 15 := ⟨fun k => b744Words[3+k.val]!, b744Words[0]!, b744Words[1]!, fun r => b744Words[18+r.val]!⟩
theorem b744OK : Valid A b744 := to_valid (wide := b744Words[2]!) (by decide) (by decide +kernel)
noncomputable def b745Words : Array Nat := word_file% "Words15/b745.bin"
noncomputable def b745 : Data 15 := ⟨fun k => b745Words[3+k.val]!, b745Words[0]!, b745Words[1]!, fun r => b745Words[18+r.val]!⟩
theorem b745OK : Valid A b745 := to_valid (wide := b745Words[2]!) (by decide) (by decide +kernel)
noncomputable def b746Words : Array Nat := word_file% "Words15/b746.bin"
noncomputable def b746 : Data 15 := ⟨fun k => b746Words[3+k.val]!, b746Words[0]!, b746Words[1]!, fun r => b746Words[18+r.val]!⟩
theorem b746OK : Valid A b746 := to_valid (wide := b746Words[2]!) (by decide) (by decide +kernel)
noncomputable def b747Words : Array Nat := word_file% "Words15/b747.bin"
noncomputable def b747 : Data 15 := ⟨fun k => b747Words[3+k.val]!, b747Words[0]!, b747Words[1]!, fun r => b747Words[18+r.val]!⟩
theorem b747OK : Valid A b747 := to_valid (wide := b747Words[2]!) (by decide) (by decide +kernel)
noncomputable def b748Words : Array Nat := word_file% "Words15/b748.bin"
noncomputable def b748 : Data 15 := ⟨fun k => b748Words[3+k.val]!, b748Words[0]!, b748Words[1]!, fun r => b748Words[18+r.val]!⟩
theorem b748OK : Valid A b748 := to_valid (wide := b748Words[2]!) (by decide) (by decide +kernel)
noncomputable def b749Words : Array Nat := word_file% "Words15/b749.bin"
noncomputable def b749 : Data 15 := ⟨fun k => b749Words[3+k.val]!, b749Words[0]!, b749Words[1]!, fun r => b749Words[18+r.val]!⟩
theorem b749OK : Valid A b749 := to_valid (wide := b749Words[2]!) (by decide) (by decide +kernel)
noncomputable def b750Words : Array Nat := word_file% "Words15/b750.bin"
noncomputable def b750 : Data 15 := ⟨fun k => b750Words[3+k.val]!, b750Words[0]!, b750Words[1]!, fun r => b750Words[18+r.val]!⟩
theorem b750OK : Valid A b750 := to_valid (wide := b750Words[2]!) (by decide) (by decide +kernel)
noncomputable def b751Words : Array Nat := word_file% "Words15/b751.bin"
noncomputable def b751 : Data 15 := ⟨fun k => b751Words[3+k.val]!, b751Words[0]!, b751Words[1]!, fun r => b751Words[18+r.val]!⟩
theorem b751OK : Valid A b751 := to_valid (wide := b751Words[2]!) (by decide) (by decide +kernel)
noncomputable def b752Words : Array Nat := word_file% "Words15/b752.bin"
noncomputable def b752 : Data 15 := ⟨fun k => b752Words[3+k.val]!, b752Words[0]!, b752Words[1]!, fun r => b752Words[18+r.val]!⟩
theorem b752OK : Valid A b752 := to_valid (wide := b752Words[2]!) (by decide) (by decide +kernel)
noncomputable def b753Words : Array Nat := word_file% "Words15/b753.bin"
noncomputable def b753 : Data 15 := ⟨fun k => b753Words[3+k.val]!, b753Words[0]!, b753Words[1]!, fun r => b753Words[18+r.val]!⟩
theorem b753OK : Valid A b753 := to_valid (wide := b753Words[2]!) (by decide) (by decide +kernel)
noncomputable def b754Words : Array Nat := word_file% "Words15/b754.bin"
noncomputable def b754 : Data 15 := ⟨fun k => b754Words[3+k.val]!, b754Words[0]!, b754Words[1]!, fun r => b754Words[18+r.val]!⟩
theorem b754OK : Valid A b754 := to_valid (wide := b754Words[2]!) (by decide) (by decide +kernel)
noncomputable def b755Words : Array Nat := word_file% "Words15/b755.bin"
noncomputable def b755 : Data 15 := ⟨fun k => b755Words[3+k.val]!, b755Words[0]!, b755Words[1]!, fun r => b755Words[18+r.val]!⟩
theorem b755OK : Valid A b755 := to_valid (wide := b755Words[2]!) (by decide) (by decide +kernel)
noncomputable def b756Words : Array Nat := word_file% "Words15/b756.bin"
noncomputable def b756 : Data 15 := ⟨fun k => b756Words[3+k.val]!, b756Words[0]!, b756Words[1]!, fun r => b756Words[18+r.val]!⟩
theorem b756OK : Valid A b756 := to_valid (wide := b756Words[2]!) (by decide) (by decide +kernel)
noncomputable def b757Words : Array Nat := word_file% "Words15/b757.bin"
noncomputable def b757 : Data 15 := ⟨fun k => b757Words[3+k.val]!, b757Words[0]!, b757Words[1]!, fun r => b757Words[18+r.val]!⟩
theorem b757OK : Valid A b757 := to_valid (wide := b757Words[2]!) (by decide) (by decide +kernel)
noncomputable def b758Words : Array Nat := word_file% "Words15/b758.bin"
noncomputable def b758 : Data 15 := ⟨fun k => b758Words[3+k.val]!, b758Words[0]!, b758Words[1]!, fun r => b758Words[18+r.val]!⟩
theorem b758OK : Valid A b758 := to_valid (wide := b758Words[2]!) (by decide) (by decide +kernel)
noncomputable def b759Words : Array Nat := word_file% "Words15/b759.bin"
noncomputable def b759 : Data 15 := ⟨fun k => b759Words[3+k.val]!, b759Words[0]!, b759Words[1]!, fun r => b759Words[18+r.val]!⟩
theorem b759OK : Valid A b759 := to_valid (wide := b759Words[2]!) (by decide) (by decide +kernel)
noncomputable def b760Words : Array Nat := word_file% "Words15/b760.bin"
noncomputable def b760 : Data 15 := ⟨fun k => b760Words[3+k.val]!, b760Words[0]!, b760Words[1]!, fun r => b760Words[18+r.val]!⟩
theorem b760OK : Valid A b760 := to_valid (wide := b760Words[2]!) (by decide) (by decide +kernel)
noncomputable def b761Words : Array Nat := word_file% "Words15/b761.bin"
noncomputable def b761 : Data 15 := ⟨fun k => b761Words[3+k.val]!, b761Words[0]!, b761Words[1]!, fun r => b761Words[18+r.val]!⟩
theorem b761OK : Valid A b761 := to_valid (wide := b761Words[2]!) (by decide) (by decide +kernel)
noncomputable def b762Words : Array Nat := word_file% "Words15/b762.bin"
noncomputable def b762 : Data 15 := ⟨fun k => b762Words[3+k.val]!, b762Words[0]!, b762Words[1]!, fun r => b762Words[18+r.val]!⟩
theorem b762OK : Valid A b762 := to_valid (wide := b762Words[2]!) (by decide) (by decide +kernel)
noncomputable def b763Words : Array Nat := word_file% "Words15/b763.bin"
noncomputable def b763 : Data 15 := ⟨fun k => b763Words[3+k.val]!, b763Words[0]!, b763Words[1]!, fun r => b763Words[18+r.val]!⟩
theorem b763OK : Valid A b763 := to_valid (wide := b763Words[2]!) (by decide) (by decide +kernel)
noncomputable def b764Words : Array Nat := word_file% "Words15/b764.bin"
noncomputable def b764 : Data 15 := ⟨fun k => b764Words[3+k.val]!, b764Words[0]!, b764Words[1]!, fun r => b764Words[18+r.val]!⟩
theorem b764OK : Valid A b764 := to_valid (wide := b764Words[2]!) (by decide) (by decide +kernel)
noncomputable def b765Words : Array Nat := word_file% "Words15/b765.bin"
noncomputable def b765 : Data 15 := ⟨fun k => b765Words[3+k.val]!, b765Words[0]!, b765Words[1]!, fun r => b765Words[18+r.val]!⟩
theorem b765OK : Valid A b765 := to_valid (wide := b765Words[2]!) (by decide) (by decide +kernel)
noncomputable def b766Words : Array Nat := word_file% "Words15/b766.bin"
noncomputable def b766 : Data 15 := ⟨fun k => b766Words[3+k.val]!, b766Words[0]!, b766Words[1]!, fun r => b766Words[18+r.val]!⟩
theorem b766OK : Valid A b766 := to_valid (wide := b766Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece15 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 743 then (if i < 731 then (if i < 725 then (if i < 722 then (if i < 721 then ⟨b720,b720OK⟩ else ⟨b721,b721OK⟩) else (if i < 723 then ⟨b722,b722OK⟩ else (if i < 724 then ⟨b723,b723OK⟩ else ⟨b724,b724OK⟩))) else (if i < 728 then (if i < 726 then ⟨b725,b725OK⟩ else (if i < 727 then ⟨b726,b726OK⟩ else ⟨b727,b727OK⟩)) else (if i < 729 then ⟨b728,b728OK⟩ else (if i < 730 then ⟨b729,b729OK⟩ else ⟨b730,b730OK⟩)))) else (if i < 737 then (if i < 734 then (if i < 732 then ⟨b731,b731OK⟩ else (if i < 733 then ⟨b732,b732OK⟩ else ⟨b733,b733OK⟩)) else (if i < 735 then ⟨b734,b734OK⟩ else (if i < 736 then ⟨b735,b735OK⟩ else ⟨b736,b736OK⟩))) else (if i < 740 then (if i < 738 then ⟨b737,b737OK⟩ else (if i < 739 then ⟨b738,b738OK⟩ else ⟨b739,b739OK⟩)) else (if i < 741 then ⟨b740,b740OK⟩ else (if i < 742 then ⟨b741,b741OK⟩ else ⟨b742,b742OK⟩))))) else (if i < 755 then (if i < 749 then (if i < 746 then (if i < 744 then ⟨b743,b743OK⟩ else (if i < 745 then ⟨b744,b744OK⟩ else ⟨b745,b745OK⟩)) else (if i < 747 then ⟨b746,b746OK⟩ else (if i < 748 then ⟨b747,b747OK⟩ else ⟨b748,b748OK⟩))) else (if i < 752 then (if i < 750 then ⟨b749,b749OK⟩ else (if i < 751 then ⟨b750,b750OK⟩ else ⟨b751,b751OK⟩)) else (if i < 753 then ⟨b752,b752OK⟩ else (if i < 754 then ⟨b753,b753OK⟩ else ⟨b754,b754OK⟩)))) else (if i < 761 then (if i < 758 then (if i < 756 then ⟨b755,b755OK⟩ else (if i < 757 then ⟨b756,b756OK⟩ else ⟨b757,b757OK⟩)) else (if i < 759 then ⟨b758,b758OK⟩ else (if i < 760 then ⟨b759,b759OK⟩ else ⟨b760,b760OK⟩))) else (if i < 764 then (if i < 762 then ⟨b761,b761OK⟩ else (if i < 763 then ⟨b762,b762OK⟩ else ⟨b763,b763OK⟩)) else (if i < 765 then ⟨b764,b764OK⟩ else (if i < 766 then ⟨b765,b765OK⟩ else ⟨b766,b766OK⟩))))))
end Numerics15
