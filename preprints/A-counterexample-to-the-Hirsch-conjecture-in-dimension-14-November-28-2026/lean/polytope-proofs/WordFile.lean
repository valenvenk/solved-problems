import Lean

open Lean Elab Term in
/-- Read fixed-width little-endian naturals at elaboration. The kernel sees the resulting literals. -/
elab "word_file% " file:str : term => do
  let raw ← IO.FS.readBinFile file.getString
  if raw.size % 1280 != 0 then throwError "partial 160×64-bit word"
  let mut words := #[]
  for j in [:raw.size / 1280] do
    let mut word := 0
    for i in [:1280] do
      word := (word <<< 8) + raw[1280*j+1279-i]!.toNat
    words := words.push (mkRawNatLit word)
  return ← Meta.mkArrayLit (mkConst `Nat) words.toList
