import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Normed.Affine.AddTorsorBases
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Tactic
import OpenMath.Polytope.Facets

/-! The real polytope defined by `certs/polytope14_facets.txt`.
The two integer matrices below witness that the active rows at the poles
are bases. Their left-inverse identities are checked in the kernel. -/

namespace Polytope14Geometry

open Set
abbrev Point := Fin 14 → ℝ

/-- Row order and coordinate order are those of the integer certificate. -/
def rows : Array (Array Int) := #[
  #[-156, 1288, -605, -748, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[407, 1452, -108, -1278, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1],
  #[74, 798, 658, -163, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1],
  #[1898, 1293, -3680, -579, 0, 0, 0, 0, 0, -512, 0, 0, 0, 1],
  #[-1423, 1937, 4626, -542, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-1059, 522, 4423, -320, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1],
  #[-1415, -2203, 846, 1113, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
  #[671, 1074, -1346, -142, 0, 0, 0, 0, 0, 0, 0, -4096, 0, 1],
  #[611, 994, -2039, -539, 0, 0, 0, -4096, 0, 0, 0, 0, 0, 1],
  #[2112, 1757, -3953, -653, 0, -4096, 0, 0, 0, 0, 0, 0, 0, 1],
  #[1002, 1372, 2057, -1475, 0, 0, 0, 0, 0, 0, 0, 1, 0, -1],
  #[2443, -1097, 1923, -1732, 0, 0, -512, 0, 0, 0, 0, 0, 0, -1],
  #[-1859, -313, -735, 1526, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1],
  #[2792, -674, 2264, -2166, 0, 0, 0, 0, 0, 0, -64, 0, 0, -1],
  #[-1485, -2135, -1436, 1934, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-902, -2261, -1591, 1698, 0, 0, 0, 0, 0, 0, 0, 0, -4096, -1],
  #[-2103, 2499, 450, 690, 0, 0, 0, 0, -512, 0, 0, 0, 0, -1],
  #[-1301, -2765, -1440, 2000, -64, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-139, -2650, -424, 993, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1],
  #[-1301, -2765, -1440, 2000, 64, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2112, 1757, -3953, -653, 0, 4096, 0, 0, 0, 0, 0, 0, 0, 1],
  #[2443, -1097, 1923, -1732, 0, 0, 512, 0, 0, 0, 0, 0, 0, -1],
  #[611, 994, -2039, -539, 0, 0, 0, 4096, 0, 0, 0, 0, 0, 1],
  #[-2103, 2499, 450, 690, 0, 0, 0, 0, 512, 0, 0, 0, 0, -1],
  #[1898, 1293, -3680, -579, 0, 0, 0, 0, 0, 512, 0, 0, 0, 1],
  #[2792, -674, 2264, -2166, 0, 0, 0, 0, 0, 0, 64, 0, 0, -1],
  #[671, 1074, -1346, -142, 0, 0, 0, 0, 0, 0, 0, 4096, 0, 1],
  #[-902, -2261, -1591, 1698, 0, 0, 0, 0, 0, 0, 0, 0, 4096, -1]
]

def entry (i : Fin 28) (k : Fin 14) : ℤ := (rows[i.val]!)[k.val]!

noncomputable def rowEval (i : Fin 28) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k

def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}

noncomputable def e14 : Point := Pi.single 13 1

private def weights : Array ℤ := #[152795902513733632, 152998561245171712, 152142261434454016, 76884446883758352, 153137697237979136, 152902299394547712, 152902299394547712, 76471888398906146, 76471888398906146, 76471888398906146, 169891443771719680, 85095040537612328, 169891443771719680, 86141023145587744, 169891443771719680, 84964386717328901, 85094298313041924, 86139439874248384, 169891443771719680, 83752003897471296, 76430410995641566, 84796403234107352, 76430410995641566, 84797145458677756, 76552627657641712, 83750420626131936, 76430410995641566, 84927057054390779]

private def indicesTop : Array (Fin 28) := #[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 20, 22, 24, 26]

private def scaleTop : ℤ := 6734226526822400

