import GeoTable
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
open Set
namespace GeoTable

/-- Graph on the actual extreme points, using extreme nondegenerate segments for edges. -/
def graph {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) :
    SimpleGraph ↥(P.extremePoints ℝ) where
  Adj a b := (a:E) ≠ (b:E) ∧ IsExtreme ℝ P (segment ℝ (a:E) (b:E))
  symm := ⟨by
    intro a b h
    exact ⟨h.1.symm, segment_symm ℝ (a:E) (b:E) ▸ h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

variable {t : Inc.Table} (T : Certificate t) [Nonempty (Fin t.N)] (hc : Convex ℝ (P T))

include hc

theorem edge_count : 2 * (graph (P T)).edgeSet.ncard = t.N * t.d := by
  classical
  let C := incidences T hc
  let V := (P T).extremePoints ℝ
  have hV : V.Finite := by rw [show V = _ from C.extremePoints_eq]; exact Set.finite_range _
  let := hV.fintype
  let G := graph (P T)
  let vert (v : Fin t.N) : V := ⟨q T v, C.vertex v⟩
  have hdegree (a : V) : G.degree a = t.d := by
    obtain ⟨v,hv⟩ := (C.extremePoints_eq ▸ a.property : (a : Fin t.d → ℝ) ∈ range (q T))
    let nbr (i : Fin t.d) : V := vert (next T v i)
    have he : G.neighborSet a = range nbr := by
      ext b
      constructor
      · intro hab
        obtain ⟨i,hi⟩ := C.all_neighbors v b (hv ▸ hab : (q T v ≠ (b : Fin t.d → ℝ)) ∧ _)
        exact ⟨i, Subtype.ext hi.symm⟩
      · rintro ⟨i,rfl⟩
        change (a:Fin t.d → ℝ) ≠ q T (next T v i) ∧ _
        rw [← hv]
        exact C.next_edge v i
    have hn : Function.Injective nbr := by
      intro i j h
      by_contra hne
      have he := congrArg Subtype.val h
      have h₁ := dropped T v i
      have h₂ := kept T v i j hne
      change q T (next T v i) = q T (next T v j) at he
      rw [he, h₂] at h₁
      exact (lt_irrefl _ h₁)
    rw [← G.ncard_neighborSet, he, Set.ncard_range_of_injective hn, Nat.card_fin]
  have hsum := G.sum_degrees_eq_twice_card_edges
  simp_rw [hdegree] at hsum
  have hcV : Fintype.card V = t.N := (Set.fintypeCard_eq_ncard V).trans (vertex_count T hc)
  rw [Finset.sum_const, Finset.card_univ, hcV, nsmul_eq_mul] at hsum
  change 2 * G.edgeSet.ncard = t.N * t.d
  rw [← G.coe_edgeFinset, Set.ncard_coe_finset]
  exact hsum.symm

omit [Nonempty (Fin t.N)] in
theorem walk_lower_bound (layer : Fin t.N → Nat)
    (step : ∀ v i, layer (next T v i) ≤ layer v + 1)
    (start goal : Fin t.N) (n : Nat) (hs : layer start = 0) (hg : layer goal = n)
    (w : List (Fin t.d → ℝ)) (hh : w.head? = some (q T start)) (hl : w.getLast? = some (q T goal))
    (hw : w.IsChain (fun x y => x ≠ y ∧ IsExtreme ℝ (P T) (segment ℝ x y))) : n ≤ w.length - 1 := by
  apply OpenMath.Polytope.length_lower_bound _ (q T) layer _ start (q T goal) n hs _ w hw hh hl
  · intro v x hx
    obtain ⟨i,rfl⟩ := (incidences T hc).all_neighbors v x hx
    exact ⟨next T v i, rfl, step v i⟩
  · intro v hv
    rw [injective_q T hv, hg]

#print axioms edge_count
#print axioms walk_lower_bound
end GeoTable
