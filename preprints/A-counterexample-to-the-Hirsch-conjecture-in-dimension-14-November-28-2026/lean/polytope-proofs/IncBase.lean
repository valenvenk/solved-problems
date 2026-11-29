import Init.Data.Nat.Bitwise.Lemmas
import Mathlib.Order.Fin.Basic

namespace Inc
inductive Store where
  | leaf (val : Nat)
  | fork (left right : Store)
def Store.get : Store → Nat → Nat
  | .leaf x, _ => x
  | .fork l r, i => if i % 2 = 0 then l.get (i/2) else r.get (i/2)
def field (x offset width : Nat) := (x >>> offset) % (2^width)
def col (a : Store) (w v : Nat) := field (a.get (v / 64)) (w * (v % 64)) w
def allB (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => allB f n && f n

theorem all_iff (f : Nat → Bool) (n : Nat) :
    allB f n = true ↔ ∀ i, i < n → f i = true := by
  induction n with
  | zero => simp [allB]
  | succ n ih =>
    rw [allB, Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h, h'⟩ i hi
      obtain hi | rfl := Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi)
      · exact h i hi
      · exact h'
    · intro h
      exact ⟨fun i hi ↦ h i (by omega), h n (by omega)⟩

def bits (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => bits f n ||| 2^(f n)
theorem test_bits (f : Nat → Nat) (n j : Nat) :
    (bits f n).testBit j = true ↔ ∃ i, i < n ∧ f i = j := by
  induction n with
  | zero => simp [bits]
  | succ n ih =>
    simp only [bits, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq, ih]
    constructor
    · rintro (⟨i, hi, h⟩ | h)
      · exact ⟨i, by omega, h⟩
      · exact ⟨n, by omega, h⟩
    · rintro ⟨i, hi, h⟩
      obtain hi | rfl := Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi)
      · exact .inl ⟨i, hi, h⟩
      · exact .inr h

structure Table where
  d : Nat
  N : Nat
  masks : Store
  edges : Store
  ranks : Store
  sorted : Store
def Table.mask (t : Table) := col t.masks 32
def Table.edgeWord (t : Table) := col t.edges (21*t.d)
def Table.labelAt (w i : Nat) := field w (21*i) 5
def Table.destAt (w i : Nat) := field w (21*i+5) 16
def Table.rank (t : Table) := col t.ranks 16
def Table.sid (t : Table) := col t.sorted 16

def Table.ok (t : Table) (v : Nat) : Bool :=
  let w := t.edgeWord v
  let m := t.mask v
  let row := Table.labelAt w
  let dest := Table.destAt w
  let rank := t.rank v
  rank < t.N && t.sid rank == v &&
    (v + 1 >= t.N || t.mask (t.sid v) < t.mask (t.sid (v+1))) &&
    bits row t.d == m &&
    allB (fun i =>
      let n := dest i
      row i < 2*t.d && n < t.N &&
      (i + 1 >= t.d || row i < row (i+1)) &&
      (m ^^^ (m &&& t.mask n)) == 2^(row i)) t.d

def Block (f : Nat → Bool) (s n : Nat) := ∀ i, i < n → f (s+i) = true
theorem block_of_test (f : Nat → Bool) (s n : Nat) (h : allB (fun i => f (s+i)) n = true) :
    Block f s n := (all_iff _ _).mp h
theorem append {f : Nat → Bool} {s n m : Nat} (a : Block f s n) (b : Block f (s+n) m) :
    Block f s (n+m) := by
  intro i hi
  by_cases H : i < n
  · exact a i H
  · have h := b (i - n) (by omega)
    rwa [show s + n + (i-n) = s+i by omega] at h
end Inc
