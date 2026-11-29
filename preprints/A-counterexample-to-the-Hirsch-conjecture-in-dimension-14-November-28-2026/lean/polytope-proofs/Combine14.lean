import Check14_27968
import EdgeFacts
import Layer14

namespace Full14
open Inc Data14
theorem facts (v : Nat) (h : v < 27968) : table.Facts v := by
  apply Table.facts
  simpa only [Nat.zero_add] using b0_27968 v h

theorem unique (a b : Fin 27968) (h : table.mask a = table.mask b) : a = b :=
  Fin.ext (Table.mask_unique facts a.isLt b.isLt h)

theorem labels (v : Fin 27968) (r : Nat) :
    (table.mask v).testBit r = true ↔ ∃ i, i < 14 ∧ table.lab v i = r :=
  Table.labels (facts _ v.isLt) _

theorem drop (v : Fin 27968) (i : Fin 14) :
    (table.mask (table.dest v i)).testBit (table.lab v i) = false :=
  Table.drop (facts _ v.isLt) i.isLt

theorem keep (v : Fin 27968) (i j : Fin 14) (h : i ≠ j) :
    (table.mask (table.dest v j)).testBit (table.lab v i) = true :=
  Table.keep (facts _ v.isLt) i.isLt j.isLt (fun e => h (Fin.ext e))
#print axioms keep
#print axioms unique
end Full14
