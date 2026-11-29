import Frames
open HirschPrism
namespace HirschPrism.Example20
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pts : Points := [
  ⟨⟨979, -1440, -14891, -300⟩, true⟩,
  ⟨⟨1408, 273, 2086, 3752⟩, true⟩,
  ⟨⟨1135, -868, -1412, -9556⟩, true⟩,
  ⟨⟨1295, 946, 1188, 3908⟩, true⟩,
  ⟨⟨-2031, 2182, 4820, -4924⟩, true⟩,
  ⟨⟨-42, 994, 9333, 3815⟩, true⟩,
  ⟨⟨622, -1858, -14509, 3417⟩, true⟩,
  ⟨⟨1520, -2906, -398, -8737⟩, true⟩,
  ⟨⟨1300, -188, -5112, 3770⟩, true⟩,
  ⟨⟨-3244, 1726, 11275, 1722⟩, true⟩,
  ⟨⟨-1550, 8880, 3191, 1859⟩, false⟩,
  ⟨⟨5152, -1393, -2658, -1260⟩, false⟩,
  ⟨⟨3457, -18411, 3472, -3512⟩, false⟩,
  ⟨⟨4275, 5609, -3511, -169⟩, false⟩,
  ⟨⟨-4434, 5371, 2437, 1982⟩, false⟩,
  ⟨⟨-40, -11009, 398, -1532⟩, false⟩,
  ⟨⟨-3807, 9310, 5584, 2358⟩, false⟩,
  ⟨⟨-3561, -2062, -2527, 523⟩, false⟩,
  ⟨⟨-3556, -1855, -2623, 351⟩, false⟩,
  ⟨⟨4161, 5445, -3645, -634⟩, false⟩
]
private theorem block0_1 : byPair pts 0 1 = [1023] := by decide +kernel
private theorem block0_2 : byPair pts 0 2 = [1023, 6277, 8221, 8461, 8581, 9237, 10373, 36997, 38917, 66581, 81941, 82949, 131221, 163973, 278549, 296965, 393237, 425989, 533509, 534533, 541701, 788485, 802821] := by decide +kernel
private theorem block0_3 : byPair pts 0 3 = [1023, 9241, 9481, 65625, 65865, 66585, 66825] := by decide +kernel
private theorem block0_4 : byPair pts 0 4 = [1023, 4305, 36945, 37009, 82001, 163921, 163985, 278609, 393297] := by decide +kernel
private theorem block0_5 : byPair pts 0 5 = [1023] := by decide +kernel
private theorem block0_6 : byPair pts 0 6 = [1023, 4545, 6465, 9537, 10561, 38977, 66881, 83009, 297025, 426049, 533569, 534593, 541761, 788545, 802881] := by decide +kernel
private theorem block0_7 : byPair pts 0 7 = [6529, 10625] := by decide +kernel
private theorem block0_8 : byPair pts 0 8 = [] := by decide +kernel
private theorem block0_9 : byPair pts 0 9 = [] := by decide +kernel
private theorem block0_10 : byPair pts 0 10 = [] := by decide +kernel
private theorem block0_11 : byPair pts 0 11 = [] := by decide +kernel
private theorem block0_12 : byPair pts 0 12 = [] := by decide +kernel
private theorem block0_13 : byPair pts 0 13 = [] := by decide +kernel
private theorem block0_14 : byPair pts 0 14 = [] := by decide +kernel
private theorem block0_15 : byPair pts 0 15 = [] := by decide +kernel
private theorem block0_16 : byPair pts 0 16 = [] := by decide +kernel
private theorem block0_17 : byPair pts 0 17 = [] := by decide +kernel
private theorem block0_18 : byPair pts 0 18 = [] := by decide +kernel
private theorem block0_19 : byPair pts 0 19 = [] := by decide +kernel
private theorem row0 : ((rangeAfter 0 pts.length).flatMap fun j => byPair pts 0 j) = [1023, 1023, 6277, 8221, 8461, 8581, 9237, 10373, 36997, 38917, 66581, 81941, 82949, 131221, 163973, 278549, 296965, 393237, 425989, 533509, 534533, 541701, 788485, 802821, 1023, 9241, 9481, 65625, 65865, 66585, 66825, 1023, 4305, 36945, 37009, 82001, 163921, 163985, 278609, 393297, 1023, 1023, 4545, 6465, 9537, 10561, 38977, 66881, 83009, 297025, 426049, 533569, 534593, 541761, 788545, 802881, 6529, 10625] := by
  rw [show rangeAfter 0 pts.length = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block0_1, block0_2, block0_3, block0_4, block0_5, block0_6, block0_7, block0_8, block0_9, block0_10, block0_11, block0_12, block0_13, block0_14, block0_15, block0_16, block0_17, block0_18, block0_19]
  rfl
