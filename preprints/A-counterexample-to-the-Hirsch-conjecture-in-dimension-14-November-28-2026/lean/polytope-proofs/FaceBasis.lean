import FaceGeometry

open Set
namespace HirschPrism

noncomputable section

/-- A supporting section of a finite convex hull is the hull of its tight labels.
The convexity argument is that of Prism557FaceWalk.cut_eq_hull. -/
theorem hull_section (p : Nat → R5) (I T : Finset Nat) (f : R5 →ₗ[ℝ] ℝ) (c : ℝ)
    (bound : ∀ i ∈ I, f (p i) ≤ c) (sub : T ⊆ I) (tight : ∀ i ∈ I, f (p i) = c ↔ i ∈ T) :
    planeFace (convexHull ℝ (p '' (I:Set Nat))) f c = convexHull ℝ (p '' (T:Set Nat)) := by
  let K := convexHull ℝ (p '' (T:Set Nat))
  let C : Set R5 := {x | f x ≤ c ∧ (f x = c → x ∈ K)}
  have hC : Convex ℝ C := by
    apply convex_iff_forall_pos.mpr
    intro x hx y hy a b ha hb hab
    change f x ≤ c ∧ _ at hx
    change f y ≤ c ∧ _ at hy
    change f (a • x + b • y) ≤ c ∧ _
    have comb : f (a • x + b • y) = a*f x+b*f y := by simp
    have lc := add_le_add (mul_le_mul_of_nonneg_left hx.1 ha.le) (mul_le_mul_of_nonneg_left hy.1 hb.le)
    have ce : a*c+b*c = c := by rw [← add_mul,hab,one_mul]
    refine ⟨comb ▸ ce ▸ lc,fun eq => ?_⟩
    have xs : f x = c := by
      apply hx.1.eq_of_not_lt
      intro bad
      have := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left bad ha) (mul_le_mul_of_nonneg_left hy.1 hb.le)
      linarith
    have ys : f y = c := by
      apply hy.1.eq_of_not_lt
      intro bad
      have := add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hx.1 ha.le) (mul_lt_mul_of_pos_left bad hb)
      linarith
    exact (convex_convexHull ℝ _) (hx.2 xs) (hy.2 ys) ha.le hb.le hab
  have hsub : convexHull ℝ (p '' (I:Set Nat)) ⊆ C := convexHull_min (by
    rintro _ ⟨i,hi,rfl⟩
    exact ⟨bound i hi,fun h => subset_convexHull _ _ ⟨i,(tight i hi).mp h,rfl⟩⟩) hC
  refine Subset.antisymm (fun x hx => (hsub hx.1).2 hx.2) (convexHull_min ?_ ?_)
  · rintro _ ⟨i,hi,rfl⟩
    exact ⟨subset_convexHull _ _ ⟨i,sub hi,rfl⟩,(tight i (sub hi)).mpr hi⟩
  · exact (convex_convexHull _ _).inter (convex_hyperplane f.isLinear _)

abbrev labelSpan (p : Nat → R5) (I : Finset Nat) := affineSpan ℝ (p '' (I:Set Nat))

/-- Greedy affine basis, from Prism557PushProjection.basis_labels. -/
theorem basis_labels (p : Nat → R5) (K : Finset Nat) :
    ∃ B ⊆ K, AffineIndepOn ℝ p B ∧ labelSpan p B = labelSpan p K := by
  classical
  induction K using Finset.induction_on with
  | empty => exact ⟨∅,Finset.Subset.rfl,by simp,rfl⟩
  | @insert i K hi ih =>
    obtain ⟨B,hB,hiB,hspan⟩ := ih
    by_cases hin : p i ∈ labelSpan p K
    · refine ⟨B,hB.trans (Finset.subset_insert _ _),hiB,?_⟩
      simpa [labelSpan,affineSpan_insert_eq_affineSpan _ hin] using hspan
    · refine ⟨insert i B,Finset.insert_subset_insert _ hB,?_,?_⟩
      · rw [Finset.coe_insert]
        exact hiB.insert (fun hm => hin (hspan ▸ (show p i ∈ labelSpan p B from hm)))
      · simp only [labelSpan,Finset.coe_insert,Set.image_insert_eq]
        rw [← affineSpan_insert_affineSpan ℝ (p i) (p '' (B:Set Nat)), ← affineSpan_insert_affineSpan ℝ (p i) (p '' (K:Set Nat))]
        exact congrArg (fun U : AffineSubspace ℝ R5 => affineSpan ℝ (insert (p i) (U : Set R5))) hspan

theorem five_tight_labels (p : Nat → R5) (n : Nat) (f : R5 →ₗ[ℝ] ℝ) (c : ℝ)
    (bound : ∀ i < n, f (p i) ≤ c)
    (hd : Module.finrank ℝ (vectorSpan ℝ (planeFace (convexHull ℝ (p '' ↑(Finset.range n))) f c)) = 4) :
    ∃ B : Finset Nat, B ⊆ Finset.range n ∧ B.card = 5 ∧ (∀ i ∈ B, f (p i) = c) ∧
      Module.finrank ℝ (vectorSpan ℝ (p '' (B:Set Nat))) = 4 := by
  classical
  let T := (Finset.range n).filter (fun i => f (p i) = c)
  have subset : T ⊆ Finset.range n := Finset.filter_subset _ _
  have iff (i) (hi : i ∈ Finset.range n) : f (p i) = c ↔ i ∈ T := by simp [T,hi]
  rw [hull_section p _ T f c (fun i hi => bound i (Finset.mem_range.mp hi)) subset iff,
    ← direction_affineSpan,affineSpan_convexHull] at hd
  obtain ⟨B,hB,ind,span⟩ := basis_labels p T
  have hv : Module.finrank ℝ (vectorSpan ℝ (p '' (B:Set Nat))) = 4 := by
    rw [← direction_affineSpan]; change Module.finrank ℝ (labelSpan p B).direction = 4
    rwa [span]
  refine ⟨B,hB.trans subset,?_,fun i hi => (iff i (subset (hB hi))).mpr (hB hi),hv⟩
  cases hcard : B.card with
  | zero =>
    have e := Finset.card_eq_zero.mp hcard
    rw [e,Finset.coe_empty,Set.image_empty,vectorSpan_empty,finrank_bot] at hv; omega
  | succ k =>
    have rank := ind.affineIndependent.finrank_vectorSpan (n := k) (by simpa using hcard)
    rw [← Set.image_eq_range] at rank
    omega
end
end HirschPrism
