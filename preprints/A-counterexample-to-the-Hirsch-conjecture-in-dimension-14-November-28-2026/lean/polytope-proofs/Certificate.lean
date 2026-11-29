import GeoWalk
open Set
namespace HirschPrism

theorem canonical {n : Nat} {p : Nat → R5} {Q : Set R5}
    (hq : Q = convexHull ℝ (p '' ↑(Finset.range n))) (m : Nat)
    (h : ∃ F, Facet Q F ∧ ∀ i < n, p i ∈ F ↔ m.testBit i = true) :
    Facet Q (hullFor p n m) ∧ ∀ i < n, p i ∈ hullFor p n m ↔ m.testBit i = true := by
  obtain ⟨F,hf,hl⟩ := h
  rw [← facet_hull hq hf hl]
  exact ⟨hf,hl⟩

noncomputable def heightMap : R5 →ₗ[ℝ] ℝ := LinearMap.proj 4

theorem finite_view {n : Nat} (p : Nat → R5) :
    range (fun i : Fin n => p i.val) = p '' ↑(Finset.range n) := by
  ext x
  constructor
  · rintro ⟨i,rfl⟩; exact ⟨i.val,Finset.mem_range.mpr i.isLt,rfl⟩
  · rintro ⟨i,hi,rfl⟩; exact ⟨⟨i,Finset.mem_range.mp hi⟩,rfl⟩

theorem height_value {r : ℝ} (q : Point) :
    heightMap (realPoint r q) = if q.upper then 1 else -1 := by
  change realPoint r q 4 = _
  cases q with
  | mk p b => cases b <;> simp [realPoint,divisor,intCoord]

theorem base_eq {n m : Nat} {r : ℝ} (ps : Nat → Point) (b : Bool)
    (hmask : ∀ i : Fin n, (ps i.val).upper = b ↔ m.testBit i.val = true) :
    let p := fun i => realPoint r (ps i)
    let Q := convexHull ℝ (p '' ↑(Finset.range n))
    planeFace Q heightMap (if b then 1 else -1) = hullFor p n m := by
  intro p Q
  cases b with
  | true =>
    apply hull_section
    · intro i hi
      change heightMap (realPoint r (ps i)) ≤ 1
      rw [height_value]
      split <;> norm_num
    · exact Finset.filter_subset _ _
    · intro i hi
      change heightMap (realPoint r (ps i)) = 1 ↔ i ∈ ids n m
      rw [height_value,mem_ids,and_iff_right (Finset.mem_range.mp hi),← hmask ⟨i,Finset.mem_range.mp hi⟩]
      cases (ps i).upper <;> norm_num
  | false =>
    have same : planeFace Q heightMap (-1) = planeFace Q (-heightMap) 1 := by ext x; simp [planeFace]; intro; constructor <;> intro h <;> linarith
    change planeFace Q heightMap (-1) = _
    rw [same]
    apply hull_section
    · intro i hi
      change -(heightMap (realPoint r (ps i))) ≤ 1
      rw [height_value]; split <;> norm_num
    · exact Finset.filter_subset _ _
    · intro i hi
      change -(heightMap (realPoint r (ps i))) = 1 ↔ i ∈ ids n m
      rw [height_value,mem_ids,and_iff_right (Finset.mem_range.mp hi),← hmask ⟨i,Finset.mem_range.mp hi⟩]
      cases (ps i).upper <;> norm_num
end HirschPrism
