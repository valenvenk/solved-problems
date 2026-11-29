import RealHull
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open Set
namespace HirschPrism

/-- A square nonsingular projected matrix of point differences witnesses affine dimension. -/
theorem dim_lower {d : Nat} (S : Set R5) (x : R5) (p : Fin d → R5)
    (hx : x ∈ S) (hp : ∀ j, p j ∈ S) (cols : Fin d → Fin 5)
    (M : Matrix (Fin d) (Fin d) ℚ)
    (hm : ∀ j k, ((M j k : ℚ) : ℝ) = (p j - x) (cols k)) (h : M.det ≠ 0) :
    d ≤ Module.finrank ℝ (vectorSpan ℝ S) := by
  classical
  let A : Matrix (Fin d) (Fin d) ℝ := M.map (Rat.castHom ℝ)
  have ha : A.det ≠ 0 := by
    change ((Rat.castHom ℝ).mapMatrix M).det ≠ 0
    rw [← RingHom.map_det]
    change (M.det : ℝ) ≠ 0; exact_mod_cast h
  let project : R5 →ₗ[ℝ] (Fin d → ℝ) := LinearMap.pi (fun k => LinearMap.proj (cols k))
  have li : LinearIndependent ℝ (fun j => p j - x) := by
    apply LinearIndependent.of_comp project
    have eq : project ∘ (fun j => p j - x) = A.row := by
      ext j k
      exact (hm _ _).symm
    rw [eq]
    exact Matrix.linearIndependent_rows_of_det_ne_zero ha
  have mem (j) : p j - x ∈ vectorSpan ℝ S := vsub_mem_vectorSpan ℝ (hp j) hx
  have ls : Submodule.span ℝ (range fun j => p j - x) ≤ vectorSpan ℝ S :=
    Submodule.span_le.mpr (by rintro _ ⟨j,rfl⟩; exact mem j)
  have hn := Submodule.finrank_mono ls
  simpa [finrank_span_eq_card li] using hn

/-- A face contained in a nontrivial supporting hyperplane in R^5 has dimension at most four. -/
theorem dim_upper {S : Set R5} (f : R5 →ₗ[ℝ] ℝ) {c : ℝ}
    (hf : ∃ x, f x ≠ 0) (h : ∀ x ∈ S, f x = c) :
    Module.finrank ℝ (vectorSpan ℝ S) ≤ 4 := by
  have hs : vectorSpan ℝ S ≤ LinearMap.ker f := by
    rw [vectorSpan_def, Submodule.span_le]
    rintro _ ⟨y,hy,z,hz,rfl⟩
    change f (y-z) = 0
    rw [map_sub,h y hy,h z hz, sub_self]
  have ne : vectorSpan ℝ S ≠ ⊤ := by
    rintro e
    rcases hf with ⟨x,hx⟩
    exact hx (hs (e ▸ Submodule.mem_top : x ∈ vectorSpan ℝ S))
  have lt := Submodule.finrank_lt ne
  have : Module.finrank ℝ (vectorSpan ℝ S) < 5 := by simpa using lt
  omega

def planeFace (Q : Set R5) (f : R5 →ₗ[ℝ] ℝ) (c : ℝ) := Q ∩ {x | f x = c}

theorem face_isExtreme {Q : Set R5} {c : ℝ} (f : R5 →ₗ[ℝ] ℝ)
    (h : ∀ x ∈ Q, f x ≤ c) : IsExtreme ℝ Q (planeFace Q f c) := by
  refine ⟨inter_subset_left, ?_⟩
  intro x hx y hy z hz seg
  refine ⟨hx, ?_⟩
  change f x = c
  rcases seg with ⟨a,b,ha,hb,hab,rfl⟩
  by_contra ne
  have hl := lt_of_le_of_ne (h x hx) ne
  have total := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hl ha) (mul_le_mul_of_nonneg_left (h y hy) hb.le)
  have eq := hz.2
  change f (a • x + b • y) = c at eq
  simp only [map_add, map_smul, smul_eq_mul] at eq
  rw [← add_mul, hab, one_mul, eq] at total
  exact lt_irrefl _ total



