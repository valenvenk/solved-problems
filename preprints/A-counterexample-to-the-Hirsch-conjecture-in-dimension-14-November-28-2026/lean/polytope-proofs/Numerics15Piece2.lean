import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b96Words : Array Nat := word_file% "Words15/b96.bin"
noncomputable def b96 : Data 15 := ⟨fun k => b96Words[3+k.val]!, b96Words[0]!, b96Words[1]!, fun r => b96Words[18+r.val]!⟩
theorem b96OK : Valid A b96 := to_valid (wide := b96Words[2]!) (by decide) (by decide +kernel)
noncomputable def b97Words : Array Nat := word_file% "Words15/b97.bin"
noncomputable def b97 : Data 15 := ⟨fun k => b97Words[3+k.val]!, b97Words[0]!, b97Words[1]!, fun r => b97Words[18+r.val]!⟩
theorem b97OK : Valid A b97 := to_valid (wide := b97Words[2]!) (by decide) (by decide +kernel)
noncomputable def b98Words : Array Nat := word_file% "Words15/b98.bin"
noncomputable def b98 : Data 15 := ⟨fun k => b98Words[3+k.val]!, b98Words[0]!, b98Words[1]!, fun r => b98Words[18+r.val]!⟩
theorem b98OK : Valid A b98 := to_valid (wide := b98Words[2]!) (by decide) (by decide +kernel)
noncomputable def b99Words : Array Nat := word_file% "Words15/b99.bin"
noncomputable def b99 : Data 15 := ⟨fun k => b99Words[3+k.val]!, b99Words[0]!, b99Words[1]!, fun r => b99Words[18+r.val]!⟩
theorem b99OK : Valid A b99 := to_valid (wide := b99Words[2]!) (by decide) (by decide +kernel)
noncomputable def b100Words : Array Nat := word_file% "Words15/b100.bin"
noncomputable def b100 : Data 15 := ⟨fun k => b100Words[3+k.val]!, b100Words[0]!, b100Words[1]!, fun r => b100Words[18+r.val]!⟩
theorem b100OK : Valid A b100 := to_valid (wide := b100Words[2]!) (by decide) (by decide +kernel)
noncomputable def b101Words : Array Nat := word_file% "Words15/b101.bin"
noncomputable def b101 : Data 15 := ⟨fun k => b101Words[3+k.val]!, b101Words[0]!, b101Words[1]!, fun r => b101Words[18+r.val]!⟩
theorem b101OK : Valid A b101 := to_valid (wide := b101Words[2]!) (by decide) (by decide +kernel)
noncomputable def b102Words : Array Nat := word_file% "Words15/b102.bin"
noncomputable def b102 : Data 15 := ⟨fun k => b102Words[3+k.val]!, b102Words[0]!, b102Words[1]!, fun r => b102Words[18+r.val]!⟩
theorem b102OK : Valid A b102 := to_valid (wide := b102Words[2]!) (by decide) (by decide +kernel)
noncomputable def b103Words : Array Nat := word_file% "Words15/b103.bin"
noncomputable def b103 : Data 15 := ⟨fun k => b103Words[3+k.val]!, b103Words[0]!, b103Words[1]!, fun r => b103Words[18+r.val]!⟩
theorem b103OK : Valid A b103 := to_valid (wide := b103Words[2]!) (by decide) (by decide +kernel)
noncomputable def b104Words : Array Nat := word_file% "Words15/b104.bin"
noncomputable def b104 : Data 15 := ⟨fun k => b104Words[3+k.val]!, b104Words[0]!, b104Words[1]!, fun r => b104Words[18+r.val]!⟩
theorem b104OK : Valid A b104 := to_valid (wide := b104Words[2]!) (by decide) (by decide +kernel)
noncomputable def b105Words : Array Nat := word_file% "Words15/b105.bin"
noncomputable def b105 : Data 15 := ⟨fun k => b105Words[3+k.val]!, b105Words[0]!, b105Words[1]!, fun r => b105Words[18+r.val]!⟩
theorem b105OK : Valid A b105 := to_valid (wide := b105Words[2]!) (by decide) (by decide +kernel)
noncomputable def b106Words : Array Nat := word_file% "Words15/b106.bin"
noncomputable def b106 : Data 15 := ⟨fun k => b106Words[3+k.val]!, b106Words[0]!, b106Words[1]!, fun r => b106Words[18+r.val]!⟩
theorem b106OK : Valid A b106 := to_valid (wide := b106Words[2]!) (by decide) (by decide +kernel)
noncomputable def b107Words : Array Nat := word_file% "Words15/b107.bin"
noncomputable def b107 : Data 15 := ⟨fun k => b107Words[3+k.val]!, b107Words[0]!, b107Words[1]!, fun r => b107Words[18+r.val]!⟩
theorem b107OK : Valid A b107 := to_valid (wide := b107Words[2]!) (by decide) (by decide +kernel)
noncomputable def b108Words : Array Nat := word_file% "Words15/b108.bin"
noncomputable def b108 : Data 15 := ⟨fun k => b108Words[3+k.val]!, b108Words[0]!, b108Words[1]!, fun r => b108Words[18+r.val]!⟩
theorem b108OK : Valid A b108 := to_valid (wide := b108Words[2]!) (by decide) (by decide +kernel)
noncomputable def b109Words : Array Nat := word_file% "Words15/b109.bin"
noncomputable def b109 : Data 15 := ⟨fun k => b109Words[3+k.val]!, b109Words[0]!, b109Words[1]!, fun r => b109Words[18+r.val]!⟩
theorem b109OK : Valid A b109 := to_valid (wide := b109Words[2]!) (by decide) (by decide +kernel)
noncomputable def b110Words : Array Nat := word_file% "Words15/b110.bin"
noncomputable def b110 : Data 15 := ⟨fun k => b110Words[3+k.val]!, b110Words[0]!, b110Words[1]!, fun r => b110Words[18+r.val]!⟩
theorem b110OK : Valid A b110 := to_valid (wide := b110Words[2]!) (by decide) (by decide +kernel)
noncomputable def b111Words : Array Nat := word_file% "Words15/b111.bin"
noncomputable def b111 : Data 15 := ⟨fun k => b111Words[3+k.val]!, b111Words[0]!, b111Words[1]!, fun r => b111Words[18+r.val]!⟩
theorem b111OK : Valid A b111 := to_valid (wide := b111Words[2]!) (by decide) (by decide +kernel)
noncomputable def b112Words : Array Nat := word_file% "Words15/b112.bin"
noncomputable def b112 : Data 15 := ⟨fun k => b112Words[3+k.val]!, b112Words[0]!, b112Words[1]!, fun r => b112Words[18+r.val]!⟩
theorem b112OK : Valid A b112 := to_valid (wide := b112Words[2]!) (by decide) (by decide +kernel)
noncomputable def b113Words : Array Nat := word_file% "Words15/b113.bin"
noncomputable def b113 : Data 15 := ⟨fun k => b113Words[3+k.val]!, b113Words[0]!, b113Words[1]!, fun r => b113Words[18+r.val]!⟩
theorem b113OK : Valid A b113 := to_valid (wide := b113Words[2]!) (by decide) (by decide +kernel)
noncomputable def b114Words : Array Nat := word_file% "Words15/b114.bin"
noncomputable def b114 : Data 15 := ⟨fun k => b114Words[3+k.val]!, b114Words[0]!, b114Words[1]!, fun r => b114Words[18+r.val]!⟩
theorem b114OK : Valid A b114 := to_valid (wide := b114Words[2]!) (by decide) (by decide +kernel)
noncomputable def b115Words : Array Nat := word_file% "Words15/b115.bin"
noncomputable def b115 : Data 15 := ⟨fun k => b115Words[3+k.val]!, b115Words[0]!, b115Words[1]!, fun r => b115Words[18+r.val]!⟩
theorem b115OK : Valid A b115 := to_valid (wide := b115Words[2]!) (by decide) (by decide +kernel)
noncomputable def b116Words : Array Nat := word_file% "Words15/b116.bin"
noncomputable def b116 : Data 15 := ⟨fun k => b116Words[3+k.val]!, b116Words[0]!, b116Words[1]!, fun r => b116Words[18+r.val]!⟩
theorem b116OK : Valid A b116 := to_valid (wide := b116Words[2]!) (by decide) (by decide +kernel)
noncomputable def b117Words : Array Nat := word_file% "Words15/b117.bin"
noncomputable def b117 : Data 15 := ⟨fun k => b117Words[3+k.val]!, b117Words[0]!, b117Words[1]!, fun r => b117Words[18+r.val]!⟩
theorem b117OK : Valid A b117 := to_valid (wide := b117Words[2]!) (by decide) (by decide +kernel)
noncomputable def b118Words : Array Nat := word_file% "Words15/b118.bin"
noncomputable def b118 : Data 15 := ⟨fun k => b118Words[3+k.val]!, b118Words[0]!, b118Words[1]!, fun r => b118Words[18+r.val]!⟩
theorem b118OK : Valid A b118 := to_valid (wide := b118Words[2]!) (by decide) (by decide +kernel)
noncomputable def b119Words : Array Nat := word_file% "Words15/b119.bin"
noncomputable def b119 : Data 15 := ⟨fun k => b119Words[3+k.val]!, b119Words[0]!, b119Words[1]!, fun r => b119Words[18+r.val]!⟩
theorem b119OK : Valid A b119 := to_valid (wide := b119Words[2]!) (by decide) (by decide +kernel)
noncomputable def b120Words : Array Nat := word_file% "Words15/b120.bin"
noncomputable def b120 : Data 15 := ⟨fun k => b120Words[3+k.val]!, b120Words[0]!, b120Words[1]!, fun r => b120Words[18+r.val]!⟩
theorem b120OK : Valid A b120 := to_valid (wide := b120Words[2]!) (by decide) (by decide +kernel)
noncomputable def b121Words : Array Nat := word_file% "Words15/b121.bin"
noncomputable def b121 : Data 15 := ⟨fun k => b121Words[3+k.val]!, b121Words[0]!, b121Words[1]!, fun r => b121Words[18+r.val]!⟩
theorem b121OK : Valid A b121 := to_valid (wide := b121Words[2]!) (by decide) (by decide +kernel)
noncomputable def b122Words : Array Nat := word_file% "Words15/b122.bin"
noncomputable def b122 : Data 15 := ⟨fun k => b122Words[3+k.val]!, b122Words[0]!, b122Words[1]!, fun r => b122Words[18+r.val]!⟩
theorem b122OK : Valid A b122 := to_valid (wide := b122Words[2]!) (by decide) (by decide +kernel)
noncomputable def b123Words : Array Nat := word_file% "Words15/b123.bin"
noncomputable def b123 : Data 15 := ⟨fun k => b123Words[3+k.val]!, b123Words[0]!, b123Words[1]!, fun r => b123Words[18+r.val]!⟩
theorem b123OK : Valid A b123 := to_valid (wide := b123Words[2]!) (by decide) (by decide +kernel)
noncomputable def b124Words : Array Nat := word_file% "Words15/b124.bin"
noncomputable def b124 : Data 15 := ⟨fun k => b124Words[3+k.val]!, b124Words[0]!, b124Words[1]!, fun r => b124Words[18+r.val]!⟩
theorem b124OK : Valid A b124 := to_valid (wide := b124Words[2]!) (by decide) (by decide +kernel)
noncomputable def b125Words : Array Nat := word_file% "Words15/b125.bin"
noncomputable def b125 : Data 15 := ⟨fun k => b125Words[3+k.val]!, b125Words[0]!, b125Words[1]!, fun r => b125Words[18+r.val]!⟩
theorem b125OK : Valid A b125 := to_valid (wide := b125Words[2]!) (by decide) (by decide +kernel)
noncomputable def b126Words : Array Nat := word_file% "Words15/b126.bin"
noncomputable def b126 : Data 15 := ⟨fun k => b126Words[3+k.val]!, b126Words[0]!, b126Words[1]!, fun r => b126Words[18+r.val]!⟩
theorem b126OK : Valid A b126 := to_valid (wide := b126Words[2]!) (by decide) (by decide +kernel)
noncomputable def b127Words : Array Nat := word_file% "Words15/b127.bin"
noncomputable def b127 : Data 15 := ⟨fun k => b127Words[3+k.val]!, b127Words[0]!, b127Words[1]!, fun r => b127Words[18+r.val]!⟩
theorem b127OK : Valid A b127 := to_valid (wide := b127Words[2]!) (by decide) (by decide +kernel)
noncomputable def b128Words : Array Nat := word_file% "Words15/b128.bin"
noncomputable def b128 : Data 15 := ⟨fun k => b128Words[3+k.val]!, b128Words[0]!, b128Words[1]!, fun r => b128Words[18+r.val]!⟩
theorem b128OK : Valid A b128 := to_valid (wide := b128Words[2]!) (by decide) (by decide +kernel)
noncomputable def b129Words : Array Nat := word_file% "Words15/b129.bin"
noncomputable def b129 : Data 15 := ⟨fun k => b129Words[3+k.val]!, b129Words[0]!, b129Words[1]!, fun r => b129Words[18+r.val]!⟩
theorem b129OK : Valid A b129 := to_valid (wide := b129Words[2]!) (by decide) (by decide +kernel)
noncomputable def b130Words : Array Nat := word_file% "Words15/b130.bin"
noncomputable def b130 : Data 15 := ⟨fun k => b130Words[3+k.val]!, b130Words[0]!, b130Words[1]!, fun r => b130Words[18+r.val]!⟩
theorem b130OK : Valid A b130 := to_valid (wide := b130Words[2]!) (by decide) (by decide +kernel)
noncomputable def b131Words : Array Nat := word_file% "Words15/b131.bin"
noncomputable def b131 : Data 15 := ⟨fun k => b131Words[3+k.val]!, b131Words[0]!, b131Words[1]!, fun r => b131Words[18+r.val]!⟩
theorem b131OK : Valid A b131 := to_valid (wide := b131Words[2]!) (by decide) (by decide +kernel)
noncomputable def b132Words : Array Nat := word_file% "Words15/b132.bin"
noncomputable def b132 : Data 15 := ⟨fun k => b132Words[3+k.val]!, b132Words[0]!, b132Words[1]!, fun r => b132Words[18+r.val]!⟩
theorem b132OK : Valid A b132 := to_valid (wide := b132Words[2]!) (by decide) (by decide +kernel)
noncomputable def b133Words : Array Nat := word_file% "Words15/b133.bin"
noncomputable def b133 : Data 15 := ⟨fun k => b133Words[3+k.val]!, b133Words[0]!, b133Words[1]!, fun r => b133Words[18+r.val]!⟩
theorem b133OK : Valid A b133 := to_valid (wide := b133Words[2]!) (by decide) (by decide +kernel)
noncomputable def b134Words : Array Nat := word_file% "Words15/b134.bin"
noncomputable def b134 : Data 15 := ⟨fun k => b134Words[3+k.val]!, b134Words[0]!, b134Words[1]!, fun r => b134Words[18+r.val]!⟩
theorem b134OK : Valid A b134 := to_valid (wide := b134Words[2]!) (by decide) (by decide +kernel)
noncomputable def b135Words : Array Nat := word_file% "Words15/b135.bin"
noncomputable def b135 : Data 15 := ⟨fun k => b135Words[3+k.val]!, b135Words[0]!, b135Words[1]!, fun r => b135Words[18+r.val]!⟩
theorem b135OK : Valid A b135 := to_valid (wide := b135Words[2]!) (by decide) (by decide +kernel)
noncomputable def b136Words : Array Nat := word_file% "Words15/b136.bin"
noncomputable def b136 : Data 15 := ⟨fun k => b136Words[3+k.val]!, b136Words[0]!, b136Words[1]!, fun r => b136Words[18+r.val]!⟩
theorem b136OK : Valid A b136 := to_valid (wide := b136Words[2]!) (by decide) (by decide +kernel)
noncomputable def b137Words : Array Nat := word_file% "Words15/b137.bin"
noncomputable def b137 : Data 15 := ⟨fun k => b137Words[3+k.val]!, b137Words[0]!, b137Words[1]!, fun r => b137Words[18+r.val]!⟩
theorem b137OK : Valid A b137 := to_valid (wide := b137Words[2]!) (by decide) (by decide +kernel)
noncomputable def b138Words : Array Nat := word_file% "Words15/b138.bin"
noncomputable def b138 : Data 15 := ⟨fun k => b138Words[3+k.val]!, b138Words[0]!, b138Words[1]!, fun r => b138Words[18+r.val]!⟩
theorem b138OK : Valid A b138 := to_valid (wide := b138Words[2]!) (by decide) (by decide +kernel)
noncomputable def b139Words : Array Nat := word_file% "Words15/b139.bin"
noncomputable def b139 : Data 15 := ⟨fun k => b139Words[3+k.val]!, b139Words[0]!, b139Words[1]!, fun r => b139Words[18+r.val]!⟩
theorem b139OK : Valid A b139 := to_valid (wide := b139Words[2]!) (by decide) (by decide +kernel)
noncomputable def b140Words : Array Nat := word_file% "Words15/b140.bin"
noncomputable def b140 : Data 15 := ⟨fun k => b140Words[3+k.val]!, b140Words[0]!, b140Words[1]!, fun r => b140Words[18+r.val]!⟩
theorem b140OK : Valid A b140 := to_valid (wide := b140Words[2]!) (by decide) (by decide +kernel)
noncomputable def b141Words : Array Nat := word_file% "Words15/b141.bin"
noncomputable def b141 : Data 15 := ⟨fun k => b141Words[3+k.val]!, b141Words[0]!, b141Words[1]!, fun r => b141Words[18+r.val]!⟩
theorem b141OK : Valid A b141 := to_valid (wide := b141Words[2]!) (by decide) (by decide +kernel)
noncomputable def b142Words : Array Nat := word_file% "Words15/b142.bin"
noncomputable def b142 : Data 15 := ⟨fun k => b142Words[3+k.val]!, b142Words[0]!, b142Words[1]!, fun r => b142Words[18+r.val]!⟩
theorem b142OK : Valid A b142 := to_valid (wide := b142Words[2]!) (by decide) (by decide +kernel)
noncomputable def b143Words : Array Nat := word_file% "Words15/b143.bin"
noncomputable def b143 : Data 15 := ⟨fun k => b143Words[3+k.val]!, b143Words[0]!, b143Words[1]!, fun r => b143Words[18+r.val]!⟩
theorem b143OK : Valid A b143 := to_valid (wide := b143Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece2 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 120 then (if i < 108 then (if i < 102 then (if i < 99 then (if i < 97 then ⟨b96,b96OK⟩ else (if i < 98 then ⟨b97,b97OK⟩ else ⟨b98,b98OK⟩)) else (if i < 100 then ⟨b99,b99OK⟩ else (if i < 101 then ⟨b100,b100OK⟩ else ⟨b101,b101OK⟩))) else (if i < 105 then (if i < 103 then ⟨b102,b102OK⟩ else (if i < 104 then ⟨b103,b103OK⟩ else ⟨b104,b104OK⟩)) else (if i < 106 then ⟨b105,b105OK⟩ else (if i < 107 then ⟨b106,b106OK⟩ else ⟨b107,b107OK⟩)))) else (if i < 114 then (if i < 111 then (if i < 109 then ⟨b108,b108OK⟩ else (if i < 110 then ⟨b109,b109OK⟩ else ⟨b110,b110OK⟩)) else (if i < 112 then ⟨b111,b111OK⟩ else (if i < 113 then ⟨b112,b112OK⟩ else ⟨b113,b113OK⟩))) else (if i < 117 then (if i < 115 then ⟨b114,b114OK⟩ else (if i < 116 then ⟨b115,b115OK⟩ else ⟨b116,b116OK⟩)) else (if i < 118 then ⟨b117,b117OK⟩ else (if i < 119 then ⟨b118,b118OK⟩ else ⟨b119,b119OK⟩))))) else (if i < 132 then (if i < 126 then (if i < 123 then (if i < 121 then ⟨b120,b120OK⟩ else (if i < 122 then ⟨b121,b121OK⟩ else ⟨b122,b122OK⟩)) else (if i < 124 then ⟨b123,b123OK⟩ else (if i < 125 then ⟨b124,b124OK⟩ else ⟨b125,b125OK⟩))) else (if i < 129 then (if i < 127 then ⟨b126,b126OK⟩ else (if i < 128 then ⟨b127,b127OK⟩ else ⟨b128,b128OK⟩)) else (if i < 130 then ⟨b129,b129OK⟩ else (if i < 131 then ⟨b130,b130OK⟩ else ⟨b131,b131OK⟩)))) else (if i < 138 then (if i < 135 then (if i < 133 then ⟨b132,b132OK⟩ else (if i < 134 then ⟨b133,b133OK⟩ else ⟨b134,b134OK⟩)) else (if i < 136 then ⟨b135,b135OK⟩ else (if i < 137 then ⟨b136,b136OK⟩ else ⟨b137,b137OK⟩))) else (if i < 141 then (if i < 139 then ⟨b138,b138OK⟩ else (if i < 140 then ⟨b139,b139OK⟩ else ⟨b140,b140OK⟩)) else (if i < 142 then ⟨b141,b141OK⟩ else (if i < 143 then ⟨b142,b142OK⟩ else ⟨b143,b143OK⟩))))))
end Numerics15