private theorem block1_2 : byPair pts 1 2 = [1023, 8238, 8334, 8358] := by decide +kernel
private theorem block1_3 : byPair pts 1 3 = [1023, 6410, 7178, 8586, 9258, 10506, 11274, 21514, 37130, 53258, 66602, 81962, 82954, 131370, 147498, 164106, 180234] := by decide +kernel
private theorem block1_4 : byPair pts 1 4 = [1023] := by decide +kernel
private theorem block1_5 : byPair pts 1 5 = [1023, 4322, 4450, 6306, 7202, 10402, 11298, 37154, 53282, 70690, 86050, 164130, 180258] := by decide +kernel
private theorem block1_6 : byPair pts 1 6 = [1023, 4546] := by decide +kernel
private theorem block1_7 : byPair pts 1 7 = [6530, 10626] := by decide +kernel
private theorem block1_8 : byPair pts 1 8 = [] := by decide +kernel
private theorem block1_9 : byPair pts 1 9 = [] := by decide +kernel
private theorem block1_10 : byPair pts 1 10 = [87042] := by decide +kernel
private theorem block1_11 : byPair pts 1 11 = [] := by decide +kernel
private theorem block1_12 : byPair pts 1 12 = [] := by decide +kernel
private theorem block1_13 : byPair pts 1 13 = [] := by decide +kernel
private theorem block1_14 : byPair pts 1 14 = [] := by decide +kernel
private theorem block1_15 : byPair pts 1 15 = [] := by decide +kernel
private theorem block1_16 : byPair pts 1 16 = [] := by decide +kernel
private theorem block1_17 : byPair pts 1 17 = [] := by decide +kernel
private theorem block1_18 : byPair pts 1 18 = [] := by decide +kernel
private theorem block1_19 : byPair pts 1 19 = [] := by decide +kernel
private theorem row1 : ((rangeAfter 1 pts.length).flatMap fun j => byPair pts 1 j) = [1023, 8238, 8334, 8358, 1023, 6410, 7178, 8586, 9258, 10506, 11274, 21514, 37130, 53258, 66602, 81962, 82954, 131370, 147498, 164106, 180234, 1023, 1023, 4322, 4450, 6306, 7202, 10402, 11298, 37154, 53282, 70690, 86050, 164130, 180258, 1023, 4546, 6530, 10626, 87042] := by
  rw [show rangeAfter 1 pts.length = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block1_2, block1_3, block1_4, block1_5, block1_6, block1_7, block1_8, block1_9, block1_10, block1_11, block1_12, block1_13, block1_14, block1_15, block1_16, block1_17, block1_18, block1_19]
  rfl
