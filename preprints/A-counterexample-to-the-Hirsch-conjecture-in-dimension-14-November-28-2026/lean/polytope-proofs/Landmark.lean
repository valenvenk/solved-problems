import EdgeFacts
import Init.Data.Nat.Bitwise.Lemmas

open Inc
namespace Landmark
set_option autoImplicit false

/-- A walk of at most k edges in any symmetric relation. -/
def Within {V : Type*} (E : V → V → Prop) (u v : V) : Nat → Prop
  | 0 => u = v
  | k+1 => Within E u v k ∨ ∃ w, E u w ∧ Within E w v k

theorem within_refl {V} (E : V → V → Prop) (v : V) (k : Nat) : Within E v v k := by
  induction k with | zero => rfl | succ _ h => exact .inl h

theorem within_mono {V} {E : V → V → Prop} {x y : V} {k l : Nat} (h : k ≤ l) (p : Within E x y k) : Within E x y l := by
  induction h with | refl => exact p | step _ h => exact .inl h

theorem within_trans {V} {E : V → V → Prop} {x y z : V} {a b : Nat}
    (p : Within E x y a) (q : Within E y z b) : Within E x z (a+b) := by
  induction a generalizing x with
  | zero => change x = y at p; simpa [p] using q
  | succ a ih =>
    rw [Nat.succ_add]
    obtain shorter | ⟨w, hw, rem⟩ := p
    · exact .inl (ih shorter)
    · exact .inr ⟨w, hw, ih rem⟩

theorem within_symm {V} {E : V → V → Prop} (sym : ∀ {x y}, E x y → E y x)
    {x y : V} {k : Nat} (p : Within E x y k) : Within E y x k := by
  induction k generalizing x with
  | zero => exact Eq.symm p
  | succ k ih =>
    obtain shorter | ⟨w, edge, rem⟩ := p
    · exact .inl (ih shorter)
    · exact within_trans (ih rem) (show Within E w x 1 from .inr ⟨x,sym edge,rfl⟩)

/-- Neighbor IDs, levels in bit positions, landmarks and radius upper bounds. -/
structure Data where
  stride : Nat
  D : Nat
  count : Nat
  profiles : Store      -- one whole word per vertex
  centers : Store       -- col16 per center
  slots : Store         -- col16 per vertex; count = not a center
  chosen : Store        -- col16 per vertex; count = exceptional vertex
  caps : Store          -- col8 per center
  capMask : Nat

def Data.c (z : Data) := col z.centers 16
def Data.cov (z : Data) := col z.chosen 16
def Data.slot (z : Data) := col z.slots 16
def Data.cap (z : Data) := col z.caps 8
def Data.bit (z : Data) (v c k : Nat) := (z.profiles.get v).testBit (k*z.stride+c)

def union (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => union f k ||| f k

theorem bit_union (f : Nat → Nat) (n b : Nat) :
    (union f n).testBit b = true ↔ ∃ i, i < n ∧ (f i).testBit b = true := by
  induction n with
  | zero => simp [union]
  | succ n ih =>
    simp only [union, Nat.testBit_or, Bool.or_eq_true, ih]
    constructor
    · rintro (⟨i,hi,h⟩ | h)
      · exact ⟨i,by omega,h⟩
      · exact ⟨n,by omega,h⟩
    · rintro ⟨i,hi,h⟩
      obtain hlt | rfl := Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi)
      · exact Or.inl ⟨i,hlt,h⟩
      · exact Or.inr h

def coreOK (t : Inc.Table) (z : Data) (v : Nat) : Bool :=
  let s := z.slot v
  let word := z.profiles.get v
  let w := t.edgeWord v
  let merged := word ||| union (fun i => z.profiles.get (Table.destAt w i)) t.d
  (word % 2^z.stride == if s < z.count && z.c s == v then 2^s else 0) &&
  (word >>> z.stride == merged % (2^(z.D*z.stride))) &&
  (word &&& z.capMask == z.capMask)

def centersOK (t : Inc.Table) (z : Data) : Prop :=
  z.count ≤ z.stride ∧ ∀ c : Fin z.count, z.c c < t.N ∧ z.bit (z.c c) c 0 = true ∧
  z.cap c ≤ z.D ∧ z.capMask.testBit (z.cap c*z.stride+c) = true

