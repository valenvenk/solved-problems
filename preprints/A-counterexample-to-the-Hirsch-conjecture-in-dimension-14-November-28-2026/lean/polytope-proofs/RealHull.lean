import Frames
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Tactic
open Set
namespace HirschPrism

/-- A unique strictly maximizing generator is an extreme point of the real convex hull. -/
theorem strictMax_extreme {ι E : Type*} [AddCommGroup E] [Module ℝ E] (points : ι → E)
    (i : ι) (f : E →ₗ[ℝ] ℝ) (hm : ∀ j, j ≠ i → f (points j) < f (points i)) :
    points i ∈ (convexHull ℝ (range points)).extremePoints ℝ := by
  let T : Set E := {x | x = points i ∨ f x < f (points i)}
  have Tle {x} (hx : x ∈ T) : f x ≤ f (points i) := by
    rcases hx with rfl | hx
    · exact le_rfl
    · exact hx.le
  have combo {x y : E} {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a+b=1)
      (hx : f x < f (points i)) (hy : f y ≤ f (points i)) :
      f (a • x + b • y) < f (points i) := by
    simp only [map_add, map_smul, smul_eq_mul]
    have v := add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hx ha) (mul_le_mul_of_nonneg_left hy hb.le)
    rwa [← add_mul, h, one_mul] at v
  have hconv : Convex ℝ T := by
    rw [convex_iff_openSegment_subset]
    intro x hx y hy z hz
    obtain ⟨a,b,ha,hb,hs,rfl⟩ := hz
    by_cases h₁ : x = points i
    · subst x
      rcases hy with (rfl | h₂)
      · left
        rw [← add_smul, hs, one_smul]
      · right
        simpa [add_comm] using combo hb ha (by linarith) h₂ le_rfl
    · right
      exact combo ha hb hs (hx.resolve_left h₁) (Tle hy)
  have Tcontains : convexHull ℝ (range points) ⊆ T :=
    convexHull_min (by rintro _ ⟨j,rfl⟩; by_cases e : j = i
                       · exact Or.inl (congrArg points e)
                       · exact Or.inr (hm j e)) hconv
  refine mem_extremePoints_iff_left.mpr ⟨subset_convexHull _ _ (mem_range_self _), ?_⟩
  intro x hx y hy hi
  by_contra ne
  obtain ⟨a,b,ha,hb,hs,he⟩ := hi
  have impossible := combo ha hb hs ((Tcontains hx).resolve_left ne) (Tle (Tcontains hy))
  rw [he] at impossible
  exact lt_irrefl _ impossible



abbrev R5 := Fin 5 → ℝ

def intCoord (p : Point) : Fin 5 → ℤ :=
  ![p.vec.x, p.vec.y, p.vec.z, p.vec.w, if p.upper then 1 else -1]

def divisor (r : ℝ) (k : Fin 5) : ℝ := if k = 4 then 1 else r

/-- Restore the printed coordinates by undoing the scale of the four horizontal columns. -/
noncomputable def realPoint (r : ℝ) (p : Point) (k : Fin 5) : ℝ :=
  (intCoord p k : ℝ) / divisor r k

noncomputable def witness (v : Fin 5 → ℤ) (r : ℝ) : R5 →ₗ[ℝ] ℝ where
  toFun x := ∑ k, ((v k : ℝ) * divisor r k) * x k
  map_add' x y := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' a x := by simp [Finset.mul_sum, mul_left_comm]

theorem evaluate (v : Fin 5 → ℤ) {r : ℝ} (hr : r ≠ 0) (p : Point) :
    witness v r (realPoint r p) = ((∑ k, v k * intCoord p k : ℤ) : ℝ) := by
  change (∑ k, ((v k : ℝ) * divisor r k) * realPoint r p k) = _
  push_cast
  apply Finset.sum_congr rfl
  intro k _
  have hd : divisor r k ≠ 0 := by simp [divisor]; split <;> simp_all
  unfold realPoint; field_simp

theorem vertices {n : Nat} {r : ℝ} (hr : r ≠ 0)
    (ps : Fin n → Point) (v : Fin n → Fin 5 → ℤ)
    (hm : ∀ i j, i ≠ j → (∑ k, v i k * intCoord (ps j) k) < ∑ k, v i k * intCoord (ps i) k) :
    let points := fun i => realPoint r (ps i)
    (convexHull ℝ (range points)).extremePoints ℝ = range points ∧
    ((convexHull ℝ (range points)).extremePoints ℝ).ncard = n := by
  intro points
  have strict (i j) (h : i ≠ j) :
      witness (v i) r (points j) < witness (v i) r (points i) := by
    dsimp only [points]
    rw [evaluate _ hr, evaluate _ hr]
    exact_mod_cast hm i j h
  have eq : (convexHull ℝ (range points)).extremePoints ℝ = range points := by
    apply Subset.antisymm (extremePoints_convexHull_subset ..)
    rintro _ ⟨i,rfl⟩
    exact strictMax_extreme points i (witness (v i) r) fun j h => strict i j h.symm
  have inj : Function.Injective points := by
    intro i j e
    by_contra h
    have lt := strict i j h
    rw [e] at lt
    exact lt_irrefl _ lt
  exact ⟨eq, by rw [eq, Set.ncard_range_of_injective inj]; simp⟩

end HirschPrism
