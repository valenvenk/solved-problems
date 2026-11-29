import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b240Words : Array Nat := word_file% "Words15/b240.bin"
noncomputable def b240 : Data 15 := ⟨fun k => b240Words[3+k.val]!, b240Words[0]!, b240Words[1]!, fun r => b240Words[18+r.val]!⟩
theorem b240OK : Valid A b240 := to_valid (wide := b240Words[2]!) (by decide) (by decide +kernel)
noncomputable def b241Words : Array Nat := word_file% "Words15/b241.bin"
noncomputable def b241 : Data 15 := ⟨fun k => b241Words[3+k.val]!, b241Words[0]!, b241Words[1]!, fun r => b241Words[18+r.val]!⟩
theorem b241OK : Valid A b241 := to_valid (wide := b241Words[2]!) (by decide) (by decide +kernel)
noncomputable def b242Words : Array Nat := word_file% "Words15/b242.bin"
noncomputable def b242 : Data 15 := ⟨fun k => b242Words[3+k.val]!, b242Words[0]!, b242Words[1]!, fun r => b242Words[18+r.val]!⟩
theorem b242OK : Valid A b242 := to_valid (wide := b242Words[2]!) (by decide) (by decide +kernel)
noncomputable def b243Words : Array Nat := word_file% "Words15/b243.bin"
noncomputable def b243 : Data 15 := ⟨fun k => b243Words[3+k.val]!, b243Words[0]!, b243Words[1]!, fun r => b243Words[18+r.val]!⟩
theorem b243OK : Valid A b243 := to_valid (wide := b243Words[2]!) (by decide) (by decide +kernel)
noncomputable def b244Words : Array Nat := word_file% "Words15/b244.bin"
noncomputable def b244 : Data 15 := ⟨fun k => b244Words[3+k.val]!, b244Words[0]!, b244Words[1]!, fun r => b244Words[18+r.val]!⟩
theorem b244OK : Valid A b244 := to_valid (wide := b244Words[2]!) (by decide) (by decide +kernel)
noncomputable def b245Words : Array Nat := word_file% "Words15/b245.bin"
noncomputable def b245 : Data 15 := ⟨fun k => b245Words[3+k.val]!, b245Words[0]!, b245Words[1]!, fun r => b245Words[18+r.val]!⟩
theorem b245OK : Valid A b245 := to_valid (wide := b245Words[2]!) (by decide) (by decide +kernel)
noncomputable def b246Words : Array Nat := word_file% "Words15/b246.bin"
noncomputable def b246 : Data 15 := ⟨fun k => b246Words[3+k.val]!, b246Words[0]!, b246Words[1]!, fun r => b246Words[18+r.val]!⟩
theorem b246OK : Valid A b246 := to_valid (wide := b246Words[2]!) (by decide) (by decide +kernel)
noncomputable def b247Words : Array Nat := word_file% "Words15/b247.bin"
noncomputable def b247 : Data 15 := ⟨fun k => b247Words[3+k.val]!, b247Words[0]!, b247Words[1]!, fun r => b247Words[18+r.val]!⟩
theorem b247OK : Valid A b247 := to_valid (wide := b247Words[2]!) (by decide) (by decide +kernel)
noncomputable def b248Words : Array Nat := word_file% "Words15/b248.bin"
noncomputable def b248 : Data 15 := ⟨fun k => b248Words[3+k.val]!, b248Words[0]!, b248Words[1]!, fun r => b248Words[18+r.val]!⟩
theorem b248OK : Valid A b248 := to_valid (wide := b248Words[2]!) (by decide) (by decide +kernel)
noncomputable def b249Words : Array Nat := word_file% "Words15/b249.bin"
noncomputable def b249 : Data 15 := ⟨fun k => b249Words[3+k.val]!, b249Words[0]!, b249Words[1]!, fun r => b249Words[18+r.val]!⟩
theorem b249OK : Valid A b249 := to_valid (wide := b249Words[2]!) (by decide) (by decide +kernel)
noncomputable def b250Words : Array Nat := word_file% "Words15/b250.bin"
noncomputable def b250 : Data 15 := ⟨fun k => b250Words[3+k.val]!, b250Words[0]!, b250Words[1]!, fun r => b250Words[18+r.val]!⟩
theorem b250OK : Valid A b250 := to_valid (wide := b250Words[2]!) (by decide) (by decide +kernel)
noncomputable def b251Words : Array Nat := word_file% "Words15/b251.bin"
noncomputable def b251 : Data 15 := ⟨fun k => b251Words[3+k.val]!, b251Words[0]!, b251Words[1]!, fun r => b251Words[18+r.val]!⟩
theorem b251OK : Valid A b251 := to_valid (wide := b251Words[2]!) (by decide) (by decide +kernel)
noncomputable def b252Words : Array Nat := word_file% "Words15/b252.bin"
noncomputable def b252 : Data 15 := ⟨fun k => b252Words[3+k.val]!, b252Words[0]!, b252Words[1]!, fun r => b252Words[18+r.val]!⟩
theorem b252OK : Valid A b252 := to_valid (wide := b252Words[2]!) (by decide) (by decide +kernel)
noncomputable def b253Words : Array Nat := word_file% "Words15/b253.bin"
noncomputable def b253 : Data 15 := ⟨fun k => b253Words[3+k.val]!, b253Words[0]!, b253Words[1]!, fun r => b253Words[18+r.val]!⟩
theorem b253OK : Valid A b253 := to_valid (wide := b253Words[2]!) (by decide) (by decide +kernel)
noncomputable def b254Words : Array Nat := word_file% "Words15/b254.bin"
noncomputable def b254 : Data 15 := ⟨fun k => b254Words[3+k.val]!, b254Words[0]!, b254Words[1]!, fun r => b254Words[18+r.val]!⟩
theorem b254OK : Valid A b254 := to_valid (wide := b254Words[2]!) (by decide) (by decide +kernel)
noncomputable def b255Words : Array Nat := word_file% "Words15/b255.bin"
noncomputable def b255 : Data 15 := ⟨fun k => b255Words[3+k.val]!, b255Words[0]!, b255Words[1]!, fun r => b255Words[18+r.val]!⟩
theorem b255OK : Valid A b255 := to_valid (wide := b255Words[2]!) (by decide) (by decide +kernel)
noncomputable def b256Words : Array Nat := word_file% "Words15/b256.bin"
noncomputable def b256 : Data 15 := ⟨fun k => b256Words[3+k.val]!, b256Words[0]!, b256Words[1]!, fun r => b256Words[18+r.val]!⟩
theorem b256OK : Valid A b256 := to_valid (wide := b256Words[2]!) (by decide) (by decide +kernel)
noncomputable def b257Words : Array Nat := word_file% "Words15/b257.bin"
noncomputable def b257 : Data 15 := ⟨fun k => b257Words[3+k.val]!, b257Words[0]!, b257Words[1]!, fun r => b257Words[18+r.val]!⟩
theorem b257OK : Valid A b257 := to_valid (wide := b257Words[2]!) (by decide) (by decide +kernel)
noncomputable def b258Words : Array Nat := word_file% "Words15/b258.bin"
noncomputable def b258 : Data 15 := ⟨fun k => b258Words[3+k.val]!, b258Words[0]!, b258Words[1]!, fun r => b258Words[18+r.val]!⟩
theorem b258OK : Valid A b258 := to_valid (wide := b258Words[2]!) (by decide) (by decide +kernel)
noncomputable def b259Words : Array Nat := word_file% "Words15/b259.bin"
noncomputable def b259 : Data 15 := ⟨fun k => b259Words[3+k.val]!, b259Words[0]!, b259Words[1]!, fun r => b259Words[18+r.val]!⟩
theorem b259OK : Valid A b259 := to_valid (wide := b259Words[2]!) (by decide) (by decide +kernel)
noncomputable def b260Words : Array Nat := word_file% "Words15/b260.bin"
noncomputable def b260 : Data 15 := ⟨fun k => b260Words[3+k.val]!, b260Words[0]!, b260Words[1]!, fun r => b260Words[18+r.val]!⟩
theorem b260OK : Valid A b260 := to_valid (wide := b260Words[2]!) (by decide) (by decide +kernel)
noncomputable def b261Words : Array Nat := word_file% "Words15/b261.bin"
noncomputable def b261 : Data 15 := ⟨fun k => b261Words[3+k.val]!, b261Words[0]!, b261Words[1]!, fun r => b261Words[18+r.val]!⟩
theorem b261OK : Valid A b261 := to_valid (wide := b261Words[2]!) (by decide) (by decide +kernel)
noncomputable def b262Words : Array Nat := word_file% "Words15/b262.bin"
noncomputable def b262 : Data 15 := ⟨fun k => b262Words[3+k.val]!, b262Words[0]!, b262Words[1]!, fun r => b262Words[18+r.val]!⟩
theorem b262OK : Valid A b262 := to_valid (wide := b262Words[2]!) (by decide) (by decide +kernel)
noncomputable def b263Words : Array Nat := word_file% "Words15/b263.bin"
noncomputable def b263 : Data 15 := ⟨fun k => b263Words[3+k.val]!, b263Words[0]!, b263Words[1]!, fun r => b263Words[18+r.val]!⟩
theorem b263OK : Valid A b263 := to_valid (wide := b263Words[2]!) (by decide) (by decide +kernel)
noncomputable def b264Words : Array Nat := word_file% "Words15/b264.bin"
noncomputable def b264 : Data 15 := ⟨fun k => b264Words[3+k.val]!, b264Words[0]!, b264Words[1]!, fun r => b264Words[18+r.val]!⟩
theorem b264OK : Valid A b264 := to_valid (wide := b264Words[2]!) (by decide) (by decide +kernel)
noncomputable def b265Words : Array Nat := word_file% "Words15/b265.bin"
noncomputable def b265 : Data 15 := ⟨fun k => b265Words[3+k.val]!, b265Words[0]!, b265Words[1]!, fun r => b265Words[18+r.val]!⟩
theorem b265OK : Valid A b265 := to_valid (wide := b265Words[2]!) (by decide) (by decide +kernel)
noncomputable def b266Words : Array Nat := word_file% "Words15/b266.bin"
noncomputable def b266 : Data 15 := ⟨fun k => b266Words[3+k.val]!, b266Words[0]!, b266Words[1]!, fun r => b266Words[18+r.val]!⟩
theorem b266OK : Valid A b266 := to_valid (wide := b266Words[2]!) (by decide) (by decide +kernel)
noncomputable def b267Words : Array Nat := word_file% "Words15/b267.bin"
noncomputable def b267 : Data 15 := ⟨fun k => b267Words[3+k.val]!, b267Words[0]!, b267Words[1]!, fun r => b267Words[18+r.val]!⟩
theorem b267OK : Valid A b267 := to_valid (wide := b267Words[2]!) (by decide) (by decide +kernel)
noncomputable def b268Words : Array Nat := word_file% "Words15/b268.bin"
noncomputable def b268 : Data 15 := ⟨fun k => b268Words[3+k.val]!, b268Words[0]!, b268Words[1]!, fun r => b268Words[18+r.val]!⟩
theorem b268OK : Valid A b268 := to_valid (wide := b268Words[2]!) (by decide) (by decide +kernel)
noncomputable def b269Words : Array Nat := word_file% "Words15/b269.bin"
noncomputable def b269 : Data 15 := ⟨fun k => b269Words[3+k.val]!, b269Words[0]!, b269Words[1]!, fun r => b269Words[18+r.val]!⟩
theorem b269OK : Valid A b269 := to_valid (wide := b269Words[2]!) (by decide) (by decide +kernel)
noncomputable def b270Words : Array Nat := word_file% "Words15/b270.bin"
noncomputable def b270 : Data 15 := ⟨fun k => b270Words[3+k.val]!, b270Words[0]!, b270Words[1]!, fun r => b270Words[18+r.val]!⟩
theorem b270OK : Valid A b270 := to_valid (wide := b270Words[2]!) (by decide) (by decide +kernel)
noncomputable def b271Words : Array Nat := word_file% "Words15/b271.bin"
noncomputable def b271 : Data 15 := ⟨fun k => b271Words[3+k.val]!, b271Words[0]!, b271Words[1]!, fun r => b271Words[18+r.val]!⟩
theorem b271OK : Valid A b271 := to_valid (wide := b271Words[2]!) (by decide) (by decide +kernel)
noncomputable def b272Words : Array Nat := word_file% "Words15/b272.bin"
noncomputable def b272 : Data 15 := ⟨fun k => b272Words[3+k.val]!, b272Words[0]!, b272Words[1]!, fun r => b272Words[18+r.val]!⟩
theorem b272OK : Valid A b272 := to_valid (wide := b272Words[2]!) (by decide) (by decide +kernel)
noncomputable def b273Words : Array Nat := word_file% "Words15/b273.bin"
noncomputable def b273 : Data 15 := ⟨fun k => b273Words[3+k.val]!, b273Words[0]!, b273Words[1]!, fun r => b273Words[18+r.val]!⟩
theorem b273OK : Valid A b273 := to_valid (wide := b273Words[2]!) (by decide) (by decide +kernel)
noncomputable def b274Words : Array Nat := word_file% "Words15/b274.bin"
noncomputable def b274 : Data 15 := ⟨fun k => b274Words[3+k.val]!, b274Words[0]!, b274Words[1]!, fun r => b274Words[18+r.val]!⟩
theorem b274OK : Valid A b274 := to_valid (wide := b274Words[2]!) (by decide) (by decide +kernel)
noncomputable def b275Words : Array Nat := word_file% "Words15/b275.bin"
noncomputable def b275 : Data 15 := ⟨fun k => b275Words[3+k.val]!, b275Words[0]!, b275Words[1]!, fun r => b275Words[18+r.val]!⟩
theorem b275OK : Valid A b275 := to_valid (wide := b275Words[2]!) (by decide) (by decide +kernel)
noncomputable def b276Words : Array Nat := word_file% "Words15/b276.bin"
noncomputable def b276 : Data 15 := ⟨fun k => b276Words[3+k.val]!, b276Words[0]!, b276Words[1]!, fun r => b276Words[18+r.val]!⟩
theorem b276OK : Valid A b276 := to_valid (wide := b276Words[2]!) (by decide) (by decide +kernel)
noncomputable def b277Words : Array Nat := word_file% "Words15/b277.bin"
noncomputable def b277 : Data 15 := ⟨fun k => b277Words[3+k.val]!, b277Words[0]!, b277Words[1]!, fun r => b277Words[18+r.val]!⟩
theorem b277OK : Valid A b277 := to_valid (wide := b277Words[2]!) (by decide) (by decide +kernel)
noncomputable def b278Words : Array Nat := word_file% "Words15/b278.bin"
noncomputable def b278 : Data 15 := ⟨fun k => b278Words[3+k.val]!, b278Words[0]!, b278Words[1]!, fun r => b278Words[18+r.val]!⟩
theorem b278OK : Valid A b278 := to_valid (wide := b278Words[2]!) (by decide) (by decide +kernel)
noncomputable def b279Words : Array Nat := word_file% "Words15/b279.bin"
noncomputable def b279 : Data 15 := ⟨fun k => b279Words[3+k.val]!, b279Words[0]!, b279Words[1]!, fun r => b279Words[18+r.val]!⟩
theorem b279OK : Valid A b279 := to_valid (wide := b279Words[2]!) (by decide) (by decide +kernel)
noncomputable def b280Words : Array Nat := word_file% "Words15/b280.bin"
noncomputable def b280 : Data 15 := ⟨fun k => b280Words[3+k.val]!, b280Words[0]!, b280Words[1]!, fun r => b280Words[18+r.val]!⟩
theorem b280OK : Valid A b280 := to_valid (wide := b280Words[2]!) (by decide) (by decide +kernel)
noncomputable def b281Words : Array Nat := word_file% "Words15/b281.bin"
noncomputable def b281 : Data 15 := ⟨fun k => b281Words[3+k.val]!, b281Words[0]!, b281Words[1]!, fun r => b281Words[18+r.val]!⟩
theorem b281OK : Valid A b281 := to_valid (wide := b281Words[2]!) (by decide) (by decide +kernel)
noncomputable def b282Words : Array Nat := word_file% "Words15/b282.bin"
noncomputable def b282 : Data 15 := ⟨fun k => b282Words[3+k.val]!, b282Words[0]!, b282Words[1]!, fun r => b282Words[18+r.val]!⟩
theorem b282OK : Valid A b282 := to_valid (wide := b282Words[2]!) (by decide) (by decide +kernel)
noncomputable def b283Words : Array Nat := word_file% "Words15/b283.bin"
noncomputable def b283 : Data 15 := ⟨fun k => b283Words[3+k.val]!, b283Words[0]!, b283Words[1]!, fun r => b283Words[18+r.val]!⟩
theorem b283OK : Valid A b283 := to_valid (wide := b283Words[2]!) (by decide) (by decide +kernel)
noncomputable def b284Words : Array Nat := word_file% "Words15/b284.bin"
noncomputable def b284 : Data 15 := ⟨fun k => b284Words[3+k.val]!, b284Words[0]!, b284Words[1]!, fun r => b284Words[18+r.val]!⟩
theorem b284OK : Valid A b284 := to_valid (wide := b284Words[2]!) (by decide) (by decide +kernel)
noncomputable def b285Words : Array Nat := word_file% "Words15/b285.bin"
noncomputable def b285 : Data 15 := ⟨fun k => b285Words[3+k.val]!, b285Words[0]!, b285Words[1]!, fun r => b285Words[18+r.val]!⟩
theorem b285OK : Valid A b285 := to_valid (wide := b285Words[2]!) (by decide) (by decide +kernel)
noncomputable def b286Words : Array Nat := word_file% "Words15/b286.bin"
noncomputable def b286 : Data 15 := ⟨fun k => b286Words[3+k.val]!, b286Words[0]!, b286Words[1]!, fun r => b286Words[18+r.val]!⟩
theorem b286OK : Valid A b286 := to_valid (wide := b286Words[2]!) (by decide) (by decide +kernel)
noncomputable def b287Words : Array Nat := word_file% "Words15/b287.bin"
noncomputable def b287 : Data 15 := ⟨fun k => b287Words[3+k.val]!, b287Words[0]!, b287Words[1]!, fun r => b287Words[18+r.val]!⟩
theorem b287OK : Valid A b287 := to_valid (wide := b287Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece5 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 264 then (if i < 252 then (if i < 246 then (if i < 243 then (if i < 241 then ⟨b240,b240OK⟩ else (if i < 242 then ⟨b241,b241OK⟩ else ⟨b242,b242OK⟩)) else (if i < 244 then ⟨b243,b243OK⟩ else (if i < 245 then ⟨b244,b244OK⟩ else ⟨b245,b245OK⟩))) else (if i < 249 then (if i < 247 then ⟨b246,b246OK⟩ else (if i < 248 then ⟨b247,b247OK⟩ else ⟨b248,b248OK⟩)) else (if i < 250 then ⟨b249,b249OK⟩ else (if i < 251 then ⟨b250,b250OK⟩ else ⟨b251,b251OK⟩)))) else (if i < 258 then (if i < 255 then (if i < 253 then ⟨b252,b252OK⟩ else (if i < 254 then ⟨b253,b253OK⟩ else ⟨b254,b254OK⟩)) else (if i < 256 then ⟨b255,b255OK⟩ else (if i < 257 then ⟨b256,b256OK⟩ else ⟨b257,b257OK⟩))) else (if i < 261 then (if i < 259 then ⟨b258,b258OK⟩ else (if i < 260 then ⟨b259,b259OK⟩ else ⟨b260,b260OK⟩)) else (if i < 262 then ⟨b261,b261OK⟩ else (if i < 263 then ⟨b262,b262OK⟩ else ⟨b263,b263OK⟩))))) else (if i < 276 then (if i < 270 then (if i < 267 then (if i < 265 then ⟨b264,b264OK⟩ else (if i < 266 then ⟨b265,b265OK⟩ else ⟨b266,b266OK⟩)) else (if i < 268 then ⟨b267,b267OK⟩ else (if i < 269 then ⟨b268,b268OK⟩ else ⟨b269,b269OK⟩))) else (if i < 273 then (if i < 271 then ⟨b270,b270OK⟩ else (if i < 272 then ⟨b271,b271OK⟩ else ⟨b272,b272OK⟩)) else (if i < 274 then ⟨b273,b273OK⟩ else (if i < 275 then ⟨b274,b274OK⟩ else ⟨b275,b275OK⟩)))) else (if i < 282 then (if i < 279 then (if i < 277 then ⟨b276,b276OK⟩ else (if i < 278 then ⟨b277,b277OK⟩ else ⟨b278,b278OK⟩)) else (if i < 280 then ⟨b279,b279OK⟩ else (if i < 281 then ⟨b280,b280OK⟩ else ⟨b281,b281OK⟩))) else (if i < 285 then (if i < 283 then ⟨b282,b282OK⟩ else (if i < 284 then ⟨b283,b283OK⟩ else ⟨b284,b284OK⟩)) else (if i < 286 then ⟨b285,b285OK⟩ else (if i < 287 then ⟨b286,b286OK⟩ else ⟨b287,b287OK⟩))))))
end Numerics15
