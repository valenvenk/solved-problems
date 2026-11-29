import Complete
import Walk
open Set
namespace HirschPrism

def ids (n m : Nat) := (Finset.range n).filter (fun i => m.testBit i)
def hullFor (p : Nat → R5) (n m : Nat) := convexHull ℝ (p '' ↑(ids n m))

theorem mem_ids (n m i : Nat) : i ∈ ids n m ↔ i < n ∧ m.testBit i = true := by simp [ids]

theorem count_ids (n m : Nat) : (ids n m).card = pop m n := by
  induction n generalizing m with
  | zero => simp [ids,pop]
  | succ n ih =>
    by_cases hz : m=0
    · simp [hz,ids,pop]
    · rw [pop,if_neg hz, ← ih (m/2)]
      simp only [ids,Finset.card_filter]
      rw [Finset.sum_range_succ']
      simp only [Nat.testBit_succ,Nat.testBit_zero,decide_eq_true_eq]
      split <;> omega

theorem ids_inter (n m l : Nat) : ids n (m &&& l) = ids n m ∩ ids n l := by
  ext i
  simp [mem_ids,Nat.testBit_and,and_assoc,and_left_comm]

theorem facet_hull {n m : Nat} {p : Nat → R5} {Q F : Set R5}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (facet : Facet Q F) (labels : ∀ i < n, p i ∈ F ↔ m.testBit i = true) :
    F = hullFor p n m := by
  obtain ⟨f,c,side,rfl,dim⟩ := facet
  have pin (i) (hi : i < n) : p i ∈ Q := hQ ▸ subset_convexHull _ _ ⟨i,Finset.mem_range.mpr hi,rfl⟩
  rw [hQ]
  apply hull_section
  · intro i hi; exact side _ (pin _ (Finset.mem_range.mp hi))
  · exact Finset.filter_subset _ _
  · intro i hi
    have hr := Finset.mem_range.mp hi
    simpa [planeFace,ids,pin _ hr,hr] using labels _ hr

theorem inter_hull {n m l : Nat} {p : Nat → R5} {Q F G : Set R5}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (facetF : Facet Q F) (labelsF : ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (facetG : Facet Q G) (labelsG : ∀ i < n, p i ∈ G ↔ l.testBit i = true) :
    F ∩ G = hullFor p n (m &&& l) := by
  obtain ⟨f,c,hs,rfl,hd⟩ := facetF
  obtain ⟨g,d,ht,rfl,he⟩ := facetG
  have eq : planeFace Q f c ∩ planeFace Q g d = planeFace Q (f+g) (c+d) := by
    ext x
    change ((x ∈ Q ∧ f x=c) ∧ x∈Q ∧ g x=d) ↔ x∈Q ∧ f x+g x=c+d
    constructor
    · rintro ⟨⟨hx,hf⟩,_,hg⟩; exact ⟨hx,by rw [hf,hg]⟩
    · rintro ⟨hx,h⟩; have s := hs x hx; have t := ht x hx
      exact ⟨⟨hx,by linarith⟩,hx,by linarith⟩
  have pin (i) (hi : i < n) : p i ∈ Q := hQ ▸ subset_convexHull _ _ ⟨i,Finset.mem_range.mpr hi,rfl⟩
  rw [eq,hQ]
  apply hull_section
  · intro i hi; exact add_le_add (hs _ (pin _ (Finset.mem_range.mp hi))) (ht _ (pin _ (Finset.mem_range.mp hi)))
  · exact Finset.filter_subset _ _
  · intro i hi
    have hr := Finset.mem_range.mp hi
    have h₁ := labelsF i hr; have h₂ := labelsG i hr
    simp only [planeFace,mem_inter_iff,mem_ofPred_eq,and_iff_right (pin _ hr)] at h₁ h₂
    rw [mem_ids, and_iff_right hr,Nat.testBit_and,Bool.and_eq_true_iff,←h₁,←h₂]
    change f (p i)+g (p i)=c+d ↔ _
    have h₃ := hs _ (pin _ hr); have h₄ := ht _ (pin _ hr)
    constructor
    · intro h; exact ⟨by linarith,by linarith⟩
    · rintro ⟨hf,hg⟩; rw [hf,hg]

def Ridge (F G : Set R5) := F ≠ G ∧ Module.finrank ℝ (vectorSpan ℝ (F ∩ G)) = 3

theorem ridge_adjacent {n m l : Nat} {p : Nat → R5} {Q F G : Set R5}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (facetF : Facet Q F) (labelsF : ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (facetG : Facet Q G) (labelsG : ∀ i < n, p i ∈ G ↔ l.testBit i = true)
    (ridge : Ridge F G) : adjacent n m l = true := by
  obtain ⟨ne,dim⟩ := ridge
  have mne : m ≠ l := by
    rintro rfl
    exact ne ((facet_hull hQ facetF labelsF).trans (facet_hull hQ facetG labelsG).symm)
  rw [inter_hull hQ facetF labelsF facetG labelsG, hullFor,← direction_affineSpan,
    affineSpan_convexHull, direction_affineSpan] at dim
  have non : (ids n (m &&& l)).Nonempty := by
    by_contra! h
    rw [h,Finset.coe_empty,Set.image_empty,vectorSpan_empty,finrank_bot] at dim; omega
  have :=  Finset.Nonempty.coe_sort non
  have card := finrank_vectorSpan_range_add_one_le ℝ (fun i : ids n (m &&& l) => p i)
  rw [image_eq_range] at dim
  change Module.finrank ℝ (vectorSpan ℝ (range (fun i : ids n (m &&& l) => p i))) = 3 at dim
  rw [dim] at card
  simpa [adjacent,mne, ← count_ids] using card
end HirschPrism