private def inverseTop : Array (Array ℤ) := #[
  #[0, 0, 0, 11156600668160, 2303522955264, 0, 0, -515861303296, -6051130241024, -5741370601472, -5741370601472, -6051130241024, 11156600668160, -515861303296],
  #[0, 0, 0, -10796425625600, -545820057600, 0, 0, 1445576396800, 794201497600, 8829557760000, 8829557760000, 794201497600, -10796425625600, 1445576396800],
  #[0, 0, 0, 4928614174720, 1789079830528, 0, 0, -357953748992, -2465763278848, -2999437062144, -2999437062144, -2465763278848, 4928614174720, -357953748992],
  #[0, 0, 0, -8113883156480, -3361153892352, 0, 0, 8892898684928, -3422689210368, 4324250628096, 4324250628096, -3422689210368, -8113883156480, 8892898684928],
  #[6734226526822400, 0, 0, 2967827540152320, -1340748436856832, 0, 0, 1551256420917248, -5421262901669888, -1794560104382464, -1794560104382464, -5421262901669888, 2967827540152320, 1551256420917248],
  #[0, 0, 0, 0, 0, 0, 0, 0, 0, -822049136575, 822049136575, 0, 0, 0],
  #[0, 0, 0, -16536154165227520, -7235684894343168, 6734226526822400, 0, 186375996772352, 3585693585932288, 13014813766283264, 13014813766283264, 3585693585932288, -16536154165227520, 186375996772352],
  #[0, 0, 0, 0, 0, 0, 0, 0, -822049136575, 0, 0, 822049136575, 0, 0],
  #[0, 0, 6734226526822400, -6366657226199040, -2431343343722496, 0, 0, -2372013190598656, 1476187996839936, 5111040828407808, 5111040828407808, 1476187996839936, -6366657226199040, -2372013190598656],
  #[0, 0, 0, -6576393092600, 0, 0, 0, 0, 0, 0, 0, 0, 6576393092600, 0],
  #[0, 6734226526822400, 0, -8292604151193600, -5218701609943040, 0, 0, 6495751121858560, -2733266553487360, 3772357124382720, 3772357124382720, -2733266553487360, -8292604151193600, 6495751121858560],
  #[0, 0, 0, 0, 0, 0, 0, -822049136575, 0, 0, 0, 0, 0, 822049136575],
  #[0, 0, 0, -12727816690913280, 3313081702309888, 0, 6734226526822400, -10081999321567232, -319631308894208, 18105793206808576, 18105793206808576, -319631308894208, -12727816690913280, -10081999321567232],
  #[0, 0, 0, 9591025344512000, 971364438056960, 0, 0, 2941693014876160, -597603257896960, -9053684057108480, -9053684057108480, -597603257896960, 9591025344512000, 2941693014876160]
]

private def indicesBottom : Array (Fin 28) := #[10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 23, 25, 27]

private def scaleBottom : ℤ := 1005780959010816

private def inverseBottom : Array (Array ℤ) := #[
  #[0, 18668483063808, 0, -17132024610816, 0, 3033089986560, 599421800448, -5168970240000, 0, -5168970240000, 18668483063808, 599421800448, -17132024610816, 3033089986560],
  #[0, 6844200792064, 0, -6323309826048, 0, 1278678036480, 316176039936, -2115745042432, 0, -2115745042432, 6844200792064, 316176039936, -6323309826048, 1278678036480],
  #[0, 10301731975168, 0, -9402597261312, 0, 615009189888, 411773804544, -1925917708288, 0, -1925917708288, 10301731975168, 411773804544, -9402597261312, 615009189888],
  #[0, 30935895408640, 0, -28486204588032, 0, 4168542277632, 1113722443776, -7731955542016, 0, -7731955542016, 30935895408640, 1113722443776, -28486204588032, 4168542277632],
  #[0, 0, 0, 0, 0, 0, 0, -7857663742272, 0, 7857663742272, 0, 0, 0, 0],
  #[0, 1123716553809920, 0, -1011086451744768, 1005780959010816, 25185148108800, -17038707806208, -623667021873152, 0, -623667021873152, 1123716553809920, -17038707806208, -1011086451744768, 25185148108800],
  #[0, -982207967784, 0, 0, 0, 0, 0, 0, 0, 0, 982207967784, 0, 0, 0],
  #[0, 1035926588665856, 1005780959010816, -928543944867840, 0, 99453227778048, -203182379126784, -506543971954688, 0, -506543971954688, 1035926588665856, -203182379126784, -928543944867840, 99453227778048],
  #[0, 0, 0, 0, 0, 0, -982207967784, 0, 0, 0, 0, 982207967784, 0, 0],
  #[0, -1793973421502464, 0, 1502024025108480, 0, -98625801928704, -29732061247488, -82583219935232, 1005780959010816, -82583219935232, -1793973421502464, -29732061247488, 1502024025108480, -98625801928704],
  #[0, 0, 0, -7857663742272, 0, 0, 0, 0, 0, 0, 0, 0, 7857663742272, 0],
  #[1005780959010816, 169104655142912, 0, -494092891533312, 0, 59900001767424, -258276186015744, 20473941133312, 0, 20473941133312, 169104655142912, -258276186015744, -494092891533312, 59900001767424],
  #[0, 0, 0, 0, 0, -122775995973, 0, 0, 0, 0, 0, 0, 0, 122775995973],
  #[0, 3825385116966912, 0, -3659953432080384, 0, -30123521556480, -19583903797248, -618614739038208, 0, -618614739038208, 3825385116966912, -19583903797248, -3659953432080384, -30123521556480]
]



