import Dimensions19
import Certificate
open HirschPrism Set
namespace HirschPrism.Example19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable def pn (i : Nat) : R5 := realPoint 1 (pts[i]!)
noncomputable def Q : Set R5 := convexHull ℝ (range point)
theorem hull_eq : Q = convexHull ℝ (pn '' ↑(Finset.range 19)) := congrArg _ (finite_view pn)
private def w1023 : FaceData 19 := ⟨1023, ![0, 0, 0, 0, 1], 1, 0, ![1, 2, 3, 4], ![0, 1, 2, 3], 10⟩
theorem item1023 : Facet Q (hullFor pn 19 1023) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 1023 ↔ (1023:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w1023 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w8306 : FaceData 19 := ⟨8306, ![-20594836970, -9551554804, -2423039940, -29327957200, -4258152702113], 11233708690809, 1, ![4, 5, 6, 13], ![0, 1, 2, 3], 0⟩
theorem item8306 : Facet Q (hullFor pn 19 8306) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 8306 ↔ (8306:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w8306 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w9298 : FaceData 19 := ⟨9298, ![-7732199770, -3306346004, -1011144004, -10542923984, -2224160963321], 3411079736465, 1, ![4, 6, 10, 13], ![0, 1, 2, 3], 0⟩
theorem item9298 : Facet Q (hullFor pn 19 9298) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 9298 ↔ (9298:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w9298 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w11330 : FaceData 19 := ⟨11330, ![-707272834, -306426677, -118143765, -960239003, -231463684852], 275689709160, 1, ![6, 10, 11, 13], ![0, 1, 2, 3], 0⟩
theorem item11330 : Facet Q (hullFor pn 19 11330) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 11330 ↔ (11330:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w11330 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w11267 : FaceData 19 := ⟨11267, ![-292993534, -126213892, -54818130, -401696318, -101890559087], 114886753835, 0, ![1, 10, 11, 13], ![0, 1, 2, 3], 2⟩
theorem item11267 : Facet Q (hullFor pn 19 11267) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 11267 ↔ (11267:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w11267 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w15361 : FaceData 19 := ⟨15361, ![-693090092, -297811818, -135771762, -954288046, -247635770125], 272854037061, 0, ![10, 11, 12, 13], ![0, 1, 2, 3], 1⟩
theorem item15361 : Facet Q (hullFor pn 19 15361) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 15361 ↔ (15361:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w15361 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w523264 : FaceData 19 := ⟨523264, ![0, 0, 0, 0, -1], 1, 10, ![11, 12, 13, 14], ![0, 1, 2, 3], 0⟩
theorem item523264 : Facet Q (hullFor pn 19 523264) ∧ ∀ i < 19, pn i ∈ hullFor pn 19 523264 ↔ (523264:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 1 (by norm_num) rawPoint w523264 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private theorem edge0 : Ridge (hullFor pn 19 1023) (hullFor pn 19 8306) := by
  apply dimension_three hull_eq item1023.1 item1023.2 item8306.1 item8306.2 (by decide +kernel) 1 ![4, 5, 6] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[1]!) (fun j => pts[(![4, 5, 6] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨0,by decide,by decide⟩
private theorem edge1 : Ridge (hullFor pn 19 8306) (hullFor pn 19 9298) := by
  apply dimension_three hull_eq item8306.1 item8306.2 item9298.1 item9298.2 (by decide +kernel) 1 ![4, 6, 13] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[1]!) (fun j => pts[(![4, 6, 13] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨5,by decide,by decide⟩
private theorem edge2 : Ridge (hullFor pn 19 9298) (hullFor pn 19 11330) := by
  apply dimension_three hull_eq item9298.1 item9298.2 item11330.1 item11330.2 (by decide +kernel) 1 ![6, 10, 13] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[1]!) (fun j => pts[(![6, 10, 13] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨4,by decide,by decide⟩
private theorem edge3 : Ridge (hullFor pn 19 11330) (hullFor pn 19 11267) := by
  apply dimension_three hull_eq item11330.1 item11330.2 item11267.1 item11267.2 (by decide +kernel) 1 ![10, 11, 13] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[1]!) (fun j => pts[(![10, 11, 13] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨0,by decide,by decide⟩
private theorem edge4 : Ridge (hullFor pn 19 11267) (hullFor pn 19 15361) := by
  apply dimension_three hull_eq item11267.1 item11267.2 item15361.1 item15361.2 (by decide +kernel) 0 ![10, 11, 13] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[0]!) (fun j => pts[(![10, 11, 13] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨1,by decide,by decide⟩
private theorem edge5 : Ridge (hullFor pn 19 15361) (hullFor pn 19 523264) := by
  apply dimension_three hull_eq item15361.1 item15361.2 item523264.1 item523264.2 (by decide +kernel) 10 ![11, 12, 13] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 1 (pts[10]!) (fun j => pts[(![11, 12, 13] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨0,by decide,by decide⟩
theorem bases : planeFace Q heightMap 1 = hullFor pn 19 1023 ∧ planeFace Q heightMap (-1) = hullFor pn 19 523264 := by
  rw [hull_eq]
  exact ⟨base_eq (r := 1) (fun i => pts[i]!) true (by decide +kernel),base_eq (r := 1) (fun i => pts[i]!) false (by decide +kernel)⟩
theorem six_geometric_steps : FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) 6 := by
  rw [bases.1,bases.2]
  exact .step (.step (.step (.step (.step (.step (.nil item1023.1) item8306.1 edge0) item9298.1 edge1) item11330.1 edge2) item11267.1 edge3) item15361.1 edge4) item523264.1 edge5
#print axioms six_geometric_steps
