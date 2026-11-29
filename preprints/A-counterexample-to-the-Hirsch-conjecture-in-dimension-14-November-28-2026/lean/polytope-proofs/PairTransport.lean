import GeoBounds
open Set
namespace GeoTable
theorem transfer_pairs {E V : Type*} [AddCommGroup E] [Module ℝ E] {P Q : Set E}
    (same : P = Q) (f : V → P.extremePoints ℝ) (g : V → Q.extremePoints ℝ)
    (same_points : ∀ i, (f i : E) = (g i : E)) (bad : Set (Sym2 V))
    (h : farthestPairs (graph P) = Sym2.map f '' bad) :
    farthestPairs (graph Q) = Sym2.map g '' bad := by
  subst Q
  have he : f = g := funext fun i => Subtype.ext (same_points i)
  exact he ▸ h
end GeoTable
