import OpenMath.Polytope.Facets
import Mathlib.LinearAlgebra.Dual.Lemmas

namespace OpenMath.Polytope
open Set Filter
open scoped Topology

variable {E I : Type*} [AddCommGroup E] [Module ℝ E] [Fintype I]
variable (A : I → E →ₗ[ℝ] ℝ)
variable (hirr : ∀ i, ∃ y, 1 < A i y ∧ ∀ j ≠ i, A j y ≤ 1)
include hirr

theorem rowSection_direction (i : I) :
    (affineSpan ℝ (rowSection A i)).direction = LinearMap.ker (A i) := by
  classical
  rw [direction_affineSpan]
  apply le_antisymm
  · rw [vectorSpan_def, Submodule.span_le]
    rintro v ⟨u, hu, w, hw, rfl⟩
    change A i (u - w) = 0
    simp [hu.2, hw.2]
  · intro v hv
    have hv' : A i v = 0 := hv
    obtain ⟨y, hy, hy'⟩ := hirr i
    let x := (A i y)⁻¹ • y
    have hpos : 0 < A i y := by linarith
    have hi : A i x = 1 := by simp [x, hpos.ne']
    have hj (k : I) (hk : k ≠ i) : A k x < 1 := by
      change A k ((A i y)⁻¹ • y) < 1
      rw [map_smul, smul_eq_mul, ← div_eq_inv_mul, div_lt_one hpos]
      exact (hy' k hk).trans_lt hy
    have hx : x ∈ rowSection A i := ⟨fun k => by
      by_cases hk : k = i
      · simpa [hk] using hi.le
      · exact (hj k hk).le, hi⟩
    have near : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ j, A j (x + t • v) ≤ 1 := by
      apply Filter.eventually_all.mpr
      intro j
      by_cases he : j = i
      · exact Filter.Eventually.of_forall (fun t => by simp [he, hv', hi])
      · have h : Continuous (fun t : ℝ => A j x + t * A j v) := by fun_prop
        have H : ∀ᶠ t in 𝓝 (0 : ℝ), A j x + t * A j v < 1 :=
          h.continuousAt.eventually_lt continuousAt_const (by simpa using hj j he)
        apply mem_nhdsWithin_of_mem_nhds
        exact H.mono (fun t ht => by simpa using ht.le)
    obtain ⟨t, ht, htpos⟩ := (near.and (self_mem_nhdsWithin : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t)).exists
    have htight : x + t • v ∈ rowSection A i := ⟨ht, by simp [hi, hv']⟩
    have hdiff : t • v ∈ vectorSpan ℝ (rowSection A i) := by
      simpa using vsub_mem_vectorSpan ℝ htight hx
    simpa [smul_smul, htpos.ne'] using (vectorSpan ℝ (rowSection A i)).smul_mem t⁻¹ hdiff

theorem facet_codim_one [Nonempty I] [FiniteDimensional ℝ E] {F : Set E}
    (h : IsFacet (halfspaces A) F) :
    Module.finrank ℝ (affineSpan ℝ F).direction + 1 = Module.finrank ℝ E := by
  have hF : F ∈ Set.range (rowSection A) := facets_eq_rowSections A hirr ▸ h
  obtain ⟨i, rfl⟩ := hF
  rw [rowSection_direction A hirr]
  apply Module.Dual.finrank_ker_add_one_of_ne_zero
  intro hzero
  obtain ⟨y, hy, _⟩ := hirr i
  norm_num [hzero] at hy

end OpenMath.Polytope
