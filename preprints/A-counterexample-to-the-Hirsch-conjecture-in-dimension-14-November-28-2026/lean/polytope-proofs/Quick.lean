import Bounds
namespace Landmark
open Inc
noncomputable section
def readTree : Store → Nat → Nat :=
  Store.rec (fun x _ => x) (fun _ _ l r i => if i % 2 = 0 then l (i/2) else r (i/2))
theorem readTree_eq (s : Store) (x : Nat) : readTree s x = s.get x := by
  induction s generalizing x with
  | leaf v => rfl
  | fork l r ih jh =>
    change (if x % 2 = 0 then readTree l (x/2) else readTree r (x/2)) = _
    rw [Store.get, ih, jh]
def fcol (s : Store) (w v : Nat) := field (readTree s (v / 64)) (w * (v % 64)) w
theorem fcol_eq (s : Store) (w v : Nat) : fcol s w v = col s w v := by simp only [fcol, col,readTree_eq]
def merge (f : Nat → Nat) : Nat → Nat := Nat.rec 0 (fun n prev => prev ||| f n)
theorem merge_eq (f : Nat → Nat) (n : Nat) : merge f n = union f n := by
  induction n with | zero => rfl | succ n ih => change merge f n ||| _ = union f n ||| _; rw [ih]
def quickCore (t : Table) (z : Data) (v : Nat) : Bool :=
    let s := fcol z.slots 16 v
    let word := readTree z.profiles v
    let w := fcol t.edges (21*t.d) v
    let merged := word ||| merge (fun i => readTree z.profiles (Table.destAt w i)) t.d
    (word % 2^z.stride == if s < z.count && fcol z.centers 16 s == v then 2^s else 0) &&
    (word >>> z.stride == merged % (2^(z.D*z.stride))) &&
    (word &&& z.capMask == z.capMask)
theorem quickCore_eq (t : Table) (z : Data) (v : Nat) : quickCore t z v = coreOK t z v := by
  simp only [quickCore,coreOK,readTree_eq,merge_eq,fcol_eq,Data.slot,Data.c,Table.edgeWord]
  rfl
end
end Landmark
