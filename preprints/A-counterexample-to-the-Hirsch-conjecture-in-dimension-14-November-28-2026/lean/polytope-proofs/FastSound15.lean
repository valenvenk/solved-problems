import Fast15Words
import ScanProof
import PackedLookup
open Inc Quickly Data15
namespace Fast15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

noncomputable def chunksMask (g : Nat) := (if g < 12 then (if g < 6 then (if g < 3 then (if g < 1 then Fast15Words.mask0 else (if g < 2 then Fast15Words.mask1 else Fast15Words.mask2)) else (if g < 4 then Fast15Words.mask3 else (if g < 5 then Fast15Words.mask4 else Fast15Words.mask5))) else (if g < 9 then (if g < 7 then Fast15Words.mask6 else (if g < 8 then Fast15Words.mask7 else Fast15Words.mask8)) else (if g < 10 then Fast15Words.mask9 else (if g < 11 then Fast15Words.mask10 else Fast15Words.mask11)))) else (if g < 18 then (if g < 15 then (if g < 13 then Fast15Words.mask12 else (if g < 14 then Fast15Words.mask13 else Fast15Words.mask14)) else (if g < 16 then Fast15Words.mask15 else (if g < 17 then Fast15Words.mask16 else Fast15Words.mask17))) else (if g < 21 then (if g < 19 then Fast15Words.mask18 else (if g < 20 then Fast15Words.mask19 else Fast15Words.mask20)) else (if g < 22 then Fast15Words.mask21 else (if g < 23 then Fast15Words.mask22 else Fast15Words.mask23)))))
noncomputable def getMask (v : Nat) := if v < 49056 then
  (chunksMask (v/2048) >>> (32*(v%2048))) &&& (2^32-1) else table.mask v
private theorem agreeMask : ∀ k : Fin 767,
    field (chunksMask (k.val/32)) ((64*32)*(k.val%32)) (64*32) = masks.get k.val := by decide +kernel
theorem eqMask (v : Nat) : getMask v = table.mask v := by
  by_cases hv : v < 49056
  · rw [getMask, ite_eq_left hv]
    calc
      _ = super chunksMask 32 v := Nat.and_two_pow_sub_one_eq_mod _ 32
      _ = _ := (super_eq (w:=32) (v:=v) (agreeMask ⟨v/64, by omega⟩)).symm
  · simp only [getMask, ite_eq_right hv]

noncomputable def chunksRank (g : Nat) := (if g < 12 then (if g < 6 then (if g < 3 then (if g < 1 then Fast15Words.rank0 else (if g < 2 then Fast15Words.rank1 else Fast15Words.rank2)) else (if g < 4 then Fast15Words.rank3 else (if g < 5 then Fast15Words.rank4 else Fast15Words.rank5))) else (if g < 9 then (if g < 7 then Fast15Words.rank6 else (if g < 8 then Fast15Words.rank7 else Fast15Words.rank8)) else (if g < 10 then Fast15Words.rank9 else (if g < 11 then Fast15Words.rank10 else Fast15Words.rank11)))) else (if g < 18 then (if g < 15 then (if g < 13 then Fast15Words.rank12 else (if g < 14 then Fast15Words.rank13 else Fast15Words.rank14)) else (if g < 16 then Fast15Words.rank15 else (if g < 17 then Fast15Words.rank16 else Fast15Words.rank17))) else (if g < 21 then (if g < 19 then Fast15Words.rank18 else (if g < 20 then Fast15Words.rank19 else Fast15Words.rank20)) else (if g < 22 then Fast15Words.rank21 else (if g < 23 then Fast15Words.rank22 else Fast15Words.rank23)))))
noncomputable def getRank (v : Nat) := if v < 49056 then
  (chunksRank (v/2048) >>> (16*(v%2048))) &&& (2^16-1) else table.rank v
