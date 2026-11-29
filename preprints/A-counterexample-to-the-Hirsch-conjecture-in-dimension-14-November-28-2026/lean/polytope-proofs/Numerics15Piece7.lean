import Numerics15Base
import Fast
import WordFile
open Columns Packed
namespace Numerics15
set_option maxRecDepth 10000
set_option maxHeartbeats 0
noncomputable def b336Words : Array Nat := word_file% "Words15/b336.bin"
noncomputable def b336 : Data 15 := ⟨fun k => b336Words[3+k.val]!, b336Words[0]!, b336Words[1]!, fun r => b336Words[18+r.val]!⟩
theorem b336OK : Valid A b336 := to_valid (wide := b336Words[2]!) (by decide) (by decide +kernel)
noncomputable def b337Words : Array Nat := word_file% "Words15/b337.bin"
noncomputable def b337 : Data 15 := ⟨fun k => b337Words[3+k.val]!, b337Words[0]!, b337Words[1]!, fun r => b337Words[18+r.val]!⟩
theorem b337OK : Valid A b337 := to_valid (wide := b337Words[2]!) (by decide) (by decide +kernel)
noncomputable def b338Words : Array Nat := word_file% "Words15/b338.bin"
noncomputable def b338 : Data 15 := ⟨fun k => b338Words[3+k.val]!, b338Words[0]!, b338Words[1]!, fun r => b338Words[18+r.val]!⟩
theorem b338OK : Valid A b338 := to_valid (wide := b338Words[2]!) (by decide) (by decide +kernel)
noncomputable def b339Words : Array Nat := word_file% "Words15/b339.bin"
noncomputable def b339 : Data 15 := ⟨fun k => b339Words[3+k.val]!, b339Words[0]!, b339Words[1]!, fun r => b339Words[18+r.val]!⟩
theorem b339OK : Valid A b339 := to_valid (wide := b339Words[2]!) (by decide) (by decide +kernel)
noncomputable def b340Words : Array Nat := word_file% "Words15/b340.bin"
noncomputable def b340 : Data 15 := ⟨fun k => b340Words[3+k.val]!, b340Words[0]!, b340Words[1]!, fun r => b340Words[18+r.val]!⟩
theorem b340OK : Valid A b340 := to_valid (wide := b340Words[2]!) (by decide) (by decide +kernel)
noncomputable def b341Words : Array Nat := word_file% "Words15/b341.bin"
noncomputable def b341 : Data 15 := ⟨fun k => b341Words[3+k.val]!, b341Words[0]!, b341Words[1]!, fun r => b341Words[18+r.val]!⟩
theorem b341OK : Valid A b341 := to_valid (wide := b341Words[2]!) (by decide) (by decide +kernel)
noncomputable def b342Words : Array Nat := word_file% "Words15/b342.bin"
noncomputable def b342 : Data 15 := ⟨fun k => b342Words[3+k.val]!, b342Words[0]!, b342Words[1]!, fun r => b342Words[18+r.val]!⟩
theorem b342OK : Valid A b342 := to_valid (wide := b342Words[2]!) (by decide) (by decide +kernel)
noncomputable def b343Words : Array Nat := word_file% "Words15/b343.bin"
noncomputable def b343 : Data 15 := ⟨fun k => b343Words[3+k.val]!, b343Words[0]!, b343Words[1]!, fun r => b343Words[18+r.val]!⟩
theorem b343OK : Valid A b343 := to_valid (wide := b343Words[2]!) (by decide) (by decide +kernel)
noncomputable def b344Words : Array Nat := word_file% "Words15/b344.bin"
noncomputable def b344 : Data 15 := ⟨fun k => b344Words[3+k.val]!, b344Words[0]!, b344Words[1]!, fun r => b344Words[18+r.val]!⟩
theorem b344OK : Valid A b344 := to_valid (wide := b344Words[2]!) (by decide) (by decide +kernel)
noncomputable def b345Words : Array Nat := word_file% "Words15/b345.bin"
noncomputable def b345 : Data 15 := ⟨fun k => b345Words[3+k.val]!, b345Words[0]!, b345Words[1]!, fun r => b345Words[18+r.val]!⟩
theorem b345OK : Valid A b345 := to_valid (wide := b345Words[2]!) (by decide) (by decide +kernel)
noncomputable def b346Words : Array Nat := word_file% "Words15/b346.bin"
noncomputable def b346 : Data 15 := ⟨fun k => b346Words[3+k.val]!, b346Words[0]!, b346Words[1]!, fun r => b346Words[18+r.val]!⟩
theorem b346OK : Valid A b346 := to_valid (wide := b346Words[2]!) (by decide) (by decide +kernel)
noncomputable def b347Words : Array Nat := word_file% "Words15/b347.bin"
noncomputable def b347 : Data 15 := ⟨fun k => b347Words[3+k.val]!, b347Words[0]!, b347Words[1]!, fun r => b347Words[18+r.val]!⟩
theorem b347OK : Valid A b347 := to_valid (wide := b347Words[2]!) (by decide) (by decide +kernel)
noncomputable def b348Words : Array Nat := word_file% "Words15/b348.bin"
noncomputable def b348 : Data 15 := ⟨fun k => b348Words[3+k.val]!, b348Words[0]!, b348Words[1]!, fun r => b348Words[18+r.val]!⟩
theorem b348OK : Valid A b348 := to_valid (wide := b348Words[2]!) (by decide) (by decide +kernel)
noncomputable def b349Words : Array Nat := word_file% "Words15/b349.bin"
noncomputable def b349 : Data 15 := ⟨fun k => b349Words[3+k.val]!, b349Words[0]!, b349Words[1]!, fun r => b349Words[18+r.val]!⟩
theorem b349OK : Valid A b349 := to_valid (wide := b349Words[2]!) (by decide) (by decide +kernel)
noncomputable def b350Words : Array Nat := word_file% "Words15/b350.bin"
noncomputable def b350 : Data 15 := ⟨fun k => b350Words[3+k.val]!, b350Words[0]!, b350Words[1]!, fun r => b350Words[18+r.val]!⟩
theorem b350OK : Valid A b350 := to_valid (wide := b350Words[2]!) (by decide) (by decide +kernel)
noncomputable def b351Words : Array Nat := word_file% "Words15/b351.bin"
noncomputable def b351 : Data 15 := ⟨fun k => b351Words[3+k.val]!, b351Words[0]!, b351Words[1]!, fun r => b351Words[18+r.val]!⟩
theorem b351OK : Valid A b351 := to_valid (wide := b351Words[2]!) (by decide) (by decide +kernel)
noncomputable def b352Words : Array Nat := word_file% "Words15/b352.bin"
noncomputable def b352 : Data 15 := ⟨fun k => b352Words[3+k.val]!, b352Words[0]!, b352Words[1]!, fun r => b352Words[18+r.val]!⟩
theorem b352OK : Valid A b352 := to_valid (wide := b352Words[2]!) (by decide) (by decide +kernel)
noncomputable def b353Words : Array Nat := word_file% "Words15/b353.bin"
noncomputable def b353 : Data 15 := ⟨fun k => b353Words[3+k.val]!, b353Words[0]!, b353Words[1]!, fun r => b353Words[18+r.val]!⟩
theorem b353OK : Valid A b353 := to_valid (wide := b353Words[2]!) (by decide) (by decide +kernel)
noncomputable def b354Words : Array Nat := word_file% "Words15/b354.bin"
noncomputable def b354 : Data 15 := ⟨fun k => b354Words[3+k.val]!, b354Words[0]!, b354Words[1]!, fun r => b354Words[18+r.val]!⟩
theorem b354OK : Valid A b354 := to_valid (wide := b354Words[2]!) (by decide) (by decide +kernel)
noncomputable def b355Words : Array Nat := word_file% "Words15/b355.bin"
noncomputable def b355 : Data 15 := ⟨fun k => b355Words[3+k.val]!, b355Words[0]!, b355Words[1]!, fun r => b355Words[18+r.val]!⟩
theorem b355OK : Valid A b355 := to_valid (wide := b355Words[2]!) (by decide) (by decide +kernel)
noncomputable def b356Words : Array Nat := word_file% "Words15/b356.bin"
noncomputable def b356 : Data 15 := ⟨fun k => b356Words[3+k.val]!, b356Words[0]!, b356Words[1]!, fun r => b356Words[18+r.val]!⟩
theorem b356OK : Valid A b356 := to_valid (wide := b356Words[2]!) (by decide) (by decide +kernel)
noncomputable def b357Words : Array Nat := word_file% "Words15/b357.bin"
noncomputable def b357 : Data 15 := ⟨fun k => b357Words[3+k.val]!, b357Words[0]!, b357Words[1]!, fun r => b357Words[18+r.val]!⟩
theorem b357OK : Valid A b357 := to_valid (wide := b357Words[2]!) (by decide) (by decide +kernel)
noncomputable def b358Words : Array Nat := word_file% "Words15/b358.bin"
noncomputable def b358 : Data 15 := ⟨fun k => b358Words[3+k.val]!, b358Words[0]!, b358Words[1]!, fun r => b358Words[18+r.val]!⟩
theorem b358OK : Valid A b358 := to_valid (wide := b358Words[2]!) (by decide) (by decide +kernel)
noncomputable def b359Words : Array Nat := word_file% "Words15/b359.bin"
noncomputable def b359 : Data 15 := ⟨fun k => b359Words[3+k.val]!, b359Words[0]!, b359Words[1]!, fun r => b359Words[18+r.val]!⟩
theorem b359OK : Valid A b359 := to_valid (wide := b359Words[2]!) (by decide) (by decide +kernel)
noncomputable def b360Words : Array Nat := word_file% "Words15/b360.bin"
noncomputable def b360 : Data 15 := ⟨fun k => b360Words[3+k.val]!, b360Words[0]!, b360Words[1]!, fun r => b360Words[18+r.val]!⟩
theorem b360OK : Valid A b360 := to_valid (wide := b360Words[2]!) (by decide) (by decide +kernel)
noncomputable def b361Words : Array Nat := word_file% "Words15/b361.bin"
noncomputable def b361 : Data 15 := ⟨fun k => b361Words[3+k.val]!, b361Words[0]!, b361Words[1]!, fun r => b361Words[18+r.val]!⟩
theorem b361OK : Valid A b361 := to_valid (wide := b361Words[2]!) (by decide) (by decide +kernel)
noncomputable def b362Words : Array Nat := word_file% "Words15/b362.bin"
noncomputable def b362 : Data 15 := ⟨fun k => b362Words[3+k.val]!, b362Words[0]!, b362Words[1]!, fun r => b362Words[18+r.val]!⟩
theorem b362OK : Valid A b362 := to_valid (wide := b362Words[2]!) (by decide) (by decide +kernel)
noncomputable def b363Words : Array Nat := word_file% "Words15/b363.bin"
noncomputable def b363 : Data 15 := ⟨fun k => b363Words[3+k.val]!, b363Words[0]!, b363Words[1]!, fun r => b363Words[18+r.val]!⟩
theorem b363OK : Valid A b363 := to_valid (wide := b363Words[2]!) (by decide) (by decide +kernel)
noncomputable def b364Words : Array Nat := word_file% "Words15/b364.bin"
noncomputable def b364 : Data 15 := ⟨fun k => b364Words[3+k.val]!, b364Words[0]!, b364Words[1]!, fun r => b364Words[18+r.val]!⟩
theorem b364OK : Valid A b364 := to_valid (wide := b364Words[2]!) (by decide) (by decide +kernel)
noncomputable def b365Words : Array Nat := word_file% "Words15/b365.bin"
noncomputable def b365 : Data 15 := ⟨fun k => b365Words[3+k.val]!, b365Words[0]!, b365Words[1]!, fun r => b365Words[18+r.val]!⟩
theorem b365OK : Valid A b365 := to_valid (wide := b365Words[2]!) (by decide) (by decide +kernel)
noncomputable def b366Words : Array Nat := word_file% "Words15/b366.bin"
noncomputable def b366 : Data 15 := ⟨fun k => b366Words[3+k.val]!, b366Words[0]!, b366Words[1]!, fun r => b366Words[18+r.val]!⟩
theorem b366OK : Valid A b366 := to_valid (wide := b366Words[2]!) (by decide) (by decide +kernel)
noncomputable def b367Words : Array Nat := word_file% "Words15/b367.bin"
noncomputable def b367 : Data 15 := ⟨fun k => b367Words[3+k.val]!, b367Words[0]!, b367Words[1]!, fun r => b367Words[18+r.val]!⟩
theorem b367OK : Valid A b367 := to_valid (wide := b367Words[2]!) (by decide) (by decide +kernel)
noncomputable def b368Words : Array Nat := word_file% "Words15/b368.bin"
noncomputable def b368 : Data 15 := ⟨fun k => b368Words[3+k.val]!, b368Words[0]!, b368Words[1]!, fun r => b368Words[18+r.val]!⟩
theorem b368OK : Valid A b368 := to_valid (wide := b368Words[2]!) (by decide) (by decide +kernel)
noncomputable def b369Words : Array Nat := word_file% "Words15/b369.bin"
noncomputable def b369 : Data 15 := ⟨fun k => b369Words[3+k.val]!, b369Words[0]!, b369Words[1]!, fun r => b369Words[18+r.val]!⟩
theorem b369OK : Valid A b369 := to_valid (wide := b369Words[2]!) (by decide) (by decide +kernel)
noncomputable def b370Words : Array Nat := word_file% "Words15/b370.bin"
noncomputable def b370 : Data 15 := ⟨fun k => b370Words[3+k.val]!, b370Words[0]!, b370Words[1]!, fun r => b370Words[18+r.val]!⟩
theorem b370OK : Valid A b370 := to_valid (wide := b370Words[2]!) (by decide) (by decide +kernel)
noncomputable def b371Words : Array Nat := word_file% "Words15/b371.bin"
noncomputable def b371 : Data 15 := ⟨fun k => b371Words[3+k.val]!, b371Words[0]!, b371Words[1]!, fun r => b371Words[18+r.val]!⟩
theorem b371OK : Valid A b371 := to_valid (wide := b371Words[2]!) (by decide) (by decide +kernel)
noncomputable def b372Words : Array Nat := word_file% "Words15/b372.bin"
noncomputable def b372 : Data 15 := ⟨fun k => b372Words[3+k.val]!, b372Words[0]!, b372Words[1]!, fun r => b372Words[18+r.val]!⟩
theorem b372OK : Valid A b372 := to_valid (wide := b372Words[2]!) (by decide) (by decide +kernel)
noncomputable def b373Words : Array Nat := word_file% "Words15/b373.bin"
noncomputable def b373 : Data 15 := ⟨fun k => b373Words[3+k.val]!, b373Words[0]!, b373Words[1]!, fun r => b373Words[18+r.val]!⟩
theorem b373OK : Valid A b373 := to_valid (wide := b373Words[2]!) (by decide) (by decide +kernel)
noncomputable def b374Words : Array Nat := word_file% "Words15/b374.bin"
noncomputable def b374 : Data 15 := ⟨fun k => b374Words[3+k.val]!, b374Words[0]!, b374Words[1]!, fun r => b374Words[18+r.val]!⟩
theorem b374OK : Valid A b374 := to_valid (wide := b374Words[2]!) (by decide) (by decide +kernel)
noncomputable def b375Words : Array Nat := word_file% "Words15/b375.bin"
noncomputable def b375 : Data 15 := ⟨fun k => b375Words[3+k.val]!, b375Words[0]!, b375Words[1]!, fun r => b375Words[18+r.val]!⟩
theorem b375OK : Valid A b375 := to_valid (wide := b375Words[2]!) (by decide) (by decide +kernel)
noncomputable def b376Words : Array Nat := word_file% "Words15/b376.bin"
noncomputable def b376 : Data 15 := ⟨fun k => b376Words[3+k.val]!, b376Words[0]!, b376Words[1]!, fun r => b376Words[18+r.val]!⟩
theorem b376OK : Valid A b376 := to_valid (wide := b376Words[2]!) (by decide) (by decide +kernel)
noncomputable def b377Words : Array Nat := word_file% "Words15/b377.bin"
noncomputable def b377 : Data 15 := ⟨fun k => b377Words[3+k.val]!, b377Words[0]!, b377Words[1]!, fun r => b377Words[18+r.val]!⟩
theorem b377OK : Valid A b377 := to_valid (wide := b377Words[2]!) (by decide) (by decide +kernel)
noncomputable def b378Words : Array Nat := word_file% "Words15/b378.bin"
noncomputable def b378 : Data 15 := ⟨fun k => b378Words[3+k.val]!, b378Words[0]!, b378Words[1]!, fun r => b378Words[18+r.val]!⟩
theorem b378OK : Valid A b378 := to_valid (wide := b378Words[2]!) (by decide) (by decide +kernel)
noncomputable def b379Words : Array Nat := word_file% "Words15/b379.bin"
noncomputable def b379 : Data 15 := ⟨fun k => b379Words[3+k.val]!, b379Words[0]!, b379Words[1]!, fun r => b379Words[18+r.val]!⟩
theorem b379OK : Valid A b379 := to_valid (wide := b379Words[2]!) (by decide) (by decide +kernel)
noncomputable def b380Words : Array Nat := word_file% "Words15/b380.bin"
noncomputable def b380 : Data 15 := ⟨fun k => b380Words[3+k.val]!, b380Words[0]!, b380Words[1]!, fun r => b380Words[18+r.val]!⟩
theorem b380OK : Valid A b380 := to_valid (wide := b380Words[2]!) (by decide) (by decide +kernel)
noncomputable def b381Words : Array Nat := word_file% "Words15/b381.bin"
noncomputable def b381 : Data 15 := ⟨fun k => b381Words[3+k.val]!, b381Words[0]!, b381Words[1]!, fun r => b381Words[18+r.val]!⟩
theorem b381OK : Valid A b381 := to_valid (wide := b381Words[2]!) (by decide) (by decide +kernel)
noncomputable def b382Words : Array Nat := word_file% "Words15/b382.bin"
noncomputable def b382 : Data 15 := ⟨fun k => b382Words[3+k.val]!, b382Words[0]!, b382Words[1]!, fun r => b382Words[18+r.val]!⟩
theorem b382OK : Valid A b382 := to_valid (wide := b382Words[2]!) (by decide) (by decide +kernel)
noncomputable def b383Words : Array Nat := word_file% "Words15/b383.bin"
noncomputable def b383 : Data 15 := ⟨fun k => b383Words[3+k.val]!, b383Words[0]!, b383Words[1]!, fun r => b383Words[18+r.val]!⟩
theorem b383OK : Valid A b383 := to_valid (wide := b383Words[2]!) (by decide) (by decide +kernel)
noncomputable def piece7 (i : Nat) : {b : Data 15 // Valid A b} := (if i < 360 then (if i < 348 then (if i < 342 then (if i < 339 then (if i < 337 then ⟨b336,b336OK⟩ else (if i < 338 then ⟨b337,b337OK⟩ else ⟨b338,b338OK⟩)) else (if i < 340 then ⟨b339,b339OK⟩ else (if i < 341 then ⟨b340,b340OK⟩ else ⟨b341,b341OK⟩))) else (if i < 345 then (if i < 343 then ⟨b342,b342OK⟩ else (if i < 344 then ⟨b343,b343OK⟩ else ⟨b344,b344OK⟩)) else (if i < 346 then ⟨b345,b345OK⟩ else (if i < 347 then ⟨b346,b346OK⟩ else ⟨b347,b347OK⟩)))) else (if i < 354 then (if i < 351 then (if i < 349 then ⟨b348,b348OK⟩ else (if i < 350 then ⟨b349,b349OK⟩ else ⟨b350,b350OK⟩)) else (if i < 352 then ⟨b351,b351OK⟩ else (if i < 353 then ⟨b352,b352OK⟩ else ⟨b353,b353OK⟩))) else (if i < 357 then (if i < 355 then ⟨b354,b354OK⟩ else (if i < 356 then ⟨b355,b355OK⟩ else ⟨b356,b356OK⟩)) else (if i < 358 then ⟨b357,b357OK⟩ else (if i < 359 then ⟨b358,b358OK⟩ else ⟨b359,b359OK⟩))))) else (if i < 372 then (if i < 366 then (if i < 363 then (if i < 361 then ⟨b360,b360OK⟩ else (if i < 362 then ⟨b361,b361OK⟩ else ⟨b362,b362OK⟩)) else (if i < 364 then ⟨b363,b363OK⟩ else (if i < 365 then ⟨b364,b364OK⟩ else ⟨b365,b365OK⟩))) else (if i < 369 then (if i < 367 then ⟨b366,b366OK⟩ else (if i < 368 then ⟨b367,b367OK⟩ else ⟨b368,b368OK⟩)) else (if i < 370 then ⟨b369,b369OK⟩ else (if i < 371 then ⟨b370,b370OK⟩ else ⟨b371,b371OK⟩)))) else (if i < 378 then (if i < 375 then (if i < 373 then ⟨b372,b372OK⟩ else (if i < 374 then ⟨b373,b373OK⟩ else ⟨b374,b374OK⟩)) else (if i < 376 then ⟨b375,b375OK⟩ else (if i < 377 then ⟨b376,b376OK⟩ else ⟨b377,b377OK⟩))) else (if i < 381 then (if i < 379 then ⟨b378,b378OK⟩ else (if i < 380 then ⟨b379,b379OK⟩ else ⟨b380,b380OK⟩)) else (if i < 382 then ⟨b381,b381OK⟩ else (if i < 383 then ⟨b382,b382OK⟩ else ⟨b383,b383OK⟩))))))
end Numerics15
