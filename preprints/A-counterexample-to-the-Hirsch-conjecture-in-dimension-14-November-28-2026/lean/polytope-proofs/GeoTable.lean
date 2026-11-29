import SignedColumns
import EdgeFacts
import OpenMath.Polytope.VertexEdge

open Set
namespace GeoTable

/-- A real point for each combinatorial vertex, with matching certified tight masks. -/
structure Certificate (t : Inc.Table) where
  A : Fin (2*t.d) → Fin t.d → Int
  safe : Columns.Safe A
  block : Fin t.N → Columns.Data t.d
  lane : Fin t.N → Fin 64
  valid : ∀ v, Columns.Valid A (block v)
  aligned : ∀ v, Columns.maskAt (block v) (lane v) = t.mask v
  facts : ∀ v, v<t.N → Inc.Table.Facts t v

variable {t : Inc.Table} (T : Certificate t)

noncomputable def q (v : Fin t.N) := Columns.point (T.block v) (T.lane v)
noncomputable def evalRow (r : Fin (2*t.d)) (x : Fin t.d → ℝ) := ∑ j, (T.A r j : ℝ) * x j

def P : Set (Fin t.d → ℝ) := {x | ∀ r, evalRow T r x ≤ 1}

noncomputable def rowLinear (r : Fin (2*t.d)) : (Fin t.d → ℝ) →ₗ[ℝ] ℝ where
  toFun := evalRow T r
  map_add' x y := by simp [evalRow, mul_add, Finset.sum_add_distrib]
  map_smul' a x := by simp [evalRow, Finset.mul_sum, mul_left_comm]

def row (v : Fin t.N) (i : Fin t.d) : Fin (2*t.d) :=
  ⟨t.lab v i, (T.facts v v.isLt).label_lt i i.isLt⟩

def next (v : Fin t.N) (i : Fin t.d) : Fin t.N :=
  ⟨t.dest v i, (T.facts v v.isLt).dest_lt i i.isLt⟩

theorem bit_iff (v : Fin t.N) (r : Fin (2*t.d)) :
    evalRow T r (q T v) = 1 ↔ (t.mask v).testBit r.val = true := by
  rw [← T.aligned v]
  exact Columns.point_tight_iff T.safe (T.valid v) (T.lane v) r

theorem strict_iff (v : Fin t.N) (r : Fin (2*t.d)) :
    evalRow T r (q T v) < 1 ↔ (t.mask v).testBit r.val = false := by
  rw [← T.aligned v]
  exact Columns.point_strict_iff T.safe (T.valid v) (T.lane v) r

theorem tight_iff (v : Fin t.N) (r : Fin (2*t.d)) :
    evalRow T r (q T v) = 1 ↔ ∃ i, row T v i = r := by
  rw [bit_iff T v, Inc.Table.labels (T.facts v v.isLt)]
  exact ⟨fun ⟨i, hi, he⟩ => ⟨⟨i,hi⟩, Fin.ext he⟩,
    fun ⟨i, he⟩ => ⟨i.val, i.isLt, congrArg Fin.val he⟩⟩

theorem dropped (v : Fin t.N) (i : Fin t.d) : evalRow T (row T v i) (q T (next T v i)) < 1 :=
  (strict_iff T _ _).mpr <| Inc.Table.drop (T.facts v v.isLt) i.isLt

theorem kept (v : Fin t.N) (i j : Fin t.d) (h : i ≠ j) :
    evalRow T (row T v i) (q T (next T v j)) = 1 :=
  (bit_iff T _ _).mpr <| Inc.Table.keep (T.facts v v.isLt) i.isLt j.isLt (fun he => h (Fin.ext he))

theorem injective_q : Function.Injective (q T) := by
  intro a b he
  apply Fin.ext
  apply Inc.Table.mask_unique T.facts a.isLt b.isLt
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases h : r < 2*t.d
  · let k : Fin (2*t.d) := ⟨r,h⟩
    apply Bool.eq_iff_iff.mpr
    exact (bit_iff T a k).symm.trans (he ▸ bit_iff T b k)
  · have off (v : Fin t.N) : (t.mask v).testBit r ≠ true := by
      intro hb
      obtain ⟨i, hi, rfl⟩ := (Inc.Table.labels (T.facts v v.isLt) r).mp hb
      exact h ((T.facts v v.isLt).label_lt i hi)
    exact (Bool.eq_false_iff.mpr (off a)).trans (Bool.eq_false_iff.mpr (off b)).symm

noncomputable def incidences (hc : Convex ℝ (P T)) :
    OpenMath.Polytope.Incidences (P T) (q T) (next T) where
  convex := hc
  mem v r := Columns.point_feasible T.safe (T.valid v) (T.lane v) r
  row v i := rowLinear T (row T v i)
  le_one v i _ hx := hx (row T v i)
  tight v i := (tight_iff T v _).mpr ⟨i,rfl⟩
  drop := dropped T
  keep := kept T

theorem vertex_count [Nonempty (Fin t.N)] (hc : Convex ℝ (P T)) :
    ((P T).extremePoints ℝ).ncard = t.N := by
  rw [(incidences T hc).extremePoints_eq, Set.ncard_range_of_injective (injective_q T), Nat.card_fin]

theorem simple [Nonempty (Fin t.N)] (hc : Convex ℝ (P T))
    (x : Fin t.d → ℝ) (hx : x ∈ (P T).extremePoints ℝ) :
    {r | evalRow T r x = 1}.ncard = t.d := by
  rw [(incidences T hc).extremePoints_eq] at hx
  obtain ⟨v,rfl⟩ := hx
  exact OpenMath.Polytope.ncard_tight_rows (row T v) (evalRow T) (q T v) (fun i => q T (next T v i))
    (tight_iff T v) (dropped T v) (kept T v)

theorem pole (v : Fin t.N) (k : Fin t.d) (s : Int)
    (h : ∀ j, Columns.num (T.block v) (T.lane v) j =
      if j = k then s * (Columns.den (T.block v) (T.lane v) : Int) else 0) :
    q T v = (s : ℝ) • Pi.single k 1 := by
  funext j
  by_cases hj : j = k
  · subst j
    have hd : (0 : ℝ) < Columns.den (T.block v) (T.lane v) := by exact_mod_cast (T.valid v).2.2.1 (T.lane v)
    simp [q, Columns.point, h, hd.ne']
  · simp [q, Columns.point, h, hj]

#print axioms injective_q
#print axioms vertex_count
#print axioms simple
end GeoTable
