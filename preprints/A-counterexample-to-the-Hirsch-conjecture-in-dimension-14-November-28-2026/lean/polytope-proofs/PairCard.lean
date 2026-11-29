import Mathlib.Data.Sym.Card
import Mathlib.Data.Set.Card

namespace GeoTable
open Set

theorem cardinal_unordered_distinct {X : Type*} (s : Set X) {n : Nat}
    (hc : s.ncard = n) (hn : 0 < n) :
    (Sym2.diagSetᶜ : Set (Sym2 s)).ncard = n * (n - 1) / 2 := by
  classical
  let := (Set.finite_of_ncard_pos (hc ▸ hn : 0 < s.ncard)).fintype
  rw [← Set.fintypeCard_eq_ncard, Sym2.card_diagSet_compl, Nat.choose_two_right,
    Set.fintypeCard_eq_ncard, hc]

end GeoTable
