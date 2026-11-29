import GeoEdges
import Landmark
import Mathlib.Combinatorics.SimpleGraph.Diam

namespace GeoTable
open Set
open scoped Sym2

variable {X : Type*} (G : SimpleGraph X)
private theorem within_of_walk {a b : X} (w : G.Walk a b) : Landmark.Within G.Adj a b w.length := by
  induction w with
  | nil => rfl
  | cons h w ih => exact Or.inr ⟨_,h,ih⟩

private theorem within_iff_walk (a b : X) (k : Nat) :
    Landmark.Within G.Adj a b k ↔ ∃ w : G.Walk a b, w.length ≤ k := by
  constructor
  · induction k generalizing a with
    | zero =>
      rintro rfl
      exact ⟨.nil, le_refl 0⟩
    | succ k ih =>
      rintro (h | ⟨c, hac, h⟩)
      · obtain ⟨w, hw⟩ := ih a h
        exact ⟨w, Nat.le_succ_of_le hw⟩
      · obtain ⟨w, hw⟩ := ih c h
        exact ⟨.cons hac w, Nat.succ_le_succ hw⟩
  · rintro ⟨w, hw⟩
    exact Landmark.within_mono hw (within_of_walk G w)

noncomputable def pairDistance : Sym2 X → Nat :=
  Sym2.lift ⟨G.dist, fun _ _ => SimpleGraph.dist_comm⟩

/-- The unordered pairs of actual vertices at maximum distance. -/
def farthestPairs : Set (Sym2 X) := {p | pairDistance G p = G.diam}

variable {t : Inc.Table} (T : Certificate t) (hc : Convex ℝ (P T))
noncomputable def vertex (v : Fin t.N) : (P T).extremePoints ℝ :=
  ⟨q T v, (incidences T hc).vertex v⟩

theorem vertex_inj : Function.Injective (vertex T hc) :=
  fun _ _ h => injective_q T (congrArg Subtype.val h)

theorem vertex_surj [Nonempty (Fin t.N)] : Function.Surjective (vertex T hc) := by
  intro x
  obtain ⟨v,hv⟩ := ((incidences T hc).extremePoints_eq ▸ x.property : (x : Fin t.d → ℝ) ∈ range (q T))
  exact ⟨v, Subtype.ext hv⟩

theorem vertex_adj (a : Fin t.N) (x : (P T).extremePoints ℝ) :
    (graph (P T)).Adj (vertex T hc a) x ↔ ∃ i, x = vertex T hc (next T a i) := by
  constructor
  · intro h
    obtain ⟨i,hi⟩ := (incidences T hc).all_neighbors a x h
    exact ⟨i, Subtype.ext hi⟩
  · rintro ⟨i,rfl⟩
    exact (incidences T hc).next_edge a i

/-- Transfer a uniform table bound, and the list of exceptional unordered table pairs,
to Mathlib's graph diameter and its set of unordered farthest pairs. -/
theorem metric_of_answers {V : Type*} {f : V → X} (hinj : Function.Injective f)
    (hsurj : Function.Surjective f) {D : Nat} (hD : 0 < D)
    (bad : Set (Sym2 V)) (inhabited : bad.Nonempty)
    (answers : ∀ a b, Landmark.Within G.Adj (f a) (f b) D ∧
        (Landmark.Within G.Adj (f a) (f b) (D-1) ↔ s(a,b) ∉ bad)) :
    G.diam = D ∧ farthestPairs G = Sym2.map f '' bad := by
  classical
  have reach (a b : V) : G.Reachable (f a) (f b) := by
    obtain ⟨w,_⟩ := (within_iff_walk G _ _ _).mp (answers a b).1
    exact ⟨w⟩
  have convert (a b : V) (k : Nat) :
      Landmark.Within G.Adj (f a) (f b) k ↔ G.dist (f a) (f b) ≤ k := by
    rw [within_iff_walk]
    refine ⟨fun ⟨w,h⟩ => (SimpleGraph.dist_le w).trans h, ?_⟩
    intro h
    obtain ⟨w, hw⟩ := (reach a b).exists_walk_length_eq_dist
    exact ⟨w, hw ▸ h⟩
  have bound (a b : V) : G.dist (f a) (f b) ≤ D := (convert a b D).mp (answers a b).1
  have eqbad (a b : V) : G.dist (f a) (f b) = D ↔ s(a,b) ∈ bad := by
    have h₂ := (answers a b).2
    rw [convert] at h₂
    have h₁ := bound a b
    constructor
    · intro he
      by_contra hn
      have := h₂.mpr hn
      omega
    · intro hb
      by_contra h
      exact (h₂.mp (by omega)) hb
  have e : G.ediam = (D : ℕ∞) := by
    apply le_antisymm
    · apply SimpleGraph.ediam_le_iff.mpr
      intro u w
      obtain ⟨a,rfl⟩ := hsurj u
      obtain ⟨b,rfl⟩ := hsurj w
      rw [← (reach a b).coe_dist_eq_edist]
      exact_mod_cast bound a b
    · obtain ⟨p, hp⟩ := inhabited
      induction p using Sym2.inductionOn with
      | _ a b =>
        rw [← (eqbad a b).mpr hp, (reach a b).coe_dist_eq_edist]
        exact SimpleGraph.edist_le_ediam
  have diam : G.diam = D := by simp [SimpleGraph.diam, e]
  refine ⟨diam, ?_⟩
  ext p
  induction p using Sym2.inductionOn with
  | _ u w =>
    obtain ⟨a,rfl⟩ := hsurj u
    obtain ⟨b,rfl⟩ := hsurj w
    change G.dist (f a) (f b) = G.diam ↔ _
    rw [diam, eqbad]
    change _ ↔ Sym2.map f s(a,b) ∈ Sym2.map f '' bad
    exact ⟨fun h => ⟨_,h,rfl⟩, fun ⟨z,hz,he⟩ => Sym2.map.injective hinj he ▸ hz⟩

#print axioms metric_of_answers
end GeoTable
