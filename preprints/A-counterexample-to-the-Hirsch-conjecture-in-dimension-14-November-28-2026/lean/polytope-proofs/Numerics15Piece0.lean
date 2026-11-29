import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b0Words : Array Nat := word_file% "Words15/b0.bin"
noncomputable def b0 : Data 15 := ⟨fun k => b0Words[3+k.val]!, b0Words[0]!, b0Words[1]!, fun r => b0Words[18+r.val]!⟩
theorem b0OK : Valid A b0 := to_valid (wide := b0Words[2]!) (by decide) (by decide +kernel)
noncomputable def b1Words : Array Nat := word_file% "Words15/b1.bin"
noncomputable def b1 : Data 15 := ⟨fun k => b1Words[3+k.val]!, b1Words[0]!, b1Words[1]!, fun r => b1Words[18+r.val]!⟩
theorem b1OK : Valid A b1 := to_valid (wide := b1Words[2]!) (by decide) (by decide +kernel)
noncomputable def b2Words : Array Nat := word_file% "Words15/b2.bin"
noncomputable def b2 : Data 15 := ⟨fun k => b2Words[3+k.val]!, b2Words[0]!, b2Words[1]!, fun r => b2Words[18+r.val]!⟩
theorem b2OK : Valid A b2 := to_valid (wide := b2Words[2]!) (by decide) (by decide +kernel)
noncomputable def b3Words : Array Nat := word_file% "Words15/b3.bin"
noncomputable def b3 : Data 15 := ⟨fun k => b3Words[3+k.val]!, b3Words[0]!, b3Words[1]!, fun r => b3Words[18+r.val]!⟩
theorem b3OK : Valid A b3 := to_valid (wide := b3Words[2]!) (by decide) (by decide +kernel)
noncomputable def b4Words : Array Nat := word_file% "Words15/b4.bin"
noncomputable def b4 : Data 15 := ⟨fun k => b4Words[3+k.val]!, b4Words[0]!, b4Words[1]!, fun r => b4Words[18+r.val]!⟩
theorem b4OK : Valid A b4 := to_valid (wide := b4Words[2]!) (by decide) (by decide +kernel)
noncomputable def b5Words : Array Nat := word_file% "Words15/b5.bin"
noncomputable def b5 : Data 15 := ⟨fun k => b5Words[3+k.val]!, b5Words[0]!, b5Words[1]!, fun r => b5Words[18+r.val]!⟩
theorem b5OK : Valid A b5 := to_valid (wide := b5Words[2]!) (by decide) (by decide +kernel)
noncomputable def b6Words : Array Nat := word_file% "Words15/b6.bin"
noncomputable def b6 : Data 15 := ⟨fun k => b6Words[3+k.val]!, b6Words[0]!, b6Words[1]!, fun r => b6Words[18+r.val]!⟩
theorem b6OK : Valid A b6 := to_valid (wide := b6Words[2]!) (by decide) (by decide +kernel)
noncomputable def b7Words : Array Nat := word_file% "Words15/b7.bin"
noncomputable def b7 : Data 15 := ⟨fun k => b7Words[3+k.val]!, b7Words[0]!, b7Words[1]!, fun r => b7Words[18+r.val]!⟩
theorem b7OK : Valid A b7 := to_valid (wide := b7Words[2]!) (by decide) (by decide +kernel)
noncomputable def b8Words : Array Nat := word_file% "Words15/b8.bin"
noncomputable def b8 : Data 15 := ⟨fun k => b8Words[3+k.val]!, b8Words[0]!, b8Words[1]!, fun r => b8Words[18+r.val]!⟩
theorem b8OK : Valid A b8 := to_valid (wide := b8Words[2]!) (by decide) (by decide +kernel)
noncomputable def b9Words : Array Nat := word_file% "Words15/b9.bin"
noncomputable def b9 : Data 15 := ⟨fun k => b9Words[3+k.val]!, b9Words[0]!, b9Words[1]!, fun r => b9Words[18+r.val]!⟩
theorem b9OK : Valid A b9 := to_valid (wide := b9Words[2]!) (by decide) (by decide +kernel)
noncomputable def b10Words : Array Nat := word_file% "Words15/b10.bin"
noncomputable def b10 : Data 15 := ⟨fun k => b10Words[3+k.val]!, b10Words[0]!, b10Words[1]!, fun r => b10Words[18+r.val]!⟩
theorem b10OK : Valid A b10 := to_valid (wide := b10Words[2]!) (by decide) (by decide +kernel)
noncomputable def b11Words : Array Nat := word_file% "Words15/b11.bin"
noncomputable def b11 : Data 15 := ⟨fun k => b11Words[3+k.val]!, b11Words[0]!, b11Words[1]!, fun r => b11Words[18+r.val]!⟩
theorem b11OK : Valid A b11 := to_valid (wide := b11Words[2]!) (by decide) (by decide +kernel)
noncomputable def b12Words : Array Nat := word_file% "Words15/b12.bin"
noncomputable def b12 : Data 15 := ⟨fun k => b12Words[3+k.val]!, b12Words[0]!, b12Words[1]!, fun r => b12Words[18+r.val]!⟩
theorem b12OK : Valid A b12 := to_valid (wide := b12Words[2]!) (by decide) (by decide +kernel)
noncomputable def b13Words : Array Nat := word_file% "Words15/b13.bin"
noncomputable def b13 : Data 15 := ⟨fun k => b13Words[3+k.val]!, b13Words[0]!, b13Words[1]!, fun r => b13Words[18+r.val]!⟩
theorem b13OK : Valid A b13 := to_valid (wide := b13Words[2]!) (by decide) (by decide +kernel)
noncomputable def b14Words : Array Nat := word_file% "Words15/b14.bin"
noncomputable def b14 : Data 15 := ⟨fun k => b14Words[3+k.val]!, b14Words[0]!, b14Words[1]!, fun r => b14Words[18+r.val]!⟩
theorem b14OK : Valid A b14 := to_valid (wide := b14Words[2]!) (by decide) (by decide +kernel)
noncomputable def b15Words : Array Nat := word_file% "Words15/b15.bin"
noncomputable def b15 : Data 15 := ⟨fun k => b15Words[3+k.val]!, b15Words[0]!, b15Words[1]!, fun r => b15Words[18+r.val]!⟩
theorem b15OK : Valid A b15 := to_valid (wide := b15Words[2]!) (by decide) (by decide +kernel)
noncomputable def b16Words : Array Nat := word_file% "Words15/b16.bin"
noncomputable def b16 : Data 15 := ⟨fun k => b16Words[3+k.val]!, b16Words[0]!, b16Words[1]!, fun r => b16Words[18+r.val]!⟩
theorem b16OK : Valid A b16 := to_valid (wide := b16Words[2]!) (by decide) (by decide +kernel)
noncomputable def b17Words : Array Nat := word_file% "Words15/b17.bin"
noncomputable def b17 : Data 15 := ⟨fun k => b17Words[3+k.val]!, b17Words[0]!, b17Words[1]!, fun r => b17Words[18+r.val]!⟩
theorem b17OK : Valid A b17 := to_valid (wide := b17Words[2]!) (by decide) (by decide +kernel)
noncomputable def b18Words : Array Nat := word_file% "Words15/b18.bin"
noncomputable def b18 : Data 15 := ⟨fun k => b18Words[3+k.val]!, b18Words[0]!, b18Words[1]!, fun r => b18Words[18+r.val]!⟩
theorem b18OK : Valid A b18 := to_valid (wide := b18Words[2]!) (by decide) (by decide +kernel)
noncomputable def b19Words : Array Nat := word_file% "Words15/b19.bin"
noncomputable def b19 : Data 15 := ⟨fun k => b19Words[3+k.val]!, b19Words[0]!, b19Words[1]!, fun r => b19Words[18+r.val]!⟩
theorem b19OK : Valid A b19 := to_valid (wide := b19Words[2]!) (by decide) (by decide +kernel)
noncomputable def b20Words : Array Nat := word_file% "Words15/b20.bin"
noncomputable def b20 : Data 15 := ⟨fun k => b20Words[3+k.val]!, b20Words[0]!, b20Words[1]!, fun r => b20Words[18+r.val]!⟩
theorem b20OK : Valid A b20 := to_valid (wide := b20Words[2]!) (by decide) (by decide +kernel)
noncomputable def b21Words : Array Nat := word_file% "Words15/b21.bin"
noncomputable def b21 : Data 15 := ⟨fun k => b21Words[3+k.val]!, b21Words[0]!, b21Words[1]!, fun r => b21Words[18+r.val]!⟩
theorem b21OK : Valid A b21 := to_valid (wide := b21Words[2]!) (by decide) (by decide +kernel)
noncomputable def b22Words : Array Nat := word_file% "Words15/b22.bin"
noncomputable def b22 : Data 15 := ⟨fun k => b22Words[3+k.val]!, b22Words[0]!, b22Words[1]!, fun r => b22Words[18+r.val]!⟩
theorem b22OK : Valid A b22 := to_valid (wide := b22Words[2]!) (by decide) (by decide +kernel)
noncomputable def b23Words : Array Nat := word_file% "Words15/b23.bin"
noncomputable def b23 : Data 15 := ⟨fun k => b23Words[3+k.val]!, b23Words[0]!, b23Words[1]!, fun r => b23Words[18+r.val]!⟩
theorem b23OK : Valid A b23 := to_valid (wide := b23Words[2]!) (by decide) (by decide +kernel)
noncomputable def b24Words : Array Nat := word_file% "Words15/b24.bin"
noncomputable def b24 : Data 15 := ⟨fun k => b24Words[3+k.val]!, b24Words[0]!, b24Words[1]!, fun r => b24Words[18+r.val]!⟩
theorem b24OK : Valid A b24 := to_valid (wide := b24Words[2]!) (by decide) (by decide +kernel)
noncomputable def b25Words : Array Nat := word_file% "Words15/b25.bin"
noncomputable def b25 : Data 15 := ⟨fun k => b25Words[3+k.val]!, b25Words[0]!, b25Words[1]!, fun r => b25Words[18+r.val]!⟩
theorem b25OK : Valid A b25 := to_valid (wide := b25Words[2]!) (by decide) (by decide +kernel)
noncomputable def b26Words : Array Nat := word_file% "Words15/b26.bin"
noncomputable def b26 : Data 15 := ⟨fun k => b26Words[3+k.val]!, b26Words[0]!, b26Words[1]!, fun r => b26Words[18+r.val]!⟩
theorem b26OK : Valid A b26 := to_valid (wide := b26Words[2]!) (by decide) (by decide +kernel)
noncomputable def b27Words : Array Nat := word_file% "Words15/b27.bin"
noncomputable def b27 : Data 15 := ⟨fun k => b27Words[3+k.val]!, b27Words[0]!, b27Words[1]!, fun r => b27Words[18+r.val]!⟩
theorem b27OK : Valid A b27 := to_valid (wide := b27Words[2]!) (by decide) (by decide +kernel)
noncomputable def b28Words : Array Nat := word_file% "Words15/b28.bin"
noncomputable def b28 : Data 15 := ⟨fun k => b28Words[3+k.val]!, b28Words[0]!, b28Words[1]!, fun r => b28Words[18+r.val]!⟩
theorem b28OK : Valid A b28 := to_valid (wide := b28Words[2]!) (by decide) (by decide +kernel)
noncomputable def b29Words : Array Nat := word_file% "Words15/b29.bin"
noncomputable def b29 : Data 15 := ⟨fun k => b29Words[3+k.val]!, b29Words[0]!, b29Words[1]!, fun r => b29Words[18+r.val]!⟩
theorem b29OK : Valid A b29 := to_valid (wide := b29Words[2]!) (by decide) (by decide +kernel)
noncomputable def b30Words : Array Nat := word_file% "Words15/b30.bin"
noncomputable def b30 : Data 15 := ⟨fun k => b30Words[3+k.val]!, b30Words[0]!, b30Words[1]!, fun r => b30Words[18+r.val]!⟩
theorem b30OK : Valid A b30 := to_valid (wide := b30Words[2]!) (by decide) (by decide +kernel)
noncomputable def b31Words : Array Nat := word_file% "Words15/b31.bin"
noncomputable def b31 : Data 15 := ⟨fun k => b31Words[3+k.val]!, b31Words[0]!, b31Words[1]!, fun r => b31Words[18+r.val]!⟩
theorem b31OK : Valid A b31 := to_valid (wide := b31Words[2]!) (by decide) (by decide +kernel)
noncomputable def b32Words : Array Nat := word_file% "Words15/b32.bin"
noncomputable def b32 : Data 15 := ⟨fun k => b32Words[3+k.val]!, b32Words[0]!, b32Words[1]!, fun r => b32Words[18+r.val]!⟩
theorem b32OK : Valid A b32 := to_valid (wide := b32Words[2]!) (by decide) (by decide +kernel)
noncomputable def b33Words : Array Nat := word_file% "Words15/b33.bin"
noncomputable def b33 : Data 15 := ⟨fun k => b33Words[3+k.val]!, b33Words[0]!, b33Words[1]!, fun r => b33Words[18+r.val]!⟩
theorem b33OK : Valid A b33 := to_valid (wide := b33Words[2]!) (by decide) (by decide +kernel)
noncomputable def b34Words : Array Nat := word_file% "Words15/b34.bin"
noncomputable def b34 : Data 15 := ⟨fun k => b34Words[3+k.val]!, b34Words[0]!, b34Words[1]!, fun r => b34Words[18+r.val]!⟩
theorem b34OK : Valid A b34 := to_valid (wide := b34Words[2]!) (by decide) (by decide +kernel)
noncomputable def b35Words : Array Nat := word_file% "Words15/b35.bin"
noncomputable def b35 : Data 15 := ⟨fun k => b35Words[3+k.val]!, b35Words[0]!, b35Words[1]!, fun r => b35Words[18+r.val]!⟩
theorem b35OK : Valid A b35 := to_valid (wide := b35Words[2]!) (by decide) (by decide +kernel)
noncomputable def b36Words : Array Nat := word_file% "Words15/b36.bin"
noncomputable def b36 : Data 15 := ⟨fun k => b36Words[3+k.val]!, b36Words[0]!, b36Words[1]!, fun r => b36Words[18+r.val]!⟩
theorem b36OK : Valid A b36 := to_valid (wide := b36Words[2]!) (by decide) (by decide +kernel)
noncomputable def b37Words : Array Nat := word_file% "Words15/b37.bin"
noncomputable def b37 : Data 15 := ⟨fun k => b37Words[3+k.val]!, b37Words[0]!, b37Words[1]!, fun r => b37Words[18+r.val]!⟩
theorem b37OK : Valid A b37 := to_valid (wide := b37Words[2]!) (by decide) (by decide +kernel)
noncomputable def b38Words : Array Nat := word_file% "Words15/b38.bin"
noncomputable def b38 : Data 15 := ⟨fun k => b38Words[3+k.val]!, b38Words[0]!, b38Words[1]!, fun r => b38Words[18+r.val]!⟩
theorem b38OK : Valid A b38 := to_valid (wide := b38Words[2]!) (by decide) (by decide +kernel)
noncomputable def b39Words : Array Nat := word_file% "Words15/b39.bin"
noncomputable def b39 : Data 15 := ⟨fun k => b39Words[3+k.val]!, b39Words[0]!, b39Words[1]!, fun r => b39Words[18+r.val]!⟩
theorem b39OK : Valid A b39 := to_valid (wide := b39Words[2]!) (by decide) (by decide +kernel)
noncomputable def b40Words : Array Nat := word_file% "Words15/b40.bin"
noncomputable def b40 : Data 15 := ⟨fun k => b40Words[3+k.val]!, b40Words[0]!, b40Words[1]!, fun r => b40Words[18+r.val]!⟩
theorem b40OK : Valid A b40 := to_valid (wide := b40Words[2]!) (by decide) (by decide +kernel)
noncomputable def b41Words : Array Nat := word_file% "Words15/b41.bin"
noncomputable def b41 : Data 15 := ⟨fun k => b41Words[3+k.val]!, b41Words[0]!, b41Words[1]!, fun r => b41Words[18+r.val]!⟩
theorem b41OK : Valid A b41 := to_valid (wide := b41Words[2]!) (by decide) (by decide +kernel)
noncomputable def b42Words : Array Nat := word_file% "Words15/b42.bin"
noncomputable def b42 : Data 15 := ⟨fun k => b42Words[3+k.val]!, b42Words[0]!, b42Words[1]!, fun r => b42Words[18+r.val]!⟩
theorem b42OK : Valid A b42 := to_valid (wide := b42Words[2]!) (by decide) (by decide +kernel)
noncomputable def b43Words : Array Nat := word_file% "Words15/b43.bin"
noncomputable def b43 : Data 15 := ⟨fun k => b43Words[3+k.val]!, b43Words[0]!, b43Words[1]!, fun r => b43Words[18+r.val]!⟩
theorem b43OK : Valid A b43 := to_valid (wide := b43Words[2]!) (by decide) (by decide +kernel)
noncomputable def b44Words : Array Nat := word_file% "Words15/b44.bin"
noncomputable def b44 : Data 15 := ⟨fun k => b44Words[3+k.val]!, b44Words[0]!, b44Words[1]!, fun r => b44Words[18+r.val]!⟩
theorem b44OK : Valid A b44 := to_valid (wide := b44Words[2]!) (by decide) (by decide +kernel)
noncomputable def b45Words : Array Nat := word_file% "Words15/b45.bin"
noncomputable def b45 : Data 15 := ⟨fun k => b45Words[3+k.val]!, b45Words[0]!, b45Words[1]!, fun r => b45Words[18+r.val]!⟩
theorem b45OK : Valid A b45 := to_valid (wide := b45Words[2]!) (by decide) (by decide +kernel)
noncomputable def b46Words : Array Nat := word_file% "Words15/b46.bin"
noncomputable def b46 : Data 15 := ⟨fun k => b46Words[3+k.val]!, b46Words[0]!, b46Words[1]!, fun r => b46Words[18+r.val]!⟩
theorem b46OK : Valid A b46 := to_valid (wide := b46Words[2]!) (by decide) (by decide +kernel)
noncomputable def b47Words : Array Nat := word_file% "Words15/b47.bin"
noncomputable def b47 : Data 15 := ⟨fun k => b47Words[3+k.val]!, b47Words[0]!, b47Words[1]!, fun r => b47Words[18+r.val]!⟩
theorem b47OK : Valid A b47 := to_valid (wide := b47Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece0 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then ⟨b0,b0OK⟩ else (if i < 2 then ⟨b1,b1OK⟩ else ⟨b2,b2OK⟩)) else (if i < 4 then ⟨b3,b3OK⟩ else (if i < 5 then ⟨b4,b4OK⟩ else ⟨b5,b5OK⟩))) else (if i < 9 then (if i < 7 then ⟨b6,b6OK⟩ else (if i < 8 then ⟨b7,b7OK⟩ else ⟨b8,b8OK⟩)) else (if i < 10 then ⟨b9,b9OK⟩ else (if i < 11 then ⟨b10,b10OK⟩ else ⟨b11,b11OK⟩)))) else (if i < 18 then (if i < 15 then (if i < 13 then ⟨b12,b12OK⟩ else (if i < 14 then ⟨b13,b13OK⟩ else ⟨b14,b14OK⟩)) else (if i < 16 then ⟨b15,b15OK⟩ else (if i < 17 then ⟨b16,b16OK⟩ else ⟨b17,b17OK⟩))) else (if i < 21 then (if i < 19 then ⟨b18,b18OK⟩ else (if i < 20 then ⟨b19,b19OK⟩ else ⟨b20,b20OK⟩)) else (if i < 22 then ⟨b21,b21OK⟩ else (if i < 23 then ⟨b22,b22OK⟩ else ⟨b23,b23OK⟩))))) else (if i < 36 then (if i < 30 then (if i < 27 then (if i < 25 then ⟨b24,b24OK⟩ else (if i < 26 then ⟨b25,b25OK⟩ else ⟨b26,b26OK⟩)) else (if i < 28 then ⟨b27,b27OK⟩ else (if i < 29 then ⟨b28,b28OK⟩ else ⟨b29,b29OK⟩))) else (if i < 33 then (if i < 31 then ⟨b30,b30OK⟩ else (if i < 32 then ⟨b31,b31OK⟩ else ⟨b32,b32OK⟩)) else (if i < 34 then ⟨b33,b33OK⟩ else (if i < 35 then ⟨b34,b34OK⟩ else ⟨b35,b35OK⟩)))) else (if i < 42 then (if i < 39 then (if i < 37 then ⟨b36,b36OK⟩ else (if i < 38 then ⟨b37,b37OK⟩ else ⟨b38,b38OK⟩)) else (if i < 40 then ⟨b39,b39OK⟩ else (if i < 41 then ⟨b40,b40OK⟩ else ⟨b41,b41OK⟩))) else (if i < 45 then (if i < 43 then ⟨b42,b42OK⟩ else (if i < 44 then ⟨b43,b43OK⟩ else ⟨b44,b44OK⟩)) else (if i < 46 then ⟨b45,b45OK⟩ else (if i < 47 then ⟨b46,b46OK⟩ else ⟨b47,b47OK⟩))))))
end Numerics15
