import IncBase
open Inc
namespace Quickly

def scan (d n : Nat) (get : Nat → Nat) (m : Nat) : Nat → Nat → Nat → Bool
  | 0, _, seen => seen == m
  | q+1, w, seen =>
    let r := w &&& 31
    let v := (w >>> 5) &&& 65535
    let bit := 1 <<< r
    let tail := w >>> 21
    r < 2*d && v < n && (q == 0 || r < (tail &&& 31)) &&
    (m ^^^ (m &&& get v)) == bit && scan d n get m q tail (seen ||| bit)

theorem bits_head (f : Nat → Nat) (q : Nat) :
    bits f (q+1) = 2^(f 0) ||| bits (fun i => f (i+1)) q := by
  induction q with
  | zero => simp [bits]
  | succ q ih => rw [bits, ih, bits, Nat.or_assoc]

theorem row_zero (w : Nat) : Table.labelAt w 0 = (w &&& 31) := by
  change field w (21*0) 5 = w &&& (2^5-1)
  exact (Nat.and_two_pow_sub_one_eq_mod _ _).symm
theorem dest_zero (w : Nat) : Table.destAt w 0 = ((w >>> 5) &&& 65535) := by
  change field w (21*0+5) 16 = (w >>> 5) &&& (2^16-1)
  exact (Nat.and_two_pow_sub_one_eq_mod _ _).symm
theorem row_succ (w i : Nat) : Table.labelAt (w >>> 21) i = Table.labelAt w (i+1) := by
  simp only [Table.labelAt, field, ← Nat.shiftRight_add]
  congr 2
  omega
theorem dest_succ (w i : Nat) : Table.destAt (w >>> 21) i = Table.destAt w (i+1) := by
  simp only [Table.destAt, field, ← Nat.shiftRight_add]
  congr 2
  omega

def EdgesOK (d n : Nat) (get : Nat → Nat) (m w q : Nat) : Prop :=
    ∀ i, i < q →
      ((Table.labelAt w i < 2*d ∧ Table.destAt w i < n) ∧
         (i+1 ≥ q ∨ Table.labelAt w i < Table.labelAt w (i+1))) ∧
        m ^^^ (m &&& get (Table.destAt w i)) = 2^(Table.labelAt w i)

theorem scan_sound {d n : Nat} {get : Nat → Nat} {m q w seen : Nat}
    (h : scan d n get m q w seen = true) :
    (seen ||| bits (Table.labelAt w) q = m) ∧ EdgesOK d n get m w q := by
  induction q generalizing seen w with
  | zero =>
    simp only [scan, beq_iff_eq] at h
    refine ⟨by simpa [bits] using h, fun i hi ↦ False.elim (by omega)⟩
  | succ q ih =>
    simp only [scan, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq,
      ← row_zero, ← dest_zero, Nat.one_shiftLeft] at h
    obtain ⟨⟨⟨⟨hr, hd⟩, ho⟩, hm⟩, htail⟩ := h
    obtain ⟨hb, ht⟩ := ih htail
    refine ⟨?_, ?_⟩
    · rw [bits_head, ← Nat.or_assoc]
      have he : Table.labelAt (w >>> 21) = fun i => Table.labelAt w (i+1) := funext (row_succ w)
      rwa [he] at hb
    · intro i hi
      cases i with
      | zero =>
        refine ⟨⟨⟨hr, hd⟩, ?_⟩, hm⟩
        rcases ho with h | h
        · left; omega
        · right; simpa only [row_succ] using h
      | succ i =>
        obtain ⟨⟨hpair, hs⟩, he⟩ := ht i (by omega)
        refine ⟨⟨by simpa only [row_succ, dest_succ] using hpair, ?_⟩,
          by simpa only [row_succ, dest_succ] using he⟩
        rcases hs with h | h
        · left; omega
        · right; simpa only [row_succ] using h

end Quickly
