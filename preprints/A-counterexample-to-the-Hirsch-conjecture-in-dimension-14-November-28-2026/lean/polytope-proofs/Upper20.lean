import Dimensions20
import Certificate
open HirschPrism Set
namespace HirschPrism.Example20
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable def pn (i : Nat) : R5 := realPoint 10000 (pts[i]!)
noncomputable def Q : Set R5 := convexHull ℝ (range point)
theorem hull_eq : Q = convexHull ℝ (pn '' ↑(Finset.range 20)) := congrArg _ (finite_view pn)
private def w1023 : FaceData 20 := ⟨1023, ![0, 0, 0, 0, 1], 1, 0, ![1, 2, 3, 4], ![0, 1, 2, 3], 10⟩
theorem item1023 : Facet Q (hullFor pn 20 1023) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 1023 ↔ (1023:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w1023 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w4305 : FaceData 20 := ⟨4305, ![-358291067710, -176998446230, -34108837544, -50811322506, 826430374626375], 1253699278528989, 0, ![4, 6, 7, 12], ![0, 1, 2, 3], 1⟩
theorem item4305 : Facet Q (hullFor pn 20 4305) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 4305 ↔ (4305:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w4305 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w36945 : FaceData 20 := ⟨36945, ![-1219769631556, -580396135174, -119528711644, -170138115448, 2589445778971195], 4062005224053635, 0, ![4, 6, 12, 15], ![0, 1, 2, 3], 1⟩
theorem item36945 : Facet Q (hullFor pn 20 36945) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 36945 ↔ (36945:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w36945 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w38977 : FaceData 20 := ⟨38977, ![1882301540, -6342234664, -16653570922, 1179066896, -98649139005887], 159961056648635, 0, ![6, 11, 12, 15], ![0, 1, 2, 3], 1⟩
theorem item38977 : Facet Q (hullFor pn 20 38977) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 38977 ↔ (38977:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w38977 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w38917 : FaceData 20 := ⟨38917, ![-21031596332, -11805526894, -83842522296, -123179240324, -497856607896691], 784006189628577, 0, ![2, 11, 12, 15], ![0, 1, 2, 3], 1⟩
theorem item38917 : Facet Q (hullFor pn 20 38917) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 38917 ↔ (38917:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w38917 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w301060 : FaceData 20 := ⟨301060, ![-167241988, -37296106, -481972744, -904224076, -3776567752809], 5387296395603, 2, ![11, 12, 15, 18], ![0, 1, 2, 3], 0⟩
theorem item301060 : Facet Q (hullFor pn 20 301060) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 301060 ↔ (301060:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w301060 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private def w1047552 : FaceData 20 := ⟨1047552, ![0, 0, 0, 0, -1], 1, 10, ![11, 12, 13, 14], ![0, 1, 2, 3], 0⟩
theorem item1047552 : Facet Q (hullFor pn 20 1047552) ∧ ∀ i < 20, pn i ∈ hullFor pn 20 1047552 ↔ (1047552:Nat).testBit i = true := by
  apply canonical hull_eq
  obtain ⟨F,hf,h⟩ := face_data_facet 10000 (by norm_num) rawPoint w1047552 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨F,hf,fun i hi => h ⟨i,hi⟩⟩
private theorem edge0 : Ridge (hullFor pn 20 1023) (hullFor pn 20 4305) := by
  apply dimension_three hull_eq item1023.1 item1023.2 item4305.1 item4305.2 (by decide +kernel) 0 ![4, 6, 7] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[0]!) (fun j => pts[(![4, 6, 7] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨1,by decide,by decide⟩
private theorem edge1 : Ridge (hullFor pn 20 4305) (hullFor pn 20 36945) := by
  apply dimension_three hull_eq item4305.1 item4305.2 item36945.1 item36945.2 (by decide +kernel) 0 ![4, 6, 12] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[0]!) (fun j => pts[(![4, 6, 12] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨7,by decide,by decide⟩
private theorem edge2 : Ridge (hullFor pn 20 36945) (hullFor pn 20 38977) := by
  apply dimension_three hull_eq item36945.1 item36945.2 item38977.1 item38977.2 (by decide +kernel) 0 ![6, 12, 15] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[0]!) (fun j => pts[(![6, 12, 15] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨4,by decide,by decide⟩
private theorem edge3 : Ridge (hullFor pn 20 38977) (hullFor pn 20 38917) := by
  apply dimension_three hull_eq item38977.1 item38977.2 item38917.1 item38917.2 (by decide +kernel) 0 ![11, 12, 15] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[0]!) (fun j => pts[(![11, 12, 15] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨2,by decide,by decide⟩
private theorem edge4 : Ridge (hullFor pn 20 38917) (hullFor pn 20 301060) := by
  apply dimension_three hull_eq item38917.1 item38917.2 item301060.1 item301060.2 (by decide +kernel) 2 ![11, 12, 15] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[2]!) (fun j => pts[(![11, 12, 15] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨0,by decide,by decide⟩
private theorem edge5 : Ridge (hullFor pn 20 301060) (hullFor pn 20 1047552) := by
  apply dimension_three hull_eq item301060.1 item301060.2 item1047552.1 item1047552.2 (by decide +kernel) 11 ![12, 15, 18] (by decide +kernel) (by decide +kernel) ![0, 1, 2] (minor 10000 (pts[11]!) (fun j => pts[(![12, 15, 18] : Fin 3 → Nat) j]!) ![0, 1, 2])
  · intro j k; simp [minor,cast_ratPoint,pn]
  · decide +kernel
  · exact ⟨2,by decide,by decide⟩
theorem bases : planeFace Q heightMap 1 = hullFor pn 20 1023 ∧ planeFace Q heightMap (-1) = hullFor pn 20 1047552 := by
  rw [hull_eq]
  exact ⟨base_eq (r := 10000) (fun i => pts[i]!) true (by decide +kernel),base_eq (r := 10000) (fun i => pts[i]!) false (by decide +kernel)⟩
theorem six_geometric_steps : FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) 6 := by
  rw [bases.1,bases.2]
  exact .step (.step (.step (.step (.step (.step (.nil item1023.1) item4305.1 edge0) item36945.1 edge1) item38977.1 edge2) item38917.1 edge3) item301060.1 edge4) item1047552.1 edge5
#print axioms six_geometric_steps
