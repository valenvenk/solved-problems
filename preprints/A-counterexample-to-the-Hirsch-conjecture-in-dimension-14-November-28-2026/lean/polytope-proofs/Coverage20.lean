import Enumerate20
import CoverCheck
namespace HirschPrism.Example20
open HirschPrism
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def test := covers (fun i => pts[i]!) 20 facetMasks
private theorem c0_1 : eachChoice test 3 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [1,0] = true := by decide +kernel
private theorem c0_2 : eachChoice test 3 [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [2,0] = true := by decide +kernel
private theorem c0_3 : eachChoice test 3 [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [3,0] = true := by decide +kernel
private theorem c0_4 : eachChoice test 3 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [4,0] = true := by decide +kernel
private theorem c0_5 : eachChoice test 3 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5,0] = true := by decide +kernel
private theorem c0_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,0] = true := by decide +kernel
private theorem c0_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,0] = true := by decide +kernel
private theorem c0_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,0] = true := by decide +kernel
private theorem c0_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,0] = true := by decide +kernel
private theorem c0_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,0] = true := by decide +kernel
private theorem c0_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,0] = true := by decide +kernel
private theorem c0_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,0] = true := by decide +kernel
private theorem c0_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,0] = true := by decide +kernel
private theorem c0_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,0] = true := by decide +kernel
private theorem c0_15 : eachChoice test 3 [16, 17, 18, 19] [15,0] = true := by decide +kernel
private theorem c0_16 : eachChoice test 3 [17, 18, 19] [16,0] = true := by decide +kernel
private theorem c0_17 : eachChoice test 3 [18, 19] [17,0] = true := by decide +kernel
private theorem c0_18 : eachChoice test 3 [19] [18,0] = true := by decide +kernel
private theorem c0_19 : eachChoice test 3 [] [19,0] = true := by decide +kernel
private theorem row0 : eachChoice test 4 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [0] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_1,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_2,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_3,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_4,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c0_19,?_⟩
  rfl
private theorem c1_2 : eachChoice test 3 [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [2,1] = true := by decide +kernel
private theorem c1_3 : eachChoice test 3 [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [3,1] = true := by decide +kernel
private theorem c1_4 : eachChoice test 3 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [4,1] = true := by decide +kernel
private theorem c1_5 : eachChoice test 3 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5,1] = true := by decide +kernel
private theorem c1_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,1] = true := by decide +kernel
private theorem c1_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,1] = true := by decide +kernel
private theorem c1_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,1] = true := by decide +kernel
private theorem c1_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,1] = true := by decide +kernel
private theorem c1_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,1] = true := by decide +kernel
private theorem c1_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,1] = true := by decide +kernel
private theorem c1_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,1] = true := by decide +kernel
private theorem c1_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,1] = true := by decide +kernel
private theorem c1_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,1] = true := by decide +kernel
private theorem c1_15 : eachChoice test 3 [16, 17, 18, 19] [15,1] = true := by decide +kernel
private theorem c1_16 : eachChoice test 3 [17, 18, 19] [16,1] = true := by decide +kernel
private theorem c1_17 : eachChoice test 3 [18, 19] [17,1] = true := by decide +kernel
private theorem c1_18 : eachChoice test 3 [19] [18,1] = true := by decide +kernel
private theorem c1_19 : eachChoice test 3 [] [19,1] = true := by decide +kernel
private theorem row1 : eachChoice test 4 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [1] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_2,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_3,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_4,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c1_19,?_⟩
  rfl
