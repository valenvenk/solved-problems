import IncBase
open Inc
namespace Quickly
theorem field_field (x s n j w : Nat) (h : j+w ≤ n) :
   field (field x s n) j w = field x (s+j) w := by
  apply Nat.eq_of_testBit_eq
  intro b
  by_cases hb : b<w
  · have hj : j+b<n := by omega
    simp [field, Nat.testBit_shiftRight, hb, hj, Nat.add_assoc]
  · simp [field, Nat.testBit_shiftRight, hb]

def super (blocks : Nat → Nat) (w v : Nat) := field (blocks (v/2048)) (w*(v%2048)) w

theorem super_eq {st : Store} {blocks : Nat → Nat} {w v : Nat}
   (h : field (blocks ((v/64)/32)) ((64*w)*((v/64)%32)) (64*w) = st.get (v/64)) :
   col st w v = super blocks w v := by
  unfold col super
  rw [← h, field_field]
  · congr 1
    · simp [Nat.div_div_eq_div_mul]
    · have hv : 64*((v/64)%32) + v%64 = v%2048 := by omega
      calc
        64*w*((v/64)%32) + w*(v%64) = w*(64*((v/64)%32) + v%64) := by rw [Nat.mul_add]; ac_rfl
        _ = _ := congrArg _ hv
  · have h' : v % 64 + 1 ≤ 64 := by omega
    calc
      w * (v % 64) + w = w * (v % 64 + 1) := by simp [Nat.mul_add]
      _ ≤ w*64 := Nat.mul_le_mul_left _ h'
      _ = 64*w := Nat.mul_comm _ _
end Quickly
