import IncBase
open Inc
namespace Inc.Table
def lab (t : Table) (v i : Nat) := labelAt (t.edgeWord v) i
def dest (t : Table) (v i : Nat) := destAt (t.edgeWord v) i
structure Facts (t : Table) (v : Nat) : Prop where
  rank_lt : t.rank v < t.N
  ranked : t.sid (t.rank v) = v
  order : v+1 < t.N → t.mask (t.sid v) < t.mask (t.sid (v+1))
  bits_eq : bits (t.lab v) t.d = t.mask v
  label_lt : ∀ i, i < t.d → t.lab v i < 2*t.d
  dest_lt : ∀ i, i < t.d → t.dest v i < t.N
  increasing : ∀ i, i+1 < t.d → t.lab v i < t.lab v (i+1)
  removed : ∀ i, i < t.d → t.mask v ^^^ (t.mask v &&& t.mask (t.dest v i)) = 2^(t.lab v i)

theorem facts (t : Table) {v : Nat} (h : t.ok v = true) : Facts t v := by
  simp only [ok, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq, all_iff] at h
  obtain ⟨⟨⟨⟨hr, hs⟩, ho⟩, hm⟩, he⟩ := h
  refine ⟨hr, hs, fun H ↦ ho.resolve_left (by omega), hm,
    fun i hi ↦ (he i hi).1.1.1, fun i hi ↦ (he i hi).1.1.2, ?_, fun i hi ↦ (he i hi).2⟩
  intro i hi
  exact ((he i (by omega)).1.2).resolve_left (by omega)

private theorem inc {f : Nat → Nat} {n : Nat} (h : ∀ i, i+1<n → f i < f (i+1))
    {a b : Nat} (ha : a<b) (hb : b<n) : f a < f b := by
  induction b with
  | zero => omega
  | succ b ih =>
    obtain ha | rfl := Nat.lt_or_eq_of_le (Nat.le_of_lt_succ ha)
    · exact (ih ha (by omega)).trans (h b hb)
    · exact h _ hb

theorem labels {t : Table} {v : Nat} (H : Facts t v) (r : Nat) :
    (t.mask v).testBit r = true ↔ ∃ i, i < t.d ∧ t.lab v i = r := by
  rw [← H.bits_eq, test_bits]
theorem different_rows {t : Table} {v i j : Nat} (H : Facts t v) (hi : i<t.d) (hj : j<t.d)
    (hne : i ≠ j) : t.lab v i ≠ t.lab v j := by
  obtain h | h := Nat.lt_or_gt_of_ne hne
  · exact (inc H.increasing h hj).ne
  · exact (inc H.increasing h hi).ne'

private theorem removedBit {t : Table} {v i r : Nat} (H : Facts t v) (hi : i<t.d)
    (hr : (t.mask v).testBit r = true) :
    (t.mask (t.dest v i)).testBit r = !decide (t.lab v i = r) := by
  have h := congrArg (fun a : Nat => a.testBit r) (H.removed i hi)
  simp only [Nat.testBit_xor, Nat.testBit_and, Nat.testBit_two_pow, hr, Bool.true_and] at h
  revert h
  cases (t.mask (t.dest v i)).testBit r <;> cases decide (t.lab v i = r) <;> decide

theorem drop {t : Table} {v i : Nat} (H : Facts t v) (hi : i<t.d) :
    (t.mask (t.dest v i)).testBit (t.lab v i) = false := by
  rw [removedBit H hi ((labels H _).mpr ⟨i, hi, rfl⟩)]
  simp

theorem keep {t : Table} {v i j : Nat} (H : Facts t v) (hi : i<t.d) (hj : j<t.d) (hne : i ≠ j) :
    (t.mask (t.dest v j)).testBit (t.lab v i) = true := by
  rw [removedBit H hj ((labels H _).mpr ⟨i, hi, rfl⟩)]
  simp [(different_rows H hi hj hne).symm]

theorem mask_unique {t : Table} (H : ∀ v, v<t.N → Facts t v)
    {a b : Nat} (ha : a<t.N) (hb : b<t.N) (he : t.mask a = t.mask b) : a = b := by
  have less {u w : Nat} (hu : u<t.N) (hw : w<t.N) (h : t.rank u < t.rank w) : t.mask u < t.mask w := by
    have h' := inc (fun i hi ↦ (H i (by omega)).order hi) h (H w hw).rank_lt
    simpa [(H u hu).ranked, (H w hw).ranked] using h'
  obtain h | h | h := lt_trichotomy (t.rank a) (t.rank b)
  · exact False.elim ((less ha hb h).ne he)
  · rw [← (H a ha).ranked, h, (H b hb).ranked]
  · exact False.elim ((less hb ha h).ne he.symm)
#print axioms keep
#print axioms mask_unique
end Inc.Table
