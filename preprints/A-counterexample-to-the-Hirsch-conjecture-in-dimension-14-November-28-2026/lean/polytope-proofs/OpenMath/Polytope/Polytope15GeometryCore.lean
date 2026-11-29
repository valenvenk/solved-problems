import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Normed.Affine.AddTorsorBases
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Tactic
import OpenMath.Polytope.Facets

/-! The real polytope defined by `certs/polytope15_facets.txt`.
The two integer matrices below witness that the active rows at the poles
are bases. Their left-inverse identities are checked in the kernel. -/

namespace Polytope15Geometry

open Set
abbrev Point := Fin 15 → ℝ

/-- Row order and coordinate order are those of the integer certificate. -/
def rows : Array (Array Int) := #[
  #[1841, -1078, -13083, 2524, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1],
  #[2270, 635, 3894, 6576, 0, 0, 0, -4096, 0, 0, 0, 0, 0, 0, 1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, -4096, 0, 0, 1],
  #[2157, 1308, 2996, 6732, 0, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4096, 1],
  #[820, 1356, 11141, 6639, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, -256, 0, 0, 0, 0, 1],
  #[2382, -2544, 1410, -5913, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1],
  #[2162, 174, -3304, 6594, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-2382, 2088, 13083, 4546, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -1],
  #[4793, 3158, -3627, -683, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, -256, 0, 0, 0, 0, 0, -1],
  #[3916, 10160, -4480, 408, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, -1],
  #[-399, -6458, -571, -955, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-4166, 13861, 4615, 2935, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, -1],
  #[-3920, 2489, -3496, 1100, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-3915, 2696, -3592, 928, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, -1],
  #[3802, 9996, -4614, -57, 0, 0, -256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-399, -6458, -571, -955, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2157, 1308, 2996, 6732, 0, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[3802, 9996, -4614, -57, 0, 0, 256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2270, 635, 3894, 6576, 0, 0, 0, 4096, 0, 0, 0, 0, 0, 0, 1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, 256, 0, 0, 0, 0, 0, -1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, 256, 0, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, 256, 0, 0, 0, -1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, 4096, 0, 0, 1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, 256, 0, -1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4096, 1]
]

def entry (i : Fin 30) (k : Fin 15) : ℤ := (rows[i.val]!)[k.val]!

noncomputable def rowEval (i : Fin 30) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k

def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}

noncomputable def e15 : Point := Pi.single 14 1

private def weights : Array ℤ := #[1269462473181675520, 634886200271646070, 634886200271646070, 634886200271646070, 72640511314450141939, 1269462473181675520, 28992073774743179456, 1269462473181675520, 1269462473181675520, 1269462473181675520, 637210655483770720, 1269462473181675520, 637210655483770720, 46004159666706079744, 637210655483770720, 73430180928068410742, 11613823075405103104, 1269462473181675520, 1269462473181675520, 637210655483770720, 73429871000706794122, 634576272910029450, 632251817697904800, 634576272910029450, 632251817697904800, 28946707278354878272, 632251817697904800, 634576272910029450, 632251817697904800, 72629279830156512525]

