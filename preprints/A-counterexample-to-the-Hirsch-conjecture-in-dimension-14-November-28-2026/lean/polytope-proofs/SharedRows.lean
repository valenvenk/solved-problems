import GeoDiameter
open Set
namespace GeoTable
variable {t : Inc.Table} (T : Certificate t) (hc : Convex ℝ (P T))

/-- Two actual vertices are adjacent exactly when they share all but one of their tight inequalities. -/
theorem adjacent_iff_common_rows (hd : 0 < t.d) (a b : Fin t.N) :
    (graph (P T)).Adj (vertex T hc a) (vertex T hc b) ↔
      {r | evalRow T r (q T a) = 1 ∧ evalRow T r (q T b) = 1}.ncard = t.d - 1 := by
  classical
  let S : Set (Fin t.d) := {i | evalRow T (row T a i) (q T b) = 1}
  have injective : Function.Injective (row T a) := by
    intro i j h
    by_contra hne
    have hj := kept T a j i (Ne.symm hne)
    have hi := dropped T a i
    rw [h,hj] at hi
    exact lt_irrefl _ hi
  have him : row T a '' S = {r | evalRow T r (q T a) = 1 ∧ evalRow T r (q T b) = 1} := by
    ext r
    constructor
    · rintro ⟨i,hi,rfl⟩
      exact ⟨(tight_iff T a _).mpr ⟨i,rfl⟩,hi⟩
    · rintro ⟨ha,hb⟩
      obtain ⟨i,rfl⟩ := (tight_iff T a r).mp ha
      exact ⟨i,hb,rfl⟩
  rw [←him, Set.ncard_image_of_injective S injective]
  have counts := Set.ncard_add_ncard_compl S
  rw [Nat.card_fin] at counts
  constructor
  · intro hedge
    obtain ⟨k,hk⟩ := (vertex_adj T hc a _).mp hedge
    have hq := congrArg Subtype.val hk
    change q T b = q T (next T a k) at hq
    have hcompl : Sᶜ = {k} := by
      ext i
      change (¬ evalRow T (row T a i) (q T b) = 1) ↔ i = k
      rw [hq]
      exact ⟨fun h => by_contra fun hne => h (kept T a i k hne),
        fun h => h ▸ (dropped T a k).ne⟩
    rw [hcompl, Set.ncard_singleton] at counts
    omega
  · intro hcard
    have hmiss : Sᶜ.ncard = 1 := by omega
    obtain ⟨k,hk⟩ := Set.ncard_eq_one.mp hmiss
    have hnot (i : Fin t.d) : (¬ evalRow T (row T a i) (q T b) = 1) ↔ i = k := by
      change i ∈ Sᶜ ↔ i ∈ ({k} : Set _)
      rw [hk]
    let C := incidences T hc
    have hlt : evalRow T (row T a k) (q T b) < 1 :=
      lt_of_le_of_ne (C.le_one a k _ (C.mem b)) ((hnot k).mpr rfl)
    refine ⟨?_, OpenMath.Polytope.isExtreme_segment_of_common_rows hc (C.mem a) (C.vertex b)
      (C.row a) (C.le_one a) (C.tight a) (C.injective_rows a) k hlt ?_⟩
    · intro he
      change q T a = q T b at he
      have ha := (tight_iff T a _).mpr ⟨k,rfl⟩
      rw [← he,ha] at hlt
      exact lt_irrefl _ hlt
    · intro i hi
      exact Classical.byContradiction fun h => hi ((hnot i).mp h)
include hc

theorem adjacent_iff_common_rows_real [Nonempty (Fin t.N)] (hd : 0 < t.d)
    (x y : (P T).extremePoints ℝ) : (graph (P T)).Adj x y ↔
    {r | evalRow T r x = 1 ∧ evalRow T r y = 1}.ncard = t.d - 1 := by
  obtain ⟨a,rfl⟩ := vertex_surj T hc x
  obtain ⟨b,rfl⟩ := vertex_surj T hc y
  exact adjacent_iff_common_rows T hc hd a b

theorem adjacent_iff_printed_rows {Q : Set (Fin t.d → ℝ)} (hp : P T = Q)
    (f : Fin (2 * t.d) → (Fin t.d → ℝ) → ℝ) (hr : ∀ r x, evalRow T r x = f r x)
    [Nonempty (Fin t.N)] (hd : 0 < t.d) (x y : Q.extremePoints ℝ) :
    (graph Q).Adj x y ↔ {r | f r x = 1 ∧ f r y = 1}.ncard = t.d - 1 := by
  subst Q
  simpa only [←hr] using adjacent_iff_common_rows_real T hc hd x y

#print axioms adjacent_iff_printed_rows
end GeoTable