private theorem agreeRank : ∀ k : Fin 767,
    field (chunksRank (k.val/32)) ((64*16)*(k.val%32)) (64*16) = ranks.get k.val := by decide +kernel
theorem eqRank (v : Nat) : getRank v = table.rank v := by
  by_cases hv : v < 49056
  · rw [getRank, ite_eq_left hv]
    calc
      _ = super chunksRank 16 v := Nat.and_two_pow_sub_one_eq_mod _ 16
      _ = _ := (super_eq (w:=16) (v:=v) (agreeRank ⟨v/64, by omega⟩)).symm
  · simp only [getRank, ite_eq_right hv]

noncomputable def chunksSid (g : Nat) := (if g < 12 then (if g < 6 then (if g < 3 then (if g < 1 then Fast15Words.sid0 else (if g < 2 then Fast15Words.sid1 else Fast15Words.sid2)) else (if g < 4 then Fast15Words.sid3 else (if g < 5 then Fast15Words.sid4 else Fast15Words.sid5))) else (if g < 9 then (if g < 7 then Fast15Words.sid6 else (if g < 8 then Fast15Words.sid7 else Fast15Words.sid8)) else (if g < 10 then Fast15Words.sid9 else (if g < 11 then Fast15Words.sid10 else Fast15Words.sid11)))) else (if g < 18 then (if g < 15 then (if g < 13 then Fast15Words.sid12 else (if g < 14 then Fast15Words.sid13 else Fast15Words.sid14)) else (if g < 16 then Fast15Words.sid15 else (if g < 17 then Fast15Words.sid16 else Fast15Words.sid17))) else (if g < 21 then (if g < 19 then Fast15Words.sid18 else (if g < 20 then Fast15Words.sid19 else Fast15Words.sid20)) else (if g < 22 then Fast15Words.sid21 else (if g < 23 then Fast15Words.sid22 else Fast15Words.sid23)))))
noncomputable def getSid (v : Nat) := if v < 49056 then
  (chunksSid (v/2048) >>> (16*(v%2048))) &&& (2^16-1) else table.sid v
private theorem agreeSid : ∀ k : Fin 767,
    field (chunksSid (k.val/32)) ((64*16)*(k.val%32)) (64*16) = sids.get k.val := by decide +kernel
theorem eqSid (v : Nat) : getSid v = table.sid v := by
  by_cases hv : v < 49056
  · rw [getSid, ite_eq_left hv]
    calc
      _ = super chunksSid 16 v := Nat.and_two_pow_sub_one_eq_mod _ 16
      _ = _ := (super_eq (w:=16) (v:=v) (agreeSid ⟨v/64, by omega⟩)).symm
  · simp only [getSid, ite_eq_right hv]

noncomputable def ok (v : Nat) : Bool :=
  let r := getRank v
  r < 49056 && getSid r == v &&
    (v+1 >= 49056 || getMask (getSid v) < getMask (getSid (v+1))) &&
    Quickly.scan 15 49056 getMask (getMask v) 15 (table.edgeWord v) 0

theorem sound {v : Nat} (h : ok v = true) : table.ok v = true := by
  unfold ok at h
  rw [show getMask = table.mask from funext eqMask, show getRank = table.rank from funext eqRank,
    show getSid = table.sid from funext eqSid] at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  obtain ⟨⟨⟨hr,hi⟩,hs⟩,ht⟩ := h
  obtain ⟨hm, he⟩ := scan_sound ht
  rw [Nat.zero_or] at hm
  unfold Table.ok
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq, all_iff]
  exact ⟨⟨⟨⟨hr,hi⟩, hs⟩, hm⟩, he⟩
theorem block {s n : Nat} (h : Block ok s n) : Block table.ok s n := fun i hi => sound (h i hi)
theorem pilot : Block table.ok 24576 256 := block (block_of_test _ _ _ (by decide +kernel))
#print axioms sound
#print axioms pilot
end Fast15
