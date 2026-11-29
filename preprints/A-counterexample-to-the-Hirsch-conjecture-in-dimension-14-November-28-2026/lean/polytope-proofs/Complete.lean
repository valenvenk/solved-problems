import Classify
import FaceBasis

open Set
namespace HirschPrism

/-- Geometric facets are the codimension-one sections by a supporting hyperplane. -/
def Facet (Q F : Set R5) : Prop :=
  ∃ (f : R5 →ₗ[ℝ] ℝ) (c : ℝ), (∀ x ∈ Q, f x ≤ c) ∧ F = planeFace Q f c ∧
    Module.finrank ℝ (vectorSpan ℝ F) = 4

theorem cannot_cross {f g : R5 →ₗ[ℝ] ℝ} {c d : ℝ} {x y : R5}
    (eq : ∀ z, f z = c ↔ g z = d) (hx : f x ≤ c) (hy : f y ≤ c)
    (gx : d < g x) (gy : g y < d) : False := by
  let a := (d-g y)/(g x-g y)
  let b := (g x-d)/(g x-g y)
  have pos : 0 < g x-g y := by linarith
  have ha : 0 < a := div_pos (by linarith) pos
  have hb : 0 < b := div_pos (by linarith) pos
  have ab : a+b=1 := by dsimp [a,b]; field_simp; ring
  have gz : g (a • x + b • y) = d := by
    simp [a,b]; field_simp; ring
  have fz := (eq _).mpr gz
  simp only [map_add,map_smul,smul_eq_mul] at fz
  have lt := hx.lt_of_ne (fun h => gx.ne' ((eq x).mp h))
  have v := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left lt ha) (mul_le_mul_of_nonneg_left hy hb.le)
  rw [← add_mul,ab,one_mul,fz] at v
  exact lt_irrefl _ v

theorem list_for_basis (n : Nat) (B : Finset Nat) (sub : B ⊆ Finset.range n) :
    ∃ L : List Nat, L.Sublist (List.range n) ∧ L.length = B.card ∧ ∀ i, i ∈ L ↔ i ∈ B := by
  let L := (List.range n).filter (fun i => decide (i ∈ B))
  have mem (i) : i ∈ L ↔ i ∈ B := by
    simp only [L,List.mem_filter,List.mem_range,decide_eq_true_eq]
    exact and_iff_right_of_imp (fun h => Finset.mem_range.mp (sub h))
  have eql : L.toFinset = B := by ext i; simpa using mem i
  refine ⟨L,List.filter_sublist,?_,mem⟩
  rw [← eql,List.toFinset_card_of_nodup (List.nodup_range.filter _)]

theorem complete {n : Nat} (ps : Nat → Point) {r : ℝ} (hr : r ≠ 0) (masks : List Nat)
    (all_checked : eachChoice (covers ps n masks) 5 (List.range n) [] = true)
    (Q : Set R5) (hq : Q = convexHull ℝ ((fun i => realPoint r (ps i)) '' ↑(Finset.range n)))
    (hdQ : Module.finrank ℝ (vectorSpan ℝ Q) = 5)
    (F : Set R5) (facet : Facet Q F) :
    ∃ m ∈ masks, ∀ i < n, realPoint r (ps i) ∈ F ↔ m.testBit i = true := by
  let p := fun i => realPoint r (ps i)
  obtain ⟨f,c,hQ,rfl,hdF⟩ := facet
  have pin (i) (hi : i < n) : p i ∈ Q := by
    rw [hq]; exact subset_convexHull _ _ ⟨i,Finset.mem_range.mpr hi,rfl⟩
  obtain ⟨B,sub,card,ht,hdB⟩ := five_tight_labels p n f c (fun i hi => hQ _ (pin _ hi)) (hq ▸ hdF)
  obtain ⟨L,sl,len,mem⟩ := list_for_basis n B sub
  have leaf := eachChoice_sound (pre := []) sl (show eachChoice _ L.length _ [] = true by simpa [len,card] using all_checked)
  simp only [List.reverse_nil,List.nil_append] at leaf
  obtain ⟨h,hzero,cases⟩ := covers_sound leaf
  let g := witness (planeVec h) r
  let d : ℝ := h.level
  have gh (i) : g (p i) - d = (side h (ps i) : ℝ) := by
    change witness _ _ _ - _ = _
    rw [evaluate _ hr, ← value_plane]
    unfold value; push_cast
    rfl
  have Bne : (p '' (B:Set Nat)).Nonempty := by
    apply Nonempty.image
    exact Finset.coe_nonempty.mpr (Finset.card_pos.mp (by omega))
  have foff : ∃ x, f x ≠ c := by
    by_contra! all
    have same : planeFace Q f c = Q := by ext x; simp [planeFace,all]
    rw [same,hdQ] at hdF
    contradiction
  have feq := eq_level_of_span Bne hdB f c (by rintro _ ⟨i,hi,rfl⟩; exact ht _ hi) foff
  have eq_for (off : ∃ i, side h (ps i) ≠ 0) : ∀ z, f z = c ↔ g z = d := by
    have geq : affineSpan ℝ (p '' (B:Set Nat)) = levelSpace g d := by
      apply eq_level_of_span Bne hdB
      · rintro _ ⟨i,hi,rfl⟩
        have hz := hzero i ((mem i).mpr hi)
        have := gh i
        simp [hz] at this
        exact sub_eq_zero.mp this
      · obtain ⟨i,hi⟩ := off
        refine ⟨p i,fun he => hi ?_⟩
        have val := gh i
        rw [he,sub_self] at val
        exact_mod_cast val.symm
    intro z
    rw [← mem_levelSpace, ← mem_levelSpace, ← feq, ← geq]
  rcases cases with ⟨⟨i,hi,pos⟩,j,hj,neg⟩ | ⟨⟨i,hi,off⟩,m,hm,mask⟩
  · have eq := eq_for ⟨i,pos.ne'⟩
    have pos' : 0 < (side h (ps i) : ℝ) := by exact_mod_cast pos
    have neg' : (side h (ps j) : ℝ) < 0 := by exact_mod_cast neg
    exact (cannot_cross eq (hQ _ (pin i hi)) (hQ _ (pin j hj)) (by linarith [gh i]) (by linarith [gh j])).elim
  · refine ⟨m,hm,fun j hj => ?_⟩
    change (p j ∈ Q ∧ f (p j) = c) ↔ m.testBit j = true
    rw [and_iff_right (pin _ hj),eq_for ⟨i,off⟩,mask _ hj,← sub_eq_zero,gh]
    exact Int.cast_eq_zero
end HirschPrism
