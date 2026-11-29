import Rapid
namespace Landmark
open Inc
noncomputable section
def profileCheck (f : Nat → Nat) (t : Table) (z : Data) (v : Nat) : Bool :=
  forceN v fun v => forceN (fcol z.slots 16 v) fun s =>
    forceN (f v) fun word => forceN (fcol t.edges (21*t.d) v) fun w =>
    let pred := fun i => forceN (Table.destAt w i) f
    (word % 2^z.stride == if s < z.count && fcol z.centers 16 s == v then 2^s else 0) &&
    (word >>> z.stride == (word ||| merge pred t.d) % 2^(z.D*z.stride)) &&
    (word &&& z.capMask == z.capMask)
def coverCheck (f : Nat → Nat) (z : Data) (pairs : List (Nat × Nat)) (v : Nat) : Bool :=
  forceN v fun v => forceN (f v) fun word => forceN (fcol z.chosen 16 v) fun c =>
  (pairs.any (fun p => p.1 == v) ||
    (c < z.count && fcol z.caps 8 c < z.D && qbit z word c (z.D-1-fcol z.caps 8 c))) &&
  pairs.all (fun p =>
    let h := fcol z.slots 16 p.1
    h < z.count && fcol z.centers 16 h == p.1 && qbit z word h z.D &&
    (qbit z word h (z.D-1) == !pairs.contains (p.1,v)))
def packedOK (f : Nat → Nat) (t : Table) (z : Data) (ps : List (Nat×Nat)) (v : Nat) : Bool :=
  (readTree z.profiles v == f v) && profileCheck f t z v && coverCheck f z ps v
theorem merge_cong (f g : Nat → Nat) (n : Nat) (h : ∀ i, i < n → f i = g i) : merge f n = merge g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change merge f n ||| f n = merge g n ||| g n
    rw [ih (fun i hi => h i (Nat.lt_succ_of_lt hi)),h _ (Nat.lt_succ_self _)]
theorem unpack_ok {f t z ps} (all : ∀ v, v<t.N → packedOK f t z ps v = true)
    (edges : ∀ v, v<t.N → ∀ i, i<t.d → t.dest v i<t.N)
    (v : Nat) (hv : v<t.N) : coreOK t z v = true ∧ coverOK z ps v = true := by
  have hh (u : Nat) (hu : u<t.N) := all u hu
  simp only [packedOK,Bool.and_eq_true,beq_iff_eq,readTree_eq] at hh
  have eqf (u : Nat) (hu : u<t.N) : f u = z.profiles.get u := (hh u hu).1.1.symm
  have hc := (hh v hv).1.2
  have hb := (hh v hv).2
  have merged : merge (fun i => f (t.dest v i)) t.d = merge (fun i => z.profiles.get (t.dest v i)) t.d :=
    merge_cong _ _ _ (fun i hi => eqf _ (edges v hv i hi))
  simp only [Table.dest,Table.edgeWord] at merged
  rw [merge_eq (fun i => z.profiles.get _) _] at merged
  constructor
  · simp only [profileCheck,forceN_eq,fcol_eq,eqf v hv,merged] at hc
    exact hc
  · simp only [coverCheck,forceN_eq,fcol_eq,eqf v hv,qbit] at hb
    exact hb
theorem decide_part (f t z ps s n) (h : foldAll (fun i => packedOK f t z ps (s+i)) n = true) :
    Block (packedOK f t z ps) s n := block_of_test _ _ _ ((foldAll_eq _ _).symm ▸ h)
end
end Landmark
