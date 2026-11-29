import Columns
namespace Columns
open Packed
set_option autoImplicit false
variable {d : Nat}

/-- The exact homogeneous numerator extracted from a signed-offset coordinate lane. -/
def num (z : Data d) (i : Fin 64) (k : Fin d) : Int :=
  (word (z.nums k) i : Int) - (offset : Int)

def den (z : Data d) (i : Fin 64) : Nat := word z.den i

noncomputable def point (z : Data d) (i : Fin 64) (k : Fin d) : ℝ :=
  (num z i k : ℝ) / den z i

private theorem positive_side (A : Fin (2*d) → Fin d → Int) (z : Data d)
    (r : Fin (2*d)) (i : Fin 64) :
    dot (plus A r) (fun j => word (vector z r j) i) =
      (∑ k, (A r k).toNat * word (z.nums k) i) +
      (∑ k, (-(A r k)).toNat) * offset + word (z.slacks r) i := by
  unfold dot
  rw [Fin.sum_univ_add]
  simp [plus, vector, Fin.sum_univ_three, Fin.val_natAdd, Fin.val_castAdd, offset_word,
    Nat.not_lt.mpr, add_assoc]

private theorem negative_side (A : Fin (2*d) → Fin d → Int) (z : Data d)
    (r : Fin (2*d)) (i : Fin 64) :
    dot (minus A r) (fun j => word (vector z r j) i) =
      (∑ k, (-(A r k)).toNat * word (z.nums k) i) +
      (∑ k, (A r k).toNat) * offset + den z i := by
  unfold dot
  rw [Fin.sum_univ_add]
  simp [minus, vector, Fin.sum_univ_three, Fin.val_natAdd, Fin.val_castAdd, offset_word, den,
    Nat.not_lt.mpr, add_assoc]

/-- The common offset cancels from both sides, leaving this signed integer identity. -/
theorem signed_equation {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d}
    (ok : Valid A z) (r : Fin (2*d)) (i : Fin 64) :
    (∑ k, A r k * num z i k) + (word (z.slacks r) i : Int) = (den z i : Int) := by
  have h := lanes hA ok r i
  rw [positive_side, negative_side] at h
  have hc := congrArg (fun n : Nat => (n : Int)) h
  push_cast at hc
  have hv : ∀ k, A r k = ((A r k).toNat : Int) - ((-(A r k)).toNat : Int) := fun k => by omega
  conv_lhs =>
    enter [1, 2, k, 1]
    rw [hv k]
  simp only [num, sub_mul, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
  linarith

theorem point_row {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d}
    (ok : Valid A z) (r : Fin (2*d)) (i : Fin 64) :
    (∑ k, (A r k : ℝ) * point z i k) + (word (z.slacks r) i : ℝ) / den z i = 1 := by
  have hp : (0 : ℝ) < den z i := by exact_mod_cast ok.2.2.1 i
  simp only [point, ← mul_div_assoc, ← Finset.sum_div, ← add_div]
  apply (div_eq_one_iff_eq hp.ne').mpr
  exact_mod_cast signed_equation hA ok r i

theorem point_feasible {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d}
    (ok : Valid A z) (i : Fin 64) (r : Fin (2*d)) : ∑ k, (A r k : ℝ) * point z i k ≤ 1 := by
  have h := point_row hA ok r i
  have : (0 : ℝ) ≤ (word (z.slacks r) i : ℝ) / den z i := by positivity
  linarith

theorem point_tight_iff {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d}
    (ok : Valid A z) (i : Fin 64) (r : Fin (2*d)) :
    (∑ k, (A r k : ℝ) * point z i k) = 1 ↔ (maskAt z i).testBit r.val = true := by
  rw [← (ok.2.2.2 r).2.2 i]
  have h := point_row hA ok r i
  have hd : (0 : ℝ) < den z i := by exact_mod_cast ok.2.2.1 i
  constructor
  · intro ht
    have hz : (word (z.slacks r) i : ℝ) / den z i = 0 := by linarith
    simpa [hd.ne'] using hz
  · rintro hz
    simpa [hz] using h

theorem point_strict_iff {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d}
    (ok : Valid A z) (i : Fin 64) (r : Fin (2*d)) :
    (∑ k, (A r k : ℝ) * point z i k) < 1 ↔ (maskAt z i).testBit r.val = false := by
  have h := point_tight_iff hA ok i r
  have hle := point_feasible hA ok i r
  cases hb : (maskAt z i).testBit r.val <;> simp_all
  exact lt_of_le_of_ne hle h

#print axioms signed_equation
#print axioms point_tight_iff
end Columns
