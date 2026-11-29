import GeoDiameter
import Bounds
open Set
open scoped Sym2
namespace GeoTable
variable {t : Inc.Table} [Nonempty (Fin t.N)] (T : Certificate t) (hc : Convex ℝ (P T))
theorem metric_of_profiles (z : Landmark.Data) (hC : Landmark.centersOK t z)
    (ok : ∀ v, v < t.N → Landmark.coreOK t z v = true) (pairs : List (Nat × Nat))
    (covers : ∀ v, v < t.N → Landmark.coverOK z pairs v = true)
    (hD : 0 < z.D) (bad : Set (Sym2 (Fin t.N))) (inhabited : bad.Nonempty)
    (hbad : ∀ a b : Fin t.N, (a.val,b.val) ∈ pairs ↔ s(a,b) ∈ bad) :
    (graph (P T)).diam = z.D ∧ farthestPairs (graph (P T)) = Sym2.map (vertex T hc) '' bad := by
  apply metric_of_answers _ (vertex_inj T hc) (vertex_surj T hc) hD bad inhabited
  intro a b
  have ans := Landmark.answers hC ok pairs covers (graph (P T)).Adj (fun h => h.symm)
    (vertex T hc) (vertex_inj T hc) (next T) (fun _ _ => rfl) (vertex_adj T hc) a b
  exact ⟨ans.1, ans.2.trans (not_congr (hbad a b))⟩
#print axioms metric_of_profiles
end GeoTable