private def indicesTop : Array (Fin 30) := #[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 21, 23, 25, 27, 29]
private def scaleTop : ℤ := 580514843130519552
private def inverseTop : Array (Array ℤ) := #[
  #[0, -160182454435840, 60786647625728, 226547322910720, -87640758462464, 0, -39510757638144, 0, 0, 0, 226547322910720, -160182454435840, -39510757638144, 60786647625728, -87640758462464],
  #[0, -370986612916224, 10507268708352, 393398369617920, -8084487806976, 0, -24834537603072, 0, 0, 0, 393398369617920, -370986612916224, -24834537603072, 10507268708352, -8084487806976],
  #[0, 71949734905856, -3764667778048, -60795135279104, 5166261222400, 0, -12556193071104, 0, 0, 0, -60795135279104, 71949734905856, -12556193071104, -3764667778048, 5166261222400],
  #[0, 37992394369024, -22969053357056, -22396571662336, 1133058753536, 0, 6240171896832, 0, 0, 0, -22396571662336, 37992394369024, 6240171896832, -22969053357056, 1133058753536],
  #[0, 38628373554999296, -15275826887833600, -231376486180849664, 23974202428309504, 0, -106207684479885312, 0, 580514843130519552, 0, -231376486180849664, 38628373554999296, -106207684479885312, -15275826887833600, 23974202428309504],
  #[0, 0, 0, -70863628311831, 0, 0, 0, 0, 0, 0, 70863628311831, 0, 0, 0, 0],
  #[0, -778853882292617216, 109294496067592192, 486846723108417536, -158761461841948672, 580514843130519552, 51216703393296384, 0, 0, 0, 486846723108417536, -778853882292617216, 51216703393296384, 109294496067592192, -158761461841948672],
  #[0, -70863628311831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70863628311831, 0, 0, 0],
  #[0, -798473274348234752, -269617439447174144, 794514217325158400, 11098941858771968, 0, -27779866953781248, 580514843130519552, 0, 0, 794514217325158400, -798473274348234752, -27779866953781248, -269617439447174144, 11098941858771968],
  #[0, 0, 0, 0, 0, 0, -1133818052989296, 0, 0, 0, 0, 0, 1133818052989296, 0, 0],
  #[0, -1080404204514306048, 255478777219310592, 995471772730976256, -441130712686801920, 0, -19673054314438656, 0, 0, 580514843130519552, 995471772730976256, -1080404204514306048, -19673054314438656, 255478777219310592, -441130712686801920],
  #[0, 0, -70863628311831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70863628311831, 0],
  #[580514843130519552, 380960069036275712, -112906945941867520, -351789711324938240, 40852157848265728, 0, -247372991182995456, 0, 0, 0, -351789711324938240, 380960069036275712, -247372991182995456, -112906945941867520, 40852157848265728],
  #[0, 0, 0, 0, -70863628311831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70863628311831],
  #[0, 359437839242313728, 21046305463513088, -380054275686361088, 176509755903944704, 0, 113317796641849344, 0, 0, 0, -380054275686361088, 359437839242313728, 113317796641849344, 21046305463513088, 176509755903944704]
]

private def indicesBottom : Array (Fin 30) := #[10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 24, 26, 28]
private def scaleBottom : ℤ := 367742398145208320
private def inverseBottom : Array (Array ℤ) := #[
  #[216431527747584, 0, -103480332531712, 0, -252697433675776, 196351569270784, 0, 0, 0, -56605330810880, 196351569270784, -56605330810880, -103480332531712, 216431527747584, -252697433675776],
  #[-97668992012288, 0, 60649868237824, 0, 118597300954112, -120031824698368, 0, 0, 0, 38453647518720, -120031824698368, 38453647518720, 60649868237824, -97668992012288, 118597300954112],
  #[-10069337522176, 0, 42317901744128, 0, 34316002863104, -63611487942656, 0, 0, 0, -2953079142400, -63611487942656, -2953079142400, 42317901744128, -10069337522176, 34316002863104],
  #[731744337305600, 0, -436660109429760, 0, -836390280012800, 789619439037440, 0, 0, 0, -248313386900480, 789619439037440, -248313386900480, -436660109429760, 731744337305600, -836390280012800],
  #[0, 0, 0, 0, 0, -44890429461085, 0, 0, 0, 0, 44890429461085, 0, 0, 0, 0],
  #[102712455317811200, 0, 114127765511761920, 0, -131681381807964160, -227324137548083200, 0, 367742398145208320, 0, -41705900546129920, -227324137548083200, -41705900546129920, 114127765511761920, 102712455317811200, -131681381807964160],
  #[0, 0, 0, 0, 0, 0, 0, 0, 0, -718246871377360, 0, 718246871377360, 0, 0, 0],
  #[246741148640051200, 0, 31047624194708480, 0, -295532327824430080, -73751467009930240, 0, 0, 367742398145208320, -92376177073003520, -73751467009930240, -92376177073003520, 31047624194708480, 246741148640051200, -295532327824430080],
  #[0, 0, -718246871377360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 718246871377360, 0, 0],
  #[5567925994049536, 0, -143007898134586368, 0, -286094392341515264, 252981367031550976, 367742398145208320, 0, 0, -13318201622103040, 252981367031550976, -13318201622103040, -143007898134586368, 5567925994049536, -286094392341515264],
  #[-718246871377360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 718246871377360, 0],
  #[-414333820090187776, 367742398145208320, 202155811024683008, 0, 503941290583015424, -458275714997948416, 0, 0, 0, -17358765592166400, -458275714997948416, -17358765592166400, 202155811024683008, -414333820090187776, 503941290583015424],
  #[0, 0, 0, 0, -718246871377360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 718246871377360],
  #[-347567305092341760, 0, 199226531568737280, 367742398145208320, 393680685904860160, -361347959414430720, 0, 0, 0, -67863152039429120, -361347959414430720, -67863152039429120, 199226531568737280, -347567305092341760, 393680685904860160],
  #[-148676079557615616, 0, 42458686209809408, 0, 114083186252370944, -204814355975085056, 0, 0, 0, 13077363997916160, -204814355975085056, 13077363997916160, 42458686209809408, -148676079557615616, 114083186252370944]
]


