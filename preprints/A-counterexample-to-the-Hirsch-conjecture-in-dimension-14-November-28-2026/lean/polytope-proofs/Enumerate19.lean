import Frames
open HirschPrism
namespace HirschPrism.Example19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pts : Points := [
  ⟨⟨-156, 1288, -605, -748⟩, true⟩,
  ⟨⟨407, 1452, -108, -1278⟩, true⟩,
  ⟨⟨74, 798, 658, -163⟩, true⟩,
  ⟨⟨1898, 1293, -3680, -579⟩, true⟩,
  ⟨⟨-1423, 1937, 4626, -542⟩, true⟩,
  ⟨⟨-1059, 522, 4423, -320⟩, true⟩,
  ⟨⟨-1415, -2203, 846, 1113⟩, true⟩,
  ⟨⟨671, 1074, -1346, -142⟩, true⟩,
  ⟨⟨611, 994, -2039, -539⟩, true⟩,
  ⟨⟨2112, 1757, -3953, -653⟩, true⟩,
  ⟨⟨1002, 1372, 2057, -1475⟩, false⟩,
  ⟨⟨2443, -1097, 1923, -1732⟩, false⟩,
  ⟨⟨-1859, -313, -735, 1526⟩, false⟩,
  ⟨⟨2792, -674, 2264, -2166⟩, false⟩,
  ⟨⟨-1485, -2135, -1436, 1934⟩, false⟩,
  ⟨⟨-902, -2261, -1591, 1698⟩, false⟩,
  ⟨⟨-2103, 2499, 450, 690⟩, false⟩,
  ⟨⟨-1301, -2765, -1440, 2000⟩, false⟩,
  ⟨⟨-139, -2650, -424, 993⟩, false⟩
]
private theorem block0_1 : byPair pts 0 1 = [1023, 3139, 9475, 10499, 11267, 65619, 66067, 66307, 66627, 66819, 133187, 133379, 262467, 393283, 393475] := by decide +kernel
private theorem block0_2 : byPair pts 0 2 = [1023] := by decide +kernel
private theorem block0_3 : byPair pts 0 3 = [1023] := by decide +kernel
private theorem block0_4 : byPair pts 0 4 = [1023, 65745, 66193] := by decide +kernel
private theorem block0_5 : byPair pts 0 5 = [1023] := by decide +kernel
private theorem block0_6 : byPair pts 0 6 = [1023, 7233, 20801, 65985, 69953, 70721, 137281, 147777, 151617, 393537] := by decide +kernel
private theorem block0_7 : byPair pts 0 7 = [66433] := by decide +kernel
private theorem block0_8 : byPair pts 0 8 = [38145, 42241, 43265, 53505, 70913, 166145, 180481] := by decide +kernel
private theorem block0_9 : byPair pts 0 9 = [] := by decide +kernel
private theorem block0_10 : byPair pts 0 10 = [15361, 29697, 54273, 58369] := by decide +kernel
private theorem block0_11 : byPair pts 0 11 = [30721, 153601, 157697, 174081] := by decide +kernel
private theorem block0_12 : byPair pts 0 12 = [] := by decide +kernel
private theorem block0_13 : byPair pts 0 13 = [188417] := by decide +kernel
private theorem block0_14 : byPair pts 0 14 = [] := by decide +kernel
private theorem block0_15 : byPair pts 0 15 = [] := by decide +kernel
private theorem block0_16 : byPair pts 0 16 = [] := by decide +kernel
private theorem block0_17 : byPair pts 0 17 = [] := by decide +kernel
private theorem block0_18 : byPair pts 0 18 = [] := by decide +kernel
private theorem row0 : ((rangeAfter 0 pts.length).flatMap fun j => byPair pts 0 j) = [1023, 3139, 9475, 10499, 11267, 65619, 66067, 66307, 66627, 66819, 133187, 133379, 262467, 393283, 393475, 1023, 1023, 1023, 65745, 66193, 1023, 1023, 7233, 20801, 65985, 69953, 70721, 137281, 147777, 151617, 393537, 66433, 38145, 42241, 43265, 53505, 70913, 166145, 180481, 15361, 29697, 54273, 58369, 30721, 153601, 157697, 174081, 188417] := by
  rw [show rangeAfter 0 pts.length = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block0_1, block0_2, block0_3, block0_4, block0_5, block0_6, block0_7, block0_8, block0_9, block0_10, block0_11, block0_12, block0_13, block0_14, block0_15, block0_16, block0_17, block0_18]
  rfl
