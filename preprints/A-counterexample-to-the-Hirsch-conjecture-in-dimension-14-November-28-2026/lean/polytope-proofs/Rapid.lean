import Quick
import Eager
namespace Landmark
open Inc
noncomputable section
def predicate (t : Table) (z : Data) (v : Nat) : Bool :=
  forceN v fun v =>
    forceN (fcol z.slots 16 v) fun s =>
    forceN (readTree z.profiles v) fun word =>
    forceN (fcol t.edges (21*t.d) v) fun w =>
    let pred := fun i => forceN (Table.destAt w i) (fun u => readTree z.profiles u)
    (word % 2^z.stride == if s < z.count && fcol z.centers 16 s == v then 2^s else 0) &&
    (word >>> z.stride == (word ||| merge pred t.d) % 2^(z.D*z.stride)) &&
    (word &&& z.capMask == z.capMask)
theorem pred_eq (t : Table) (z : Data) (v : Nat) : predicate t z v = coreOK t z v := by
  simp only [predicate,forceN_eq,fcol_eq,readTree_eq,merge_eq,coreOK,Data.slot,Data.c,Table.edgeWord]
  rfl
def qbit (z : Data) (w c k : Nat) := w.testBit (k*z.stride+c)
def quickCover (z : Data) (pairs : List (Nat × Nat)) (v : Nat) : Bool :=
  forceN v fun v => forceN (readTree z.profiles v) fun word => forceN (fcol z.chosen 16 v) fun c =>
  (pairs.any (fun p => p.1 == v) ||
    (c < z.count && fcol z.caps 8 c < z.D && qbit z word c (z.D-1-fcol z.caps 8 c))) &&
  pairs.all (fun p =>
    let h := fcol z.slots 16 p.1
    h < z.count && fcol z.centers 16 h == p.1 && qbit z word h z.D &&
    (qbit z word h (z.D-1) == !pairs.contains (p.1,v)))
theorem quickCover_eq (z : Data) (pairs) (v) : quickCover z pairs v = coverOK z pairs v := by
  simp only [quickCover,coverOK,forceN_eq,readTree_eq,fcol_eq,qbit,Data.bit,Data.cov,Data.cap,Data.slot,Data.c]
  rfl
def foldAll (f : Nat → Bool) : Nat → Bool := Nat.rec true (fun i b => b && f i)
theorem foldAll_eq (f : Nat → Bool) (n : Nat) : foldAll f n = allB f n := by
  induction n with | zero => rfl | succ n ih => change (foldAll f n && _) = (allB f n && _); rw [ih]
theorem checkedBlock (t : Table) (z : Data) (ps : List (Nat×Nat)) (s n : Nat)
  (h : foldAll (fun i => predicate t z (s+i) && quickCover z ps (s+i)) n = true) :
  Block (fun v => coreOK t z v && coverOK z ps v) s n := by
  apply block_of_test
  simpa only [foldAll_eq,pred_eq,quickCover_eq] using h
end
end Landmark
