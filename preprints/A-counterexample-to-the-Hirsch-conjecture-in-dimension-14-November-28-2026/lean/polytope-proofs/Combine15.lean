import Check15_49056
import EdgeFacts
import Layer15

namespace Full15
open Inc Data15
theorem facts (v : Nat) (h : v < 49056) : table.Facts v := by
  apply Table.facts
  simpa only [Nat.zero_add] using D15Inc.b0_49056 v h

theorem unique (a b : Fin 49056) (h : table.mask a = table.mask b) : a = b :=
  Fin.ext (Table.mask_unique facts a.isLt b.isLt h)

theorem labels (v : Fin 49056) (r : Nat) :
    (table.mask v).testBit r = true ↔ ∃ i, i < 15 ∧ table.lab v i = r :=
  Table.labels (facts _ v.isLt) _

theorem drop (v : Fin 49056) (i : Fin 15) :
    (table.mask (table.dest v i)).testBit (table.lab v i) = false :=
  Table.drop (facts _ v.isLt) i.isLt

theorem keep (v : Fin 49056) (i j : Fin 15) (h : i ≠ j) :
    (table.mask (table.dest v j)).testBit (table.lab v i) = true :=
  Table.keep (facts _ v.isLt) i.isLt j.isLt (fun e => h (Fin.ext e))
#print axioms keep
#print axioms unique
end Full15
