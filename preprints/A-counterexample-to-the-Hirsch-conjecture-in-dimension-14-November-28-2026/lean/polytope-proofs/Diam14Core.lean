import Paper14Core
import PairTransport
open Set
open scoped Sym2
namespace Hirsch14
open Polytope14Geometry
noncomputable def badSet : Set (Sym2 V) := {s(0,27967), s(83,27930)}
def ordered : List (Nat × Nat) := [(0,27967), (83,27930), (27930,83), (27967,0)]
theorem ordered_iff (a b : V) : (a.val,b.val) ∈ ordered ↔ s(a,b) ∈ badSet := by
  simp only [badSet, ordered, Set.mem_insert_iff, Set.mem_singleton_iff, List.mem_cons,
    List.not_mem_nil, Prod.mk.injEq, Sym2.eq_iff, Fin.ext_iff]
  tauto

def secondRows : List Nat := [1,2,3,4,5,6,7,8,12,16,21,23,25,27]
set_option maxRecDepth 20000 in
private theorem secondA : ∀ r : Fin 28, (Data14.table.mask 83).testBit r.val = true ↔ r.val+1 ∈ secondRows :=
  by decide +kernel
set_option maxRecDepth 20000 in
private theorem secondB : ∀ r : Fin 28, (Data14.table.mask 27930).testBit r.val = true ↔ r.val+1 ∉ secondRows :=
  by decide +kernel

structure DiameterConclusion : Prop where
  diameter : (GeoTable.graph P).diam = 15
  count : (GeoTable.farthestPairs (GeoTable.graph P)).ncard = 2
  pairs : ∃ x y : P.extremePoints ℝ,
      (∀ r : Fin 28, rowEval r x = 1 ↔ r.val + 1 ∈ secondRows) ∧
      (∀ r : Fin 28, rowEval r y = 1 ↔ r.val + 1 ∉ secondRows) ∧
      GeoTable.farthestPairs (GeoTable.graph P) = {s(⟨e14,e14_extreme⟩, ⟨-e14,neg_e14_extreme⟩), s(x,y)}

theorem of_profiles (T : GeoTable.Certificate t)
    (hA : T.A = entry) (hstart : GeoTable.q T 0 = e14) (hgoal : GeoTable.q T 27967 = -e14)
    (z : Landmark.Data) (hD : z.D = 15) (hC : Landmark.centersOK t z)
    (ok : ∀ v, v < t.N → Landmark.coreOK t z v = true) (pairs : List (Nat × Nat))
    (covers : ∀ v, v < t.N → Landmark.coverOK z pairs v = true)
    (hpairs : ∀ a b : V, (a.val,b.val) ∈ pairs ↔ (a.val,b.val) ∈ ordered) :
    DiameterConclusion := by
  classical
  have hr (r x) : GeoTable.evalRow T r x = rowEval r x := by simp only [GeoTable.evalRow, rowEval, hA]
  have hp : GeoTable.P T = P := by ext x; simp only [GeoTable.P, P, Set.mem_ofPred_eq, hr]
  have hc : Convex ℝ (GeoTable.P T) := hp ▸ P_convex
  let f := GeoTable.vertex T hc
  have hn : badSet.Nonempty := ⟨s(0,27967), by simp [badSet]⟩
  obtain ⟨diam, far⟩ := GeoTable.metric_of_profiles T hc z hC ok pairs covers (by omega) badSet hn
    (fun a b => (hpairs a b).trans (ordered_iff a b))
  have card : badSet.ncard = 2 := by
    apply Set.ncard_pair; decide
  have cnt := congrArg Set.ncard far
  rw [Set.ncard_image_of_injective _ (Sym2.map.injective (GeoTable.vertex_inj T hc)), card] at cnt
  have v (i : V) : GeoTable.q T i ∈ P.extremePoints ℝ := hp ▸ (f i).property
  let g (i : V) : P.extremePoints ℝ := ⟨GeoTable.q T i,v i⟩
  have transferred : GeoTable.farthestPairs (GeoTable.graph P) = Sym2.map g '' badSet :=
    GeoTable.transfer_pairs hp f g (fun _ => rfl) badSet far
  have e₁ : g 0 = ⟨e14,e14_extreme⟩ := Subtype.ext hstart
  have e₂ : g 27967 = ⟨-e14,neg_e14_extreme⟩ := Subtype.ext hgoal
  refine ⟨?_, hp ▸ cnt, ?_⟩
  · rw [← hp, diam, hD]
  · refine ⟨g 83, g 27930, ?_, ?_, ?_⟩
    · intro r
      exact (hr r _ ▸ GeoTable.bit_iff T 83 r).trans (secondA r)
    · intro r
      exact (hr r _ ▸ GeoTable.bit_iff T 27930 r).trans (secondB r)
    · rw [transferred]
      simp [badSet, e₁, e₂]

end Hirsch14
