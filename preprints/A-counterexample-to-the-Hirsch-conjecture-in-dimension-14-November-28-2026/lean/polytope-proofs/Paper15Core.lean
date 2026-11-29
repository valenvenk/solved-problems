import GeoEdges
import IncidentFacets
import Data15
import PaperFacets
namespace Hirsch15
open Polytope15Geometry Set
open OpenMath.Polytope (IsFacet)
noncomputable abbrev t : Inc.Table := ⟨15, 49056, Data15.table.masks, Data15.table.edges,
  Data15.table.ranks, Data15.table.sorted⟩
abbrev V := Fin 49056
def Edge (x y : Point) : Prop := x ≠ y ∧ IsExtreme ℝ P (segment ℝ x y)
def Walk (x y : Point) (w : List Point) : Prop := w.head? = some x ∧ w.getLast? = some y ∧ w.IsChain Edge

/-- The paper's dimension, genuine facets, simplicity, individual edge count, and pole distance.
The affine dimension and face count are independent of the large table. -/
structure Conclusion : Prop where
  bounded : Bornology.IsBounded P
  convex_hull_of_finite_points : ∃ s : Finset Point, P = convexHull ℝ (s : Set Point)
  dimension : Module.finrank ℝ (affineSpan ℝ P).direction = 15
  facets : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14}.ncard = 30
  vertices : (P.extremePoints ℝ).ncard = 49056
  simple : ∀ x ∈ P.extremePoints ℝ, {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧
      Module.finrank ℝ (affineSpan ℝ F).direction = 14 ∧ x ∈ F}.ncard = 15
  edges : (GeoTable.graph P).edgeSet.ncard = 367920
  top_extreme : e15 ∈ P.extremePoints ℝ
  bottom_extreme : -e15 ∈ P.extremePoints ℝ
  lower : ∀ w, Walk e15 (-e15) w → 16 ≤ w.length-1
  upper : ∃ w, Walk e15 (-e15) w ∧ w.length-1 = 16

theorem of_certificate (T : GeoTable.Certificate t)
    (hA : T.A = entry) (hstart : GeoTable.q T 0 = e15)
    (hgoal : GeoTable.q T 49055 = -e15)
    (layer : V → Nat) (step : ∀ v i, layer (GeoTable.next T v i) ≤ layer v+1)
    (first : layer 0 = 0) (last : layer 49055 = 16)
    (path : List V) (hchain : path.IsChain (fun a b => ∃ i, b = GeoTable.next T a i))
    (hhead : path.head? = some 0) (htail : path.getLast? = some 49055) (hlen : path.length = 17) :
    Conclusion := by
  classical
  have hr (r x) : GeoTable.evalRow T r x = rowEval r x := by simp only [GeoTable.evalRow, rowEval, hA]
  have hp : GeoTable.P T = P := by ext x; simp only [GeoTable.P, P, Set.mem_ofPred_eq, hr]
  have hc : Convex ℝ (GeoTable.P T) := hp ▸ P_convex
  have incid := GeoTable.incidences T hc
  refine ⟨P_bounded, ?_, affine_dimension, number_of_codimension_one_faces,
    hp ▸ GeoTable.vertex_count T hc, ?_, ?_, e15_extreme, neg_e15_extreme, ?_, ?_⟩
  · let s := Set.finite_range (GeoTable.q T)
    exact ⟨s.toFinset, by rw [s.coe_toFinset, ← hp]; exact incid.convexHull_eq⟩
  · intro x hx
    have he : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14 ∧ x ∈ F} =
        {F | IsFacet P F ∧ x ∈ F} := by
      have hf := codimension_one_faces.trans all_facets.symm
      ext F
      have e := Set.ext_iff.mp hf F
      simp only [Set.mem_ofPred_eq] at e ⊢
      rw [← e]
      tauto
    rw [he]
    apply (OpenMath.Polytope.ncard_facets_through rowLinear irredundant hx.1).trans
    have H := GeoTable.simple T hc x (hp ▸ hx)
    change {r | rowEval r x = 1}.ncard = 15
    simpa only [hr] using H
  · have h := GeoTable.edge_count T hc
    rw [hp] at h
    change 2 * _ = 735840 at h
    omega
  · rintro w ⟨hw₀,hw₁,hw⟩
    apply GeoTable.walk_lower_bound T hc layer step 0 49055 16 first last w
    · rwa [hstart]
    · rwa [hgoal]
    · rw [hp]
      exact hw
  · have hedges (v i) : Edge (GeoTable.q T v) (GeoTable.q T (GeoTable.next T v i)) := by
      simpa only [Edge,←hp] using incid.next_edge v i
    obtain ⟨w, hw, htop, hbot, hn⟩ := OpenMath.Polytope.map_neighbor_path hedges path hchain hhead htail hlen
    exact ⟨w, ⟨htop.trans (congrArg some hstart), hbot.trans (congrArg some hgoal), hw⟩, by rw [hn]⟩

end Hirsch15