private theorem c2_3 : eachChoice test 3 [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [3,2] = true := by decide +kernel
private theorem c2_4 : eachChoice test 3 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [4,2] = true := by decide +kernel
private theorem c2_5 : eachChoice test 3 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5,2] = true := by decide +kernel
private theorem c2_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,2] = true := by decide +kernel
private theorem c2_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,2] = true := by decide +kernel
private theorem c2_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,2] = true := by decide +kernel
private theorem c2_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,2] = true := by decide +kernel
private theorem c2_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,2] = true := by decide +kernel
private theorem c2_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,2] = true := by decide +kernel
private theorem c2_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,2] = true := by decide +kernel
private theorem c2_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,2] = true := by decide +kernel
private theorem c2_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,2] = true := by decide +kernel
private theorem c2_15 : eachChoice test 3 [16, 17, 18, 19] [15,2] = true := by decide +kernel
private theorem c2_16 : eachChoice test 3 [17, 18, 19] [16,2] = true := by decide +kernel
private theorem c2_17 : eachChoice test 3 [18, 19] [17,2] = true := by decide +kernel
private theorem c2_18 : eachChoice test 3 [19] [18,2] = true := by decide +kernel
private theorem c2_19 : eachChoice test 3 [] [19,2] = true := by decide +kernel
private theorem row2 : eachChoice test 4 [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [2] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_3,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_4,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c2_19,?_⟩
  rfl
private theorem c3_4 : eachChoice test 3 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [4,3] = true := by decide +kernel
private theorem c3_5 : eachChoice test 3 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5,3] = true := by decide +kernel
private theorem c3_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,3] = true := by decide +kernel
private theorem c3_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,3] = true := by decide +kernel
private theorem c3_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,3] = true := by decide +kernel
private theorem c3_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,3] = true := by decide +kernel
private theorem c3_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,3] = true := by decide +kernel
private theorem c3_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,3] = true := by decide +kernel
private theorem c3_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,3] = true := by decide +kernel
private theorem c3_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,3] = true := by decide +kernel
private theorem c3_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,3] = true := by decide +kernel
private theorem c3_15 : eachChoice test 3 [16, 17, 18, 19] [15,3] = true := by decide +kernel
private theorem c3_16 : eachChoice test 3 [17, 18, 19] [16,3] = true := by decide +kernel
private theorem c3_17 : eachChoice test 3 [18, 19] [17,3] = true := by decide +kernel
private theorem c3_18 : eachChoice test 3 [19] [18,3] = true := by decide +kernel
private theorem c3_19 : eachChoice test 3 [] [19,3] = true := by decide +kernel
private theorem row3 : eachChoice test 4 [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [3] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_4,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c3_19,?_⟩
  rfl
private theorem c4_5 : eachChoice test 3 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5,4] = true := by decide +kernel
private theorem c4_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,4] = true := by decide +kernel
private theorem c4_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,4] = true := by decide +kernel
private theorem c4_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,4] = true := by decide +kernel
private theorem c4_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,4] = true := by decide +kernel
private theorem c4_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,4] = true := by decide +kernel
private theorem c4_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,4] = true := by decide +kernel
private theorem c4_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,4] = true := by decide +kernel
private theorem c4_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,4] = true := by decide +kernel
private theorem c4_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,4] = true := by decide +kernel
private theorem c4_15 : eachChoice test 3 [16, 17, 18, 19] [15,4] = true := by decide +kernel
private theorem c4_16 : eachChoice test 3 [17, 18, 19] [16,4] = true := by decide +kernel
private theorem c4_17 : eachChoice test 3 [18, 19] [17,4] = true := by decide +kernel
private theorem c4_18 : eachChoice test 3 [19] [18,4] = true := by decide +kernel
private theorem c4_19 : eachChoice test 3 [] [19,4] = true := by decide +kernel
private theorem row4 : eachChoice test 4 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [4] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c4_19,?_⟩
  rfl
