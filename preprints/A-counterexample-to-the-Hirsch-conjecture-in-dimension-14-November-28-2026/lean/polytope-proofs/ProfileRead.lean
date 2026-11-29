import IncBase
import Lean
open Lean Elab Term in
/-- Elaboration creates plain Nat literal leaves. Evaluation of proofs uses only these terms. -/
elab "profile_store% " file:str width:num count:num : term => do
  let width := width.getNat
  let count := count.getNat
  let raw ← IO.FS.readBinFile file.getString
  if raw.size != width*count || count == 0 || count &&& (count-1) != 0 then
    throwError "invalid size"
  let mut a : Array Expr := #[]
  for v in [:count] do
    let mut w := 0
    for j in [:width/8] do
      let p := width*v + (width/8-1-j)*8
      let mut limb := 0
      for k in [:8] do limb := (limb <<< 8) + raw[p+7-k]!.toNat
      w := (w <<< 64) + limb
    a := a.push (mkApp (mkConst `Inc.Store.leaf) (mkRawNatLit w))
  for _ in [:count.log2] do
    let m := a.size/2
    let mut next := #[]
    for i in [:m] do
      next := next.push (mkApp2 (mkConst `Inc.Store.fork) a[i]! a[i+m]!)
    a := next
  return a[0]!
