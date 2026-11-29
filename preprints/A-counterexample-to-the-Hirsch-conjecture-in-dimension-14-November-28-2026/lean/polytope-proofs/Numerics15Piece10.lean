import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b480Words : Array Nat := word_file% "Words15/b480.bin"
noncomputable def b480 : Data 15 := ⟨fun k => b480Words[3+k.val]!, b480Words[0]!, b480Words[1]!, fun r => b480Words[18+r.val]!⟩
theorem b480OK : Valid A b480 := to_valid (wide := b480Words[2]!) (by decide) (by decide +kernel)
noncomputable def b481Words : Array Nat := word_file% "Words15/b481.bin"
noncomputable def b481 : Data 15 := ⟨fun k => b481Words[3+k.val]!, b481Words[0]!, b481Words[1]!, fun r => b481Words[18+r.val]!⟩
theorem b481OK : Valid A b481 := to_valid (wide := b481Words[2]!) (by decide) (by decide +kernel)
noncomputable def b482Words : Array Nat := word_file% "Words15/b482.bin"
noncomputable def b482 : Data 15 := ⟨fun k => b482Words[3+k.val]!, b482Words[0]!, b482Words[1]!, fun r => b482Words[18+r.val]!⟩
theorem b482OK : Valid A b482 := to_valid (wide := b482Words[2]!) (by decide) (by decide +kernel)
noncomputable def b483Words : Array Nat := word_file% "Words15/b483.bin"
noncomputable def b483 : Data 15 := ⟨fun k => b483Words[3+k.val]!, b483Words[0]!, b483Words[1]!, fun r => b483Words[18+r.val]!⟩
theorem b483OK : Valid A b483 := to_valid (wide := b483Words[2]!) (by decide) (by decide +kernel)
noncomputable def b484Words : Array Nat := word_file% "Words15/b484.bin"
noncomputable def b484 : Data 15 := ⟨fun k => b484Words[3+k.val]!, b484Words[0]!, b484Words[1]!, fun r => b484Words[18+r.val]!⟩
theorem b484OK : Valid A b484 := to_valid (wide := b484Words[2]!) (by decide) (by decide +kernel)
noncomputable def b485Words : Array Nat := word_file% "Words15/b485.bin"
noncomputable def b485 : Data 15 := ⟨fun k => b485Words[3+k.val]!, b485Words[0]!, b485Words[1]!, fun r => b485Words[18+r.val]!⟩
theorem b485OK : Valid A b485 := to_valid (wide := b485Words[2]!) (by decide) (by decide +kernel)
noncomputable def b486Words : Array Nat := word_file% "Words15/b486.bin"
noncomputable def b486 : Data 15 := ⟨fun k => b486Words[3+k.val]!, b486Words[0]!, b486Words[1]!, fun r => b486Words[18+r.val]!⟩
theorem b486OK : Valid A b486 := to_valid (wide := b486Words[2]!) (by decide) (by decide +kernel)
noncomputable def b487Words : Array Nat := word_file% "Words15/b487.bin"
noncomputable def b487 : Data 15 := ⟨fun k => b487Words[3+k.val]!, b487Words[0]!, b487Words[1]!, fun r => b487Words[18+r.val]!⟩
theorem b487OK : Valid A b487 := to_valid (wide := b487Words[2]!) (by decide) (by decide +kernel)
noncomputable def b488Words : Array Nat := word_file% "Words15/b488.bin"
noncomputable def b488 : Data 15 := ⟨fun k => b488Words[3+k.val]!, b488Words[0]!, b488Words[1]!, fun r => b488Words[18+r.val]!⟩
theorem b488OK : Valid A b488 := to_valid (wide := b488Words[2]!) (by decide) (by decide +kernel)
noncomputable def b489Words : Array Nat := word_file% "Words15/b489.bin"
noncomputable def b489 : Data 15 := ⟨fun k => b489Words[3+k.val]!, b489Words[0]!, b489Words[1]!, fun r => b489Words[18+r.val]!⟩
theorem b489OK : Valid A b489 := to_valid (wide := b489Words[2]!) (by decide) (by decide +kernel)
noncomputable def b490Words : Array Nat := word_file% "Words15/b490.bin"
noncomputable def b490 : Data 15 := ⟨fun k => b490Words[3+k.val]!, b490Words[0]!, b490Words[1]!, fun r => b490Words[18+r.val]!⟩
theorem b490OK : Valid A b490 := to_valid (wide := b490Words[2]!) (by decide) (by decide +kernel)
noncomputable def b491Words : Array Nat := word_file% "Words15/b491.bin"
noncomputable def b491 : Data 15 := ⟨fun k => b491Words[3+k.val]!, b491Words[0]!, b491Words[1]!, fun r => b491Words[18+r.val]!⟩
theorem b491OK : Valid A b491 := to_valid (wide := b491Words[2]!) (by decide) (by decide +kernel)
noncomputable def b492Words : Array Nat := word_file% "Words15/b492.bin"
noncomputable def b492 : Data 15 := ⟨fun k => b492Words[3+k.val]!, b492Words[0]!, b492Words[1]!, fun r => b492Words[18+r.val]!⟩
theorem b492OK : Valid A b492 := to_valid (wide := b492Words[2]!) (by decide) (by decide +kernel)
noncomputable def b493Words : Array Nat := word_file% "Words15/b493.bin"
noncomputable def b493 : Data 15 := ⟨fun k => b493Words[3+k.val]!, b493Words[0]!, b493Words[1]!, fun r => b493Words[18+r.val]!⟩
theorem b493OK : Valid A b493 := to_valid (wide := b493Words[2]!) (by decide) (by decide +kernel)
noncomputable def b494Words : Array Nat := word_file% "Words15/b494.bin"
noncomputable def b494 : Data 15 := ⟨fun k => b494Words[3+k.val]!, b494Words[0]!, b494Words[1]!, fun r => b494Words[18+r.val]!⟩
theorem b494OK : Valid A b494 := to_valid (wide := b494Words[2]!) (by decide) (by decide +kernel)
noncomputable def b495Words : Array Nat := word_file% "Words15/b495.bin"
noncomputable def b495 : Data 15 := ⟨fun k => b495Words[3+k.val]!, b495Words[0]!, b495Words[1]!, fun r => b495Words[18+r.val]!⟩
theorem b495OK : Valid A b495 := to_valid (wide := b495Words[2]!) (by decide) (by decide +kernel)
noncomputable def b496Words : Array Nat := word_file% "Words15/b496.bin"
noncomputable def b496 : Data 15 := ⟨fun k => b496Words[3+k.val]!, b496Words[0]!, b496Words[1]!, fun r => b496Words[18+r.val]!⟩
theorem b496OK : Valid A b496 := to_valid (wide := b496Words[2]!) (by decide) (by decide +kernel)
noncomputable def b497Words : Array Nat := word_file% "Words15/b497.bin"
noncomputable def b497 : Data 15 := ⟨fun k => b497Words[3+k.val]!, b497Words[0]!, b497Words[1]!, fun r => b497Words[18+r.val]!⟩
theorem b497OK : Valid A b497 := to_valid (wide := b497Words[2]!) (by decide) (by decide +kernel)
noncomputable def b498Words : Array Nat := word_file% "Words15/b498.bin"
noncomputable def b498 : Data 15 := ⟨fun k => b498Words[3+k.val]!, b498Words[0]!, b498Words[1]!, fun r => b498Words[18+r.val]!⟩
theorem b498OK : Valid A b498 := to_valid (wide := b498Words[2]!) (by decide) (by decide +kernel)
noncomputable def b499Words : Array Nat := word_file% "Words15/b499.bin"
noncomputable def b499 : Data 15 := ⟨fun k => b499Words[3+k.val]!, b499Words[0]!, b499Words[1]!, fun r => b499Words[18+r.val]!⟩
theorem b499OK : Valid A b499 := to_valid (wide := b499Words[2]!) (by decide) (by decide +kernel)
noncomputable def b500Words : Array Nat := word_file% "Words15/b500.bin"
noncomputable def b500 : Data 15 := ⟨fun k => b500Words[3+k.val]!, b500Words[0]!, b500Words[1]!, fun r => b500Words[18+r.val]!⟩
theorem b500OK : Valid A b500 := to_valid (wide := b500Words[2]!) (by decide) (by decide +kernel)
noncomputable def b501Words : Array Nat := word_file% "Words15/b501.bin"
noncomputable def b501 : Data 15 := ⟨fun k => b501Words[3+k.val]!, b501Words[0]!, b501Words[1]!, fun r => b501Words[18+r.val]!⟩
theorem b501OK : Valid A b501 := to_valid (wide := b501Words[2]!) (by decide) (by decide +kernel)
noncomputable def b502Words : Array Nat := word_file% "Words15/b502.bin"
noncomputable def b502 : Data 15 := ⟨fun k => b502Words[3+k.val]!, b502Words[0]!, b502Words[1]!, fun r => b502Words[18+r.val]!⟩
theorem b502OK : Valid A b502 := to_valid (wide := b502Words[2]!) (by decide) (by decide +kernel)
noncomputable def b503Words : Array Nat := word_file% "Words15/b503.bin"
noncomputable def b503 : Data 15 := ⟨fun k => b503Words[3+k.val]!, b503Words[0]!, b503Words[1]!, fun r => b503Words[18+r.val]!⟩
theorem b503OK : Valid A b503 := to_valid (wide := b503Words[2]!) (by decide) (by decide +kernel)
noncomputable def b504Words : Array Nat := word_file% "Words15/b504.bin"
noncomputable def b504 : Data 15 := ⟨fun k => b504Words[3+k.val]!, b504Words[0]!, b504Words[1]!, fun r => b504Words[18+r.val]!⟩
theorem b504OK : Valid A b504 := to_valid (wide := b504Words[2]!) (by decide) (by decide +kernel)
noncomputable def b505Words : Array Nat := word_file% "Words15/b505.bin"
noncomputable def b505 : Data 15 := ⟨fun k => b505Words[3+k.val]!, b505Words[0]!, b505Words[1]!, fun r => b505Words[18+r.val]!⟩
theorem b505OK : Valid A b505 := to_valid (wide := b505Words[2]!) (by decide) (by decide +kernel)
noncomputable def b506Words : Array Nat := word_file% "Words15/b506.bin"
noncomputable def b506 : Data 15 := ⟨fun k => b506Words[3+k.val]!, b506Words[0]!, b506Words[1]!, fun r => b506Words[18+r.val]!⟩
theorem b506OK : Valid A b506 := to_valid (wide := b506Words[2]!) (by decide) (by decide +kernel)
noncomputable def b507Words : Array Nat := word_file% "Words15/b507.bin"
noncomputable def b507 : Data 15 := ⟨fun k => b507Words[3+k.val]!, b507Words[0]!, b507Words[1]!, fun r => b507Words[18+r.val]!⟩
theorem b507OK : Valid A b507 := to_valid (wide := b507Words[2]!) (by decide) (by decide +kernel)
noncomputable def b508Words : Array Nat := word_file% "Words15/b508.bin"
noncomputable def b508 : Data 15 := ⟨fun k => b508Words[3+k.val]!, b508Words[0]!, b508Words[1]!, fun r => b508Words[18+r.val]!⟩
theorem b508OK : Valid A b508 := to_valid (wide := b508Words[2]!) (by decide) (by decide +kernel)
noncomputable def b509Words : Array Nat := word_file% "Words15/b509.bin"
noncomputable def b509 : Data 15 := ⟨fun k => b509Words[3+k.val]!, b509Words[0]!, b509Words[1]!, fun r => b509Words[18+r.val]!⟩
theorem b509OK : Valid A b509 := to_valid (wide := b509Words[2]!) (by decide) (by decide +kernel)
noncomputable def b510Words : Array Nat := word_file% "Words15/b510.bin"
noncomputable def b510 : Data 15 := ⟨fun k => b510Words[3+k.val]!, b510Words[0]!, b510Words[1]!, fun r => b510Words[18+r.val]!⟩
theorem b510OK : Valid A b510 := to_valid (wide := b510Words[2]!) (by decide) (by decide +kernel)
noncomputable def b511Words : Array Nat := word_file% "Words15/b511.bin"
noncomputable def b511 : Data 15 := ⟨fun k => b511Words[3+k.val]!, b511Words[0]!, b511Words[1]!, fun r => b511Words[18+r.val]!⟩
theorem b511OK : Valid A b511 := to_valid (wide := b511Words[2]!) (by decide) (by decide +kernel)
noncomputable def b512Words : Array Nat := word_file% "Words15/b512.bin"
noncomputable def b512 : Data 15 := ⟨fun k => b512Words[3+k.val]!, b512Words[0]!, b512Words[1]!, fun r => b512Words[18+r.val]!⟩
theorem b512OK : Valid A b512 := to_valid (wide := b512Words[2]!) (by decide) (by decide +kernel)
noncomputable def b513Words : Array Nat := word_file% "Words15/b513.bin"
noncomputable def b513 : Data 15 := ⟨fun k => b513Words[3+k.val]!, b513Words[0]!, b513Words[1]!, fun r => b513Words[18+r.val]!⟩
theorem b513OK : Valid A b513 := to_valid (wide := b513Words[2]!) (by decide) (by decide +kernel)
noncomputable def b514Words : Array Nat := word_file% "Words15/b514.bin"
noncomputable def b514 : Data 15 := ⟨fun k => b514Words[3+k.val]!, b514Words[0]!, b514Words[1]!, fun r => b514Words[18+r.val]!⟩
theorem b514OK : Valid A b514 := to_valid (wide := b514Words[2]!) (by decide) (by decide +kernel)
noncomputable def b515Words : Array Nat := word_file% "Words15/b515.bin"
noncomputable def b515 : Data 15 := ⟨fun k => b515Words[3+k.val]!, b515Words[0]!, b515Words[1]!, fun r => b515Words[18+r.val]!⟩
theorem b515OK : Valid A b515 := to_valid (wide := b515Words[2]!) (by decide) (by decide +kernel)
noncomputable def b516Words : Array Nat := word_file% "Words15/b516.bin"
noncomputable def b516 : Data 15 := ⟨fun k => b516Words[3+k.val]!, b516Words[0]!, b516Words[1]!, fun r => b516Words[18+r.val]!⟩
theorem b516OK : Valid A b516 := to_valid (wide := b516Words[2]!) (by decide) (by decide +kernel)
noncomputable def b517Words : Array Nat := word_file% "Words15/b517.bin"
noncomputable def b517 : Data 15 := ⟨fun k => b517Words[3+k.val]!, b517Words[0]!, b517Words[1]!, fun r => b517Words[18+r.val]!⟩
theorem b517OK : Valid A b517 := to_valid (wide := b517Words[2]!) (by decide) (by decide +kernel)
noncomputable def b518Words : Array Nat := word_file% "Words15/b518.bin"
noncomputable def b518 : Data 15 := ⟨fun k => b518Words[3+k.val]!, b518Words[0]!, b518Words[1]!, fun r => b518Words[18+r.val]!⟩
theorem b518OK : Valid A b518 := to_valid (wide := b518Words[2]!) (by decide) (by decide +kernel)
noncomputable def b519Words : Array Nat := word_file% "Words15/b519.bin"
noncomputable def b519 : Data 15 := ⟨fun k => b519Words[3+k.val]!, b519Words[0]!, b519Words[1]!, fun r => b519Words[18+r.val]!⟩
theorem b519OK : Valid A b519 := to_valid (wide := b519Words[2]!) (by decide) (by decide +kernel)
noncomputable def b520Words : Array Nat := word_file% "Words15/b520.bin"
noncomputable def b520 : Data 15 := ⟨fun k => b520Words[3+k.val]!, b520Words[0]!, b520Words[1]!, fun r => b520Words[18+r.val]!⟩
theorem b520OK : Valid A b520 := to_valid (wide := b520Words[2]!) (by decide) (by decide +kernel)
noncomputable def b521Words : Array Nat := word_file% "Words15/b521.bin"
noncomputable def b521 : Data 15 := ⟨fun k => b521Words[3+k.val]!, b521Words[0]!, b521Words[1]!, fun r => b521Words[18+r.val]!⟩
theorem b521OK : Valid A b521 := to_valid (wide := b521Words[2]!) (by decide) (by decide +kernel)
noncomputable def b522Words : Array Nat := word_file% "Words15/b522.bin"
noncomputable def b522 : Data 15 := ⟨fun k => b522Words[3+k.val]!, b522Words[0]!, b522Words[1]!, fun r => b522Words[18+r.val]!⟩
theorem b522OK : Valid A b522 := to_valid (wide := b522Words[2]!) (by decide) (by decide +kernel)
noncomputable def b523Words : Array Nat := word_file% "Words15/b523.bin"
noncomputable def b523 : Data 15 := ⟨fun k => b523Words[3+k.val]!, b523Words[0]!, b523Words[1]!, fun r => b523Words[18+r.val]!⟩
theorem b523OK : Valid A b523 := to_valid (wide := b523Words[2]!) (by decide) (by decide +kernel)
noncomputable def b524Words : Array Nat := word_file% "Words15/b524.bin"
noncomputable def b524 : Data 15 := ⟨fun k => b524Words[3+k.val]!, b524Words[0]!, b524Words[1]!, fun r => b524Words[18+r.val]!⟩
theorem b524OK : Valid A b524 := to_valid (wide := b524Words[2]!) (by decide) (by decide +kernel)
noncomputable def b525Words : Array Nat := word_file% "Words15/b525.bin"
noncomputable def b525 : Data 15 := ⟨fun k => b525Words[3+k.val]!, b525Words[0]!, b525Words[1]!, fun r => b525Words[18+r.val]!⟩
theorem b525OK : Valid A b525 := to_valid (wide := b525Words[2]!) (by decide) (by decide +kernel)
noncomputable def b526Words : Array Nat := word_file% "Words15/b526.bin"
noncomputable def b526 : Data 15 := ⟨fun k => b526Words[3+k.val]!, b526Words[0]!, b526Words[1]!, fun r => b526Words[18+r.val]!⟩
theorem b526OK : Valid A b526 := to_valid (wide := b526Words[2]!) (by decide) (by decide +kernel)
noncomputable def b527Words : Array Nat := word_file% "Words15/b527.bin"
noncomputable def b527 : Data 15 := ⟨fun k => b527Words[3+k.val]!, b527Words[0]!, b527Words[1]!, fun r => b527Words[18+r.val]!⟩
theorem b527OK : Valid A b527 := to_valid (wide := b527Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece10 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 504 then (if i < 492 then (if i < 486 then (if i < 483 then (if i < 481 then ⟨b480,b480OK⟩ else (if i < 482 then ⟨b481,b481OK⟩ else ⟨b482,b482OK⟩)) else (if i < 484 then ⟨b483,b483OK⟩ else (if i < 485 then ⟨b484,b484OK⟩ else ⟨b485,b485OK⟩))) else (if i < 489 then (if i < 487 then ⟨b486,b486OK⟩ else (if i < 488 then ⟨b487,b487OK⟩ else ⟨b488,b488OK⟩)) else (if i < 490 then ⟨b489,b489OK⟩ else (if i < 491 then ⟨b490,b490OK⟩ else ⟨b491,b491OK⟩)))) else (if i < 498 then (if i < 495 then (if i < 493 then ⟨b492,b492OK⟩ else (if i < 494 then ⟨b493,b493OK⟩ else ⟨b494,b494OK⟩)) else (if i < 496 then ⟨b495,b495OK⟩ else (if i < 497 then ⟨b496,b496OK⟩ else ⟨b497,b497OK⟩))) else (if i < 501 then (if i < 499 then ⟨b498,b498OK⟩ else (if i < 500 then ⟨b499,b499OK⟩ else ⟨b500,b500OK⟩)) else (if i < 502 then ⟨b501,b501OK⟩ else (if i < 503 then ⟨b502,b502OK⟩ else ⟨b503,b503OK⟩))))) else (if i < 516 then (if i < 510 then (if i < 507 then (if i < 505 then ⟨b504,b504OK⟩ else (if i < 506 then ⟨b505,b505OK⟩ else ⟨b506,b506OK⟩)) else (if i < 508 then ⟨b507,b507OK⟩ else (if i < 509 then ⟨b508,b508OK⟩ else ⟨b509,b509OK⟩))) else (if i < 513 then (if i < 511 then ⟨b510,b510OK⟩ else (if i < 512 then ⟨b511,b511OK⟩ else ⟨b512,b512OK⟩)) else (if i < 514 then ⟨b513,b513OK⟩ else (if i < 515 then ⟨b514,b514OK⟩ else ⟨b515,b515OK⟩)))) else (if i < 522 then (if i < 519 then (if i < 517 then ⟨b516,b516OK⟩ else (if i < 518 then ⟨b517,b517OK⟩ else ⟨b518,b518OK⟩)) else (if i < 520 then ⟨b519,b519OK⟩ else (if i < 521 then ⟨b520,b520OK⟩ else ⟨b521,b521OK⟩))) else (if i < 525 then (if i < 523 then ⟨b522,b522OK⟩ else (if i < 524 then ⟨b523,b523OK⟩ else ⟨b524,b524OK⟩)) else (if i < 526 then ⟨b525,b525OK⟩ else (if i < 527 then ⟨b526,b526OK⟩ else ⟨b527,b527OK⟩))))))
end Numerics15