/-- Linear functional given by an integer row. -/
noncomputable def rowLinear (i : Fin 28) : Point →ₗ[ℝ] ℝ where
  toFun := rowEval i
  map_add' x y := by simp [rowEval, mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    simp [rowEval, Finset.mul_sum, mul_left_comm]

theorem P_convex : Convex ℝ P := by
  intro x hx y hy a b ha hb hab i
  change rowLinear i (a • x + b • y) ≤ 1
  rw [map_add, map_smul, map_smul]
  change a * rowEval i x + b * rowEval i y ≤ 1
  have h₁ := mul_le_mul_of_nonneg_left (hx i) ha
  have h₂ := mul_le_mul_of_nonneg_left (hy i) hb
  linarith

private def basisIndex (top : Bool) (j : Fin 14) : Fin 28 :=
  (if top then indicesTop else indicesBottom)[j.val]!

private def coeff (top : Bool) (k i : Fin 14) : ℤ :=
  ((if top then inverseTop else inverseBottom)[k.val]!)[i.val]!

private def scale (top : Bool) : ℤ := if top then scaleTop else scaleBottom

private def weight (i : Fin 28) : ℤ := weights[i.val]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem inverse_check : ∀ t k l, (∑ i, coeff t k i * entry (basisIndex t i) l) =
    if k = l then scale t else 0 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem data_check :
    (∀ t, 0 < scale t) ∧ (∀ i, 0 < weight i) ∧
    (∀ k, ∑ i, weight i * entry i k = 0) ∧
    (∀ i, entry i 13 = 1 ∨ entry i 13 = -1) ∧
    (∀ t j, entry (basisIndex t j) 13 = if t then 1 else -1) := by decide +kernel

/-- Multiply the inverse identity by an arbitrary real point. -/
private theorem recover (t : Bool) (x : Point) (k : Fin 14) :
    ∑ i, (coeff t k i : ℝ) * rowEval (basisIndex t i) x = (scale t : ℝ) * x k := by
  calc
    _ = ∑ l, (∑ i, (coeff t k i : ℝ) * (entry (basisIndex t i) l : ℝ)) * x l := by
      simp only [rowEval, Finset.mul_sum, Finset.sum_mul, mul_assoc]
      exact Finset.sum_comm
    _ = ∑ l, (if k = l then (scale t : ℝ) else 0) * x l := by
      congr 1
      ext l
      congr 1
      exact_mod_cast inverse_check t k l
    _ = _ := by simp [ite_mul]