private theorem block2_3 : byPair pts 2 3 = [1023, 8252, 8588] := by decide +kernel
private theorem block2_4 : byPair pts 2 4 = [1023, 6292, 7188, 8372, 37012, 53268, 70676, 86036, 163988, 311316, 426004, 526484, 527380, 532628, 533524] := by decide +kernel
private theorem block2_5 : byPair pts 2 5 = [1023] := by decide +kernel
private theorem block2_6 : byPair pts 2 6 = [1023] := by decide +kernel
private theorem block2_7 : byPair pts 2 7 = [534660] := by decide +kernel
private theorem block2_8 : byPair pts 2 8 = [] := by decide +kernel
private theorem block2_9 : byPair pts 2 9 = [] := by decide +kernel
private theorem block2_10 : byPair pts 2 10 = [531460, 594948, 607236] := by decide +kernel
private theorem block2_11 : byPair pts 2 11 = [301060, 792580] := by decide +kernel
private theorem block2_12 : byPair pts 2 12 = [315396, 348164, 856068] := by decide +kernel
private theorem block2_13 : byPair pts 2 13 = [] := by decide +kernel
private theorem block2_14 : byPair pts 2 14 = [868356] := by decide +kernel
private theorem block2_15 : byPair pts 2 15 = [] := by decide +kernel
private theorem block2_16 : byPair pts 2 16 = [] := by decide +kernel
private theorem block2_17 : byPair pts 2 17 = [] := by decide +kernel
private theorem block2_18 : byPair pts 2 18 = [] := by decide +kernel
private theorem block2_19 : byPair pts 2 19 = [] := by decide +kernel
private theorem row2 : ((rangeAfter 2 pts.length).flatMap fun j => byPair pts 2 j) = [1023, 8252, 8588, 1023, 6292, 7188, 8372, 37012, 53268, 70676, 86036, 163988, 311316, 426004, 526484, 527380, 532628, 533524, 1023, 1023, 534660, 531460, 594948, 607236, 301060, 792580, 315396, 348164, 856068, 868356] := by
  rw [show rangeAfter 2 pts.length = [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block2_3, block2_4, block2_5, block2_6, block2_7, block2_8, block2_9, block2_10, block2_11, block2_12, block2_13, block2_14, block2_15, block2_16, block2_17, block2_18, block2_19]
  rfl
private theorem block3_4 : byPair pts 3 4 = [1023, 9272, 66104, 66136, 66616] := by decide +kernel
private theorem block3_5 : byPair pts 3 5 = [1023, 65896, 66152, 82216, 147752] := by decide +kernel
private theorem block3_6 : byPair pts 3 6 = [1023] := by decide +kernel
private theorem block3_7 : byPair pts 3 7 = [] := by decide +kernel
private theorem block3_8 : byPair pts 3 8 = [11528, 36104, 39176, 50440, 83208, 180488] := by decide +kernel
private theorem block3_9 : byPair pts 3 9 = [] := by decide +kernel
private theorem block3_10 : byPair pts 3 10 = [39944, 54280] := by decide +kernel
private theorem block3_11 : byPair pts 3 11 = [] := by decide +kernel
private theorem block3_12 : byPair pts 3 12 = [] := by decide +kernel
private theorem block3_13 : byPair pts 3 13 = [] := by decide +kernel
private theorem block3_14 : byPair pts 3 14 = [] := by decide +kernel
private theorem block3_15 : byPair pts 3 15 = [] := by decide +kernel
private theorem block3_16 : byPair pts 3 16 = [] := by decide +kernel
private theorem block3_17 : byPair pts 3 17 = [] := by decide +kernel
private theorem block3_18 : byPair pts 3 18 = [] := by decide +kernel
private theorem block3_19 : byPair pts 3 19 = [] := by decide +kernel
private theorem row3 : ((rangeAfter 3 pts.length).flatMap fun j => byPair pts 3 j) = [1023, 9272, 66104, 66136, 66616, 1023, 65896, 66152, 82216, 147752, 1023, 11528, 36104, 39176, 50440, 83208, 180488, 39944, 54280] := by
  rw [show rangeAfter 3 pts.length = [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block3_4, block3_5, block3_6, block3_7, block3_8, block3_9, block3_10, block3_11, block3_12, block3_13, block3_14, block3_15, block3_16, block3_17, block3_18, block3_19]
  rfl
private theorem block4_5 : byPair pts 4 5 = [1023, 4784, 6320, 6704, 9776, 67120, 526512, 526896, 532656, 533040] := by decide +kernel
private theorem block4_6 : byPair pts 4 6 = [1023, 4816, 37456, 82512, 164432, 279120, 393808] := by decide +kernel
private theorem block4_7 : byPair pts 4 7 = [] := by decide +kernel
private theorem block4_8 : byPair pts 4 8 = [] := by decide +kernel
private theorem block4_9 : byPair pts 4 9 = [7696, 53776, 71184, 86544, 311824, 426512, 527888, 534032] := by decide +kernel
private theorem block4_10 : byPair pts 4 10 = [] := by decide +kernel
private theorem block4_11 : byPair pts 4 11 = [] := by decide +kernel
private theorem block4_12 : byPair pts 4 12 = [] := by decide +kernel
private theorem block4_13 : byPair pts 4 13 = [] := by decide +kernel
private theorem block4_14 : byPair pts 4 14 = [] := by decide +kernel
private theorem block4_15 : byPair pts 4 15 = [] := by decide +kernel
private theorem block4_16 : byPair pts 4 16 = [] := by decide +kernel
private theorem block4_17 : byPair pts 4 17 = [] := by decide +kernel
private theorem block4_18 : byPair pts 4 18 = [] := by decide +kernel
private theorem block4_19 : byPair pts 4 19 = [] := by decide +kernel
private theorem row4 : ((rangeAfter 4 pts.length).flatMap fun j => byPair pts 4 j) = [1023, 4784, 6320, 6704, 9776, 67120, 526512, 526896, 532656, 533040, 1023, 4816, 37456, 82512, 164432, 279120, 393808, 7696, 53776, 71184, 86544, 311824, 426512, 527888, 534032] := by
  rw [show rangeAfter 4 pts.length = [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block4_5, block4_6, block4_7, block4_8, block4_9, block4_10, block4_11, block4_12, block4_13, block4_14, block4_15, block4_16, block4_17, block4_18, block4_19]
  rfl
private theorem block5_6 : byPair pts 5 6 = [1023, 4832, 37216, 37472, 82272, 82528, 147808, 148064, 164192, 164448] := by decide +kernel
private theorem block5_7 : byPair pts 5 7 = [534688] := by decide +kernel
private theorem block5_8 : byPair pts 5 8 = [] := by decide +kernel
private theorem block5_9 : byPair pts 5 9 = [7712, 11808, 53792, 71200, 86560, 180768, 535072] := by decide +kernel
private theorem block5_10 : byPair pts 5 10 = [] := by decide +kernel
private theorem block5_11 : byPair pts 5 11 = [] := by decide +kernel
private theorem block5_12 : byPair pts 5 12 = [] := by decide +kernel
private theorem block5_13 : byPair pts 5 13 = [] := by decide +kernel
private theorem block5_14 : byPair pts 5 14 = [] := by decide +kernel
private theorem block5_15 : byPair pts 5 15 = [] := by decide +kernel
private theorem block5_16 : byPair pts 5 16 = [] := by decide +kernel
private theorem block5_17 : byPair pts 5 17 = [] := by decide +kernel
private theorem block5_18 : byPair pts 5 18 = [] := by decide +kernel
private theorem block5_19 : byPair pts 5 19 = [] := by decide +kernel
private theorem row5 : ((rangeAfter 5 pts.length).flatMap fun j => byPair pts 5 j) = [1023, 4832, 37216, 37472, 82272, 82528, 147808, 148064, 164192, 164448, 534688, 7712, 11808, 53792, 71200, 86560, 180768, 535072] := by
  rw [show rangeAfter 5 pts.length = [6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block5_6, block5_7, block5_8, block5_9, block5_10, block5_11, block5_12, block5_13, block5_14, block5_15, block5_16, block5_17, block5_18, block5_19]
  rfl
private theorem block6_7 : byPair pts 6 7 = [] := by decide +kernel
private theorem block6_8 : byPair pts 6 8 = [11584, 19776, 39232, 51520, 83264, 180544] := by decide +kernel
private theorem block6_9 : byPair pts 6 9 = [410176] := by decide +kernel
private theorem block6_10 : byPair pts 6 10 = [27712, 549952] := by decide +kernel
private theorem block6_11 : byPair pts 6 11 = [157760, 182336, 403520, 428096, 796736] := by decide +kernel
private theorem block6_12 : byPair pts 6 12 = [] := by decide +kernel
private theorem block6_13 : byPair pts 6 13 = [417856, 811072] := by decide +kernel
private theorem block6_14 : byPair pts 6 14 = [] := by decide +kernel
private theorem block6_15 : byPair pts 6 15 = [] := by decide +kernel
private theorem block6_16 : byPair pts 6 16 = [] := by decide +kernel
private theorem block6_17 : byPair pts 6 17 = [] := by decide +kernel
private theorem block6_18 : byPair pts 6 18 = [] := by decide +kernel
private theorem block6_19 : byPair pts 6 19 = [] := by decide +kernel
private theorem row6 : ((rangeAfter 6 pts.length).flatMap fun j => byPair pts 6 j) = [11584, 19776, 39232, 51520, 83264, 180544, 410176, 27712, 549952, 157760, 182336, 403520, 428096, 796736, 417856, 811072] := by
  rw [show rangeAfter 6 pts.length = [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block6_7, block6_8, block6_9, block6_10, block6_11, block6_12, block6_13, block6_14, block6_15, block6_16, block6_17, block6_18, block6_19]
  rfl
private theorem block7_8 : byPair pts 7 8 = [] := by decide +kernel
private theorem block7_9 : byPair pts 7 9 = [] := by decide +kernel
private theorem block7_10 : byPair pts 7 10 = [] := by decide +kernel
private theorem block7_11 : byPair pts 7 11 = [] := by decide +kernel
private theorem block7_12 : byPair pts 7 12 = [] := by decide +kernel
private theorem block7_13 : byPair pts 7 13 = [] := by decide +kernel
private theorem block7_14 : byPair pts 7 14 = [] := by decide +kernel
private theorem block7_15 : byPair pts 7 15 = [] := by decide +kernel
private theorem block7_16 : byPair pts 7 16 = [] := by decide +kernel
private theorem block7_17 : byPair pts 7 17 = [] := by decide +kernel
private theorem block7_18 : byPair pts 7 18 = [] := by decide +kernel
private theorem block7_19 : byPair pts 7 19 = [] := by decide +kernel
private theorem row7 : ((rangeAfter 7 pts.length).flatMap fun j => byPair pts 7 j) = [] := by
  rw [show rangeAfter 7 pts.length = [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block7_8, block7_9, block7_10, block7_11, block7_12, block7_13, block7_14, block7_15, block7_16, block7_17, block7_18, block7_19]
  rfl
private theorem block8_9 : byPair pts 8 9 = [] := by decide +kernel
private theorem block8_10 : byPair pts 8 10 = [52480] := by decide +kernel
private theorem block8_11 : byPair pts 8 11 = [] := by decide +kernel
private theorem block8_12 : byPair pts 8 12 = [] := by decide +kernel
private theorem block8_13 : byPair pts 8 13 = [] := by decide +kernel
private theorem block8_14 : byPair pts 8 14 = [] := by decide +kernel
private theorem block8_15 : byPair pts 8 15 = [] := by decide +kernel
private theorem block8_16 : byPair pts 8 16 = [] := by decide +kernel
private theorem block8_17 : byPair pts 8 17 = [] := by decide +kernel
private theorem block8_18 : byPair pts 8 18 = [] := by decide +kernel
private theorem block8_19 : byPair pts 8 19 = [] := by decide +kernel
private theorem row8 : ((rangeAfter 8 pts.length).flatMap fun j => byPair pts 8 j) = [52480] := by
  rw [show rangeAfter 8 pts.length = [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block8_9, block8_10, block8_11, block8_12, block8_13, block8_14, block8_15, block8_16, block8_17, block8_18, block8_19]
  rfl
private theorem block9_10 : byPair pts 9 10 = [536064] := by decide +kernel
private theorem block9_11 : byPair pts 9 11 = [] := by decide +kernel
private theorem block9_12 : byPair pts 9 12 = [] := by decide +kernel
private theorem block9_13 : byPair pts 9 13 = [] := by decide +kernel
private theorem block9_14 : byPair pts 9 14 = [442880] := by decide +kernel
private theorem block9_15 : byPair pts 9 15 = [] := by decide +kernel
private theorem block9_16 : byPair pts 9 16 = [] := by decide +kernel
private theorem block9_17 : byPair pts 9 17 = [] := by decide +kernel
private theorem block9_18 : byPair pts 9 18 = [] := by decide +kernel
private theorem block9_19 : byPair pts 9 19 = [] := by decide +kernel
private theorem row9 : ((rangeAfter 9 pts.length).flatMap fun j => byPair pts 9 j) = [536064, 442880] := by
  rw [show rangeAfter 9 pts.length = [10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block9_10, block9_11, block9_12, block9_13, block9_14, block9_15, block9_16, block9_17, block9_18, block9_19]
  rfl
private theorem block10_11 : byPair pts 10 11 = [1047552] := by decide +kernel
private theorem block10_12 : byPair pts 10 12 = [1047552] := by decide +kernel
private theorem block10_13 : byPair pts 10 13 = [1047552] := by decide +kernel
private theorem block10_14 : byPair pts 10 14 = [1047552] := by decide +kernel
private theorem block10_15 : byPair pts 10 15 = [1047552] := by decide +kernel
private theorem block10_16 : byPair pts 10 16 = [1047552] := by decide +kernel
private theorem block10_17 : byPair pts 10 17 = [] := by decide +kernel
private theorem block10_18 : byPair pts 10 18 = [] := by decide +kernel
private theorem block10_19 : byPair pts 10 19 = [] := by decide +kernel
private theorem row10 : ((rangeAfter 10 pts.length).flatMap fun j => byPair pts 10 j) = [1047552, 1047552, 1047552, 1047552, 1047552, 1047552] := by
  rw [show rangeAfter 10 pts.length = [11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block10_11, block10_12, block10_13, block10_14, block10_15, block10_16, block10_17, block10_18, block10_19]
  rfl
private theorem block11_12 : byPair pts 11 12 = [1047552] := by decide +kernel
private theorem block11_13 : byPair pts 11 13 = [1047552] := by decide +kernel
private theorem block11_14 : byPair pts 11 14 = [1047552] := by decide +kernel
private theorem block11_15 : byPair pts 11 15 = [1047552] := by decide +kernel
private theorem block11_16 : byPair pts 11 16 = [1047552] := by decide +kernel
private theorem block11_17 : byPair pts 11 17 = [] := by decide +kernel
private theorem block11_18 : byPair pts 11 18 = [] := by decide +kernel
private theorem block11_19 : byPair pts 11 19 = [] := by decide +kernel
private theorem row11 : ((rangeAfter 11 pts.length).flatMap fun j => byPair pts 11 j) = [1047552, 1047552, 1047552, 1047552, 1047552] := by
  rw [show rangeAfter 11 pts.length = [12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block11_12, block11_13, block11_14, block11_15, block11_16, block11_17, block11_18, block11_19]
  rfl
private theorem block12_13 : byPair pts 12 13 = [1047552] := by decide +kernel
private theorem block12_14 : byPair pts 12 14 = [1047552] := by decide +kernel
private theorem block12_15 : byPair pts 12 15 = [1047552] := by decide +kernel
private theorem block12_16 : byPair pts 12 16 = [1047552] := by decide +kernel
private theorem block12_17 : byPair pts 12 17 = [] := by decide +kernel
private theorem block12_18 : byPair pts 12 18 = [] := by decide +kernel
private theorem block12_19 : byPair pts 12 19 = [] := by decide +kernel
private theorem row12 : ((rangeAfter 12 pts.length).flatMap fun j => byPair pts 12 j) = [1047552, 1047552, 1047552, 1047552] := by
  rw [show rangeAfter 12 pts.length = [13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block12_13, block12_14, block12_15, block12_16, block12_17, block12_18, block12_19]
  rfl
private theorem block13_14 : byPair pts 13 14 = [1047552] := by decide +kernel
private theorem block13_15 : byPair pts 13 15 = [1047552] := by decide +kernel
private theorem block13_16 : byPair pts 13 16 = [1047552] := by decide +kernel
private theorem block13_17 : byPair pts 13 17 = [] := by decide +kernel
private theorem block13_18 : byPair pts 13 18 = [] := by decide +kernel
private theorem block13_19 : byPair pts 13 19 = [] := by decide +kernel
private theorem row13 : ((rangeAfter 13 pts.length).flatMap fun j => byPair pts 13 j) = [1047552, 1047552, 1047552] := by
  rw [show rangeAfter 13 pts.length = [14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block13_14, block13_15, block13_16, block13_17, block13_18, block13_19]
  rfl
private theorem block14_15 : byPair pts 14 15 = [1047552] := by decide +kernel
private theorem block14_16 : byPair pts 14 16 = [1047552] := by decide +kernel
private theorem block14_17 : byPair pts 14 17 = [] := by decide +kernel
private theorem block14_18 : byPair pts 14 18 = [] := by decide +kernel
private theorem block14_19 : byPair pts 14 19 = [] := by decide +kernel
private theorem row14 : ((rangeAfter 14 pts.length).flatMap fun j => byPair pts 14 j) = [1047552, 1047552] := by
  rw [show rangeAfter 14 pts.length = [15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block14_15, block14_16, block14_17, block14_18, block14_19]
  rfl
private theorem block15_16 : byPair pts 15 16 = [1047552] := by decide +kernel
private theorem block15_17 : byPair pts 15 17 = [] := by decide +kernel
private theorem block15_18 : byPair pts 15 18 = [] := by decide +kernel
private theorem block15_19 : byPair pts 15 19 = [] := by decide +kernel
private theorem row15 : ((rangeAfter 15 pts.length).flatMap fun j => byPair pts 15 j) = [1047552] := by
  rw [show rangeAfter 15 pts.length = [16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block15_16, block15_17, block15_18, block15_19]
  rfl
private theorem block16_17 : byPair pts 16 17 = [] := by decide +kernel
private theorem block16_18 : byPair pts 16 18 = [] := by decide +kernel
private theorem block16_19 : byPair pts 16 19 = [] := by decide +kernel
private theorem row16 : ((rangeAfter 16 pts.length).flatMap fun j => byPair pts 16 j) = [] := by
  rw [show rangeAfter 16 pts.length = [17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block16_17, block16_18, block16_19]
  rfl
private theorem block17_18 : byPair pts 17 18 = [] := by decide +kernel
private theorem block17_19 : byPair pts 17 19 = [] := by decide +kernel
private theorem row17 : ((rangeAfter 17 pts.length).flatMap fun j => byPair pts 17 j) = [] := by
  rw [show rangeAfter 17 pts.length = [18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block17_18, block17_19]
  rfl
private theorem block18_19 : byPair pts 18 19 = [] := by decide +kernel
private theorem row18 : ((rangeAfter 18 pts.length).flatMap fun j => byPair pts 18 j) = [] := by
  rw [show rangeAfter 18 pts.length = [19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, block18_19]
  rfl
private theorem row19 : ((rangeAfter 19 pts.length).flatMap fun j => byPair pts 19 j) = [] := by
  rw [show rangeAfter 19 pts.length = [] from rfl]
  rfl
def facetMasks : List Nat := [1023, 4305, 4322, 4450, 4545, 4546, 4784, 4816, 4832, 6277, 6292, 6306, 6320, 6410, 6465, 6529, 6530, 6704, 7178, 7188, 7202, 7696, 7712, 8221, 8238, 8252, 8334, 8358, 8372, 8461, 8581, 8586, 8588, 9237, 9241, 9258, 9272, 9481, 9537, 9776, 10373, 10402, 10506, 10561, 10625, 10626, 11274, 11298, 11528, 11584, 11808, 19776, 21514, 27712, 36104, 36945, 36997, 37009, 37012, 37130, 37154, 37216, 37456, 37472, 38917, 38977, 39176, 39232, 39944, 50440, 51520, 52480, 53258, 53268, 53282, 53776, 53792, 54280, 65625, 65865, 65896, 66104, 66136, 66152, 66581, 66585, 66602, 66616, 66825, 66881, 67120, 70676, 70690, 71184, 71200, 81941, 81962, 82001, 82216, 82272, 82512, 82528, 82949, 82954, 83009, 83208, 83264, 86036, 86050, 86544, 86560, 87042, 131221, 131370, 147498, 147752, 147808, 148064, 157760, 163921, 163973, 163985, 163988, 164106, 164130, 164192, 164432, 164448, 180234, 180258, 180488, 180544, 180768, 182336, 278549, 278609, 279120, 296965, 297025, 301060, 311316, 311824, 315396, 348164, 393237, 393297, 393808, 403520, 410176, 417856, 425989, 426004, 426049, 426512, 428096, 442880, 526484, 526512, 526896, 527380, 527888, 531460, 532628, 532656, 533040, 533509, 533524, 533569, 534032, 534533, 534593, 534660, 534688, 535072, 536064, 541701, 541761, 549952, 594948, 607236, 788485, 788545, 792580, 796736, 802821, 802881, 811072, 856068, 868356, 1047552]
theorem enumerate_facets : facets pts = facetMasks := by
  unfold facets
  rw [show List.range pts.length = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19] from rfl]
  simp only [List.flatMap_cons, List.flatMap_nil, row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11, row12, row13, row14, row15, row16, row17, row18, row19]
  decide +kernel
