import Columns

namespace Columns
open Packed

abbrev width := 160
def ones : Nat := ∑ i : Fin 64, radix^i.val
def threshold := 2^159 - 1
def thresholds := threshold * ones
private theorem ones_word : ∀ i : Fin 64, word ones i = 1 := by decide +kernel
private theorem threshold_word : ∀ i : Fin 64, word thresholds i = threshold := by decide +kernel
private theorem small : 2 * threshold < radix := by decide +kernel

def flag (x r : Nat) := (x >>> r) &&& ones
/-- Overflow into the guard bit distinguishes zero from a positive slack in every lane. -/
private theorem guard_digit (s : Nat) (bound : s &&& lowMask = s) (i : Fin 64) :
    word (s + thresholds) i = word s i + threshold := by
  let cols : Fin 2 → Nat := ![s,thresholds]
  have lemma1 (w : Fin 2 → Nat) : dot (fun _ => 1) w = w 0 + w 1 := by simp [dot, Fin.sum_univ_two]
  have hh := digit_dot (b:=radix) (cap:=threshold) (len:=64) (by decide)
    (fun _ : Fin 2 => 1) cols (by simpa only [lemma1, ← two_mul] using small)
    (by
      intro j hj k
      fin_cases k
      · exact (word_cap s bound ⟨j,hj⟩).trans (by decide)
      · exact le_of_eq (threshold_word ⟨j,hj⟩)) i i.isLt
  rw [← threshold_word i]
  simpa only [word, lemma1, cols, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one] using hh

theorem testBit_word (x i k : Nat) (hk : k < 160) :
    (word x i).testBit k = x.testBit (160*i+k) := by
  change ((x / (2^160)^i % 2^160).testBit k) = _
  rw [← pow_mul, ← Nat.shiftRight_eq_div_pow, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
  simp [hk]

/-- Using a 160-bit lane per original tight-row mask allows one bitwise comparison per row. -/
def FastValid {d} (A : Fin (2*d) → Fin d → Int) (z : Data d) (wide : Nat) : Prop :=
  (∀ k, (z.nums k) &&& lowMask = z.nums k) ∧ (z.den &&& lowMask = z.den) ∧
  (∀ i : Fin 64, word z.den i > 0) ∧ (∀ i : Fin 64, word wide i = maskAt z i) ∧
  ∀ r, ((z.slacks r) &&& lowMask = z.slacks r) ∧
    dot (plus A r) (vector z r) = dot (minus A r) (vector z r) ∧
    flag ((z.slacks r)+thresholds) 159 ^^^ flag wide r.val = ones
instance {d} (A : Fin (2*d) → Fin d → Int) (z : Data d) (wide : Nat) : Decidable (FastValid A z wide) := by
  unfold FastValid; infer_instance

private theorem bit_flag (x r : Nat) (i : Fin 64) :
    (flag x r).testBit (160*i.val) = x.testBit (160*i.val+r) := by
  have hh := congrArg (fun n => n.testBit 0) (ones_word i)
  have ho : ones.testBit (160*i.val) = true := by simpa only [testBit_word ones i 0 (by decide), Nat.add_zero, show Nat.testBit 1 0 = true by decide] using hh
  simp [flag,Nat.testBit_and,Nat.testBit_shiftRight,ho,Nat.add_comm]

theorem to_valid {d} {A : Fin (2*d) → Fin d → Int} {z : Data d}
    (hd : 2*d ≤ 160) {wide : Nat} (h : FastValid A z wide) : Valid A z := by
  refine ⟨h.1,h.2.1,h.2.2.1,fun r => ⟨(h.2.2.2.2 r).1,(h.2.2.2.2 r).2.1,fun i => ?_⟩⟩
  let s := z.slacks r
  have hs := (h.2.2.2.2 r)
  have top := congrArg (fun n => n.testBit (160*i.val)) hs.2.2
  have one := congrArg (fun n => n.testBit 0) (ones_word i)
  have ho : ones.testBit (160*i.val) = true := by simpa only [testBit_word ones i 0 (by decide), Nat.add_zero, show Nat.testBit 1 0 = true by decide] using one
  change ((flag (s+thresholds) 159 ^^^ flag wide r.val).testBit (160*i.val)) = _ at top
  rw [Nat.testBit_xor, bit_flag, bit_flag, ho, ← testBit_word (s+thresholds) _ _ (by decide),
      ← testBit_word wide _ _ (by omega), h.2.2.2.1 i, guard_digit s hs.1 i] at top
  have bound := word_cap s hs.1 i
  have guard : ((word s i + threshold).testBit 159 = true) ↔ word s i ≠ 0 := by
    rw [Nat.testBit, Nat.shiftRight_eq_div_pow]
    have sb : cap < 2^159 := by decide

    have p : 0 < 2^159 := by decide
    have hh : word s i < 2^159 := lt_of_le_of_lt bound sb
    by_cases hh' : word s i = 0
    · simp [hh', threshold]
    · have dval : (word s i + (2^159 - 1)) / 2^159 = 1 := by omega
      change (1 &&& ((word s i + (2^159 - 1)) / 2^159) != 0) = true ↔ _
      rw [dval]
      simp [hh']
  change word s i = 0 ↔ _
  cases hbit : (maskAt z i).testBit r.val <;> simp_all

end Columns