private theorem c5_6 : eachChoice test 3 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6,5] = true := by decide +kernel
private theorem c5_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,5] = true := by decide +kernel
private theorem c5_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,5] = true := by decide +kernel
private theorem c5_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,5] = true := by decide +kernel
private theorem c5_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,5] = true := by decide +kernel
private theorem c5_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,5] = true := by decide +kernel
private theorem c5_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,5] = true := by decide +kernel
private theorem c5_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,5] = true := by decide +kernel
private theorem c5_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,5] = true := by decide +kernel
private theorem c5_15 : eachChoice test 3 [16, 17, 18, 19] [15,5] = true := by decide +kernel
private theorem c5_16 : eachChoice test 3 [17, 18, 19] [16,5] = true := by decide +kernel
private theorem c5_17 : eachChoice test 3 [18, 19] [17,5] = true := by decide +kernel
private theorem c5_18 : eachChoice test 3 [19] [18,5] = true := by decide +kernel
private theorem c5_19 : eachChoice test 3 [] [19,5] = true := by decide +kernel
private theorem row5 : eachChoice test 4 [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [5] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c5_19,?_⟩
  rfl
private theorem c6_7 : eachChoice test 3 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7,6] = true := by decide +kernel
private theorem c6_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,6] = true := by decide +kernel
private theorem c6_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,6] = true := by decide +kernel
private theorem c6_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,6] = true := by decide +kernel
private theorem c6_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,6] = true := by decide +kernel
private theorem c6_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,6] = true := by decide +kernel
private theorem c6_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,6] = true := by decide +kernel
private theorem c6_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,6] = true := by decide +kernel
private theorem c6_15 : eachChoice test 3 [16, 17, 18, 19] [15,6] = true := by decide +kernel
private theorem c6_16 : eachChoice test 3 [17, 18, 19] [16,6] = true := by decide +kernel
private theorem c6_17 : eachChoice test 3 [18, 19] [17,6] = true := by decide +kernel
private theorem c6_18 : eachChoice test 3 [19] [18,6] = true := by decide +kernel
private theorem c6_19 : eachChoice test 3 [] [19,6] = true := by decide +kernel
private theorem row6 : eachChoice test 4 [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [6] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c6_19,?_⟩
  rfl
private theorem c7_8 : eachChoice test 3 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8,7] = true := by decide +kernel
private theorem c7_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,7] = true := by decide +kernel
private theorem c7_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,7] = true := by decide +kernel
private theorem c7_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,7] = true := by decide +kernel
private theorem c7_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,7] = true := by decide +kernel
private theorem c7_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,7] = true := by decide +kernel
private theorem c7_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,7] = true := by decide +kernel
private theorem c7_15 : eachChoice test 3 [16, 17, 18, 19] [15,7] = true := by decide +kernel
private theorem c7_16 : eachChoice test 3 [17, 18, 19] [16,7] = true := by decide +kernel
private theorem c7_17 : eachChoice test 3 [18, 19] [17,7] = true := by decide +kernel
private theorem c7_18 : eachChoice test 3 [19] [18,7] = true := by decide +kernel
private theorem c7_19 : eachChoice test 3 [] [19,7] = true := by decide +kernel
private theorem row7 : eachChoice test 4 [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [7] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c7_19,?_⟩
  rfl
private theorem c8_9 : eachChoice test 3 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9,8] = true := by decide +kernel
private theorem c8_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,8] = true := by decide +kernel
private theorem c8_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,8] = true := by decide +kernel
private theorem c8_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,8] = true := by decide +kernel
private theorem c8_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,8] = true := by decide +kernel
private theorem c8_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,8] = true := by decide +kernel
private theorem c8_15 : eachChoice test 3 [16, 17, 18, 19] [15,8] = true := by decide +kernel
private theorem c8_16 : eachChoice test 3 [17, 18, 19] [16,8] = true := by decide +kernel
private theorem c8_17 : eachChoice test 3 [18, 19] [17,8] = true := by decide +kernel
private theorem c8_18 : eachChoice test 3 [19] [18,8] = true := by decide +kernel
private theorem c8_19 : eachChoice test 3 [] [19,8] = true := by decide +kernel
private theorem row8 : eachChoice test 4 [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [8] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c8_19,?_⟩
  rfl
private theorem c9_10 : eachChoice test 3 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10,9] = true := by decide +kernel
private theorem c9_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,9] = true := by decide +kernel
private theorem c9_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,9] = true := by decide +kernel
private theorem c9_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,9] = true := by decide +kernel
private theorem c9_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,9] = true := by decide +kernel
private theorem c9_15 : eachChoice test 3 [16, 17, 18, 19] [15,9] = true := by decide +kernel
private theorem c9_16 : eachChoice test 3 [17, 18, 19] [16,9] = true := by decide +kernel
private theorem c9_17 : eachChoice test 3 [18, 19] [17,9] = true := by decide +kernel
private theorem c9_18 : eachChoice test 3 [19] [18,9] = true := by decide +kernel
private theorem c9_19 : eachChoice test 3 [] [19,9] = true := by decide +kernel
private theorem row9 : eachChoice test 4 [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] [9] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c9_19,?_⟩
  rfl
private theorem c10_11 : eachChoice test 3 [12, 13, 14, 15, 16, 17, 18, 19] [11,10] = true := by decide +kernel
private theorem c10_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,10] = true := by decide +kernel
private theorem c10_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,10] = true := by decide +kernel
private theorem c10_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,10] = true := by decide +kernel
private theorem c10_15 : eachChoice test 3 [16, 17, 18, 19] [15,10] = true := by decide +kernel
private theorem c10_16 : eachChoice test 3 [17, 18, 19] [16,10] = true := by decide +kernel
private theorem c10_17 : eachChoice test 3 [18, 19] [17,10] = true := by decide +kernel
private theorem c10_18 : eachChoice test 3 [19] [18,10] = true := by decide +kernel
private theorem c10_19 : eachChoice test 3 [] [19,10] = true := by decide +kernel
private theorem row10 : eachChoice test 4 [11, 12, 13, 14, 15, 16, 17, 18, 19] [10] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c10_19,?_⟩
  rfl
private theorem c11_12 : eachChoice test 3 [13, 14, 15, 16, 17, 18, 19] [12,11] = true := by decide +kernel
private theorem c11_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,11] = true := by decide +kernel
private theorem c11_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,11] = true := by decide +kernel
private theorem c11_15 : eachChoice test 3 [16, 17, 18, 19] [15,11] = true := by decide +kernel
private theorem c11_16 : eachChoice test 3 [17, 18, 19] [16,11] = true := by decide +kernel
private theorem c11_17 : eachChoice test 3 [18, 19] [17,11] = true := by decide +kernel
private theorem c11_18 : eachChoice test 3 [19] [18,11] = true := by decide +kernel
private theorem c11_19 : eachChoice test 3 [] [19,11] = true := by decide +kernel
private theorem row11 : eachChoice test 4 [12, 13, 14, 15, 16, 17, 18, 19] [11] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c11_19,?_⟩
  rfl
