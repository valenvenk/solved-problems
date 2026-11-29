import GeoEdges
import IncidentFacets
import Data14
import PaperFacets
namespace Hirsch14
open Polytope14Geometry Set
open OpenMath.Polytope (IsFacet)
noncomputable abbrev t : Inc.Table := ⟨14, 27968, Data14.table.masks, Data14.table.edges,
  Data14.table.ranks, Data14.table.sorted⟩
abbrev V := Fin 27968
def Edge (x y : Point) : Prop := x ≠ y ∧ IsExtreme ℝ P (segment ℝ x y)
def Walk (x y : Point) (w : List Point) : Prop := w.head? = some x ∧ w.getLast? = some y ∧ w.IsChain Edge

/-- The paper's dimension, genuine facets, simplicity, individual edge count, and pole distance.
The affine dimension and face count are independent of the large table. -/
structure Conclusion : Prop where
  bounded : Bornology.IsBounded P
  convex_hull_of_finite_points : ∃ s : Finset Point, P = convexHull ℝ (s : Set Point)
  dimension : Module.finrank ℝ (affineSpan ℝ P).direction = 14
  facets : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13}.ncard = 28
  vertices : (P.extremePoints ℝ).ncard = 27968
  simple : ∀ x ∈ P.extremePoints ℝ, {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧
      Module.finrank ℝ (affineSpan ℝ F).direction = 13 ∧ x ∈ F}.ncard = 14
  edges : (GeoTable.graph P).edgeSet.ncard = 195776
  top_extreme : e14 ∈ P.extremePoints ℝ
  bottom_extreme : -e14 ∈ P.extremePoints ℝ
  lower : ∀ w, Walk e14 (-e14) w → 15 ≤ w.length-1
  upper : ∃ w, Walk e14 (-e14) w ∧ w.length-1 = 15

theorem of_certificate (T : GeoTable.Certificate t)
    (hA : T.A = entry) (hstart : GeoTable.q T 0 = e14)
    (hgoal : GeoTable.q T 27967 = -e14)
    (layer : V → Nat) (step : ∀ v i, layer (GeoTable.next T v i) ≤ layer v+1)
    (first : layer 0 = 0) (last : layer 27967 = 15)
    (path : List V) (hchain : path.IsChain (fun a b => ∃ i, b = GeoTable.next T a i))
    (hhead : path.head? = some 0) (htail : path.getLast? = some 27967) (hlen : path.length = 16) :
    Conclusion := by
  classical
  have hr (r x) : GeoTable.evalRow T r x = rowEval r x := by simp only [GeoTable.evalRow, rowEval, hA]
  have hp : GeoTable.P T = P := by ext x; simp only [GeoTable.P, P, Set.mem_ofPred_eq, hr]
  have hc : Convex ℝ (GeoTable.P T) := hp ▸ P_convex
  have incid := GeoTable.incidences T hc
  refine ⟨P_bounded, ?_, affine_dimension, number_of_codimension_one_faces,
    hp ▸ GeoTable.vertex_count T hc, ?_, ?_, e14_extreme, neg_e14_extreme, ?_, ?_⟩
  · let s := Set.finite_range (GeoTable.q T)
    exact ⟨s.toFinset, by rw [s.coe_toFinset, ← hp]; exact incid.convexHull_eq⟩
  · intro x hx
    have he : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13 ∧ x ∈ F} =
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
    change {r | rowEval r x = 1}.ncard = 14
    simpa only [hr] using H
  · have h := GeoTable.edge_count T hc
    rw [hp] at h
    change 2 * _ = 391552 at h
    omega
  · rintro w ⟨hw₀,hw₁,hw⟩
    apply GeoTable.walk_lower_bound T hc layer step 0 27967 15 first last w
    · rwa [hstart]
    · rwa [hgoal]
    · rw [hp]
      exact hw
  · have hedges (v i) : Edge (GeoTable.q T v) (GeoTable.q T (GeoTable.next T v i)) := by
      simpa only [Edge,←hp] using incid.next_edge v i
    obtain ⟨w, hw, htop, hbot, hn⟩ := OpenMath.Polytope.map_neighbor_path hedges path hchain hhead htail hlen
    exact ⟨w, ⟨htop.trans (congrArg some hstart), hbot.trans (congrArg some hgoal), hw⟩, by rw [hn]⟩

end Hirsch14
