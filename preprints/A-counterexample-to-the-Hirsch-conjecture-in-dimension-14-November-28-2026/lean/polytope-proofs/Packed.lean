import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

namespace Packed
variable {n : Nat}
def dot (c xs : Fin n → Nat) := ∑ i, c i * xs i
def digit (b x i : Nat) := x / b^i % b

private theorem decomp (c xs : Fin n → Nat) (b : Nat) :
    dot c xs = dot c (fun i => xs i % b) + b * dot c (fun i => xs i / b) := by
  unfold dot
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  calc
    c i * xs i = c i * (xs i % b + b * (xs i / b)) := by rw [Nat.mod_add_div]
    _ = _ := by ring

private theorem shift (b x i : Nat) : digit b (x / b) i = digit b x (i+1) := by
  simp [digit, Nat.div_div_eq_div_mul, pow_succ, Nat.mul_comm]

/-- If every input digit is bounded by cap and the maximum lane sum fits strictly
below the radix, the digits of a natural-number linear combination coincide with
the corresponding linear combinations of the digits. -/
theorem digit_dot {b cap len : Nat} (hb : 0 < b) (c xs : Fin n → Nat)
    (hcap : dot c (fun _ => cap) < b)
    (hxs : ∀ i, i < len → ∀ j, digit b (xs j) i ≤ cap)
    (i : Nat) (hi : i < len) : digit b (dot c xs) i = dot c (fun j => digit b (xs j) i) := by
  induction i generalizing len xs with
  | zero =>
    have ha : dot c (fun j => xs j % b) < b := lt_of_le_of_lt
      (Finset.sum_le_sum fun j _ => Nat.mul_le_mul_left _ (by simpa [digit] using hxs 0 hi j)) hcap
    simp [digit, decomp c xs b, Nat.mod_eq_of_lt ha]
  | succ i ih =>
    have hp : 0 < len := by omega
    have ha : dot c (fun j => xs j % b) < b := lt_of_le_of_lt
      (Finset.sum_le_sum fun j _ => Nat.mul_le_mul_left _ (by simpa [digit] using hxs 0 hp j)) hcap
    have hh : dot c xs / b = dot c (fun j => xs j / b) := by
      rw [decomp c xs b, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt ha, zero_add]
    rw [← shift, hh, ih (len := len - 1)]
    · simp_rw [shift]
    · intro k hk j
      rw [shift]
      exact hxs _ (by omega) j
    · omega

/-- Two packed linear combinations with the same value certify one equality per digit. -/
theorem digit_eq {b cap len : Nat} (hb : 0 < b) (c d xs : Fin n → Nat)
    (hc : dot c (fun _ => cap) < b) (hd : dot d (fun _ => cap) < b)
    (hxs : ∀ i, i < len → ∀ j, digit b (xs j) i ≤ cap)
    (he : dot c xs = dot d xs) (i : Nat) (hi : i < len) :
    dot c (fun j => digit b (xs j) i) = dot d (fun j => digit b (xs j) i) := by
  rw [← digit_dot hb c xs hc hxs i hi, ← digit_dot hb d xs hd hxs i hi, he]
#print axioms digit_eq
end Packed
