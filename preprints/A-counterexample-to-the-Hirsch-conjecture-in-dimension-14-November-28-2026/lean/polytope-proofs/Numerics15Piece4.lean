import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b192Words : Array Nat := word_file% "Words15/b192.bin"
noncomputable def b192 : Data 15 := ⟨fun k => b192Words[3+k.val]!, b192Words[0]!, b192Words[1]!, fun r => b192Words[18+r.val]!⟩
theorem b192OK : Valid A b192 := to_valid (wide := b192Words[2]!) (by decide) (by decide +kernel)
noncomputable def b193Words : Array Nat := word_file% "Words15/b193.bin"
noncomputable def b193 : Data 15 := ⟨fun k => b193Words[3+k.val]!, b193Words[0]!, b193Words[1]!, fun r => b193Words[18+r.val]!⟩
theorem b193OK : Valid A b193 := to_valid (wide := b193Words[2]!) (by decide) (by decide +kernel)
noncomputable def b194Words : Array Nat := word_file% "Words15/b194.bin"
noncomputable def b194 : Data 15 := ⟨fun k => b194Words[3+k.val]!, b194Words[0]!, b194Words[1]!, fun r => b194Words[18+r.val]!⟩
theorem b194OK : Valid A b194 := to_valid (wide := b194Words[2]!) (by decide) (by decide +kernel)
noncomputable def b195Words : Array Nat := word_file% "Words15/b195.bin"
noncomputable def b195 : Data 15 := ⟨fun k => b195Words[3+k.val]!, b195Words[0]!, b195Words[1]!, fun r => b195Words[18+r.val]!⟩
theorem b195OK : Valid A b195 := to_valid (wide := b195Words[2]!) (by decide) (by decide +kernel)
noncomputable def b196Words : Array Nat := word_file% "Words15/b196.bin"
noncomputable def b196 : Data 15 := ⟨fun k => b196Words[3+k.val]!, b196Words[0]!, b196Words[1]!, fun r => b196Words[18+r.val]!⟩
theorem b196OK : Valid A b196 := to_valid (wide := b196Words[2]!) (by decide) (by decide +kernel)
noncomputable def b197Words : Array Nat := word_file% "Words15/b197.bin"
noncomputable def b197 : Data 15 := ⟨fun k => b197Words[3+k.val]!, b197Words[0]!, b197Words[1]!, fun r => b197Words[18+r.val]!⟩
theorem b197OK : Valid A b197 := to_valid (wide := b197Words[2]!) (by decide) (by decide +kernel)
noncomputable def b198Words : Array Nat := word_file% "Words15/b198.bin"
noncomputable def b198 : Data 15 := ⟨fun k => b198Words[3+k.val]!, b198Words[0]!, b198Words[1]!, fun r => b198Words[18+r.val]!⟩
theorem b198OK : Valid A b198 := to_valid (wide := b198Words[2]!) (by decide) (by decide +kernel)
noncomputable def b199Words : Array Nat := word_file% "Words15/b199.bin"
noncomputable def b199 : Data 15 := ⟨fun k => b199Words[3+k.val]!, b199Words[0]!, b199Words[1]!, fun r => b199Words[18+r.val]!⟩
theorem b199OK : Valid A b199 := to_valid (wide := b199Words[2]!) (by decide) (by decide +kernel)
noncomputable def b200Words : Array Nat := word_file% "Words15/b200.bin"
noncomputable def b200 : Data 15 := ⟨fun k => b200Words[3+k.val]!, b200Words[0]!, b200Words[1]!, fun r => b200Words[18+r.val]!⟩
theorem b200OK : Valid A b200 := to_valid (wide := b200Words[2]!) (by decide) (by decide +kernel)
noncomputable def b201Words : Array Nat := word_file% "Words15/b201.bin"
noncomputable def b201 : Data 15 := ⟨fun k => b201Words[3+k.val]!, b201Words[0]!, b201Words[1]!, fun r => b201Words[18+r.val]!⟩
theorem b201OK : Valid A b201 := to_valid (wide := b201Words[2]!) (by decide) (by decide +kernel)
noncomputable def b202Words : Array Nat := word_file% "Words15/b202.bin"
noncomputable def b202 : Data 15 := ⟨fun k => b202Words[3+k.val]!, b202Words[0]!, b202Words[1]!, fun r => b202Words[18+r.val]!⟩
theorem b202OK : Valid A b202 := to_valid (wide := b202Words[2]!) (by decide) (by decide +kernel)
noncomputable def b203Words : Array Nat := word_file% "Words15/b203.bin"
noncomputable def b203 : Data 15 := ⟨fun k => b203Words[3+k.val]!, b203Words[0]!, b203Words[1]!, fun r => b203Words[18+r.val]!⟩
theorem b203OK : Valid A b203 := to_valid (wide := b203Words[2]!) (by decide) (by decide +kernel)
noncomputable def b204Words : Array Nat := word_file% "Words15/b204.bin"
noncomputable def b204 : Data 15 := ⟨fun k => b204Words[3+k.val]!, b204Words[0]!, b204Words[1]!, fun r => b204Words[18+r.val]!⟩
theorem b204OK : Valid A b204 := to_valid (wide := b204Words[2]!) (by decide) (by decide +kernel)
noncomputable def b205Words : Array Nat := word_file% "Words15/b205.bin"
noncomputable def b205 : Data 15 := ⟨fun k => b205Words[3+k.val]!, b205Words[0]!, b205Words[1]!, fun r => b205Words[18+r.val]!⟩
theorem b205OK : Valid A b205 := to_valid (wide := b205Words[2]!) (by decide) (by decide +kernel)
noncomputable def b206Words : Array Nat := word_file% "Words15/b206.bin"
noncomputable def b206 : Data 15 := ⟨fun k => b206Words[3+k.val]!, b206Words[0]!, b206Words[1]!, fun r => b206Words[18+r.val]!⟩
theorem b206OK : Valid A b206 := to_valid (wide := b206Words[2]!) (by decide) (by decide +kernel)
noncomputable def b207Words : Array Nat := word_file% "Words15/b207.bin"
noncomputable def b207 : Data 15 := ⟨fun k => b207Words[3+k.val]!, b207Words[0]!, b207Words[1]!, fun r => b207Words[18+r.val]!⟩
theorem b207OK : Valid A b207 := to_valid (wide := b207Words[2]!) (by decide) (by decide +kernel)
noncomputable def b208Words : Array Nat := word_file% "Words15/b208.bin"
noncomputable def b208 : Data 15 := ⟨fun k => b208Words[3+k.val]!, b208Words[0]!, b208Words[1]!, fun r => b208Words[18+r.val]!⟩
theorem b208OK : Valid A b208 := to_valid (wide := b208Words[2]!) (by decide) (by decide +kernel)
noncomputable def b209Words : Array Nat := word_file% "Words15/b209.bin"
noncomputable def b209 : Data 15 := ⟨fun k => b209Words[3+k.val]!, b209Words[0]!, b209Words[1]!, fun r => b209Words[18+r.val]!⟩
theorem b209OK : Valid A b209 := to_valid (wide := b209Words[2]!) (by decide) (by decide +kernel)
noncomputable def b210Words : Array Nat := word_file% "Words15/b210.bin"
noncomputable def b210 : Data 15 := ⟨fun k => b210Words[3+k.val]!, b210Words[0]!, b210Words[1]!, fun r => b210Words[18+r.val]!⟩
theorem b210OK : Valid A b210 := to_valid (wide := b210Words[2]!) (by decide) (by decide +kernel)
noncomputable def b211Words : Array Nat := word_file% "Words15/b211.bin"
noncomputable def b211 : Data 15 := ⟨fun k => b211Words[3+k.val]!, b211Words[0]!, b211Words[1]!, fun r => b211Words[18+r.val]!⟩
theorem b211OK : Valid A b211 := to_valid (wide := b211Words[2]!) (by decide) (by decide +kernel)
noncomputable def b212Words : Array Nat := word_file% "Words15/b212.bin"
noncomputable def b212 : Data 15 := ⟨fun k => b212Words[3+k.val]!, b212Words[0]!, b212Words[1]!, fun r => b212Words[18+r.val]!⟩
theorem b212OK : Valid A b212 := to_valid (wide := b212Words[2]!) (by decide) (by decide +kernel)
noncomputable def b213Words : Array Nat := word_file% "Words15/b213.bin"
noncomputable def b213 : Data 15 := ⟨fun k => b213Words[3+k.val]!, b213Words[0]!, b213Words[1]!, fun r => b213Words[18+r.val]!⟩
theorem b213OK : Valid A b213 := to_valid (wide := b213Words[2]!) (by decide) (by decide +kernel)
noncomputable def b214Words : Array Nat := word_file% "Words15/b214.bin"
noncomputable def b214 : Data 15 := ⟨fun k => b214Words[3+k.val]!, b214Words[0]!, b214Words[1]!, fun r => b214Words[18+r.val]!⟩
theorem b214OK : Valid A b214 := to_valid (wide := b214Words[2]!) (by decide) (by decide +kernel)
noncomputable def b215Words : Array Nat := word_file% "Words15/b215.bin"
noncomputable def b215 : Data 15 := ⟨fun k => b215Words[3+k.val]!, b215Words[0]!, b215Words[1]!, fun r => b215Words[18+r.val]!⟩
theorem b215OK : Valid A b215 := to_valid (wide := b215Words[2]!) (by decide) (by decide +kernel)
noncomputable def b216Words : Array Nat := word_file% "Words15/b216.bin"
noncomputable def b216 : Data 15 := ⟨fun k => b216Words[3+k.val]!, b216Words[0]!, b216Words[1]!, fun r => b216Words[18+r.val]!⟩
theorem b216OK : Valid A b216 := to_valid (wide := b216Words[2]!) (by decide) (by decide +kernel)
noncomputable def b217Words : Array Nat := word_file% "Words15/b217.bin"
noncomputable def b217 : Data 15 := ⟨fun k => b217Words[3+k.val]!, b217Words[0]!, b217Words[1]!, fun r => b217Words[18+r.val]!⟩
theorem b217OK : Valid A b217 := to_valid (wide := b217Words[2]!) (by decide) (by decide +kernel)
noncomputable def b218Words : Array Nat := word_file% "Words15/b218.bin"
noncomputable def b218 : Data 15 := ⟨fun k => b218Words[3+k.val]!, b218Words[0]!, b218Words[1]!, fun r => b218Words[18+r.val]!⟩
theorem b218OK : Valid A b218 := to_valid (wide := b218Words[2]!) (by decide) (by decide +kernel)
noncomputable def b219Words : Array Nat := word_file% "Words15/b219.bin"
noncomputable def b219 : Data 15 := ⟨fun k => b219Words[3+k.val]!, b219Words[0]!, b219Words[1]!, fun r => b219Words[18+r.val]!⟩
theorem b219OK : Valid A b219 := to_valid (wide := b219Words[2]!) (by decide) (by decide +kernel)
noncomputable def b220Words : Array Nat := word_file% "Words15/b220.bin"
noncomputable def b220 : Data 15 := ⟨fun k => b220Words[3+k.val]!, b220Words[0]!, b220Words[1]!, fun r => b220Words[18+r.val]!⟩
theorem b220OK : Valid A b220 := to_valid (wide := b220Words[2]!) (by decide) (by decide +kernel)
noncomputable def b221Words : Array Nat := word_file% "Words15/b221.bin"
noncomputable def b221 : Data 15 := ⟨fun k => b221Words[3+k.val]!, b221Words[0]!, b221Words[1]!, fun r => b221Words[18+r.val]!⟩
theorem b221OK : Valid A b221 := to_valid (wide := b221Words[2]!) (by decide) (by decide +kernel)
noncomputable def b222Words : Array Nat := word_file% "Words15/b222.bin"
noncomputable def b222 : Data 15 := ⟨fun k => b222Words[3+k.val]!, b222Words[0]!, b222Words[1]!, fun r => b222Words[18+r.val]!⟩
theorem b222OK : Valid A b222 := to_valid (wide := b222Words[2]!) (by decide) (by decide +kernel)
noncomputable def b223Words : Array Nat := word_file% "Words15/b223.bin"
noncomputable def b223 : Data 15 := ⟨fun k => b223Words[3+k.val]!, b223Words[0]!, b223Words[1]!, fun r => b223Words[18+r.val]!⟩
theorem b223OK : Valid A b223 := to_valid (wide := b223Words[2]!) (by decide) (by decide +kernel)
noncomputable def b224Words : Array Nat := word_file% "Words15/b224.bin"
noncomputable def b224 : Data 15 := ⟨fun k => b224Words[3+k.val]!, b224Words[0]!, b224Words[1]!, fun r => b224Words[18+r.val]!⟩
theorem b224OK : Valid A b224 := to_valid (wide := b224Words[2]!) (by decide) (by decide +kernel)
noncomputable def b225Words : Array Nat := word_file% "Words15/b225.bin"
noncomputable def b225 : Data 15 := ⟨fun k => b225Words[3+k.val]!, b225Words[0]!, b225Words[1]!, fun r => b225Words[18+r.val]!⟩
theorem b225OK : Valid A b225 := to_valid (wide := b225Words[2]!) (by decide) (by decide +kernel)
noncomputable def b226Words : Array Nat := word_file% "Words15/b226.bin"
noncomputable def b226 : Data 15 := ⟨fun k => b226Words[3+k.val]!, b226Words[0]!, b226Words[1]!, fun r => b226Words[18+r.val]!⟩
theorem b226OK : Valid A b226 := to_valid (wide := b226Words[2]!) (by decide) (by decide +kernel)
noncomputable def b227Words : Array Nat := word_file% "Words15/b227.bin"
noncomputable def b227 : Data 15 := ⟨fun k => b227Words[3+k.val]!, b227Words[0]!, b227Words[1]!, fun r => b227Words[18+r.val]!⟩
theorem b227OK : Valid A b227 := to_valid (wide := b227Words[2]!) (by decide) (by decide +kernel)
noncomputable def b228Words : Array Nat := word_file% "Words15/b228.bin"
noncomputable def b228 : Data 15 := ⟨fun k => b228Words[3+k.val]!, b228Words[0]!, b228Words[1]!, fun r => b228Words[18+r.val]!⟩
theorem b228OK : Valid A b228 := to_valid (wide := b228Words[2]!) (by decide) (by decide +kernel)
noncomputable def b229Words : Array Nat := word_file% "Words15/b229.bin"
noncomputable def b229 : Data 15 := ⟨fun k => b229Words[3+k.val]!, b229Words[0]!, b229Words[1]!, fun r => b229Words[18+r.val]!⟩
theorem b229OK : Valid A b229 := to_valid (wide := b229Words[2]!) (by decide) (by decide +kernel)
noncomputable def b230Words : Array Nat := word_file% "Words15/b230.bin"
noncomputable def b230 : Data 15 := ⟨fun k => b230Words[3+k.val]!, b230Words[0]!, b230Words[1]!, fun r => b230Words[18+r.val]!⟩
theorem b230OK : Valid A b230 := to_valid (wide := b230Words[2]!) (by decide) (by decide +kernel)
noncomputable def b231Words : Array Nat := word_file% "Words15/b231.bin"
noncomputable def b231 : Data 15 := ⟨fun k => b231Words[3+k.val]!, b231Words[0]!, b231Words[1]!, fun r => b231Words[18+r.val]!⟩
theorem b231OK : Valid A b231 := to_valid (wide := b231Words[2]!) (by decide) (by decide +kernel)
noncomputable def b232Words : Array Nat := word_file% "Words15/b232.bin"
noncomputable def b232 : Data 15 := ⟨fun k => b232Words[3+k.val]!, b232Words[0]!, b232Words[1]!, fun r => b232Words[18+r.val]!⟩
theorem b232OK : Valid A b232 := to_valid (wide := b232Words[2]!) (by decide) (by decide +kernel)
noncomputable def b233Words : Array Nat := word_file% "Words15/b233.bin"
noncomputable def b233 : Data 15 := ⟨fun k => b233Words[3+k.val]!, b233Words[0]!, b233Words[1]!, fun r => b233Words[18+r.val]!⟩
theorem b233OK : Valid A b233 := to_valid (wide := b233Words[2]!) (by decide) (by decide +kernel)
noncomputable def b234Words : Array Nat := word_file% "Words15/b234.bin"
noncomputable def b234 : Data 15 := ⟨fun k => b234Words[3+k.val]!, b234Words[0]!, b234Words[1]!, fun r => b234Words[18+r.val]!⟩
theorem b234OK : Valid A b234 := to_valid (wide := b234Words[2]!) (by decide) (by decide +kernel)
noncomputable def b235Words : Array Nat := word_file% "Words15/b235.bin"
noncomputable def b235 : Data 15 := ⟨fun k => b235Words[3+k.val]!, b235Words[0]!, b235Words[1]!, fun r => b235Words[18+r.val]!⟩
theorem b235OK : Valid A b235 := to_valid (wide := b235Words[2]!) (by decide) (by decide +kernel)
noncomputable def b236Words : Array Nat := word_file% "Words15/b236.bin"
noncomputable def b236 : Data 15 := ⟨fun k => b236Words[3+k.val]!, b236Words[0]!, b236Words[1]!, fun r => b236Words[18+r.val]!⟩
theorem b236OK : Valid A b236 := to_valid (wide := b236Words[2]!) (by decide) (by decide +kernel)
noncomputable def b237Words : Array Nat := word_file% "Words15/b237.bin"
noncomputable def b237 : Data 15 := ⟨fun k => b237Words[3+k.val]!, b237Words[0]!, b237Words[1]!, fun r => b237Words[18+r.val]!⟩
theorem b237OK : Valid A b237 := to_valid (wide := b237Words[2]!) (by decide) (by decide +kernel)
noncomputable def b238Words : Array Nat := word_file% "Words15/b238.bin"
noncomputable def b238 : Data 15 := ⟨fun k => b238Words[3+k.val]!, b238Words[0]!, b238Words[1]!, fun r => b238Words[18+r.val]!⟩
theorem b238OK : Valid A b238 := to_valid (wide := b238Words[2]!) (by decide) (by decide +kernel)
noncomputable def b239Words : Array Nat := word_file% "Words15/b239.bin"
noncomputable def b239 : Data 15 := ⟨fun k => b239Words[3+k.val]!, b239Words[0]!, b239Words[1]!, fun r => b239Words[18+r.val]!⟩
theorem b239OK : Valid A b239 := to_valid (wide := b239Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece4 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 216 then (if i < 204 then (if i < 198 then (if i < 195 then (if i < 193 then ⟨b192,b192OK⟩ else (if i < 194 then ⟨b193,b193OK⟩ else ⟨b194,b194OK⟩)) else (if i < 196 then ⟨b195,b195OK⟩ else (if i < 197 then ⟨b196,b196OK⟩ else ⟨b197,b197OK⟩))) else (if i < 201 then (if i < 199 then ⟨b198,b198OK⟩ else (if i < 200 then ⟨b199,b199OK⟩ else ⟨b200,b200OK⟩)) else (if i < 202 then ⟨b201,b201OK⟩ else (if i < 203 then ⟨b202,b202OK⟩ else ⟨b203,b203OK⟩)))) else (if i < 210 then (if i < 207 then (if i < 205 then ⟨b204,b204OK⟩ else (if i < 206 then ⟨b205,b205OK⟩ else ⟨b206,b206OK⟩)) else (if i < 208 then ⟨b207,b207OK⟩ else (if i < 209 then ⟨b208,b208OK⟩ else ⟨b209,b209OK⟩))) else (if i < 213 then (if i < 211 then ⟨b210,b210OK⟩ else (if i < 212 then ⟨b211,b211OK⟩ else ⟨b212,b212OK⟩)) else (if i < 214 then ⟨b213,b213OK⟩ else (if i < 215 then ⟨b214,b214OK⟩ else ⟨b215,b215OK⟩))))) else (if i < 228 then (if i < 222 then (if i < 219 then (if i < 217 then ⟨b216,b216OK⟩ else (if i < 218 then ⟨b217,b217OK⟩ else ⟨b218,b218OK⟩)) else (if i < 220 then ⟨b219,b219OK⟩ else (if i < 221 then ⟨b220,b220OK⟩ else ⟨b221,b221OK⟩))) else (if i < 225 then (if i < 223 then ⟨b222,b222OK⟩ else (if i < 224 then ⟨b223,b223OK⟩ else ⟨b224,b224OK⟩)) else (if i < 226 then ⟨b225,b225OK⟩ else (if i < 227 then ⟨b226,b226OK⟩ else ⟨b227,b227OK⟩)))) else (if i < 234 then (if i < 231 then (if i < 229 then ⟨b228,b228OK⟩ else (if i < 230 then ⟨b229,b229OK⟩ else ⟨b230,b230OK⟩)) else (if i < 232 then ⟨b231,b231OK⟩ else (if i < 233 then ⟨b232,b232OK⟩ else ⟨b233,b233OK⟩))) else (if i < 237 then (if i < 235 then ⟨b234,b234OK⟩ else (if i < 236 then ⟨b235,b235OK⟩ else ⟨b236,b236OK⟩)) else (if i < 238 then ⟨b237,b237OK⟩ else (if i < 239 then ⟨b238,b238OK⟩ else ⟨b239,b239OK⟩))))))
end Numerics15
