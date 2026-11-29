import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b288Words : Array Nat := word_file% "Words15/b288.bin"
noncomputable def b288 : Data 15 := ⟨fun k => b288Words[3+k.val]!, b288Words[0]!, b288Words[1]!, fun r => b288Words[18+r.val]!⟩
theorem b288OK : Valid A b288 := to_valid (wide := b288Words[2]!) (by decide) (by decide +kernel)
noncomputable def b289Words : Array Nat := word_file% "Words15/b289.bin"
noncomputable def b289 : Data 15 := ⟨fun k => b289Words[3+k.val]!, b289Words[0]!, b289Words[1]!, fun r => b289Words[18+r.val]!⟩
theorem b289OK : Valid A b289 := to_valid (wide := b289Words[2]!) (by decide) (by decide +kernel)
noncomputable def b290Words : Array Nat := word_file% "Words15/b290.bin"
noncomputable def b290 : Data 15 := ⟨fun k => b290Words[3+k.val]!, b290Words[0]!, b290Words[1]!, fun r => b290Words[18+r.val]!⟩
theorem b290OK : Valid A b290 := to_valid (wide := b290Words[2]!) (by decide) (by decide +kernel)
noncomputable def b291Words : Array Nat := word_file% "Words15/b291.bin"
noncomputable def b291 : Data 15 := ⟨fun k => b291Words[3+k.val]!, b291Words[0]!, b291Words[1]!, fun r => b291Words[18+r.val]!⟩
theorem b291OK : Valid A b291 := to_valid (wide := b291Words[2]!) (by decide) (by decide +kernel)
noncomputable def b292Words : Array Nat := word_file% "Words15/b292.bin"
noncomputable def b292 : Data 15 := ⟨fun k => b292Words[3+k.val]!, b292Words[0]!, b292Words[1]!, fun r => b292Words[18+r.val]!⟩
theorem b292OK : Valid A b292 := to_valid (wide := b292Words[2]!) (by decide) (by decide +kernel)
noncomputable def b293Words : Array Nat := word_file% "Words15/b293.bin"
noncomputable def b293 : Data 15 := ⟨fun k => b293Words[3+k.val]!, b293Words[0]!, b293Words[1]!, fun r => b293Words[18+r.val]!⟩
theorem b293OK : Valid A b293 := to_valid (wide := b293Words[2]!) (by decide) (by decide +kernel)
noncomputable def b294Words : Array Nat := word_file% "Words15/b294.bin"
noncomputable def b294 : Data 15 := ⟨fun k => b294Words[3+k.val]!, b294Words[0]!, b294Words[1]!, fun r => b294Words[18+r.val]!⟩
theorem b294OK : Valid A b294 := to_valid (wide := b294Words[2]!) (by decide) (by decide +kernel)
noncomputable def b295Words : Array Nat := word_file% "Words15/b295.bin"
noncomputable def b295 : Data 15 := ⟨fun k => b295Words[3+k.val]!, b295Words[0]!, b295Words[1]!, fun r => b295Words[18+r.val]!⟩
theorem b295OK : Valid A b295 := to_valid (wide := b295Words[2]!) (by decide) (by decide +kernel)
noncomputable def b296Words : Array Nat := word_file% "Words15/b296.bin"
noncomputable def b296 : Data 15 := ⟨fun k => b296Words[3+k.val]!, b296Words[0]!, b296Words[1]!, fun r => b296Words[18+r.val]!⟩
theorem b296OK : Valid A b296 := to_valid (wide := b296Words[2]!) (by decide) (by decide +kernel)
noncomputable def b297Words : Array Nat := word_file% "Words15/b297.bin"
noncomputable def b297 : Data 15 := ⟨fun k => b297Words[3+k.val]!, b297Words[0]!, b297Words[1]!, fun r => b297Words[18+r.val]!⟩
theorem b297OK : Valid A b297 := to_valid (wide := b297Words[2]!) (by decide) (by decide +kernel)
noncomputable def b298Words : Array Nat := word_file% "Words15/b298.bin"
noncomputable def b298 : Data 15 := ⟨fun k => b298Words[3+k.val]!, b298Words[0]!, b298Words[1]!, fun r => b298Words[18+r.val]!⟩
theorem b298OK : Valid A b298 := to_valid (wide := b298Words[2]!) (by decide) (by decide +kernel)
noncomputable def b299Words : Array Nat := word_file% "Words15/b299.bin"
noncomputable def b299 : Data 15 := ⟨fun k => b299Words[3+k.val]!, b299Words[0]!, b299Words[1]!, fun r => b299Words[18+r.val]!⟩
theorem b299OK : Valid A b299 := to_valid (wide := b299Words[2]!) (by decide) (by decide +kernel)
noncomputable def b300Words : Array Nat := word_file% "Words15/b300.bin"
noncomputable def b300 : Data 15 := ⟨fun k => b300Words[3+k.val]!, b300Words[0]!, b300Words[1]!, fun r => b300Words[18+r.val]!⟩
theorem b300OK : Valid A b300 := to_valid (wide := b300Words[2]!) (by decide) (by decide +kernel)
noncomputable def b301Words : Array Nat := word_file% "Words15/b301.bin"
noncomputable def b301 : Data 15 := ⟨fun k => b301Words[3+k.val]!, b301Words[0]!, b301Words[1]!, fun r => b301Words[18+r.val]!⟩
theorem b301OK : Valid A b301 := to_valid (wide := b301Words[2]!) (by decide) (by decide +kernel)
noncomputable def b302Words : Array Nat := word_file% "Words15/b302.bin"
noncomputable def b302 : Data 15 := ⟨fun k => b302Words[3+k.val]!, b302Words[0]!, b302Words[1]!, fun r => b302Words[18+r.val]!⟩
theorem b302OK : Valid A b302 := to_valid (wide := b302Words[2]!) (by decide) (by decide +kernel)
noncomputable def b303Words : Array Nat := word_file% "Words15/b303.bin"
noncomputable def b303 : Data 15 := ⟨fun k => b303Words[3+k.val]!, b303Words[0]!, b303Words[1]!, fun r => b303Words[18+r.val]!⟩
theorem b303OK : Valid A b303 := to_valid (wide := b303Words[2]!) (by decide) (by decide +kernel)
noncomputable def b304Words : Array Nat := word_file% "Words15/b304.bin"
noncomputable def b304 : Data 15 := ⟨fun k => b304Words[3+k.val]!, b304Words[0]!, b304Words[1]!, fun r => b304Words[18+r.val]!⟩
theorem b304OK : Valid A b304 := to_valid (wide := b304Words[2]!) (by decide) (by decide +kernel)
noncomputable def b305Words : Array Nat := word_file% "Words15/b305.bin"
noncomputable def b305 : Data 15 := ⟨fun k => b305Words[3+k.val]!, b305Words[0]!, b305Words[1]!, fun r => b305Words[18+r.val]!⟩
theorem b305OK : Valid A b305 := to_valid (wide := b305Words[2]!) (by decide) (by decide +kernel)
noncomputable def b306Words : Array Nat := word_file% "Words15/b306.bin"
noncomputable def b306 : Data 15 := ⟨fun k => b306Words[3+k.val]!, b306Words[0]!, b306Words[1]!, fun r => b306Words[18+r.val]!⟩
theorem b306OK : Valid A b306 := to_valid (wide := b306Words[2]!) (by decide) (by decide +kernel)
noncomputable def b307Words : Array Nat := word_file% "Words15/b307.bin"
noncomputable def b307 : Data 15 := ⟨fun k => b307Words[3+k.val]!, b307Words[0]!, b307Words[1]!, fun r => b307Words[18+r.val]!⟩
theorem b307OK : Valid A b307 := to_valid (wide := b307Words[2]!) (by decide) (by decide +kernel)
noncomputable def b308Words : Array Nat := word_file% "Words15/b308.bin"
noncomputable def b308 : Data 15 := ⟨fun k => b308Words[3+k.val]!, b308Words[0]!, b308Words[1]!, fun r => b308Words[18+r.val]!⟩
theorem b308OK : Valid A b308 := to_valid (wide := b308Words[2]!) (by decide) (by decide +kernel)
noncomputable def b309Words : Array Nat := word_file% "Words15/b309.bin"
noncomputable def b309 : Data 15 := ⟨fun k => b309Words[3+k.val]!, b309Words[0]!, b309Words[1]!, fun r => b309Words[18+r.val]!⟩
theorem b309OK : Valid A b309 := to_valid (wide := b309Words[2]!) (by decide) (by decide +kernel)
noncomputable def b310Words : Array Nat := word_file% "Words15/b310.bin"
noncomputable def b310 : Data 15 := ⟨fun k => b310Words[3+k.val]!, b310Words[0]!, b310Words[1]!, fun r => b310Words[18+r.val]!⟩
theorem b310OK : Valid A b310 := to_valid (wide := b310Words[2]!) (by decide) (by decide +kernel)
noncomputable def b311Words : Array Nat := word_file% "Words15/b311.bin"
noncomputable def b311 : Data 15 := ⟨fun k => b311Words[3+k.val]!, b311Words[0]!, b311Words[1]!, fun r => b311Words[18+r.val]!⟩
theorem b311OK : Valid A b311 := to_valid (wide := b311Words[2]!) (by decide) (by decide +kernel)
noncomputable def b312Words : Array Nat := word_file% "Words15/b312.bin"
noncomputable def b312 : Data 15 := ⟨fun k => b312Words[3+k.val]!, b312Words[0]!, b312Words[1]!, fun r => b312Words[18+r.val]!⟩
theorem b312OK : Valid A b312 := to_valid (wide := b312Words[2]!) (by decide) (by decide +kernel)
noncomputable def b313Words : Array Nat := word_file% "Words15/b313.bin"
noncomputable def b313 : Data 15 := ⟨fun k => b313Words[3+k.val]!, b313Words[0]!, b313Words[1]!, fun r => b313Words[18+r.val]!⟩
theorem b313OK : Valid A b313 := to_valid (wide := b313Words[2]!) (by decide) (by decide +kernel)
noncomputable def b314Words : Array Nat := word_file% "Words15/b314.bin"
noncomputable def b314 : Data 15 := ⟨fun k => b314Words[3+k.val]!, b314Words[0]!, b314Words[1]!, fun r => b314Words[18+r.val]!⟩
theorem b314OK : Valid A b314 := to_valid (wide := b314Words[2]!) (by decide) (by decide +kernel)
noncomputable def b315Words : Array Nat := word_file% "Words15/b315.bin"
noncomputable def b315 : Data 15 := ⟨fun k => b315Words[3+k.val]!, b315Words[0]!, b315Words[1]!, fun r => b315Words[18+r.val]!⟩
theorem b315OK : Valid A b315 := to_valid (wide := b315Words[2]!) (by decide) (by decide +kernel)
noncomputable def b316Words : Array Nat := word_file% "Words15/b316.bin"
noncomputable def b316 : Data 15 := ⟨fun k => b316Words[3+k.val]!, b316Words[0]!, b316Words[1]!, fun r => b316Words[18+r.val]!⟩
theorem b316OK : Valid A b316 := to_valid (wide := b316Words[2]!) (by decide) (by decide +kernel)
noncomputable def b317Words : Array Nat := word_file% "Words15/b317.bin"
noncomputable def b317 : Data 15 := ⟨fun k => b317Words[3+k.val]!, b317Words[0]!, b317Words[1]!, fun r => b317Words[18+r.val]!⟩
theorem b317OK : Valid A b317 := to_valid (wide := b317Words[2]!) (by decide) (by decide +kernel)
noncomputable def b318Words : Array Nat := word_file% "Words15/b318.bin"
noncomputable def b318 : Data 15 := ⟨fun k => b318Words[3+k.val]!, b318Words[0]!, b318Words[1]!, fun r => b318Words[18+r.val]!⟩
theorem b318OK : Valid A b318 := to_valid (wide := b318Words[2]!) (by decide) (by decide +kernel)
noncomputable def b319Words : Array Nat := word_file% "Words15/b319.bin"
noncomputable def b319 : Data 15 := ⟨fun k => b319Words[3+k.val]!, b319Words[0]!, b319Words[1]!, fun r => b319Words[18+r.val]!⟩
theorem b319OK : Valid A b319 := to_valid (wide := b319Words[2]!) (by decide) (by decide +kernel)
noncomputable def b320Words : Array Nat := word_file% "Words15/b320.bin"
noncomputable def b320 : Data 15 := ⟨fun k => b320Words[3+k.val]!, b320Words[0]!, b320Words[1]!, fun r => b320Words[18+r.val]!⟩
theorem b320OK : Valid A b320 := to_valid (wide := b320Words[2]!) (by decide) (by decide +kernel)
noncomputable def b321Words : Array Nat := word_file% "Words15/b321.bin"
noncomputable def b321 : Data 15 := ⟨fun k => b321Words[3+k.val]!, b321Words[0]!, b321Words[1]!, fun r => b321Words[18+r.val]!⟩
theorem b321OK : Valid A b321 := to_valid (wide := b321Words[2]!) (by decide) (by decide +kernel)
noncomputable def b322Words : Array Nat := word_file% "Words15/b322.bin"
noncomputable def b322 : Data 15 := ⟨fun k => b322Words[3+k.val]!, b322Words[0]!, b322Words[1]!, fun r => b322Words[18+r.val]!⟩
theorem b322OK : Valid A b322 := to_valid (wide := b322Words[2]!) (by decide) (by decide +kernel)
noncomputable def b323Words : Array Nat := word_file% "Words15/b323.bin"
noncomputable def b323 : Data 15 := ⟨fun k => b323Words[3+k.val]!, b323Words[0]!, b323Words[1]!, fun r => b323Words[18+r.val]!⟩
theorem b323OK : Valid A b323 := to_valid (wide := b323Words[2]!) (by decide) (by decide +kernel)
noncomputable def b324Words : Array Nat := word_file% "Words15/b324.bin"
noncomputable def b324 : Data 15 := ⟨fun k => b324Words[3+k.val]!, b324Words[0]!, b324Words[1]!, fun r => b324Words[18+r.val]!⟩
theorem b324OK : Valid A b324 := to_valid (wide := b324Words[2]!) (by decide) (by decide +kernel)
noncomputable def b325Words : Array Nat := word_file% "Words15/b325.bin"
noncomputable def b325 : Data 15 := ⟨fun k => b325Words[3+k.val]!, b325Words[0]!, b325Words[1]!, fun r => b325Words[18+r.val]!⟩
theorem b325OK : Valid A b325 := to_valid (wide := b325Words[2]!) (by decide) (by decide +kernel)
noncomputable def b326Words : Array Nat := word_file% "Words15/b326.bin"
noncomputable def b326 : Data 15 := ⟨fun k => b326Words[3+k.val]!, b326Words[0]!, b326Words[1]!, fun r => b326Words[18+r.val]!⟩
theorem b326OK : Valid A b326 := to_valid (wide := b326Words[2]!) (by decide) (by decide +kernel)
noncomputable def b327Words : Array Nat := word_file% "Words15/b327.bin"
noncomputable def b327 : Data 15 := ⟨fun k => b327Words[3+k.val]!, b327Words[0]!, b327Words[1]!, fun r => b327Words[18+r.val]!⟩
theorem b327OK : Valid A b327 := to_valid (wide := b327Words[2]!) (by decide) (by decide +kernel)
noncomputable def b328Words : Array Nat := word_file% "Words15/b328.bin"
noncomputable def b328 : Data 15 := ⟨fun k => b328Words[3+k.val]!, b328Words[0]!, b328Words[1]!, fun r => b328Words[18+r.val]!⟩
theorem b328OK : Valid A b328 := to_valid (wide := b328Words[2]!) (by decide) (by decide +kernel)
noncomputable def b329Words : Array Nat := word_file% "Words15/b329.bin"
noncomputable def b329 : Data 15 := ⟨fun k => b329Words[3+k.val]!, b329Words[0]!, b329Words[1]!, fun r => b329Words[18+r.val]!⟩
theorem b329OK : Valid A b329 := to_valid (wide := b329Words[2]!) (by decide) (by decide +kernel)
noncomputable def b330Words : Array Nat := word_file% "Words15/b330.bin"
noncomputable def b330 : Data 15 := ⟨fun k => b330Words[3+k.val]!, b330Words[0]!, b330Words[1]!, fun r => b330Words[18+r.val]!⟩
theorem b330OK : Valid A b330 := to_valid (wide := b330Words[2]!) (by decide) (by decide +kernel)
noncomputable def b331Words : Array Nat := word_file% "Words15/b331.bin"
noncomputable def b331 : Data 15 := ⟨fun k => b331Words[3+k.val]!, b331Words[0]!, b331Words[1]!, fun r => b331Words[18+r.val]!⟩
theorem b331OK : Valid A b331 := to_valid (wide := b331Words[2]!) (by decide) (by decide +kernel)
noncomputable def b332Words : Array Nat := word_file% "Words15/b332.bin"
noncomputable def b332 : Data 15 := ⟨fun k => b332Words[3+k.val]!, b332Words[0]!, b332Words[1]!, fun r => b332Words[18+r.val]!⟩
theorem b332OK : Valid A b332 := to_valid (wide := b332Words[2]!) (by decide) (by decide +kernel)
noncomputable def b333Words : Array Nat := word_file% "Words15/b333.bin"
noncomputable def b333 : Data 15 := ⟨fun k => b333Words[3+k.val]!, b333Words[0]!, b333Words[1]!, fun r => b333Words[18+r.val]!⟩
theorem b333OK : Valid A b333 := to_valid (wide := b333Words[2]!) (by decide) (by decide +kernel)
noncomputable def b334Words : Array Nat := word_file% "Words15/b334.bin"
noncomputable def b334 : Data 15 := ⟨fun k => b334Words[3+k.val]!, b334Words[0]!, b334Words[1]!, fun r => b334Words[18+r.val]!⟩
theorem b334OK : Valid A b334 := to_valid (wide := b334Words[2]!) (by decide) (by decide +kernel)
noncomputable def b335Words : Array Nat := word_file% "Words15/b335.bin"
noncomputable def b335 : Data 15 := ⟨fun k => b335Words[3+k.val]!, b335Words[0]!, b335Words[1]!, fun r => b335Words[18+r.val]!⟩
theorem b335OK : Valid A b335 := to_valid (wide := b335Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece6 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 312 then (if i < 300 then (if i < 294 then (if i < 291 then (if i < 289 then ⟨b288,b288OK⟩ else (if i < 290 then ⟨b289,b289OK⟩ else ⟨b290,b290OK⟩)) else (if i < 292 then ⟨b291,b291OK⟩ else (if i < 293 then ⟨b292,b292OK⟩ else ⟨b293,b293OK⟩))) else (if i < 297 then (if i < 295 then ⟨b294,b294OK⟩ else (if i < 296 then ⟨b295,b295OK⟩ else ⟨b296,b296OK⟩)) else (if i < 298 then ⟨b297,b297OK⟩ else (if i < 299 then ⟨b298,b298OK⟩ else ⟨b299,b299OK⟩)))) else (if i < 306 then (if i < 303 then (if i < 301 then ⟨b300,b300OK⟩ else (if i < 302 then ⟨b301,b301OK⟩ else ⟨b302,b302OK⟩)) else (if i < 304 then ⟨b303,b303OK⟩ else (if i < 305 then ⟨b304,b304OK⟩ else ⟨b305,b305OK⟩))) else (if i < 309 then (if i < 307 then ⟨b306,b306OK⟩ else (if i < 308 then ⟨b307,b307OK⟩ else ⟨b308,b308OK⟩)) else (if i < 310 then ⟨b309,b309OK⟩ else (if i < 311 then ⟨b310,b310OK⟩ else ⟨b311,b311OK⟩))))) else (if i < 324 then (if i < 318 then (if i < 315 then (if i < 313 then ⟨b312,b312OK⟩ else (if i < 314 then ⟨b313,b313OK⟩ else ⟨b314,b314OK⟩)) else (if i < 316 then ⟨b315,b315OK⟩ else (if i < 317 then ⟨b316,b316OK⟩ else ⟨b317,b317OK⟩))) else (if i < 321 then (if i < 319 then ⟨b318,b318OK⟩ else (if i < 320 then ⟨b319,b319OK⟩ else ⟨b320,b320OK⟩)) else (if i < 322 then ⟨b321,b321OK⟩ else (if i < 323 then ⟨b322,b322OK⟩ else ⟨b323,b323OK⟩)))) else (if i < 330 then (if i < 327 then (if i < 325 then ⟨b324,b324OK⟩ else (if i < 326 then ⟨b325,b325OK⟩ else ⟨b326,b326OK⟩)) else (if i < 328 then ⟨b327,b327OK⟩ else (if i < 329 then ⟨b328,b328OK⟩ else ⟨b329,b329OK⟩))) else (if i < 333 then (if i < 331 then ⟨b330,b330OK⟩ else (if i < 332 then ⟨b331,b331OK⟩ else ⟨b332,b332OK⟩)) else (if i < 334 then ⟨b333,b333OK⟩ else (if i < 335 then ⟨b334,b334OK⟩ else ⟨b335,b335OK⟩))))))
end Numerics15