/-- Linear functional given by an integer row. -/
noncomputable def rowLinear (i : Fin 30) : Point →ₗ[ℝ] ℝ where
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

private def basisIndex (top : Bool) (j : Fin 15) : Fin 30 :=
  (if top then indicesTop else indicesBottom)[j.val]!

private def coeff (top : Bool) (k i : Fin 15) : ℤ :=
  ((if top then inverseTop else inverseBottom)[k.val]!)[i.val]!

private def scale (top : Bool) : ℤ := if top then scaleTop else scaleBottom

private def weight (i : Fin 30) : ℤ := weights[i.val]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem inverse_check : ∀ t k l, (∑ i, coeff t k i * entry (basisIndex t i) l) =
    if k = l then scale t else 0 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem data_check :
    (∀ t, 0 < scale t) ∧ (∀ i, 0 < weight i) ∧
    (∀ k, ∑ i, weight i * entry i k = 0) ∧
    (∀ i, entry i 14 = 1 ∨ entry i 14 = -1) ∧
    (∀ t j, entry (basisIndex t j) 14 = if t then 1 else -1) := by decide +kernel

/-- Multiply the inverse identity by an arbitrary real point. -/
private theorem recover (t : Bool) (x : Point) (k : Fin 15) :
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

@[simp] theorem rowEval_e15 (i : Fin 30) : rowEval i e15 = (entry i 14 : ℝ) := by
  simp [rowEval, e15, Pi.single_apply, mul_ite]

@[simp] theorem rowEval_neg (i : Fin 30) (x : Point) : rowEval i (-x) = -rowEval i x :=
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

theorem e15_extreme : e15 ∈ P.extremePoints ℝ := by
  apply extreme_of_basis true
  · intro i
    rw [rowEval_e15]
    rcases data_check.2.2.2.1 i with h | h <;> rw [h] <;> norm_num
  · intro i
    rw [rowEval_e15, data_check.2.2.2.2 true i]
    norm_num

theorem neg_e15_extreme : -e15 ∈ P.extremePoints ℝ := by
  apply extreme_of_basis false
  · intro i
    rw [rowEval_neg, rowEval_e15]
    rcases data_check.2.2.2.1 i with h | h <;> rw [h] <;> norm_num
  · intro i
    rw [rowEval_neg, rowEval_e15, data_check.2.2.2.2 false i]
    norm_num


