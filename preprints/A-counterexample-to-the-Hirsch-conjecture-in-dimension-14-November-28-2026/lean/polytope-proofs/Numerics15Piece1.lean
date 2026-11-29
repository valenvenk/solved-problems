import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b48Words : Array Nat := word_file% "Words15/b48.bin"
noncomputable def b48 : Data 15 := ⟨fun k => b48Words[3+k.val]!, b48Words[0]!, b48Words[1]!, fun r => b48Words[18+r.val]!⟩
theorem b48OK : Valid A b48 := to_valid (wide := b48Words[2]!) (by decide) (by decide +kernel)
noncomputable def b49Words : Array Nat := word_file% "Words15/b49.bin"
noncomputable def b49 : Data 15 := ⟨fun k => b49Words[3+k.val]!, b49Words[0]!, b49Words[1]!, fun r => b49Words[18+r.val]!⟩
theorem b49OK : Valid A b49 := to_valid (wide := b49Words[2]!) (by decide) (by decide +kernel)
noncomputable def b50Words : Array Nat := word_file% "Words15/b50.bin"
noncomputable def b50 : Data 15 := ⟨fun k => b50Words[3+k.val]!, b50Words[0]!, b50Words[1]!, fun r => b50Words[18+r.val]!⟩
theorem b50OK : Valid A b50 := to_valid (wide := b50Words[2]!) (by decide) (by decide +kernel)
noncomputable def b51Words : Array Nat := word_file% "Words15/b51.bin"
noncomputable def b51 : Data 15 := ⟨fun k => b51Words[3+k.val]!, b51Words[0]!, b51Words[1]!, fun r => b51Words[18+r.val]!⟩
theorem b51OK : Valid A b51 := to_valid (wide := b51Words[2]!) (by decide) (by decide +kernel)
noncomputable def b52Words : Array Nat := word_file% "Words15/b52.bin"
noncomputable def b52 : Data 15 := ⟨fun k => b52Words[3+k.val]!, b52Words[0]!, b52Words[1]!, fun r => b52Words[18+r.val]!⟩
theorem b52OK : Valid A b52 := to_valid (wide := b52Words[2]!) (by decide) (by decide +kernel)
noncomputable def b53Words : Array Nat := word_file% "Words15/b53.bin"
noncomputable def b53 : Data 15 := ⟨fun k => b53Words[3+k.val]!, b53Words[0]!, b53Words[1]!, fun r => b53Words[18+r.val]!⟩
theorem b53OK : Valid A b53 := to_valid (wide := b53Words[2]!) (by decide) (by decide +kernel)
noncomputable def b54Words : Array Nat := word_file% "Words15/b54.bin"
noncomputable def b54 : Data 15 := ⟨fun k => b54Words[3+k.val]!, b54Words[0]!, b54Words[1]!, fun r => b54Words[18+r.val]!⟩
theorem b54OK : Valid A b54 := to_valid (wide := b54Words[2]!) (by decide) (by decide +kernel)
noncomputable def b55Words : Array Nat := word_file% "Words15/b55.bin"
noncomputable def b55 : Data 15 := ⟨fun k => b55Words[3+k.val]!, b55Words[0]!, b55Words[1]!, fun r => b55Words[18+r.val]!⟩
theorem b55OK : Valid A b55 := to_valid (wide := b55Words[2]!) (by decide) (by decide +kernel)
noncomputable def b56Words : Array Nat := word_file% "Words15/b56.bin"
noncomputable def b56 : Data 15 := ⟨fun k => b56Words[3+k.val]!, b56Words[0]!, b56Words[1]!, fun r => b56Words[18+r.val]!⟩
theorem b56OK : Valid A b56 := to_valid (wide := b56Words[2]!) (by decide) (by decide +kernel)
noncomputable def b57Words : Array Nat := word_file% "Words15/b57.bin"
noncomputable def b57 : Data 15 := ⟨fun k => b57Words[3+k.val]!, b57Words[0]!, b57Words[1]!, fun r => b57Words[18+r.val]!⟩
theorem b57OK : Valid A b57 := to_valid (wide := b57Words[2]!) (by decide) (by decide +kernel)
noncomputable def b58Words : Array Nat := word_file% "Words15/b58.bin"
noncomputable def b58 : Data 15 := ⟨fun k => b58Words[3+k.val]!, b58Words[0]!, b58Words[1]!, fun r => b58Words[18+r.val]!⟩
theorem b58OK : Valid A b58 := to_valid (wide := b58Words[2]!) (by decide) (by decide +kernel)
noncomputable def b59Words : Array Nat := word_file% "Words15/b59.bin"
noncomputable def b59 : Data 15 := ⟨fun k => b59Words[3+k.val]!, b59Words[0]!, b59Words[1]!, fun r => b59Words[18+r.val]!⟩
theorem b59OK : Valid A b59 := to_valid (wide := b59Words[2]!) (by decide) (by decide +kernel)
noncomputable def b60Words : Array Nat := word_file% "Words15/b60.bin"
noncomputable def b60 : Data 15 := ⟨fun k => b60Words[3+k.val]!, b60Words[0]!, b60Words[1]!, fun r => b60Words[18+r.val]!⟩
theorem b60OK : Valid A b60 := to_valid (wide := b60Words[2]!) (by decide) (by decide +kernel)
noncomputable def b61Words : Array Nat := word_file% "Words15/b61.bin"
noncomputable def b61 : Data 15 := ⟨fun k => b61Words[3+k.val]!, b61Words[0]!, b61Words[1]!, fun r => b61Words[18+r.val]!⟩
theorem b61OK : Valid A b61 := to_valid (wide := b61Words[2]!) (by decide) (by decide +kernel)
noncomputable def b62Words : Array Nat := word_file% "Words15/b62.bin"
noncomputable def b62 : Data 15 := ⟨fun k => b62Words[3+k.val]!, b62Words[0]!, b62Words[1]!, fun r => b62Words[18+r.val]!⟩
theorem b62OK : Valid A b62 := to_valid (wide := b62Words[2]!) (by decide) (by decide +kernel)
noncomputable def b63Words : Array Nat := word_file% "Words15/b63.bin"
noncomputable def b63 : Data 15 := ⟨fun k => b63Words[3+k.val]!, b63Words[0]!, b63Words[1]!, fun r => b63Words[18+r.val]!⟩
theorem b63OK : Valid A b63 := to_valid (wide := b63Words[2]!) (by decide) (by decide +kernel)
noncomputable def b64Words : Array Nat := word_file% "Words15/b64.bin"
noncomputable def b64 : Data 15 := ⟨fun k => b64Words[3+k.val]!, b64Words[0]!, b64Words[1]!, fun r => b64Words[18+r.val]!⟩
theorem b64OK : Valid A b64 := to_valid (wide := b64Words[2]!) (by decide) (by decide +kernel)
noncomputable def b65Words : Array Nat := word_file% "Words15/b65.bin"
noncomputable def b65 : Data 15 := ⟨fun k => b65Words[3+k.val]!, b65Words[0]!, b65Words[1]!, fun r => b65Words[18+r.val]!⟩
theorem b65OK : Valid A b65 := to_valid (wide := b65Words[2]!) (by decide) (by decide +kernel)
noncomputable def b66Words : Array Nat := word_file% "Words15/b66.bin"
noncomputable def b66 : Data 15 := ⟨fun k => b66Words[3+k.val]!, b66Words[0]!, b66Words[1]!, fun r => b66Words[18+r.val]!⟩
theorem b66OK : Valid A b66 := to_valid (wide := b66Words[2]!) (by decide) (by decide +kernel)
noncomputable def b67Words : Array Nat := word_file% "Words15/b67.bin"
noncomputable def b67 : Data 15 := ⟨fun k => b67Words[3+k.val]!, b67Words[0]!, b67Words[1]!, fun r => b67Words[18+r.val]!⟩
theorem b67OK : Valid A b67 := to_valid (wide := b67Words[2]!) (by decide) (by decide +kernel)
noncomputable def b68Words : Array Nat := word_file% "Words15/b68.bin"
noncomputable def b68 : Data 15 := ⟨fun k => b68Words[3+k.val]!, b68Words[0]!, b68Words[1]!, fun r => b68Words[18+r.val]!⟩
theorem b68OK : Valid A b68 := to_valid (wide := b68Words[2]!) (by decide) (by decide +kernel)
noncomputable def b69Words : Array Nat := word_file% "Words15/b69.bin"
noncomputable def b69 : Data 15 := ⟨fun k => b69Words[3+k.val]!, b69Words[0]!, b69Words[1]!, fun r => b69Words[18+r.val]!⟩
theorem b69OK : Valid A b69 := to_valid (wide := b69Words[2]!) (by decide) (by decide +kernel)
noncomputable def b70Words : Array Nat := word_file% "Words15/b70.bin"
noncomputable def b70 : Data 15 := ⟨fun k => b70Words[3+k.val]!, b70Words[0]!, b70Words[1]!, fun r => b70Words[18+r.val]!⟩
theorem b70OK : Valid A b70 := to_valid (wide := b70Words[2]!) (by decide) (by decide +kernel)
noncomputable def b71Words : Array Nat := word_file% "Words15/b71.bin"
noncomputable def b71 : Data 15 := ⟨fun k => b71Words[3+k.val]!, b71Words[0]!, b71Words[1]!, fun r => b71Words[18+r.val]!⟩
theorem b71OK : Valid A b71 := to_valid (wide := b71Words[2]!) (by decide) (by decide +kernel)
noncomputable def b72Words : Array Nat := word_file% "Words15/b72.bin"
noncomputable def b72 : Data 15 := ⟨fun k => b72Words[3+k.val]!, b72Words[0]!, b72Words[1]!, fun r => b72Words[18+r.val]!⟩
theorem b72OK : Valid A b72 := to_valid (wide := b72Words[2]!) (by decide) (by decide +kernel)
noncomputable def b73Words : Array Nat := word_file% "Words15/b73.bin"
noncomputable def b73 : Data 15 := ⟨fun k => b73Words[3+k.val]!, b73Words[0]!, b73Words[1]!, fun r => b73Words[18+r.val]!⟩
theorem b73OK : Valid A b73 := to_valid (wide := b73Words[2]!) (by decide) (by decide +kernel)
noncomputable def b74Words : Array Nat := word_file% "Words15/b74.bin"
noncomputable def b74 : Data 15 := ⟨fun k => b74Words[3+k.val]!, b74Words[0]!, b74Words[1]!, fun r => b74Words[18+r.val]!⟩
theorem b74OK : Valid A b74 := to_valid (wide := b74Words[2]!) (by decide) (by decide +kernel)
noncomputable def b75Words : Array Nat := word_file% "Words15/b75.bin"
noncomputable def b75 : Data 15 := ⟨fun k => b75Words[3+k.val]!, b75Words[0]!, b75Words[1]!, fun r => b75Words[18+r.val]!⟩
theorem b75OK : Valid A b75 := to_valid (wide := b75Words[2]!) (by decide) (by decide +kernel)
noncomputable def b76Words : Array Nat := word_file% "Words15/b76.bin"
noncomputable def b76 : Data 15 := ⟨fun k => b76Words[3+k.val]!, b76Words[0]!, b76Words[1]!, fun r => b76Words[18+r.val]!⟩
theorem b76OK : Valid A b76 := to_valid (wide := b76Words[2]!) (by decide) (by decide +kernel)
noncomputable def b77Words : Array Nat := word_file% "Words15/b77.bin"
noncomputable def b77 : Data 15 := ⟨fun k => b77Words[3+k.val]!, b77Words[0]!, b77Words[1]!, fun r => b77Words[18+r.val]!⟩
theorem b77OK : Valid A b77 := to_valid (wide := b77Words[2]!) (by decide) (by decide +kernel)
noncomputable def b78Words : Array Nat := word_file% "Words15/b78.bin"
noncomputable def b78 : Data 15 := ⟨fun k => b78Words[3+k.val]!, b78Words[0]!, b78Words[1]!, fun r => b78Words[18+r.val]!⟩
theorem b78OK : Valid A b78 := to_valid (wide := b78Words[2]!) (by decide) (by decide +kernel)
noncomputable def b79Words : Array Nat := word_file% "Words15/b79.bin"
noncomputable def b79 : Data 15 := ⟨fun k => b79Words[3+k.val]!, b79Words[0]!, b79Words[1]!, fun r => b79Words[18+r.val]!⟩
theorem b79OK : Valid A b79 := to_valid (wide := b79Words[2]!) (by decide) (by decide +kernel)
noncomputable def b80Words : Array Nat := word_file% "Words15/b80.bin"
noncomputable def b80 : Data 15 := ⟨fun k => b80Words[3+k.val]!, b80Words[0]!, b80Words[1]!, fun r => b80Words[18+r.val]!⟩
theorem b80OK : Valid A b80 := to_valid (wide := b80Words[2]!) (by decide) (by decide +kernel)
noncomputable def b81Words : Array Nat := word_file% "Words15/b81.bin"
noncomputable def b81 : Data 15 := ⟨fun k => b81Words[3+k.val]!, b81Words[0]!, b81Words[1]!, fun r => b81Words[18+r.val]!⟩
theorem b81OK : Valid A b81 := to_valid (wide := b81Words[2]!) (by decide) (by decide +kernel)
noncomputable def b82Words : Array Nat := word_file% "Words15/b82.bin"
noncomputable def b82 : Data 15 := ⟨fun k => b82Words[3+k.val]!, b82Words[0]!, b82Words[1]!, fun r => b82Words[18+r.val]!⟩
theorem b82OK : Valid A b82 := to_valid (wide := b82Words[2]!) (by decide) (by decide +kernel)
noncomputable def b83Words : Array Nat := word_file% "Words15/b83.bin"
noncomputable def b83 : Data 15 := ⟨fun k => b83Words[3+k.val]!, b83Words[0]!, b83Words[1]!, fun r => b83Words[18+r.val]!⟩
theorem b83OK : Valid A b83 := to_valid (wide := b83Words[2]!) (by decide) (by decide +kernel)
noncomputable def b84Words : Array Nat := word_file% "Words15/b84.bin"
noncomputable def b84 : Data 15 := ⟨fun k => b84Words[3+k.val]!, b84Words[0]!, b84Words[1]!, fun r => b84Words[18+r.val]!⟩
theorem b84OK : Valid A b84 := to_valid (wide := b84Words[2]!) (by decide) (by decide +kernel)
noncomputable def b85Words : Array Nat := word_file% "Words15/b85.bin"
noncomputable def b85 : Data 15 := ⟨fun k => b85Words[3+k.val]!, b85Words[0]!, b85Words[1]!, fun r => b85Words[18+r.val]!⟩
theorem b85OK : Valid A b85 := to_valid (wide := b85Words[2]!) (by decide) (by decide +kernel)
noncomputable def b86Words : Array Nat := word_file% "Words15/b86.bin"
noncomputable def b86 : Data 15 := ⟨fun k => b86Words[3+k.val]!, b86Words[0]!, b86Words[1]!, fun r => b86Words[18+r.val]!⟩
theorem b86OK : Valid A b86 := to_valid (wide := b86Words[2]!) (by decide) (by decide +kernel)
noncomputable def b87Words : Array Nat := word_file% "Words15/b87.bin"
noncomputable def b87 : Data 15 := ⟨fun k => b87Words[3+k.val]!, b87Words[0]!, b87Words[1]!, fun r => b87Words[18+r.val]!⟩
theorem b87OK : Valid A b87 := to_valid (wide := b87Words[2]!) (by decide) (by decide +kernel)
noncomputable def b88Words : Array Nat := word_file% "Words15/b88.bin"
noncomputable def b88 : Data 15 := ⟨fun k => b88Words[3+k.val]!, b88Words[0]!, b88Words[1]!, fun r => b88Words[18+r.val]!⟩
theorem b88OK : Valid A b88 := to_valid (wide := b88Words[2]!) (by decide) (by decide +kernel)
noncomputable def b89Words : Array Nat := word_file% "Words15/b89.bin"
noncomputable def b89 : Data 15 := ⟨fun k => b89Words[3+k.val]!, b89Words[0]!, b89Words[1]!, fun r => b89Words[18+r.val]!⟩
theorem b89OK : Valid A b89 := to_valid (wide := b89Words[2]!) (by decide) (by decide +kernel)
noncomputable def b90Words : Array Nat := word_file% "Words15/b90.bin"
noncomputable def b90 : Data 15 := ⟨fun k => b90Words[3+k.val]!, b90Words[0]!, b90Words[1]!, fun r => b90Words[18+r.val]!⟩
theorem b90OK : Valid A b90 := to_valid (wide := b90Words[2]!) (by decide) (by decide +kernel)
noncomputable def b91Words : Array Nat := word_file% "Words15/b91.bin"
noncomputable def b91 : Data 15 := ⟨fun k => b91Words[3+k.val]!, b91Words[0]!, b91Words[1]!, fun r => b91Words[18+r.val]!⟩
theorem b91OK : Valid A b91 := to_valid (wide := b91Words[2]!) (by decide) (by decide +kernel)
noncomputable def b92Words : Array Nat := word_file% "Words15/b92.bin"
noncomputable def b92 : Data 15 := ⟨fun k => b92Words[3+k.val]!, b92Words[0]!, b92Words[1]!, fun r => b92Words[18+r.val]!⟩
theorem b92OK : Valid A b92 := to_valid (wide := b92Words[2]!) (by decide) (by decide +kernel)
noncomputable def b93Words : Array Nat := word_file% "Words15/b93.bin"
noncomputable def b93 : Data 15 := ⟨fun k => b93Words[3+k.val]!, b93Words[0]!, b93Words[1]!, fun r => b93Words[18+r.val]!⟩
theorem b93OK : Valid A b93 := to_valid (wide := b93Words[2]!) (by decide) (by decide +kernel)
noncomputable def b94Words : Array Nat := word_file% "Words15/b94.bin"
noncomputable def b94 : Data 15 := ⟨fun k => b94Words[3+k.val]!, b94Words[0]!, b94Words[1]!, fun r => b94Words[18+r.val]!⟩
theorem b94OK : Valid A b94 := to_valid (wide := b94Words[2]!) (by decide) (by decide +kernel)
noncomputable def b95Words : Array Nat := word_file% "Words15/b95.bin"
noncomputable def b95 : Data 15 := ⟨fun k => b95Words[3+k.val]!, b95Words[0]!, b95Words[1]!, fun r => b95Words[18+r.val]!⟩
theorem b95OK : Valid A b95 := to_valid (wide := b95Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece1 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 72 then (if i < 60 then (if i < 54 then (if i < 51 then (if i < 49 then ⟨b48,b48OK⟩ else (if i < 50 then ⟨b49,b49OK⟩ else ⟨b50,b50OK⟩)) else (if i < 52 then ⟨b51,b51OK⟩ else (if i < 53 then ⟨b52,b52OK⟩ else ⟨b53,b53OK⟩))) else (if i < 57 then (if i < 55 then ⟨b54,b54OK⟩ else (if i < 56 then ⟨b55,b55OK⟩ else ⟨b56,b56OK⟩)) else (if i < 58 then ⟨b57,b57OK⟩ else (if i < 59 then ⟨b58,b58OK⟩ else ⟨b59,b59OK⟩)))) else (if i < 66 then (if i < 63 then (if i < 61 then ⟨b60,b60OK⟩ else (if i < 62 then ⟨b61,b61OK⟩ else ⟨b62,b62OK⟩)) else (if i < 64 then ⟨b63,b63OK⟩ else (if i < 65 then ⟨b64,b64OK⟩ else ⟨b65,b65OK⟩))) else (if i < 69 then (if i < 67 then ⟨b66,b66OK⟩ else (if i < 68 then ⟨b67,b67OK⟩ else ⟨b68,b68OK⟩)) else (if i < 70 then ⟨b69,b69OK⟩ else (if i < 71 then ⟨b70,b70OK⟩ else ⟨b71,b71OK⟩))))) else (if i < 84 then (if i < 78 then (if i < 75 then (if i < 73 then ⟨b72,b72OK⟩ else (if i < 74 then ⟨b73,b73OK⟩ else ⟨b74,b74OK⟩)) else (if i < 76 then ⟨b75,b75OK⟩ else (if i < 77 then ⟨b76,b76OK⟩ else ⟨b77,b77OK⟩))) else (if i < 81 then (if i < 79 then ⟨b78,b78OK⟩ else (if i < 80 then ⟨b79,b79OK⟩ else ⟨b80,b80OK⟩)) else (if i < 82 then ⟨b81,b81OK⟩ else (if i < 83 then ⟨b82,b82OK⟩ else ⟨b83,b83OK⟩)))) else (if i < 90 then (if i < 87 then (if i < 85 then ⟨b84,b84OK⟩ else (if i < 86 then ⟨b85,b85OK⟩ else ⟨b86,b86OK⟩)) else (if i < 88 then ⟨b87,b87OK⟩ else (if i < 89 then ⟨b88,b88OK⟩ else ⟨b89,b89OK⟩))) else (if i < 93 then (if i < 91 then ⟨b90,b90OK⟩ else (if i < 92 then ⟨b91,b91OK⟩ else ⟨b92,b92OK⟩)) else (if i < 94 then ⟨b93,b93OK⟩ else (if i < 95 then ⟨b94,b94OK⟩ else ⟨b95,b95OK⟩))))))
end Numerics15