theorem zero_iff {t z} (hC : centersOK t z) {c v : Nat} (hc : c < z.count) (h : coreOK t z v = true) :
    z.bit v c 0 = true ↔ v = z.c c := by
  simp only [coreOK,Bool.and_eq_true,beq_iff_eq] at h
  constructor
  · intro bit
    have hh := congrArg (fun n => n.testBit c) h.1.1
    have l : c < z.stride := Nat.lt_of_lt_of_le hc hC.1
    have b : (z.profiles.get v).testBit c = true := by simpa [Data.bit] using bit
    simp only [Nat.testBit_mod_two_pow,l,decide_true,Bool.true_and,b] at hh
    split at hh
    · rename_i hs
      simp only [decide_eq_true_eq] at hs
      rw [Nat.testBit_two_pow] at hh
      have same : z.slot v = c := of_decide_eq_true hh.symm
      simpa only [same] using hs.2.symm
    · simp at hh
  · rintro rfl
    exact (hC.2 ⟨c,hc⟩).2.1

theorem next_iff {t z} (hC : centersOK t z) {c v k : Nat} (hc : c < z.count)
    (hk : k < z.D) (h : coreOK t z v = true) :
    z.bit v c (k+1) = true ↔ z.bit v c k = true ∨ ∃ i, i<t.d ∧ z.bit (t.dest v i) c k = true := by
  simp only [coreOK,Bool.and_eq_true,beq_iff_eq] at h
  have hh := congrArg (fun n => n.testBit (k*z.stride+c)) h.1.2
  have m : k*z.stride+c < z.D*z.stride := calc
    _ < k*z.stride+z.stride := Nat.add_lt_add_left (Nat.lt_of_lt_of_le hc hC.1) _
    _ = (k+1)*z.stride := (Nat.succ_mul _ _).symm
    _ ≤ _ := Nat.mul_le_mul_right _ hk
  simp only [Nat.testBit_shiftRight,Nat.testBit_mod_two_pow,m,decide_true,Bool.true_and,Nat.testBit_or] at hh
  have eq : (k+1)*z.stride+c = z.stride+(k*z.stride+c) := by rw [Nat.succ_mul]; omega
  unfold Data.bit
  rw [eq, hh,Bool.or_eq_true,bit_union]
  rfl

theorem cover_cap {t z} (hC : centersOK t z) {v c : Nat} (hc : c < z.count) (h : coreOK t z v = true) :
    z.bit v c (z.cap c) = true := by
  simp only [coreOK,Bool.and_eq_true,beq_iff_eq] at h
  have hh := congrArg (fun n => n.testBit (z.cap c*z.stride+c)) h.2
  have hm := (hC.2 ⟨c,hc⟩).2.2.2
  simp only [Nat.testBit_and,hm,Bool.and_true] at hh
  exact hh

/-- Transfer the table check to any graph whose full neighbor set agrees with the supplied indices. -/
theorem exact_from_center {t z} (hC : centersOK t z) (ok : ∀ v, v<t.N → coreOK t z v = true)
    {V : Type*} (E : V → V → Prop) (q : Fin t.N → V) (inj : Function.Injective q)
    (next : Fin t.N → Fin t.d → Fin t.N) (hv : ∀ v i, (next v i).val = t.dest v i)
    (ha : ∀ (v : Fin t.N) (y : V), E (q v) y ↔ ∃ i, y=q (next v i))
    (v : Fin t.N) (c : Fin z.count) (k : Nat) (hk : k ≤ z.D) :
    z.bit v c k = true ↔ Within E (q v) (q ⟨z.c c,(hC.2 c).1⟩) k := by
  induction k generalizing v with
  | zero =>
    rw [zero_iff hC c.isLt (ok _ v.isLt)]
    change _ ↔ q v = q _
    exact ⟨fun h => congrArg q (Fin.ext h), fun h => congrArg Fin.val (inj h)⟩
  | succ k ih =>
    rw [next_iff hC c.isLt (by omega) (ok _ v.isLt), ih v (by omega)]
    apply or_congr_right
    constructor
    · rintro ⟨i,hi,bit⟩
      have vb : z.bit (next v ⟨i,hi⟩) c k = true := by simpa only [hv] using bit
      exact ⟨q (next v ⟨i,hi⟩),(ha _ _).mpr ⟨_,rfl⟩,(ih _ (by omega)).mp vb⟩
    · rintro ⟨x,he,rem⟩
      obtain ⟨i,rfl⟩ := (ha _ _).mp he
      exact ⟨i.val,i.isLt,by rw [← hv v i]; exact (ih _ (by omega)).mpr rem⟩
end Landmark