def ratPoint (r : ℚ) (p : Point) (k : Fin 5) : ℚ :=
  (intCoord p k : ℚ) / (if k = 4 then 1 else r)

theorem cast_ratPoint (r : ℚ) (p : Point) (k : Fin 5) :
    ((ratPoint r p k : ℚ) : ℝ) = realPoint (r:ℝ) p k := by
  unfold ratPoint realPoint divisor
  split <;> push_cast <;> rfl

/-- A face of codimension one, specified with the convexity and extremality conditions. -/
def FourFace (Q F : Set R5) : Prop :=
  Convex ℝ F ∧ IsExtreme ℝ Q F ∧ Module.finrank ℝ (vectorSpan ℝ F) = 4

structure FaceData (n : Nat) where
  mask : Nat
  normal : Fin 5 → ℤ
  level : ℤ
  start : Fin n
  others : Fin 4 → Fin n
  cols : Fin 4 → Fin 5
  outside : Fin n

def value (v : Fin 5 → ℤ) (p : Point) := ∑ k, v k * intCoord p k

def minor {d : Nat} (r : ℚ) (base : Point) (ps : Fin d → Point)
    (cols : Fin d → Fin 5) : Matrix (Fin d) (Fin d) ℚ := fun j k =>
  ratPoint r (ps j) (cols k) - ratPoint r base (cols k)

theorem face_data {n : Nat} (r : ℚ) (hr : (r:ℝ) ≠ 0) (ps : Fin n → Point) (a : FaceData n)
    (hside : ∀ i, value a.normal (ps i) ≤ a.level)
    (hmask : ∀ i, value a.normal (ps i) = a.level ↔ a.mask.testBit i.val = true)
    (hone : a.mask.testBit a.start.val = true)
    (hfour : ∀ j, a.mask.testBit (a.others j).val = true)
    (hoff : value a.normal (ps a.outside) < a.level)
    (hrank : (minor r (ps a.start) (fun j => ps (a.others j)) a.cols).det ≠ 0) :
    let points := fun i => realPoint (r:ℝ) (ps i)
    let Q := convexHull ℝ (range points)
    ∃ F, FourFace Q F ∧ ∀ i, points i ∈ F ↔ a.mask.testBit i.val = true := by
  intro points Q
  let f := witness a.normal (r:ℝ)
  let F := planeFace Q f (a.level : ℝ)
  have val (i) : f (points i) = ((value a.normal (ps i) : ℤ):ℝ) := evaluate _ hr _
  have Qle : ∀ x ∈ Q, f x ≤ a.level := by
    apply convexHull_min _ (convex_halfSpace_le f.isLinear _)
    rintro _ ⟨i,rfl⟩
    change f (points i) ≤ _
    rw [val]
    exact_mod_cast hside i
  have iff (i) : points i ∈ F ↔ a.mask.testBit i.val = true := by
    change (_ ∧ f (points i) = (a.level:ℝ)) ↔ _
    rw [and_iff_right (subset_convexHull _ _ (mem_range_self i)), val, Int.cast_inj]
    exact hmask i
  refine ⟨F, ⟨(convex_convexHull _ _).inter (convex_hyperplane f.isLinear _),
    face_isExtreme f Qle, le_antisymm ?_ ?_⟩, iff⟩
  · apply dim_upper f _ (fun x (hx : x ∈ F) => hx.2)
    by_contra! hz
    have one := (iff a.start).mpr hone
    have eq : f (points a.start) = (a.level:ℝ) := one.2
    have off : f (points a.outside) < (a.level:ℝ) := by rw [val]; exact_mod_cast hoff
    rw [hz] at eq off
    linarith
  · apply dim_lower F (points a.start) (fun j => points (a.others j))
      ((iff _).mpr hone) (fun j => (iff _).mpr (hfour j)) a.cols _ _ hrank
    intro j k
    simp [minor,cast_ratPoint,points]

end HirschPrism
