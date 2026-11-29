import Bounds
namespace Landmark
open Inc
def forceN {α : Type} (x : Nat) (f : Nat → α) : α := match x with
  | 0 => f 0
  | k+1 => f (k+1)
@[simp] theorem forceN_eq {α} (x : Nat) (f : Nat → α) : forceN x f = f x := by cases x <;> rfl

def fastCore (t : Table) (z : Data) (v : Nat) : Bool :=
  forceN v fun v => forceN (z.slot v) fun s =>
    forceN (z.profiles.get v) fun word => forceN (t.edgeWord v) fun w =>
    let merged := word ||| union (fun i => forceN (Table.destAt w i) (fun u => z.profiles.get u)) t.d
    (word % 2^z.stride == if s < z.count && z.c s == v then 2^s else 0) &&
    (word >>> z.stride == merged % (2^(z.D*z.stride))) &&
    (word &&& z.capMask == z.capMask)
theorem fastCore_eq (t : Table) (z : Data) (v : Nat) : fastCore t z v = coreOK t z v := by
  simp only [fastCore,forceN_eq,coreOK]
end Landmark
