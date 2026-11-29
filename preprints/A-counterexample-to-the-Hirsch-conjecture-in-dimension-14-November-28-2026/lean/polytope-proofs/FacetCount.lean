import Certificate
open Set
namespace HirschPrism

theorem number_of_facets {n : Nat} {p : Nat → R5} {Q : Set R5} {ms : List Nat}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (exists_mask : ∀ F, Facet Q F → ∃ m ∈ ms, ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (exists_facet : ∀ m ∈ ms, ∃ F, Facet Q F ∧ ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (bound : ∀ m ∈ ms, m < 2^n) :
    {F | Facet Q F}.ncard = ms.toFinset.card := by
  classical
  let c := hullFor p n
  have canonical' m (h : m ∈ ms) := canonical hQ m (exists_facet m h)
  have eq : {F | Facet Q F} = c '' (ms.toFinset:Set Nat) := by
    ext F
    change Facet Q F ↔ _
    constructor
    · intro f; obtain ⟨m,hm,lab⟩ := exists_mask F f
      exact ⟨m,List.mem_toFinset.mpr hm,(facet_hull hQ f lab).symm⟩
    · rintro ⟨m,hm,rfl⟩; exact (canonical' m (List.mem_toFinset.mp hm)).1
  have inj : Set.InjOn c (ms.toFinset:Set Nat) := by
    intro a ha b hb h
    have ha' := List.mem_toFinset.mp ha
    have hb' := List.mem_toFinset.mp hb
    apply mask_eq (bound _ ha') (bound _ hb')
    intro j hj
    rw [← (canonical' a ha').2 j hj, ← (canonical' b hb').2 j hj]
    change _ ∈ c a ↔ _ ∈ c b
    rw [h]
  rw [eq,inj.ncard_image,Set.ncard_coe_finset]
end HirschPrism