private theorem block1_2 : byPair pts 1 2 = [1023] := by decide +kernel
private theorem block1_3 : byPair pts 1 3 = [1023, 8298, 8522, 8746, 8970] := by decide +kernel
private theorem block1_4 : byPair pts 1 4 = [1023, 8306, 8754, 9298, 9746, 66642, 67090] := by decide +kernel
private theorem block1_5 : byPair pts 1 5 = [1023] := by decide +kernel
private theorem block1_6 : byPair pts 1 6 = [1023, 10562, 11330, 264514, 395330] := by decide +kernel
private theorem block1_7 : byPair pts 1 7 = [] := by decide +kernel
private theorem block1_8 : byPair pts 1 8 = [9986, 67330, 395522] := by decide +kernel
private theorem block1_9 : byPair pts 1 9 = [] := by decide +kernel
private theorem block1_10 : byPair pts 1 10 = [] := by decide +kernel
private theorem block1_11 : byPair pts 1 11 = [] := by decide +kernel
private theorem block1_12 : byPair pts 1 12 = [] := by decide +kernel
private theorem block1_13 : byPair pts 1 13 = [] := by decide +kernel
private theorem block1_14 : byPair pts 1 14 = [] := by decide +kernel
private theorem block1_15 : byPair pts 1 15 = [] := by decide +kernel
private theorem block1_16 : byPair pts 1 16 = [] := by decide +kernel
private theorem block1_17 : byPair pts 1 17 = [] := by decide +kernel
private theorem block1_18 : byPair pts 1 18 = [] := by decide +kernel
private theorem row1 : ((rangeAfter 1 pts.length).flatMap fun j => byPair pts 1 j) = [1023, 1023, 8298, 8522, 8746, 8970, 1023, 8306, 8754, 9298, 9746, 66642, 67090, 1023, 1023, 10562, 11330, 264514, 395330, 9986, 67330, 395522] := by
  rw [show rangeAfter 1 pts.length = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block1_2, block1_3, block1_4, block1_5, block1_6, block1_7, block1_8, block1_9, block1_10, block1_11, block1_12, block1_13, block1_14, block1_15, block1_16, block1_17, block1_18]
  rfl
