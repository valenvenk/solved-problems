import Hirsch14
import PairCard
namespace Hirsch14
theorem distinct_unordered_pair_count :
    (Sym2.diagSetᶜ : Set (Sym2 (Polytope14Geometry.P.extremePoints ℝ))).ncard = 391090528 :=
  (GeoTable.cardinal_unordered_distinct _ paper_polytope.vertices (by decide)).trans (by decide)

#print axioms distinct_unordered_pair_count
end Hirsch14
