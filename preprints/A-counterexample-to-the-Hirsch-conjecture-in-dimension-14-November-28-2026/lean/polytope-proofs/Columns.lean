import Packed
import Mathlib.Tactic

namespace Columns
open Packed
set_option autoImplicit false
abbrev radix := 2^160
abbrev cap := 2^132-1

/-- A word contains 64 independent unsigned digits, each with spare high bits. -/
def word (x i : Nat) := Packed.digit radix x i
def lowMask := ∑ i : Fin 64, cap * radix^i.val

private theorem lowMask_word : ∀ i : Fin 64, word lowMask i = cap := by decide +kernel
theorem word_land (x y i : Nat) : word (x &&& y) i = word x i &&& word y i := by
  simp only [word, Packed.digit, radix, ← pow_mul, ← Nat.shiftRight_eq_div_pow,
    Nat.shiftRight_and_distrib, Nat.and_mod_two_pow]
theorem word_cap (x : Nat) (h : x &&& lowMask = x) (i : Fin 64) : word x i ≤ cap := by
  calc
    word x i = word (x &&& lowMask) i := congrArg (fun t => word t i) h.symm
    _ = word x i &&& word lowMask i := word_land .. 
    _ ≤ word lowMask i := Nat.and_le_right
    _ = _ := lowMask_word i

structure Data (d : Nat) where
  nums : Fin d → Nat   -- nonnegative lane representation of signed numerators by adding offset
  den : Nat
  masks : Nat          -- masks with 32-bit digits, original record order
  slacks : Fin (2*d) → Nat

def offset := 2^114
def offsets := ∑ i : Fin 64, offset * radix^i.val
theorem offset_word : ∀ i : Fin 64, word offsets i = offset := by decide +kernel
theorem offset_ok : offsets &&& lowMask = offsets := by decide +kernel

/-- The two sides of the cleared homogeneous integer row equation in packed form. -/
def vector {d : Nat} (z : Data d) (r : Fin (2*d)) (k : Fin (d+3)) : Nat :=
  if h : k.val < d then z.nums ⟨k.val,h⟩
  else if k.val = d then offsets else if k.val = d+1 then z.den else z.slacks r

def plus {d : Nat} (A : Fin (2*d) → Fin d → Int) (r : Fin (2*d)) (k : Fin (d+3)) : Nat :=
  if h : k.val < d then (A r ⟨k.val,h⟩).toNat
  else if k.val = d then ∑ j, (-(A r j)).toNat else if k.val = d+1 then 0 else 1

def minus {d : Nat} (A : Fin (2*d) → Fin d → Int) (r : Fin (2*d)) (k : Fin (d+3)) : Nat :=
  if h : k.val < d then (-(A r ⟨k.val,h⟩)).toNat
  else if k.val = d then ∑ j, (A r j).toNat else if k.val = d+1 then 1 else 0

def maskAt {d} (z : Data d) (i : Fin 64) := z.masks / (2^(32*i.val)) % (2^32)

def Safe {d} (A : Fin (2*d) → Fin d → Int) : Prop :=
 ∀ r, dot (plus A r) (fun _ => cap) < radix ∧ dot (minus A r) (fun _ => cap) < radix
instance {d} (A : Fin (2*d) → Fin d → Int) : Decidable (Safe A) := by unfold Safe; infer_instance

def Valid {d} (A : Fin (2*d) → Fin d → Int) (z : Data d) : Prop :=
 (∀ k, (z.nums k) &&& lowMask = z.nums k) ∧ (z.den &&& lowMask = z.den) ∧
 (∀ i : Fin 64, word z.den i > 0) ∧
 ∀ r, ((z.slacks r) &&& lowMask = z.slacks r) ∧
   dot (plus A r) (vector z r) = dot (minus A r) (vector z r) ∧
   ∀ i : Fin 64, (word (z.slacks r) i = 0 ↔ (maskAt z i).testBit r.val = true)
instance {d} (A : Fin (2*d) → Fin d → Int) (z : Data d) : Decidable (Valid A z) := by
  unfold Valid; infer_instance

theorem lanes {d} {A : Fin (2*d) → Fin d → Int} (hA : Safe A) {z : Data d} (ok : Valid A z)
    (r : Fin (2*d)) (i : Fin 64) :
    dot (plus A r) (fun j => word (vector z r j) i) =
    dot (minus A r) (fun j => word (vector z r j) i) := by
  apply Packed.digit_eq (len := 64) (cap := cap) (by decide) _ _ _ (hA r).1 (hA r).2 _ (ok.2.2.2 r).2.1 _ i.isLt
  intro m hm k
  apply word_cap _ _ ⟨m,hm⟩
  unfold vector
  split
  · exact ok.1 _
  split
  · exact offset_ok
  split
  · exact ok.2.1
  · exact (ok.2.2.2 r).1

end Columns
