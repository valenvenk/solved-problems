import FaceGeometry
import CoverCheck

open Set
namespace HirschPrism

theorem eachChoice_sound {test : List Nat → Bool} {ys xs pre : List Nat} (sub : ys.Sublist xs)
    (h : eachChoice test ys.length xs pre = true) : test (pre.reverse ++ ys) = true := by
  induction sub generalizing pre with
  | slnil => simpa [eachChoice] using h
  | @cons ys xs a sub ih =>
    cases ys with
    | nil => simpa [eachChoice] using h
    | cons y ys =>
      exact ih (Bool.and_eq_true_iff.mp h).2
  | @cons_cons ys xs a sub ih =>
    have v := ih (pre := a :: pre) (Bool.and_eq_true_iff.mp h).1
    simpa [List.append_assoc] using v

theorem covers_sound {p : Nat → Point} {n : Nat} {masks xs} (ok : covers p n masks xs = true) :
    ∃ h : Plane, (∀ j ∈ xs, side h (p j) = 0) ∧
      ((∃ i < n, 0 < side h (p i)) ∧ (∃ i < n, side h (p i) < 0) ∨
       (∃ i < n, side h (p i) ≠ 0) ∧ ∃ m ∈ masks, ∀ j < n, m.testBit j = true ↔ side h (p j) = 0) := by
  obtain _ | ⟨a,xs⟩ := xs <;> try contradiction
  obtain _ | ⟨b,xs⟩ := xs <;> try contradiction
  obtain _ | ⟨c,xs⟩ := xs <;> try contradiction
  obtain _ | ⟨d,xs⟩ := xs <;> try contradiction
  obtain _ | ⟨e,xs⟩ := xs <;> try contradiction
  obtain _ | ⟨_,_⟩ := xs <;> try contradiction
  let H := choosePlane (p a) (p b) (p c) (p d) (p e)
  refine ⟨H, ?_⟩
  simp only [covers] at ok
  change ([a,b,c,d,e].all (fun i => side H (p i) == 0) && _) = true at ok
  rw [Bool.and_eq_true_iff] at ok
  refine ⟨fun j hj => beq_iff_eq.mp (List.all_eq_true.mp ok.1 _ hj), ?_⟩
  have v := ok.2
  simp only [Bool.or_eq_true, Bool.and_eq_true_iff, List.any_eq_true,List.mem_range,
    decide_eq_true_eq, List.contains_iff_mem, List.all_eq_true] at v
  rcases v with h | ⟨h,mem,prop⟩
  · exact Or.inl h
  · refine Or.inr ⟨?_, _, mem, fun j hj => ?_⟩
    · rcases h with ⟨i,hi,hs⟩ | ⟨i,hi,hs⟩
      exacts [⟨i,hi,hs.ne'⟩,⟨i,hi,hs.ne⟩]
    · change (tightMask p n H).testBit j = true ↔ _
      rw [show (tightMask p n H).testBit j = (side H (p j) == 0) from beq_iff_eq.mp (prop j hj)]
      exact beq_iff_eq

def planeVec (h : Plane) : Fin 5 → ℤ := ![h.hor.x,h.hor.y,h.hor.z,h.hor.w,h.height]

theorem value_plane (h : Plane) (p : Point) :
    value (planeVec h) p - h.level = side h p := by
  simp only [value,planeVec,intCoord,Fin.sum_univ_succ,Finset.univ_unique,Finset.sum_singleton]
  cases p with
  | mk v upper => cases upper <;> simp [side,dot] <;> ring

noncomputable def levelSpace (f : R5 →ₗ[ℝ] ℝ) (c : ℝ) : AffineSubspace ℝ R5 :=
  (affineSpan ℝ ({c} : Set ℝ)).comap f.toAffineMap

theorem mem_levelSpace (f : R5 →ₗ[ℝ] ℝ) (c : ℝ) (x : R5) :
    x ∈ levelSpace f c ↔ f x = c := by
  change f x ∈ affineSpan ℝ ({c} : Set ℝ) ↔ _
  simp

theorem eq_level_of_span {B : Set R5} (hne : B.Nonempty) (hd : Module.finrank ℝ (vectorSpan ℝ B) = 4)
    (f : R5 →ₗ[ℝ] ℝ) (c : ℝ) (ht : ∀ x ∈ B, f x = c) (ho : ∃ x, f x ≠ c) :
    affineSpan ℝ B = levelSpace f c := by
  have le : affineSpan ℝ B ≤ levelSpace f c := affineSpan_le_of_subset_coe <|
    fun x hx => (mem_levelSpace f c x).mpr (ht x hx)
  by_contra ne
  have lt := Submodule.finrank_lt_finrank_of_lt (AffineSubspace.direction_lt_of_nonempty
    (lt_of_le_of_ne le ne) (hne.affineSpan ℝ))
  have hf : ∃ x, f x ≠ 0 := by
    by_contra! bad
    obtain ⟨x,hx⟩ := hne
    obtain ⟨y,hy⟩ := ho
    exact hy ((bad y).trans ((bad x).symm.trans (ht x hx)))
  have ub := dim_upper (S := (levelSpace f c : Set R5)) f hf (fun x hx => (mem_levelSpace f c x).mp hx)
  rw [← direction_affineSpan, AffineSubspace.affineSpan_coe] at ub
  rw [direction_affineSpan,hd] at lt
  omega
end HirschPrism
