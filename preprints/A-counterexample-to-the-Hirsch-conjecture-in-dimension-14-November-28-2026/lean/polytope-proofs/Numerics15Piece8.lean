import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b384Words : Array Nat := word_file% "Words15/b384.bin"
noncomputable def b384 : Data 15 := ⟨fun k => b384Words[3+k.val]!, b384Words[0]!, b384Words[1]!, fun r => b384Words[18+r.val]!⟩
theorem b384OK : Valid A b384 := to_valid (wide := b384Words[2]!) (by decide) (by decide +kernel)
noncomputable def b385Words : Array Nat := word_file% "Words15/b385.bin"
noncomputable def b385 : Data 15 := ⟨fun k => b385Words[3+k.val]!, b385Words[0]!, b385Words[1]!, fun r => b385Words[18+r.val]!⟩
theorem b385OK : Valid A b385 := to_valid (wide := b385Words[2]!) (by decide) (by decide +kernel)
noncomputable def b386Words : Array Nat := word_file% "Words15/b386.bin"
noncomputable def b386 : Data 15 := ⟨fun k => b386Words[3+k.val]!, b386Words[0]!, b386Words[1]!, fun r => b386Words[18+r.val]!⟩
theorem b386OK : Valid A b386 := to_valid (wide := b386Words[2]!) (by decide) (by decide +kernel)
noncomputable def b387Words : Array Nat := word_file% "Words15/b387.bin"
noncomputable def b387 : Data 15 := ⟨fun k => b387Words[3+k.val]!, b387Words[0]!, b387Words[1]!, fun r => b387Words[18+r.val]!⟩
theorem b387OK : Valid A b387 := to_valid (wide := b387Words[2]!) (by decide) (by decide +kernel)
noncomputable def b388Words : Array Nat := word_file% "Words15/b388.bin"
noncomputable def b388 : Data 15 := ⟨fun k => b388Words[3+k.val]!, b388Words[0]!, b388Words[1]!, fun r => b388Words[18+r.val]!⟩
theorem b388OK : Valid A b388 := to_valid (wide := b388Words[2]!) (by decide) (by decide +kernel)
noncomputable def b389Words : Array Nat := word_file% "Words15/b389.bin"
noncomputable def b389 : Data 15 := ⟨fun k => b389Words[3+k.val]!, b389Words[0]!, b389Words[1]!, fun r => b389Words[18+r.val]!⟩
theorem b389OK : Valid A b389 := to_valid (wide := b389Words[2]!) (by decide) (by decide +kernel)
noncomputable def b390Words : Array Nat := word_file% "Words15/b390.bin"
noncomputable def b390 : Data 15 := ⟨fun k => b390Words[3+k.val]!, b390Words[0]!, b390Words[1]!, fun r => b390Words[18+r.val]!⟩
theorem b390OK : Valid A b390 := to_valid (wide := b390Words[2]!) (by decide) (by decide +kernel)
noncomputable def b391Words : Array Nat := word_file% "Words15/b391.bin"
noncomputable def b391 : Data 15 := ⟨fun k => b391Words[3+k.val]!, b391Words[0]!, b391Words[1]!, fun r => b391Words[18+r.val]!⟩
theorem b391OK : Valid A b391 := to_valid (wide := b391Words[2]!) (by decide) (by decide +kernel)
noncomputable def b392Words : Array Nat := word_file% "Words15/b392.bin"
noncomputable def b392 : Data 15 := ⟨fun k => b392Words[3+k.val]!, b392Words[0]!, b392Words[1]!, fun r => b392Words[18+r.val]!⟩
theorem b392OK : Valid A b392 := to_valid (wide := b392Words[2]!) (by decide) (by decide +kernel)
noncomputable def b393Words : Array Nat := word_file% "Words15/b393.bin"
noncomputable def b393 : Data 15 := ⟨fun k => b393Words[3+k.val]!, b393Words[0]!, b393Words[1]!, fun r => b393Words[18+r.val]!⟩
theorem b393OK : Valid A b393 := to_valid (wide := b393Words[2]!) (by decide) (by decide +kernel)
noncomputable def b394Words : Array Nat := word_file% "Words15/b394.bin"
noncomputable def b394 : Data 15 := ⟨fun k => b394Words[3+k.val]!, b394Words[0]!, b394Words[1]!, fun r => b394Words[18+r.val]!⟩
theorem b394OK : Valid A b394 := to_valid (wide := b394Words[2]!) (by decide) (by decide +kernel)
noncomputable def b395Words : Array Nat := word_file% "Words15/b395.bin"
noncomputable def b395 : Data 15 := ⟨fun k => b395Words[3+k.val]!, b395Words[0]!, b395Words[1]!, fun r => b395Words[18+r.val]!⟩
theorem b395OK : Valid A b395 := to_valid (wide := b395Words[2]!) (by decide) (by decide +kernel)
noncomputable def b396Words : Array Nat := word_file% "Words15/b396.bin"
noncomputable def b396 : Data 15 := ⟨fun k => b396Words[3+k.val]!, b396Words[0]!, b396Words[1]!, fun r => b396Words[18+r.val]!⟩
theorem b396OK : Valid A b396 := to_valid (wide := b396Words[2]!) (by decide) (by decide +kernel)
noncomputable def b397Words : Array Nat := word_file% "Words15/b397.bin"
noncomputable def b397 : Data 15 := ⟨fun k => b397Words[3+k.val]!, b397Words[0]!, b397Words[1]!, fun r => b397Words[18+r.val]!⟩
theorem b397OK : Valid A b397 := to_valid (wide := b397Words[2]!) (by decide) (by decide +kernel)
noncomputable def b398Words : Array Nat := word_file% "Words15/b398.bin"
noncomputable def b398 : Data 15 := ⟨fun k => b398Words[3+k.val]!, b398Words[0]!, b398Words[1]!, fun r => b398Words[18+r.val]!⟩
theorem b398OK : Valid A b398 := to_valid (wide := b398Words[2]!) (by decide) (by decide +kernel)
noncomputable def b399Words : Array Nat := word_file% "Words15/b399.bin"
noncomputable def b399 : Data 15 := ⟨fun k => b399Words[3+k.val]!, b399Words[0]!, b399Words[1]!, fun r => b399Words[18+r.val]!⟩
theorem b399OK : Valid A b399 := to_valid (wide := b399Words[2]!) (by decide) (by decide +kernel)
noncomputable def b400Words : Array Nat := word_file% "Words15/b400.bin"
noncomputable def b400 : Data 15 := ⟨fun k => b400Words[3+k.val]!, b400Words[0]!, b400Words[1]!, fun r => b400Words[18+r.val]!⟩
theorem b400OK : Valid A b400 := to_valid (wide := b400Words[2]!) (by decide) (by decide +kernel)
noncomputable def b401Words : Array Nat := word_file% "Words15/b401.bin"
noncomputable def b401 : Data 15 := ⟨fun k => b401Words[3+k.val]!, b401Words[0]!, b401Words[1]!, fun r => b401Words[18+r.val]!⟩
theorem b401OK : Valid A b401 := to_valid (wide := b401Words[2]!) (by decide) (by decide +kernel)
noncomputable def b402Words : Array Nat := word_file% "Words15/b402.bin"
noncomputable def b402 : Data 15 := ⟨fun k => b402Words[3+k.val]!, b402Words[0]!, b402Words[1]!, fun r => b402Words[18+r.val]!⟩
theorem b402OK : Valid A b402 := to_valid (wide := b402Words[2]!) (by decide) (by decide +kernel)
noncomputable def b403Words : Array Nat := word_file% "Words15/b403.bin"
noncomputable def b403 : Data 15 := ⟨fun k => b403Words[3+k.val]!, b403Words[0]!, b403Words[1]!, fun r => b403Words[18+r.val]!⟩
theorem b403OK : Valid A b403 := to_valid (wide := b403Words[2]!) (by decide) (by decide +kernel)
noncomputable def b404Words : Array Nat := word_file% "Words15/b404.bin"
noncomputable def b404 : Data 15 := ⟨fun k => b404Words[3+k.val]!, b404Words[0]!, b404Words[1]!, fun r => b404Words[18+r.val]!⟩
theorem b404OK : Valid A b404 := to_valid (wide := b404Words[2]!) (by decide) (by decide +kernel)
noncomputable def b405Words : Array Nat := word_file% "Words15/b405.bin"
noncomputable def b405 : Data 15 := ⟨fun k => b405Words[3+k.val]!, b405Words[0]!, b405Words[1]!, fun r => b405Words[18+r.val]!⟩
theorem b405OK : Valid A b405 := to_valid (wide := b405Words[2]!) (by decide) (by decide +kernel)
noncomputable def b406Words : Array Nat := word_file% "Words15/b406.bin"
noncomputable def b406 : Data 15 := ⟨fun k => b406Words[3+k.val]!, b406Words[0]!, b406Words[1]!, fun r => b406Words[18+r.val]!⟩
theorem b406OK : Valid A b406 := to_valid (wide := b406Words[2]!) (by decide) (by decide +kernel)
noncomputable def b407Words : Array Nat := word_file% "Words15/b407.bin"
noncomputable def b407 : Data 15 := ⟨fun k => b407Words[3+k.val]!, b407Words[0]!, b407Words[1]!, fun r => b407Words[18+r.val]!⟩
theorem b407OK : Valid A b407 := to_valid (wide := b407Words[2]!) (by decide) (by decide +kernel)
noncomputable def b408Words : Array Nat := word_file% "Words15/b408.bin"
noncomputable def b408 : Data 15 := ⟨fun k => b408Words[3+k.val]!, b408Words[0]!, b408Words[1]!, fun r => b408Words[18+r.val]!⟩
theorem b408OK : Valid A b408 := to_valid (wide := b408Words[2]!) (by decide) (by decide +kernel)
noncomputable def b409Words : Array Nat := word_file% "Words15/b409.bin"
noncomputable def b409 : Data 15 := ⟨fun k => b409Words[3+k.val]!, b409Words[0]!, b409Words[1]!, fun r => b409Words[18+r.val]!⟩
theorem b409OK : Valid A b409 := to_valid (wide := b409Words[2]!) (by decide) (by decide +kernel)
noncomputable def b410Words : Array Nat := word_file% "Words15/b410.bin"
noncomputable def b410 : Data 15 := ⟨fun k => b410Words[3+k.val]!, b410Words[0]!, b410Words[1]!, fun r => b410Words[18+r.val]!⟩
theorem b410OK : Valid A b410 := to_valid (wide := b410Words[2]!) (by decide) (by decide +kernel)
noncomputable def b411Words : Array Nat := word_file% "Words15/b411.bin"
noncomputable def b411 : Data 15 := ⟨fun k => b411Words[3+k.val]!, b411Words[0]!, b411Words[1]!, fun r => b411Words[18+r.val]!⟩
theorem b411OK : Valid A b411 := to_valid (wide := b411Words[2]!) (by decide) (by decide +kernel)
noncomputable def b412Words : Array Nat := word_file% "Words15/b412.bin"
noncomputable def b412 : Data 15 := ⟨fun k => b412Words[3+k.val]!, b412Words[0]!, b412Words[1]!, fun r => b412Words[18+r.val]!⟩
theorem b412OK : Valid A b412 := to_valid (wide := b412Words[2]!) (by decide) (by decide +kernel)
noncomputable def b413Words : Array Nat := word_file% "Words15/b413.bin"
noncomputable def b413 : Data 15 := ⟨fun k => b413Words[3+k.val]!, b413Words[0]!, b413Words[1]!, fun r => b413Words[18+r.val]!⟩
theorem b413OK : Valid A b413 := to_valid (wide := b413Words[2]!) (by decide) (by decide +kernel)
noncomputable def b414Words : Array Nat := word_file% "Words15/b414.bin"
noncomputable def b414 : Data 15 := ⟨fun k => b414Words[3+k.val]!, b414Words[0]!, b414Words[1]!, fun r => b414Words[18+r.val]!⟩
theorem b414OK : Valid A b414 := to_valid (wide := b414Words[2]!) (by decide) (by decide +kernel)
noncomputable def b415Words : Array Nat := word_file% "Words15/b415.bin"
noncomputable def b415 : Data 15 := ⟨fun k => b415Words[3+k.val]!, b415Words[0]!, b415Words[1]!, fun r => b415Words[18+r.val]!⟩
theorem b415OK : Valid A b415 := to_valid (wide := b415Words[2]!) (by decide) (by decide +kernel)
noncomputable def b416Words : Array Nat := word_file% "Words15/b416.bin"
noncomputable def b416 : Data 15 := ⟨fun k => b416Words[3+k.val]!, b416Words[0]!, b416Words[1]!, fun r => b416Words[18+r.val]!⟩
theorem b416OK : Valid A b416 := to_valid (wide := b416Words[2]!) (by decide) (by decide +kernel)
noncomputable def b417Words : Array Nat := word_file% "Words15/b417.bin"
noncomputable def b417 : Data 15 := ⟨fun k => b417Words[3+k.val]!, b417Words[0]!, b417Words[1]!, fun r => b417Words[18+r.val]!⟩
theorem b417OK : Valid A b417 := to_valid (wide := b417Words[2]!) (by decide) (by decide +kernel)
noncomputable def b418Words : Array Nat := word_file% "Words15/b418.bin"
noncomputable def b418 : Data 15 := ⟨fun k => b418Words[3+k.val]!, b418Words[0]!, b418Words[1]!, fun r => b418Words[18+r.val]!⟩
theorem b418OK : Valid A b418 := to_valid (wide := b418Words[2]!) (by decide) (by decide +kernel)
noncomputable def b419Words : Array Nat := word_file% "Words15/b419.bin"
noncomputable def b419 : Data 15 := ⟨fun k => b419Words[3+k.val]!, b419Words[0]!, b419Words[1]!, fun r => b419Words[18+r.val]!⟩
theorem b419OK : Valid A b419 := to_valid (wide := b419Words[2]!) (by decide) (by decide +kernel)
noncomputable def b420Words : Array Nat := word_file% "Words15/b420.bin"
noncomputable def b420 : Data 15 := ⟨fun k => b420Words[3+k.val]!, b420Words[0]!, b420Words[1]!, fun r => b420Words[18+r.val]!⟩
theorem b420OK : Valid A b420 := to_valid (wide := b420Words[2]!) (by decide) (by decide +kernel)
noncomputable def b421Words : Array Nat := word_file% "Words15/b421.bin"
noncomputable def b421 : Data 15 := ⟨fun k => b421Words[3+k.val]!, b421Words[0]!, b421Words[1]!, fun r => b421Words[18+r.val]!⟩
theorem b421OK : Valid A b421 := to_valid (wide := b421Words[2]!) (by decide) (by decide +kernel)
noncomputable def b422Words : Array Nat := word_file% "Words15/b422.bin"
noncomputable def b422 : Data 15 := ⟨fun k => b422Words[3+k.val]!, b422Words[0]!, b422Words[1]!, fun r => b422Words[18+r.val]!⟩
theorem b422OK : Valid A b422 := to_valid (wide := b422Words[2]!) (by decide) (by decide +kernel)
noncomputable def b423Words : Array Nat := word_file% "Words15/b423.bin"
noncomputable def b423 : Data 15 := ⟨fun k => b423Words[3+k.val]!, b423Words[0]!, b423Words[1]!, fun r => b423Words[18+r.val]!⟩
theorem b423OK : Valid A b423 := to_valid (wide := b423Words[2]!) (by decide) (by decide +kernel)
noncomputable def b424Words : Array Nat := word_file% "Words15/b424.bin"
noncomputable def b424 : Data 15 := ⟨fun k => b424Words[3+k.val]!, b424Words[0]!, b424Words[1]!, fun r => b424Words[18+r.val]!⟩
theorem b424OK : Valid A b424 := to_valid (wide := b424Words[2]!) (by decide) (by decide +kernel)
noncomputable def b425Words : Array Nat := word_file% "Words15/b425.bin"
noncomputable def b425 : Data 15 := ⟨fun k => b425Words[3+k.val]!, b425Words[0]!, b425Words[1]!, fun r => b425Words[18+r.val]!⟩
theorem b425OK : Valid A b425 := to_valid (wide := b425Words[2]!) (by decide) (by decide +kernel)
noncomputable def b426Words : Array Nat := word_file% "Words15/b426.bin"
noncomputable def b426 : Data 15 := ⟨fun k => b426Words[3+k.val]!, b426Words[0]!, b426Words[1]!, fun r => b426Words[18+r.val]!⟩
theorem b426OK : Valid A b426 := to_valid (wide := b426Words[2]!) (by decide) (by decide +kernel)
noncomputable def b427Words : Array Nat := word_file% "Words15/b427.bin"
noncomputable def b427 : Data 15 := ⟨fun k => b427Words[3+k.val]!, b427Words[0]!, b427Words[1]!, fun r => b427Words[18+r.val]!⟩
theorem b427OK : Valid A b427 := to_valid (wide := b427Words[2]!) (by decide) (by decide +kernel)
noncomputable def b428Words : Array Nat := word_file% "Words15/b428.bin"
noncomputable def b428 : Data 15 := ⟨fun k => b428Words[3+k.val]!, b428Words[0]!, b428Words[1]!, fun r => b428Words[18+r.val]!⟩
theorem b428OK : Valid A b428 := to_valid (wide := b428Words[2]!) (by decide) (by decide +kernel)
noncomputable def b429Words : Array Nat := word_file% "Words15/b429.bin"
noncomputable def b429 : Data 15 := ⟨fun k => b429Words[3+k.val]!, b429Words[0]!, b429Words[1]!, fun r => b429Words[18+r.val]!⟩
theorem b429OK : Valid A b429 := to_valid (wide := b429Words[2]!) (by decide) (by decide +kernel)
noncomputable def b430Words : Array Nat := word_file% "Words15/b430.bin"
noncomputable def b430 : Data 15 := ⟨fun k => b430Words[3+k.val]!, b430Words[0]!, b430Words[1]!, fun r => b430Words[18+r.val]!⟩
theorem b430OK : Valid A b430 := to_valid (wide := b430Words[2]!) (by decide) (by decide +kernel)
noncomputable def b431Words : Array Nat := word_file% "Words15/b431.bin"
noncomputable def b431 : Data 15 := ⟨fun k => b431Words[3+k.val]!, b431Words[0]!, b431Words[1]!, fun r => b431Words[18+r.val]!⟩
theorem b431OK : Valid A b431 := to_valid (wide := b431Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece8 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 408 then (if i < 396 then (if i < 390 then (if i < 387 then (if i < 385 then ⟨b384,b384OK⟩ else (if i < 386 then ⟨b385,b385OK⟩ else ⟨b386,b386OK⟩)) else (if i < 388 then ⟨b387,b387OK⟩ else (if i < 389 then ⟨b388,b388OK⟩ else ⟨b389,b389OK⟩))) else (if i < 393 then (if i < 391 then ⟨b390,b390OK⟩ else (if i < 392 then ⟨b391,b391OK⟩ else ⟨b392,b392OK⟩)) else (if i < 394 then ⟨b393,b393OK⟩ else (if i < 395 then ⟨b394,b394OK⟩ else ⟨b395,b395OK⟩)))) else (if i < 402 then (if i < 399 then (if i < 397 then ⟨b396,b396OK⟩ else (if i < 398 then ⟨b397,b397OK⟩ else ⟨b398,b398OK⟩)) else (if i < 400 then ⟨b399,b399OK⟩ else (if i < 401 then ⟨b400,b400OK⟩ else ⟨b401,b401OK⟩))) else (if i < 405 then (if i < 403 then ⟨b402,b402OK⟩ else (if i < 404 then ⟨b403,b403OK⟩ else ⟨b404,b404OK⟩)) else (if i < 406 then ⟨b405,b405OK⟩ else (if i < 407 then ⟨b406,b406OK⟩ else ⟨b407,b407OK⟩))))) else (if i < 420 then (if i < 414 then (if i < 411 then (if i < 409 then ⟨b408,b408OK⟩ else (if i < 410 then ⟨b409,b409OK⟩ else ⟨b410,b410OK⟩)) else (if i < 412 then ⟨b411,b411OK⟩ else (if i < 413 then ⟨b412,b412OK⟩ else ⟨b413,b413OK⟩))) else (if i < 417 then (if i < 415 then ⟨b414,b414OK⟩ else (if i < 416 then ⟨b415,b415OK⟩ else ⟨b416,b416OK⟩)) else (if i < 418 then ⟨b417,b417OK⟩ else (if i < 419 then ⟨b418,b418OK⟩ else ⟨b419,b419OK⟩)))) else (if i < 426 then (if i < 423 then (if i < 421 then ⟨b420,b420OK⟩ else (if i < 422 then ⟨b421,b421OK⟩ else ⟨b422,b422OK⟩)) else (if i < 424 then ⟨b423,b423OK⟩ else (if i < 425 then ⟨b424,b424OK⟩ else ⟨b425,b425OK⟩))) else (if i < 429 then (if i < 427 then ⟨b426,b426OK⟩ else (if i < 428 then ⟨b427,b427OK⟩ else ⟨b428,b428OK⟩)) else (if i < 430 then ⟨b429,b429OK⟩ else (if i < 431 then ⟨b430,b430OK⟩ else ⟨b431,b431OK⟩))))))
end Numerics15
