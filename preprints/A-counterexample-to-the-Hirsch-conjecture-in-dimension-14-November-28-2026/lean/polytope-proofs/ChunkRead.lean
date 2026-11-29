import Lean
namespace ReadChunk
open Lean Elab Term
partial def part (b : ByteArray) (lo n : Nat) : Nat := Id.run do
  if n ≤ 8 then
    let mut r := 0
    for k in [:n] do
      r := (r <<< 8) ||| b[lo+n-1-k]!.toNat
    return r
  let half := n/2
  return (part b (lo+half) (n-half) <<< (8*half)) ||| part b lo half
elab "read_chunk% " file:str : term => do
  let b ← IO.FS.readBinFile file.getString
  return mkRawNatLit (part b 0 b.size)
end ReadChunk