private theorem basis_inj (t : Bool) {x y : Point}
    (h : ∀ i, rowEval (basisIndex t i) x = rowEval (basisIndex t i) y) : x = y := by
  ext k
  have H : (scale t : ℝ) * x k = (scale t : ℝ) * y k := by
    simp only [← recover, h]
  exact mul_left_cancel₀ (by exact_mod_cast (data_check.1 t).ne') H

@[simp] theorem rowEval_e14 (i : Fin 28) : rowEval i e14 = (entry i 13 : ℝ) := by
  simp [rowEval, e14, Pi.single_apply, mul_ite]

@[simp] theorem rowEval_neg (i : Fin 28) (x : Point) : rowEval i (-x) = -rowEval i x :=
  (rowLinear i).map_neg x

/-- Tight values on one of the two bases determine an extreme point. -/
private theorem extreme_of_basis (t : Bool) {v : Point} (hv : v ∈ P)
    (tight : ∀ i, rowEval (basisIndex t i) v = 1) : v ∈ P.extremePoints ℝ := by
  refine mem_extremePoints_iff_left.mpr ⟨hv, ?_⟩
  rintro x hx y hy ⟨a, b, ha, hb, hab, hxy⟩
  apply basis_inj t
  intro i
  let r := basisIndex t i
  have h := congrArg (rowLinear r) hxy
  rw [map_add, map_smul, map_smul] at h
  change a * rowEval r x + b * rowEval r y = rowEval r v at h
  rw [tight i] at h ⊢
  have h₁ := hx r
  have h₂ := mul_le_mul_of_nonneg_left (hy r) hb.le
  by_contra! hn
  have hlt : rowEval r x < 1 := lt_of_le_of_ne h₁ hn
  have := mul_lt_mul_of_pos_left hlt ha
  linarith

theorem e14_extreme : e14 ∈ P.extremePoints ℝ := by
  apply extreme_of_basis true
  · intro i
    rw [rowEval_e14]
    rcases data_check.2.2.2.1 i with h | h <;> rw [h] <;> norm_num
  · intro i
    rw [rowEval_e14, data_check.2.2.2.2 true i]
    norm_num

theorem neg_e14_extreme : -e14 ∈ P.extremePoints ℝ := by
  apply extreme_of_basis false
  · intro i
    rw [rowEval_neg, rowEval_e14]
    rcases data_check.2.2.2.1 i with h | h <;> rw [h] <;> norm_num
  · intro i
    rw [rowEval_neg, rowEval_e14, data_check.2.2.2.2 false i]
    norm_num


/-- The dependence makes the weighted sum of all row evaluations zero. -/
private theorem weighted_zero (x : Point) : ∑ i, (weight i : ℝ) * rowEval i x = 0 := by
  calc
    _ = ∑ k, (∑ i, (weight i : ℝ) * (entry i k : ℝ)) * x k := by
      simp only [rowEval, Finset.mul_sum, Finset.sum_mul, mul_assoc]
      exact Finset.sum_comm
    _ = ∑ _k : Fin 14, (0 : ℝ) := by
      congr 1
      ext k
      have h : ∑ i, (weight i : ℝ) * (entry i k : ℝ) = 0 := by
        exact_mod_cast data_check.2.2.1 k
      rw [h, zero_mul]
    _ = 0 := by simp

private noncomputable def lower (i : Fin 28) : ℝ :=
  1 - (∑ j, (weight j : ℝ)) / (weight i : ℝ)

/-- Each weighted slack is at most the sum of all weighted slacks. -/
private theorem lower_le {x : Point} (hx : x ∈ P) (i : Fin 28) : lower i ≤ rowEval i x := by
  have hW (j : Fin 28) : (0 : ℝ) < weight j := by exact_mod_cast data_check.2.1 j
  have h := Finset.single_le_sum (s := Finset.univ)
    (f := fun j => (weight j : ℝ) * (1 - rowEval j x))
    (fun j _ => mul_nonneg (hW j).le (sub_nonneg.mpr (hx j))) (Finset.mem_univ i)
  simp only [mul_sub, mul_one, Finset.sum_sub_distrib, weighted_zero, sub_zero] at h
  unfold lower
  rw [sub_le_comm, le_div_iff₀ (hW i)]
  linarith

/-- On the top basis, the row-value vector belongs to a compact box.
The explicit linear reconstruction sends that box to a bounded set containing P. -/
theorem P_bounded : Bornology.IsBounded P := by
  let box : Set Point := Icc (fun j => lower (basisIndex true j)) (fun _ => 1)
  let reconstruct : Point → Point := fun z k =>
    (∑ i, (coeff true k i : ℝ) * z i) / (scale true : ℝ)
  have hc : Continuous reconstruct := by dsimp [reconstruct]; fun_prop
  have hb : IsCompact box := isCompact_Icc
  apply (hb.image hc).isBounded.subset
  intro x hx
  refine ⟨fun j => rowEval (basisIndex true j) x, ⟨fun j => lower_le hx _, fun j => hx _⟩, ?_⟩
  ext k
  dsimp [reconstruct]
  rw [recover]
  have h : (scale true : ℝ) ≠ 0 := by exact_mod_cast (data_check.1 true).ne'
  field_simp

theorem zero_interior : (0 : Point) ∈ interior P := by
  let U : Set Point := ⋂ i, {y : Point | rowEval i y < 1}
  have hOpen : IsOpen U := by
    apply isOpen_iInter_of_finite
    intro i
    apply isOpen_lt _ continuous_const
    unfold rowEval
    fun_prop
  have hsub : U ⊆ P := by
    intro y hy i
    exact ((Set.mem_iInter.mp hy) i : rowEval i y < 1).le
  apply interior_maximal hsub hOpen
  apply Set.mem_iInter.mpr
  intro i
  change rowEval i 0 < 1
  simp [rowEval]

/-- Add a column of the scaled basis inverse to a multiple of the pole.
The column changes just one active row. The common denominator also keeps the
opposite base feasible, as checked on all pairs by `witness_check`. -/
private abbrev witnessDen : ℕ := 37083856213632290816

private def witnessNumer (i : Fin 28) (k : Fin 14) : ℤ :=
  let top := decide (entry i 13 = 1)
  let indices := if top then indicesTop else indicesBottom
  let col := Fin.ofNat 14 (indices.idxOf i)
  coeff top k col + (if k = 13 then (witnessDen : ℤ) * entry i 13 else 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem witness_check : ∀ i j : Fin 28,
    if j = i then witnessDen < ∑ k, entry j k * witnessNumer i k
    else ∑ k, entry j k * witnessNumer i k ≤ witnessDen := by decide +kernel

theorem irredundant (i : Fin 28) :
    ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1 := by
  let y : Point := fun k => (witnessNumer i k : ℝ) / witnessDen
  have h (j : Fin 28) : rowEval j y = ((∑ k, entry j k * witnessNumer i k : ℤ) : ℝ) / witnessDen := by
    simp [rowEval, y, Int.cast_sum, Int.cast_mul, Finset.sum_div, mul_div_assoc]
  refine ⟨y, ?_, ?_⟩
  · rw [h, lt_div_iff₀ (by norm_num [witnessDen])]
    simp only [one_mul]
    exact_mod_cast (by simpa using witness_check i i : witnessDen < ∑ k, entry i k * witnessNumer i k)
  · intro j hj
    rw [h, div_le_iff₀ (by norm_num [witnessDen])]
    simp only [one_mul]
    exact_mod_cast (by simpa [hj] using witness_check i j : ∑ k, entry j k * witnessNumer i k ≤ witnessDen)

theorem geometry_facts :
    Bornology.IsBounded P ∧ e14 ∈ P.extremePoints ℝ ∧ -e14 ∈ P.extremePoints ℝ ∧
    (0 : Point) ∈ interior P ∧
    ∀ i, ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1 :=
  ⟨P_bounded, e14_extreme, neg_e14_extreme, zero_interior, irredundant⟩

#print axioms geometry_facts


theorem affine_dimension :
    Module.finrank ℝ (affineSpan ℝ P).direction = 14 := by
  have he : affineSpan ℝ P = ⊤ :=
    P_convex.interior_nonempty_iff_affineSpan_eq_top.mp ⟨0, zero_interior⟩
  rw [he, AffineSubspace.direction_top, finrank_top, Module.finrank_pi, Fintype.card_fin]

/-- Maximal proper convex extreme subsets are precisely the tight-row faces. -/
theorem all_facets :
    {F | OpenMath.Polytope.IsFacet P F} = Set.range (OpenMath.Polytope.rowSection rowLinear) :=
  OpenMath.Polytope.facets_eq_rowSections rowLinear irredundant

theorem facet_count : {F | OpenMath.Polytope.IsFacet P F}.ncard = 28 :=
  (OpenMath.Polytope.facet_count rowLinear irredundant).trans (Fintype.card_fin _)

#print axioms affine_dimension
#print axioms all_facets
#print axioms facet_count
end Polytope14Geometry