private theorem c12_13 : eachChoice test 3 [14, 15, 16, 17, 18, 19] [13,12] = true := by decide +kernel
private theorem c12_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,12] = true := by decide +kernel
private theorem c12_15 : eachChoice test 3 [16, 17, 18, 19] [15,12] = true := by decide +kernel
private theorem c12_16 : eachChoice test 3 [17, 18, 19] [16,12] = true := by decide +kernel
private theorem c12_17 : eachChoice test 3 [18, 19] [17,12] = true := by decide +kernel
private theorem c12_18 : eachChoice test 3 [19] [18,12] = true := by decide +kernel
private theorem c12_19 : eachChoice test 3 [] [19,12] = true := by decide +kernel
private theorem row12 : eachChoice test 4 [13, 14, 15, 16, 17, 18, 19] [12] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c12_19,?_⟩
  rfl
private theorem c13_14 : eachChoice test 3 [15, 16, 17, 18, 19] [14,13] = true := by decide +kernel
private theorem c13_15 : eachChoice test 3 [16, 17, 18, 19] [15,13] = true := by decide +kernel
private theorem c13_16 : eachChoice test 3 [17, 18, 19] [16,13] = true := by decide +kernel
private theorem c13_17 : eachChoice test 3 [18, 19] [17,13] = true := by decide +kernel
private theorem c13_18 : eachChoice test 3 [19] [18,13] = true := by decide +kernel
private theorem c13_19 : eachChoice test 3 [] [19,13] = true := by decide +kernel
private theorem row13 : eachChoice test 4 [14, 15, 16, 17, 18, 19] [13] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c13_19,?_⟩
  rfl
private theorem c14_15 : eachChoice test 3 [16, 17, 18, 19] [15,14] = true := by decide +kernel
private theorem c14_16 : eachChoice test 3 [17, 18, 19] [16,14] = true := by decide +kernel
private theorem c14_17 : eachChoice test 3 [18, 19] [17,14] = true := by decide +kernel
private theorem c14_18 : eachChoice test 3 [19] [18,14] = true := by decide +kernel
private theorem c14_19 : eachChoice test 3 [] [19,14] = true := by decide +kernel
private theorem row14 : eachChoice test 4 [15, 16, 17, 18, 19] [14] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c14_15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c14_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c14_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c14_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c14_19,?_⟩
  rfl
private theorem c15_16 : eachChoice test 3 [17, 18, 19] [16,15] = true := by decide +kernel
private theorem c15_17 : eachChoice test 3 [18, 19] [17,15] = true := by decide +kernel
private theorem c15_18 : eachChoice test 3 [19] [18,15] = true := by decide +kernel
private theorem c15_19 : eachChoice test 3 [] [19,15] = true := by decide +kernel
private theorem row15 : eachChoice test 4 [16, 17, 18, 19] [15] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c15_16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c15_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c15_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c15_19,?_⟩
  rfl
private theorem c16_17 : eachChoice test 3 [18, 19] [17,16] = true := by decide +kernel
private theorem c16_18 : eachChoice test 3 [19] [18,16] = true := by decide +kernel
private theorem c16_19 : eachChoice test 3 [] [19,16] = true := by decide +kernel
private theorem row16 : eachChoice test 4 [17, 18, 19] [16] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c16_17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c16_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c16_19,?_⟩
  rfl
private theorem c17_18 : eachChoice test 3 [19] [18,17] = true := by decide +kernel
private theorem c17_19 : eachChoice test 3 [] [19,17] = true := by decide +kernel
private theorem row17 : eachChoice test 4 [18, 19] [17] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c17_18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨c17_19,?_⟩
  rfl
private theorem c18_19 : eachChoice test 3 [] [19,18] = true := by decide +kernel
private theorem row18 : eachChoice test 4 [19] [18] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨c18_19,?_⟩
  rfl
private theorem row19 : eachChoice test 4 [] [19] = true := by
  rfl
theorem all_checked : eachChoice test 5 (List.range 20) [] = true := by
  apply Bool.and_eq_true_iff.mpr; refine ⟨row0,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row1,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row2,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row3,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row4,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row5,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row6,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row7,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row8,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row9,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row10,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row11,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row12,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row13,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row14,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row15,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row16,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row17,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row18,?_⟩
  apply Bool.and_eq_true_iff.mpr; refine ⟨row19,?_⟩
  rfl
#print axioms all_checked