/-- The dependence makes the weighted sum of all row evaluations zero. -/
private theorem weighted_zero (x : Point) : ∑ i, (weight i : ℝ) * rowEval i x = 0 := by
  calc
    _ = ∑ k, (∑ i, (weight i : ℝ) * (entry i k : ℝ)) * x k := by
      simp only [rowEval, Finset.mul_sum, Finset.sum_mul, mul_assoc]
      exact Finset.sum_comm
    _ = ∑ _k : Fin 15, (0 : ℝ) := by
      congr 1
      ext k
      have h : ∑ i, (weight i : ℝ) * (entry i k : ℝ) = 0 := by
        exact_mod_cast data_check.2.2.1 k
      rw [h, zero_mul]
    _ = 0 := by simp

private noncomputable def lower (i : Fin 30) : ℝ :=
  1 - (∑ j, (weight j : ℝ)) / (weight i : ℝ)

/-- Each weighted slack is at most the sum of all weighted slacks. -/
private theorem lower_le {x : Point} (hx : x ∈ P) (i : Fin 30) : lower i ≤ rowEval i x := by
  have hW (j : Fin 30) : (0 : ℝ) < weight j := by exact_mod_cast data_check.2.1 j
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

/-- Perturb the pole on row i's side in its single lift coordinate.
The common denominator makes every comparison an integer dot product. -/
private def witnessNumer (i : Fin 30) (k : Fin 15) : ℤ :=
  if k = 14 then 16777216 * entry i 14 else if 4 ≤ k.val then entry i k else 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem witness_check : ∀ i j : Fin 30,
    if j = i then 16777216 < ∑ k, entry j k * witnessNumer i k
    else ∑ k, entry j k * witnessNumer i k ≤ 16777216 := by decide +kernel

theorem irredundant (i : Fin 30) :
    ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1 := by
  let y : Point := fun k => (witnessNumer i k : ℝ) / 16777216
  have h (j : Fin 30) : rowEval j y = ((∑ k, entry j k * witnessNumer i k : ℤ) : ℝ) / 16777216 := by
    simp [rowEval, y, Int.cast_sum, Int.cast_mul, Finset.sum_div, mul_div_assoc]
  refine ⟨y, ?_, ?_⟩
  · rw [h, lt_div_iff₀ (by norm_num)]
    simp only [one_mul]
    exact_mod_cast (by simpa using witness_check i i : 16777216 < ∑ k, entry i k * witnessNumer i k)
  · intro j hj
    rw [h, div_le_iff₀ (by norm_num)]
    simp only [one_mul]
    exact_mod_cast (by simpa [hj] using witness_check i j : ∑ k, entry j k * witnessNumer i k ≤ 16777216)

theorem geometry_facts :
    Bornology.IsBounded P ∧ e15 ∈ P.extremePoints ℝ ∧ -e15 ∈ P.extremePoints ℝ ∧
    (0 : Point) ∈ interior P ∧
    ∀ i, ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1 :=
  ⟨P_bounded, e15_extreme, neg_e15_extreme, zero_interior, irredundant⟩

#print axioms geometry_facts


theorem affine_dimension :
    Module.finrank ℝ (affineSpan ℝ P).direction = 15 := by
  have he : affineSpan ℝ P = ⊤ :=
    P_convex.interior_nonempty_iff_affineSpan_eq_top.mp ⟨0, zero_interior⟩
  rw [he, AffineSubspace.direction_top, finrank_top, Module.finrank_pi, Fintype.card_fin]

/-- Maximal proper convex extreme subsets are precisely the tight-row faces. -/
theorem all_facets :
    {F | OpenMath.Polytope.IsFacet P F} = Set.range (OpenMath.Polytope.rowSection rowLinear) :=
  OpenMath.Polytope.facets_eq_rowSections rowLinear irredundant

theorem facet_count : {F | OpenMath.Polytope.IsFacet P F}.ncard = 30 :=
  (OpenMath.Polytope.facet_count rowLinear irredundant).trans (Fintype.card_fin _)

#print axioms affine_dimension
#print axioms all_facets
#print axioms facet_count
end Polytope15Geometry
