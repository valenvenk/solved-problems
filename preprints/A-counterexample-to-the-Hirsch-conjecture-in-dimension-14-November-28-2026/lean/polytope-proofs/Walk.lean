import Frames
namespace HirschPrism

/-- Number of common vertices. The explicit fuel is the point count. -/
def pop (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if n = 0 then 0 else n%2 + pop (n/2) k

def adjacent (n a b : Nat) : Bool := a != b && decide (4 ≤ pop (a &&& b) n)

/-- Walk on the enumerated supporting masks, with length counted in edges. -/
inductive Walk (n : Nat) (facets : List Nat) : Nat → Nat → Nat → Prop
  | nil (h : a ∈ facets) : Walk n facets a a 0
  | step (w : Walk n facets a b k) (h : c ∈ facets) (e : adjacent n b c = true) :
      Walk n facets a c (k+1)

abbrev Labels := List (Nat × Nat)
def validFrom (n : Nat) (labels : Labels) (u : Nat × Nat) : Bool :=
  labels.all fun v => decide (v.2 ≤ u.2+1) || !adjacent n u.1 v.1

theorem walk_bound {n : Nat} {F : List Nat} {labels : Labels}
    (cover : labels.map Prod.fst = F) (h : labels.all (validFrom n labels) = true)
    {a b k l : Nat} (w : Walk n F a b k) (start : (a,l) ∈ labels) :
    ∃ t, (b,t) ∈ labels ∧ t ≤ l+k := by
  induction w with
  | nil _ => exact ⟨l, start, Nat.le_refl l⟩
  | @step b k c w hc edge ih =>
    obtain ⟨s,hs,bound⟩ := ih
    rw [← cover] at hc
    obtain ⟨⟨m,t⟩, ht, hm⟩ := List.mem_map.mp hc
    change m = c at hm
    subst m
    have row := List.all_eq_true.mp h _ hs
    have step := List.all_eq_true.mp row _ ht
    simp [edge] at step
    exact ⟨t,ht,by omega⟩

/-- Construct a walk from a concrete sequence of masks. -/
def pathOK (n : Nat) (F : List Nat) (last : Nat) : Nat → List Nat → Bool
  | a, [] => F.contains a && a == last
  | a, b::bs => F.contains a && adjacent n a b && pathOK n F last b bs

theorem walk_trans (w : Walk n F a b k) (v : Walk n F b c t) :
    Walk n F a c (k+t) := by
  induction v with
  | nil => exact w
  | step _ h e ih => exact .step ih h e

theorem walk_start (w : Walk n F a b k) : a ∈ F := by
  induction w with
  | nil h => exact h
  | step _ _ _ ih => exact ih

theorem walk_of_path {n : Nat} {F : List Nat} {last a : Nat} {xs : List Nat}
    (h : pathOK n F last a xs = true) : Walk n F a last xs.length := by
  induction xs generalizing a with
  | nil =>
    simp [pathOK] at h
    rcases h with ⟨h,rfl⟩
    exact .nil h
  | cons b bs ih =>
    simp only [pathOK, Bool.and_eq_true] at h
    obtain ⟨⟨ha,e⟩,r⟩ := h
    have w := ih r
    have p := walk_trans (.step (.nil (List.contains_iff_mem.mp ha)) (walk_start w) e) w
    simpa [Nat.add_comm] using p
end HirschPrism
