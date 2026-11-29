import Paper15Core
import PairTransport
open Set
open scoped Sym2
namespace Hirsch15
open Polytope15Geometry
noncomputable def badSet : Set (Sym2 V) := {s(0,49055)}
def ordered : List (Nat × Nat) := [(0,49055), (49055,0)]
theorem ordered_iff (a b : V) : (a.val,b.val) ∈ ordered ↔ s(a,b) ∈ badSet := by
  simp only [badSet, ordered, Set.mem_singleton_iff, List.mem_cons,
    List.not_mem_nil, Prod.mk.injEq, Sym2.eq_iff, Fin.ext_iff]
  tauto

structure DiameterConclusion : Prop where
  diameter : (GeoTable.graph P).diam = 16
  count : (GeoTable.farthestPairs (GeoTable.graph P)).ncard = 1
  pairs : GeoTable.farthestPairs (GeoTable.graph P) = {s(⟨e15,e15_extreme⟩, ⟨-e15,neg_e15_extreme⟩)}

theorem of_profiles (T : GeoTable.Certificate t)
    (hA : T.A = entry) (hstart : GeoTable.q T 0 = e15) (hgoal : GeoTable.q T 49055 = -e15)
    (z : Landmark.Data) (hD : z.D = 16) (hC : Landmark.centersOK t z)
    (ok : ∀ v, v < t.N → Landmark.coreOK t z v = true) (pairs : List (Nat × Nat))
    (covers : ∀ v, v < t.N → Landmark.coverOK z pairs v = true)
    (hpairs : ∀ a b : V, (a.val,b.val) ∈ pairs ↔ (a.val,b.val) ∈ ordered) :
    DiameterConclusion := by
  classical
  have hr (r x) : GeoTable.evalRow T r x = rowEval r x := by simp only [GeoTable.evalRow, rowEval, hA]
  have hp : GeoTable.P T = P := by ext x; simp only [GeoTable.P, P, Set.mem_ofPred_eq, hr]
  have hc : Convex ℝ (GeoTable.P T) := hp ▸ P_convex
  let f := GeoTable.vertex T hc
  have hn : badSet.Nonempty := ⟨s(0,49055), by simp [badSet]⟩
  obtain ⟨diam, far⟩ := GeoTable.metric_of_profiles T hc z hC ok pairs covers (by omega) badSet hn
    (fun a b => (hpairs a b).trans (ordered_iff a b))
  have card : badSet.ncard = 1 := by
    exact Set.ncard_singleton _
  have cnt := congrArg Set.ncard far
  rw [Set.ncard_image_of_injective _ (Sym2.map.injective (GeoTable.vertex_inj T hc)), card] at cnt
  have v (i : V) : GeoTable.q T i ∈ P.extremePoints ℝ := hp ▸ (f i).property
  let g (i : V) : P.extremePoints ℝ := ⟨GeoTable.q T i,v i⟩
  have transferred : GeoTable.farthestPairs (GeoTable.graph P) = Sym2.map g '' badSet :=
    GeoTable.transfer_pairs hp f g (fun _ => rfl) badSet far
  have e₁ : g 0 = ⟨e15,e15_extreme⟩ := Subtype.ext hstart
  have e₂ : g 49055 = ⟨-e15,neg_e15_extreme⟩ := Subtype.ext hgoal
  refine ⟨?_, hp ▸ cnt, ?_⟩
  · rw [← hp, diam, hD]
  · rw [transferred]
    simp [badSet, e₁, e₂]

end Hirsch15
