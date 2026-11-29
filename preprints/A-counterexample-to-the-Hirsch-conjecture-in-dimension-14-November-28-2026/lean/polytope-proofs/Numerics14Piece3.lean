import Numerics14Base
import Fast
import WordFile
open Columns Packed
namespace Numerics14
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b144Words : Array Nat := word_file% "Words14/b144.bin"
noncomputable def b144 : Data 14 := ⟨fun k => b144Words[3+k.val]!, b144Words[0]!, b144Words[1]!, fun r => b144Words[17+r.val]!⟩
theorem b144OK : Valid A b144 := to_valid (wide := b144Words[2]!) (by decide) (by decide +kernel)
noncomputable def b145Words : Array Nat := word_file% "Words14/b145.bin"
noncomputable def b145 : Data 14 := ⟨fun k => b145Words[3+k.val]!, b145Words[0]!, b145Words[1]!, fun r => b145Words[17+r.val]!⟩
theorem b145OK : Valid A b145 := to_valid (wide := b145Words[2]!) (by decide) (by decide +kernel)
noncomputable def b146Words : Array Nat := word_file% "Words14/b146.bin"
noncomputable def b146 : Data 14 := ⟨fun k => b146Words[3+k.val]!, b146Words[0]!, b146Words[1]!, fun r => b146Words[17+r.val]!⟩
theorem b146OK : Valid A b146 := to_valid (wide := b146Words[2]!) (by decide) (by decide +kernel)
noncomputable def b147Words : Array Nat := word_file% "Words14/b147.bin"
noncomputable def b147 : Data 14 := ⟨fun k => b147Words[3+k.val]!, b147Words[0]!, b147Words[1]!, fun r => b147Words[17+r.val]!⟩
theorem b147OK : Valid A b147 := to_valid (wide := b147Words[2]!) (by decide) (by decide +kernel)
noncomputable def b148Words : Array Nat := word_file% "Words14/b148.bin"
noncomputable def b148 : Data 14 := ⟨fun k => b148Words[3+k.val]!, b148Words[0]!, b148Words[1]!, fun r => b148Words[17+r.val]!⟩
theorem b148OK : Valid A b148 := to_valid (wide := b148Words[2]!) (by decide) (by decide +kernel)
noncomputable def b149Words : Array Nat := word_file% "Words14/b149.bin"
noncomputable def b149 : Data 14 := ⟨fun k => b149Words[3+k.val]!, b149Words[0]!, b149Words[1]!, fun r => b149Words[17+r.val]!⟩
theorem b149OK : Valid A b149 := to_valid (wide := b149Words[2]!) (by decide) (by decide +kernel)
noncomputable def b150Words : Array Nat := word_file% "Words14/b150.bin"
noncomputable def b150 : Data 14 := ⟨fun k => b150Words[3+k.val]!, b150Words[0]!, b150Words[1]!, fun r => b150Words[17+r.val]!⟩
theorem b150OK : Valid A b150 := to_valid (wide := b150Words[2]!) (by decide) (by decide +kernel)
noncomputable def b151Words : Array Nat := word_file% "Words14/b151.bin"
noncomputable def b151 : Data 14 := ⟨fun k => b151Words[3+k.val]!, b151Words[0]!, b151Words[1]!, fun r => b151Words[17+r.val]!⟩
theorem b151OK : Valid A b151 := to_valid (wide := b151Words[2]!) (by decide) (by decide +kernel)
noncomputable def b152Words : Array Nat := word_file% "Words14/b152.bin"
noncomputable def b152 : Data 14 := ⟨fun k => b152Words[3+k.val]!, b152Words[0]!, b152Words[1]!, fun r => b152Words[17+r.val]!⟩
theorem b152OK : Valid A b152 := to_valid (wide := b152Words[2]!) (by decide) (by decide +kernel)
noncomputable def b153Words : Array Nat := word_file% "Words14/b153.bin"
noncomputable def b153 : Data 14 := ⟨fun k => b153Words[3+k.val]!, b153Words[0]!, b153Words[1]!, fun r => b153Words[17+r.val]!⟩
theorem b153OK : Valid A b153 := to_valid (wide := b153Words[2]!) (by decide) (by decide +kernel)
noncomputable def b154Words : Array Nat := word_file% "Words14/b154.bin"
noncomputable def b154 : Data 14 := ⟨fun k => b154Words[3+k.val]!, b154Words[0]!, b154Words[1]!, fun r => b154Words[17+r.val]!⟩
theorem b154OK : Valid A b154 := to_valid (wide := b154Words[2]!) (by decide) (by decide +kernel)
noncomputable def b155Words : Array Nat := word_file% "Words14/b155.bin"
noncomputable def b155 : Data 14 := ⟨fun k => b155Words[3+k.val]!, b155Words[0]!, b155Words[1]!, fun r => b155Words[17+r.val]!⟩
theorem b155OK : Valid A b155 := to_valid (wide := b155Words[2]!) (by decide) (by decide +kernel)
noncomputable def b156Words : Array Nat := word_file% "Words14/b156.bin"
noncomputable def b156 : Data 14 := ⟨fun k => b156Words[3+k.val]!, b156Words[0]!, b156Words[1]!, fun r => b156Words[17+r.val]!⟩
theorem b156OK : Valid A b156 := to_valid (wide := b156Words[2]!) (by decide) (by decide +kernel)
noncomputable def b157Words : Array Nat := word_file% "Words14/b157.bin"
noncomputable def b157 : Data 14 := ⟨fun k => b157Words[3+k.val]!, b157Words[0]!, b157Words[1]!, fun r => b157Words[17+r.val]!⟩
theorem b157OK : Valid A b157 := to_valid (wide := b157Words[2]!) (by decide) (by decide +kernel)
noncomputable def b158Words : Array Nat := word_file% "Words14/b158.bin"
noncomputable def b158 : Data 14 := ⟨fun k => b158Words[3+k.val]!, b158Words[0]!, b158Words[1]!, fun r => b158Words[17+r.val]!⟩
theorem b158OK : Valid A b158 := to_valid (wide := b158Words[2]!) (by decide) (by decide +kernel)
noncomputable def b159Words : Array Nat := word_file% "Words14/b159.bin"
noncomputable def b159 : Data 14 := ⟨fun k => b159Words[3+k.val]!, b159Words[0]!, b159Words[1]!, fun r => b159Words[17+r.val]!⟩
theorem b159OK : Valid A b159 := to_valid (wide := b159Words[2]!) (by decide) (by decide +kernel)
noncomputable def b160Words : Array Nat := word_file% "Words14/b160.bin"
noncomputable def b160 : Data 14 := ⟨fun k => b160Words[3+k.val]!, b160Words[0]!, b160Words[1]!, fun r => b160Words[17+r.val]!⟩
theorem b160OK : Valid A b160 := to_valid (wide := b160Words[2]!) (by decide) (by decide +kernel)
noncomputable def b161Words : Array Nat := word_file% "Words14/b161.bin"
noncomputable def b161 : Data 14 := ⟨fun k => b161Words[3+k.val]!, b161Words[0]!, b161Words[1]!, fun r => b161Words[17+r.val]!⟩
theorem b161OK : Valid A b161 := to_valid (wide := b161Words[2]!) (by decide) (by decide +kernel)
noncomputable def b162Words : Array Nat := word_file% "Words14/b162.bin"
noncomputable def b162 : Data 14 := ⟨fun k => b162Words[3+k.val]!, b162Words[0]!, b162Words[1]!, fun r => b162Words[17+r.val]!⟩
theorem b162OK : Valid A b162 := to_valid (wide := b162Words[2]!) (by decide) (by decide +kernel)
noncomputable def b163Words : Array Nat := word_file% "Words14/b163.bin"
noncomputable def b163 : Data 14 := ⟨fun k => b163Words[3+k.val]!, b163Words[0]!, b163Words[1]!, fun r => b163Words[17+r.val]!⟩
theorem b163OK : Valid A b163 := to_valid (wide := b163Words[2]!) (by decide) (by decide +kernel)
noncomputable def b164Words : Array Nat := word_file% "Words14/b164.bin"
noncomputable def b164 : Data 14 := ⟨fun k => b164Words[3+k.val]!, b164Words[0]!, b164Words[1]!, fun r => b164Words[17+r.val]!⟩
theorem b164OK : Valid A b164 := to_valid (wide := b164Words[2]!) (by decide) (by decide +kernel)
noncomputable def b165Words : Array Nat := word_file% "Words14/b165.bin"
noncomputable def b165 : Data 14 := ⟨fun k => b165Words[3+k.val]!, b165Words[0]!, b165Words[1]!, fun r => b165Words[17+r.val]!⟩
theorem b165OK : Valid A b165 := to_valid (wide := b165Words[2]!) (by decide) (by decide +kernel)
noncomputable def b166Words : Array Nat := word_file% "Words14/b166.bin"
noncomputable def b166 : Data 14 := ⟨fun k => b166Words[3+k.val]!, b166Words[0]!, b166Words[1]!, fun r => b166Words[17+r.val]!⟩
theorem b166OK : Valid A b166 := to_valid (wide := b166Words[2]!) (by decide) (by decide +kernel)
noncomputable def b167Words : Array Nat := word_file% "Words14/b167.bin"
noncomputable def b167 : Data 14 := ⟨fun k => b167Words[3+k.val]!, b167Words[0]!, b167Words[1]!, fun r => b167Words[17+r.val]!⟩
theorem b167OK : Valid A b167 := to_valid (wide := b167Words[2]!) (by decide) (by decide +kernel)
noncomputable def b168Words : Array Nat := word_file% "Words14/b168.bin"
noncomputable def b168 : Data 14 := ⟨fun k => b168Words[3+k.val]!, b168Words[0]!, b168Words[1]!, fun r => b168Words[17+r.val]!⟩
theorem b168OK : Valid A b168 := to_valid (wide := b168Words[2]!) (by decide) (by decide +kernel)
noncomputable def b169Words : Array Nat := word_file% "Words14/b169.bin"
noncomputable def b169 : Data 14 := ⟨fun k => b169Words[3+k.val]!, b169Words[0]!, b169Words[1]!, fun r => b169Words[17+r.val]!⟩
theorem b169OK : Valid A b169 := to_valid (wide := b169Words[2]!) (by decide) (by decide +kernel)
noncomputable def b170Words : Array Nat := word_file% "Words14/b170.bin"
noncomputable def b170 : Data 14 := ⟨fun k => b170Words[3+k.val]!, b170Words[0]!, b170Words[1]!, fun r => b170Words[17+r.val]!⟩
theorem b170OK : Valid A b170 := to_valid (wide := b170Words[2]!) (by decide) (by decide +kernel)
noncomputable def b171Words : Array Nat := word_file% "Words14/b171.bin"
noncomputable def b171 : Data 14 := ⟨fun k => b171Words[3+k.val]!, b171Words[0]!, b171Words[1]!, fun r => b171Words[17+r.val]!⟩
theorem b171OK : Valid A b171 := to_valid (wide := b171Words[2]!) (by decide) (by decide +kernel)
noncomputable def b172Words : Array Nat := word_file% "Words14/b172.bin"
noncomputable def b172 : Data 14 := ⟨fun k => b172Words[3+k.val]!, b172Words[0]!, b172Words[1]!, fun r => b172Words[17+r.val]!⟩
theorem b172OK : Valid A b172 := to_valid (wide := b172Words[2]!) (by decide) (by decide +kernel)
noncomputable def b173Words : Array Nat := word_file% "Words14/b173.bin"
noncomputable def b173 : Data 14 := ⟨fun k => b173Words[3+k.val]!, b173Words[0]!, b173Words[1]!, fun r => b173Words[17+r.val]!⟩
theorem b173OK : Valid A b173 := to_valid (wide := b173Words[2]!) (by decide) (by decide +kernel)
noncomputable def b174Words : Array Nat := word_file% "Words14/b174.bin"
noncomputable def b174 : Data 14 := ⟨fun k => b174Words[3+k.val]!, b174Words[0]!, b174Words[1]!, fun r => b174Words[17+r.val]!⟩
theorem b174OK : Valid A b174 := to_valid (wide := b174Words[2]!) (by decide) (by decide +kernel)
noncomputable def b175Words : Array Nat := word_file% "Words14/b175.bin"
noncomputable def b175 : Data 14 := ⟨fun k => b175Words[3+k.val]!, b175Words[0]!, b175Words[1]!, fun r => b175Words[17+r.val]!⟩
theorem b175OK : Valid A b175 := to_valid (wide := b175Words[2]!) (by decide) (by decide +kernel)
noncomputable def b176Words : Array Nat := word_file% "Words14/b176.bin"
noncomputable def b176 : Data 14 := ⟨fun k => b176Words[3+k.val]!, b176Words[0]!, b176Words[1]!, fun r => b176Words[17+r.val]!⟩
theorem b176OK : Valid A b176 := to_valid (wide := b176Words[2]!) (by decide) (by decide +kernel)
noncomputable def b177Words : Array Nat := word_file% "Words14/b177.bin"
noncomputable def b177 : Data 14 := ⟨fun k => b177Words[3+k.val]!, b177Words[0]!, b177Words[1]!, fun r => b177Words[17+r.val]!⟩
theorem b177OK : Valid A b177 := to_valid (wide := b177Words[2]!) (by decide) (by decide +kernel)
noncomputable def b178Words : Array Nat := word_file% "Words14/b178.bin"
noncomputable def b178 : Data 14 := ⟨fun k => b178Words[3+k.val]!, b178Words[0]!, b178Words[1]!, fun r => b178Words[17+r.val]!⟩
theorem b178OK : Valid A b178 := to_valid (wide := b178Words[2]!) (by decide) (by decide +kernel)
noncomputable def b179Words : Array Nat := word_file% "Words14/b179.bin"
noncomputable def b179 : Data 14 := ⟨fun k => b179Words[3+k.val]!, b179Words[0]!, b179Words[1]!, fun r => b179Words[17+r.val]!⟩
theorem b179OK : Valid A b179 := to_valid (wide := b179Words[2]!) (by decide) (by decide +kernel)
noncomputable def b180Words : Array Nat := word_file% "Words14/b180.bin"
noncomputable def b180 : Data 14 := ⟨fun k => b180Words[3+k.val]!, b180Words[0]!, b180Words[1]!, fun r => b180Words[17+r.val]!⟩
theorem b180OK : Valid A b180 := to_valid (wide := b180Words[2]!) (by decide) (by decide +kernel)
noncomputable def b181Words : Array Nat := word_file% "Words14/b181.bin"
noncomputable def b181 : Data 14 := ⟨fun k => b181Words[3+k.val]!, b181Words[0]!, b181Words[1]!, fun r => b181Words[17+r.val]!⟩
theorem b181OK : Valid A b181 := to_valid (wide := b181Words[2]!) (by decide) (by decide +kernel)
noncomputable def b182Words : Array Nat := word_file% "Words14/b182.bin"
noncomputable def b182 : Data 14 := ⟨fun k => b182Words[3+k.val]!, b182Words[0]!, b182Words[1]!, fun r => b182Words[17+r.val]!⟩
theorem b182OK : Valid A b182 := to_valid (wide := b182Words[2]!) (by decide) (by decide +kernel)
noncomputable def b183Words : Array Nat := word_file% "Words14/b183.bin"
noncomputable def b183 : Data 14 := ⟨fun k => b183Words[3+k.val]!, b183Words[0]!, b183Words[1]!, fun r => b183Words[17+r.val]!⟩
theorem b183OK : Valid A b183 := to_valid (wide := b183Words[2]!) (by decide) (by decide +kernel)
noncomputable def b184Words : Array Nat := word_file% "Words14/b184.bin"
noncomputable def b184 : Data 14 := ⟨fun k => b184Words[3+k.val]!, b184Words[0]!, b184Words[1]!, fun r => b184Words[17+r.val]!⟩
theorem b184OK : Valid A b184 := to_valid (wide := b184Words[2]!) (by decide) (by decide +kernel)
noncomputable def b185Words : Array Nat := word_file% "Words14/b185.bin"
noncomputable def b185 : Data 14 := ⟨fun k => b185Words[3+k.val]!, b185Words[0]!, b185Words[1]!, fun r => b185Words[17+r.val]!⟩
theorem b185OK : Valid A b185 := to_valid (wide := b185Words[2]!) (by decide) (by decide +kernel)
noncomputable def b186Words : Array Nat := word_file% "Words14/b186.bin"
noncomputable def b186 : Data 14 := ⟨fun k => b186Words[3+k.val]!, b186Words[0]!, b186Words[1]!, fun r => b186Words[17+r.val]!⟩
theorem b186OK : Valid A b186 := to_valid (wide := b186Words[2]!) (by decide) (by decide +kernel)
noncomputable def b187Words : Array Nat := word_file% "Words14/b187.bin"
noncomputable def b187 : Data 14 := ⟨fun k => b187Words[3+k.val]!, b187Words[0]!, b187Words[1]!, fun r => b187Words[17+r.val]!⟩
theorem b187OK : Valid A b187 := to_valid (wide := b187Words[2]!) (by decide) (by decide +kernel)
noncomputable def b188Words : Array Nat := word_file% "Words14/b188.bin"
noncomputable def b188 : Data 14 := ⟨fun k => b188Words[3+k.val]!, b188Words[0]!, b188Words[1]!, fun r => b188Words[17+r.val]!⟩
theorem b188OK : Valid A b188 := to_valid (wide := b188Words[2]!) (by decide) (by decide +kernel)
noncomputable def b189Words : Array Nat := word_file% "Words14/b189.bin"
noncomputable def b189 : Data 14 := ⟨fun k => b189Words[3+k.val]!, b189Words[0]!, b189Words[1]!, fun r => b189Words[17+r.val]!⟩
theorem b189OK : Valid A b189 := to_valid (wide := b189Words[2]!) (by decide) (by decide +kernel)
noncomputable def b190Words : Array Nat := word_file% "Words14/b190.bin"
noncomputable def b190 : Data 14 := ⟨fun k => b190Words[3+k.val]!, b190Words[0]!, b190Words[1]!, fun r => b190Words[17+r.val]!⟩
theorem b190OK : Valid A b190 := to_valid (wide := b190Words[2]!) (by decide) (by decide +kernel)
noncomputable def b191Words : Array Nat := word_file% "Words14/b191.bin"
noncomputable def b191 : Data 14 := ⟨fun k => b191Words[3+k.val]!, b191Words[0]!, b191Words[1]!, fun r => b191Words[17+r.val]!⟩
theorem b191OK : Valid A b191 := to_valid (wide := b191Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece3 (i : Nat) : {b : Data 14 // Valid A b} := (if i < 168 then (if i < 156 then (if i < 150 then (if i < 147 then (if i < 145 then ⟨b144,b144OK⟩ else (if i < 146 then ⟨b145,b145OK⟩ else ⟨b146,b146OK⟩)) else (if i < 148 then ⟨b147,b147OK⟩ else (if i < 149 then ⟨b148,b148OK⟩ else ⟨b149,b149OK⟩))) else (if i < 153 then (if i < 151 then ⟨b150,b150OK⟩ else (if i < 152 then ⟨b151,b151OK⟩ else ⟨b152,b152OK⟩)) else (if i < 154 then ⟨b153,b153OK⟩ else (if i < 155 then ⟨b154,b154OK⟩ else ⟨b155,b155OK⟩)))) else (if i < 162 then (if i < 159 then (if i < 157 then ⟨b156,b156OK⟩ else (if i < 158 then ⟨b157,b157OK⟩ else ⟨b158,b158OK⟩)) else (if i < 160 then ⟨b159,b159OK⟩ else (if i < 161 then ⟨b160,b160OK⟩ else ⟨b161,b161OK⟩))) else (if i < 165 then (if i < 163 then ⟨b162,b162OK⟩ else (if i < 164 then ⟨b163,b163OK⟩ else ⟨b164,b164OK⟩)) else (if i < 166 then ⟨b165,b165OK⟩ else (if i < 167 then ⟨b166,b166OK⟩ else ⟨b167,b167OK⟩))))) else (if i < 180 then (if i < 174 then (if i < 171 then (if i < 169 then ⟨b168,b168OK⟩ else (if i < 170 then ⟨b169,b169OK⟩ else ⟨b170,b170OK⟩)) else (if i < 172 then ⟨b171,b171OK⟩ else (if i < 173 then ⟨b172,b172OK⟩ else ⟨b173,b173OK⟩))) else (if i < 177 then (if i < 175 then ⟨b174,b174OK⟩ else (if i < 176 then ⟨b175,b175OK⟩ else ⟨b176,b176OK⟩)) else (if i < 178 then ⟨b177,b177OK⟩ else (if i < 179 then ⟨b178,b178OK⟩ else ⟨b179,b179OK⟩)))) else (if i < 186 then (if i < 183 then (if i < 181 then ⟨b180,b180OK⟩ else (if i < 182 then ⟨b181,b181OK⟩ else ⟨b182,b182OK⟩)) else (if i < 184 then ⟨b183,b183OK⟩ else (if i < 185 then ⟨b184,b184OK⟩ else ⟨b185,b185OK⟩))) else (if i < 189 then (if i < 187 then ⟨b186,b186OK⟩ else (if i < 188 then ⟨b187,b187OK⟩ else ⟨b188,b188OK⟩)) else (if i < 190 then ⟨b189,b189OK⟩ else (if i < 191 then ⟨b190,b190OK⟩ else ⟨b191,b191OK⟩))))))
end Numerics14