private theorem block2_3 : byPair pts 2 3 = [1023] := by decide +kernel
private theorem block2_4 : byPair pts 2 4 = [1023, 8756, 9268, 9748, 16500, 20532, 20564, 65748, 66196, 66612, 67092, 69684, 69716] := by decide +kernel
private theorem block2_5 : byPair pts 2 5 = [1023, 8804, 10340, 11300, 35876, 99364, 102436, 147556, 151588, 167972, 264292, 296996, 393316, 426020] := by decide +kernel
private theorem block2_6 : byPair pts 2 6 = [1023, 10820, 20676, 69828, 147652, 262852, 264772, 393412] := by decide +kernel
private theorem block2_7 : byPair pts 2 7 = [9860, 10884, 11396, 35972, 67204, 99460, 102532, 151684, 168068, 264836, 297092, 426116] := by decide +kernel
private theorem block2_8 : byPair pts 2 8 = [] := by decide +kernel
private theorem block2_9 : byPair pts 2 9 = [] := by decide +kernel
private theorem block2_10 : byPair pts 2 10 = [] := by decide +kernel
private theorem block2_11 : byPair pts 2 11 = [] := by decide +kernel
private theorem block2_12 : byPair pts 2 12 = [] := by decide +kernel
private theorem block2_13 : byPair pts 2 13 = [] := by decide +kernel
private theorem block2_14 : byPair pts 2 14 = [] := by decide +kernel
private theorem block2_15 : byPair pts 2 15 = [] := by decide +kernel
private theorem block2_16 : byPair pts 2 16 = [] := by decide +kernel
private theorem block2_17 : byPair pts 2 17 = [] := by decide +kernel
private theorem block2_18 : byPair pts 2 18 = [] := by decide +kernel
private theorem row2 : ((rangeAfter 2 pts.length).flatMap fun j => byPair pts 2 j) = [1023, 1023, 8756, 9268, 9748, 16500, 20532, 20564, 65748, 66196, 66612, 67092, 69684, 69716, 1023, 8804, 10340, 11300, 35876, 99364, 102436, 147556, 151588, 167972, 264292, 296996, 393316, 426020, 1023, 10820, 20676, 69828, 147652, 262852, 264772, 393412, 9860, 10884, 11396, 35972, 67204, 99460, 102532, 151684, 168068, 264836, 297092, 426116] := by
  rw [show rangeAfter 2 pts.length = [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block2_3, block2_4, block2_5, block2_6, block2_7, block2_8, block2_9, block2_10, block2_11, block2_12, block2_13, block2_14, block2_15, block2_16, block2_17, block2_18]
  rfl
private theorem block3_4 : byPair pts 3 4 = [1023] := by decide +kernel
private theorem block3_5 : byPair pts 3 5 = [1023, 8808] := by decide +kernel
private theorem block3_6 : byPair pts 3 6 = [1023, 10568, 10824, 17224, 147784, 148040, 264520, 264776, 393544, 393800] := by decide +kernel
private theorem block3_7 : byPair pts 3 7 = [] := by decide +kernel
private theorem block3_8 : byPair pts 3 8 = [9992, 21256, 38152, 42248, 43272, 53512, 67336, 70408, 70920, 166152, 180488, 395528] := by decide +kernel
private theorem block3_9 : byPair pts 3 9 = [42504, 43528, 53768, 99848, 102920, 180744, 297480, 426504] := by decide +kernel
private theorem block3_10 : byPair pts 3 10 = [103432] := by decide +kernel
private theorem block3_11 : byPair pts 3 11 = [428040] := by decide +kernel
private theorem block3_12 : byPair pts 3 12 = [] := by decide +kernel
private theorem block3_13 : byPair pts 3 13 = [] := by decide +kernel
private theorem block3_14 : byPair pts 3 14 = [] := by decide +kernel
private theorem block3_15 : byPair pts 3 15 = [] := by decide +kernel
private theorem block3_16 : byPair pts 3 16 = [] := by decide +kernel
private theorem block3_17 : byPair pts 3 17 = [] := by decide +kernel
private theorem block3_18 : byPair pts 3 18 = [] := by decide +kernel
private theorem row3 : ((rangeAfter 3 pts.length).flatMap fun j => byPair pts 3 j) = [1023, 1023, 8808, 1023, 10568, 10824, 17224, 147784, 148040, 264520, 264776, 393544, 393800, 9992, 21256, 38152, 42248, 43272, 53512, 67336, 70408, 70920, 166152, 180488, 395528, 42504, 43528, 53768, 99848, 102920, 180744, 297480, 426504, 103432, 428040] := by
  rw [show rangeAfter 3 pts.length = [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block3_4, block3_5, block3_6, block3_7, block3_8, block3_9, block3_10, block3_11, block3_12, block3_13, block3_14, block3_15, block3_16, block3_17, block3_18]
  rfl
private theorem block4_5 : byPair pts 4 5 = [1023, 3184, 5232, 10352, 11312, 20592, 70704] := by decide +kernel
private theorem block4_6 : byPair pts 4 6 = [1023, 11344, 70736] := by decide +kernel
private theorem block4_7 : byPair pts 4 7 = [] := by decide +kernel
private theorem block4_8 : byPair pts 4 8 = [] := by decide +kernel
private theorem block4_9 : byPair pts 4 9 = [] := by decide +kernel
private theorem block4_10 : byPair pts 4 10 = [] := by decide +kernel
private theorem block4_11 : byPair pts 4 11 = [] := by decide +kernel
private theorem block4_12 : byPair pts 4 12 = [] := by decide +kernel
private theorem block4_13 : byPair pts 4 13 = [] := by decide +kernel
private theorem block4_14 : byPair pts 4 14 = [] := by decide +kernel
private theorem block4_15 : byPair pts 4 15 = [] := by decide +kernel
private theorem block4_16 : byPair pts 4 16 = [] := by decide +kernel
private theorem block4_17 : byPair pts 4 17 = [] := by decide +kernel
private theorem block4_18 : byPair pts 4 18 = [] := by decide +kernel
private theorem row4 : ((rangeAfter 4 pts.length).flatMap fun j => byPair pts 4 j) = [1023, 3184, 5232, 10352, 11312, 20592, 70704, 1023, 11344, 70736] := by
  rw [show rangeAfter 4 pts.length = [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block4_5, block4_6, block4_7, block4_8, block4_9, block4_10, block4_11, block4_12, block4_13, block4_14, block4_15, block4_16, block4_17, block4_18]
  rfl
private theorem block5_6 : byPair pts 5 6 = [1023, 7264, 137312, 151648, 395360] := by decide +kernel
private theorem block5_7 : byPair pts 5 7 = [] := by decide +kernel
private theorem block5_8 : byPair pts 5 8 = [] := by decide +kernel
private theorem block5_9 : byPair pts 5 9 = [] := by decide +kernel
private theorem block5_10 : byPair pts 5 10 = [101408, 269344, 330784, 332832] := by decide +kernel
private theorem block5_11 : byPair pts 5 11 = [362528, 399392] := by decide +kernel
private theorem block5_12 : byPair pts 5 12 = [233504, 462880] := by decide +kernel
private theorem block5_13 : byPair pts 5 13 = [] := by decide +kernel
private theorem block5_14 : byPair pts 5 14 = [] := by decide +kernel
private theorem block5_15 : byPair pts 5 15 = [491552] := by decide +kernel
private theorem block5_16 : byPair pts 5 16 = [] := by decide +kernel
private theorem block5_17 : byPair pts 5 17 = [] := by decide +kernel
private theorem block5_18 : byPair pts 5 18 = [] := by decide +kernel
private theorem row5 : ((rangeAfter 5 pts.length).flatMap fun j => byPair pts 5 j) = [1023, 7264, 137312, 151648, 395360, 101408, 269344, 330784, 332832, 362528, 399392, 233504, 462880, 491552] := by
  rw [show rangeAfter 5 pts.length = [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block5_6, block5_7, block5_8, block5_9, block5_10, block5_11, block5_12, block5_13, block5_14, block5_15, block5_16, block5_17, block5_18]
  rfl
private theorem block6_7 : byPair pts 6 7 = [21184, 66496, 70336, 148160, 393920] := by decide +kernel
private theorem block6_8 : byPair pts 6 8 = [21312, 70464] := by decide +kernel
private theorem block6_9 : byPair pts 6 9 = [] := by decide +kernel
private theorem block6_10 : byPair pts 6 10 = [] := by decide +kernel
private theorem block6_11 : byPair pts 6 11 = [] := by decide +kernel
private theorem block6_12 : byPair pts 6 12 = [] := by decide +kernel
private theorem block6_13 : byPair pts 6 13 = [] := by decide +kernel
private theorem block6_14 : byPair pts 6 14 = [] := by decide +kernel
private theorem block6_15 : byPair pts 6 15 = [] := by decide +kernel
private theorem block6_16 : byPair pts 6 16 = [] := by decide +kernel
private theorem block6_17 : byPair pts 6 17 = [] := by decide +kernel
private theorem block6_18 : byPair pts 6 18 = [] := by decide +kernel
private theorem row6 : ((rangeAfter 6 pts.length).flatMap fun j => byPair pts 6 j) = [21184, 66496, 70336, 148160, 393920, 21312, 70464] := by
  rw [show rangeAfter 6 pts.length = [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block6_7, block6_8, block6_9, block6_10, block6_11, block6_12, block6_13, block6_14, block6_15, block6_16, block6_17, block6_18]
  rfl
private theorem block7_8 : byPair pts 7 8 = [] := by decide +kernel
private theorem block7_9 : byPair pts 7 9 = [42624, 43648, 53888, 99968, 103040, 180864, 297600, 426624] := by decide +kernel
private theorem block7_10 : byPair pts 7 10 = [44160] := by decide +kernel
private theorem block7_11 : byPair pts 7 11 = [] := by decide +kernel
private theorem block7_12 : byPair pts 7 12 = [184448] := by decide +kernel
private theorem block7_13 : byPair pts 7 13 = [] := by decide +kernel
private theorem block7_14 : byPair pts 7 14 = [] := by decide +kernel
private theorem block7_15 : byPair pts 7 15 = [] := by decide +kernel
private theorem block7_16 : byPair pts 7 16 = [] := by decide +kernel
private theorem block7_17 : byPair pts 7 17 = [] := by decide +kernel
private theorem block7_18 : byPair pts 7 18 = [] := by decide +kernel
private theorem row7 : ((rangeAfter 7 pts.length).flatMap fun j => byPair pts 7 j) = [42624, 43648, 53888, 99968, 103040, 180864, 297600, 426624, 44160, 184448] := by
  rw [show rangeAfter 7 pts.length = [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block7_8, block7_9, block7_10, block7_11, block7_12, block7_13, block7_14, block7_15, block7_16, block7_17, block7_18]
  rfl
private theorem block8_9 : byPair pts 8 9 = [] := by decide +kernel
private theorem block8_10 : byPair pts 8 10 = [] := by decide +kernel
private theorem block8_11 : byPair pts 8 11 = [] := by decide +kernel
private theorem block8_12 : byPair pts 8 12 = [] := by decide +kernel
private theorem block8_13 : byPair pts 8 13 = [] := by decide +kernel
private theorem block8_14 : byPair pts 8 14 = [] := by decide +kernel
private theorem block8_15 : byPair pts 8 15 = [] := by decide +kernel
private theorem block8_16 : byPair pts 8 16 = [] := by decide +kernel
private theorem block8_17 : byPair pts 8 17 = [] := by decide +kernel
private theorem block8_18 : byPair pts 8 18 = [] := by decide +kernel
private theorem row8 : ((rangeAfter 8 pts.length).flatMap fun j => byPair pts 8 j) = [] := by
  rw [show rangeAfter 8 pts.length = [9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block8_9, block8_10, block8_11, block8_12, block8_13, block8_14, block8_15, block8_16, block8_17, block8_18]
  rfl
private theorem block9_10 : byPair pts 9 10 = [] := by decide +kernel
private theorem block9_11 : byPair pts 9 11 = [] := by decide +kernel
private theorem block9_12 : byPair pts 9 12 = [] := by decide +kernel
private theorem block9_13 : byPair pts 9 13 = [] := by decide +kernel
private theorem block9_14 : byPair pts 9 14 = [] := by decide +kernel
private theorem block9_15 : byPair pts 9 15 = [] := by decide +kernel
private theorem block9_16 : byPair pts 9 16 = [] := by decide +kernel
private theorem block9_17 : byPair pts 9 17 = [] := by decide +kernel
private theorem block9_18 : byPair pts 9 18 = [] := by decide +kernel
private theorem row9 : ((rangeAfter 9 pts.length).flatMap fun j => byPair pts 9 j) = [] := by
  rw [show rangeAfter 9 pts.length = [10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block9_10, block9_11, block9_12, block9_13, block9_14, block9_15, block9_16, block9_17, block9_18]
  rfl
private theorem block10_11 : byPair pts 10 11 = [523264] := by decide +kernel
private theorem block10_12 : byPair pts 10 12 = [523264] := by decide +kernel
private theorem block10_13 : byPair pts 10 13 = [523264] := by decide +kernel
private theorem block10_14 : byPair pts 10 14 = [523264] := by decide +kernel
private theorem block10_15 : byPair pts 10 15 = [523264] := by decide +kernel
private theorem block10_16 : byPair pts 10 16 = [] := by decide +kernel
private theorem block10_17 : byPair pts 10 17 = [] := by decide +kernel
private theorem block10_18 : byPair pts 10 18 = [] := by decide +kernel
private theorem row10 : ((rangeAfter 10 pts.length).flatMap fun j => byPair pts 10 j) = [523264, 523264, 523264, 523264, 523264] := by
  rw [show rangeAfter 10 pts.length = [11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block10_11, block10_12, block10_13, block10_14, block10_15, block10_16, block10_17, block10_18]
  rfl
private theorem block11_12 : byPair pts 11 12 = [523264] := by decide +kernel
private theorem block11_13 : byPair pts 11 13 = [523264] := by decide +kernel
private theorem block11_14 : byPair pts 11 14 = [523264] := by decide +kernel
private theorem block11_15 : byPair pts 11 15 = [523264] := by decide +kernel
private theorem block11_16 : byPair pts 11 16 = [] := by decide +kernel
private theorem block11_17 : byPair pts 11 17 = [] := by decide +kernel
private theorem block11_18 : byPair pts 11 18 = [] := by decide +kernel
private theorem row11 : ((rangeAfter 11 pts.length).flatMap fun j => byPair pts 11 j) = [523264, 523264, 523264, 523264] := by
  rw [show rangeAfter 11 pts.length = [12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block11_12, block11_13, block11_14, block11_15, block11_16, block11_17, block11_18]
  rfl
private theorem block12_13 : byPair pts 12 13 = [523264] := by decide +kernel
private theorem block12_14 : byPair pts 12 14 = [523264] := by decide +kernel
private theorem block12_15 : byPair pts 12 15 = [523264] := by decide +kernel
private theorem block12_16 : byPair pts 12 16 = [] := by decide +kernel
private theorem block12_17 : byPair pts 12 17 = [] := by decide +kernel
private theorem block12_18 : byPair pts 12 18 = [] := by decide +kernel
private theorem row12 : ((rangeAfter 12 pts.length).flatMap fun j => byPair pts 12 j) = [523264, 523264, 523264] := by
  rw [show rangeAfter 12 pts.length = [13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block12_13, block12_14, block12_15, block12_16, block12_17, block12_18]
  rfl
private theorem block13_14 : byPair pts 13 14 = [523264] := by decide +kernel
private theorem block13_15 : byPair pts 13 15 = [523264] := by decide +kernel
private theorem block13_16 : byPair pts 13 16 = [] := by decide +kernel
private theorem block13_17 : byPair pts 13 17 = [] := by decide +kernel
private theorem block13_18 : byPair pts 13 18 = [] := by decide +kernel
private theorem row13 : ((rangeAfter 13 pts.length).flatMap fun j => byPair pts 13 j) = [523264, 523264] := by
  rw [show rangeAfter 13 pts.length = [14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block13_14, block13_15, block13_16, block13_17, block13_18]
  rfl
private theorem block14_15 : byPair pts 14 15 = [523264] := by decide +kernel
private theorem block14_16 : byPair pts 14 16 = [] := by decide +kernel
private theorem block14_17 : byPair pts 14 17 = [] := by decide +kernel
private theorem block14_18 : byPair pts 14 18 = [] := by decide +kernel
private theorem row14 : ((rangeAfter 14 pts.length).flatMap fun j => byPair pts 14 j) = [523264] := by
  rw [show rangeAfter 14 pts.length = [15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block14_15, block14_16, block14_17, block14_18]
  rfl
private theorem block15_16 : byPair pts 15 16 = [] := by decide +kernel
private theorem block15_17 : byPair pts 15 17 = [] := by decide +kernel
private theorem block15_18 : byPair pts 15 18 = [] := by decide +kernel
private theorem row15 : ((rangeAfter 15 pts.length).flatMap fun j => byPair pts 15 j) = [] := by
  rw [show rangeAfter 15 pts.length = [16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block15_16, block15_17, block15_18]
  rfl
private theorem block16_17 : byPair pts 16 17 = [] := by decide +kernel
private theorem block16_18 : byPair pts 16 18 = [] := by decide +kernel
private theorem row16 : ((rangeAfter 16 pts.length).flatMap fun j => byPair pts 16 j) = [] := by
  rw [show rangeAfter 16 pts.length = [17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block16_17, block16_18]
  rfl
private theorem block17_18 : byPair pts 17 18 = [] := by decide +kernel
private theorem row17 : ((rangeAfter 17 pts.length).flatMap fun j => byPair pts 17 j) = [] := by
  rw [show rangeAfter 17 pts.length = [18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block17_18]
  rfl
private theorem row18 : ((rangeAfter 18 pts.length).flatMap fun j => byPair pts 18 j) = [] := by
  rw [show rangeAfter 18 pts.length = [] from rfl]
  rfl
def facetMasks : List Nat := [1023, 3139, 3184, 5232, 7233, 7264, 8298, 8306, 8522, 8746, 8754, 8756, 8804, 8808, 8970, 9268, 9298, 9475, 9746, 9748, 9860, 9986, 9992, 10340, 10352, 10499, 10562, 10568, 10820, 10824, 10884, 11267, 11300, 11312, 11330, 11344, 11396, 15361, 16500, 17224, 20532, 20564, 20592, 20676, 20801, 21184, 21256, 21312, 29697, 30721, 35876, 35972, 38145, 38152, 42241, 42248, 42504, 42624, 43265, 43272, 43528, 43648, 44160, 53505, 53512, 53768, 53888, 54273, 58369, 65619, 65745, 65748, 65985, 66067, 66193, 66196, 66307, 66433, 66496, 66612, 66627, 66642, 66819, 67090, 67092, 67204, 67330, 67336, 69684, 69716, 69828, 69953, 70336, 70408, 70464, 70704, 70721, 70736, 70913, 70920, 99364, 99460, 99848, 99968, 101408, 102436, 102532, 102920, 103040, 103432, 133187, 133379, 137281, 137312, 147556, 147652, 147777, 147784, 148040, 148160, 151588, 151617, 151648, 151684, 153601, 157697, 166145, 166152, 167972, 168068, 174081, 180481, 180488, 180744, 180864, 184448, 188417, 233504, 262467, 262852, 264292, 264514, 264520, 264772, 264776, 264836, 269344, 296996, 297092, 297480, 297600, 330784, 332832, 362528, 393283, 393316, 393412, 393475, 393537, 393544, 393800, 393920, 395330, 395360, 395522, 395528, 399392, 426020, 426116, 426504, 426624, 428040, 462880, 491552, 523264]
theorem enumerate_facets : facets pts = facetMasks := by
  unfold facets
  rw [show List.range pts.length = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11, row12, row13, row14, row15, row16, row17, row18]
  decide +kernel
