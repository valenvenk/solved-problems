import Ridge
open Set
namespace HirschPrism
theorem face_data_facet {n : Nat} (r : ℚ) (hr : (r:ℝ) ≠ 0) (ps : Fin n → Point) (a : FaceData n)
    (hside : ∀ i, value a.normal (ps i) ≤ a.level)
    (hmask : ∀ i, value a.normal (ps i) = a.level ↔ a.mask.testBit i.val = true)
    (hone : a.mask.testBit a.start.val = true)
    (hfour : ∀ j, a.mask.testBit (a.others j).val = true)
    (hoff : value a.normal (ps a.outside) < a.level)
    (hrank : (minor r (ps a.start) (fun j => ps (a.others j)) a.cols).det ≠ 0) :
    let points := fun i => realPoint (r:ℝ) (ps i)
    let Q := convexHull ℝ (range points)
    ∃ F, Facet Q F ∧ ∀ i, points i ∈ F ↔ a.mask.testBit i.val = true := by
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
  refine ⟨F, ⟨f,a.level,Qle,rfl,le_antisymm ?_ ?_⟩, iff⟩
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

/-- A walk in the actual facet graph, with successive facets meeting in a ridge. -/
inductive FaceWalk (Q : Set R5) : Set R5 → Set R5 → Nat → Prop
  | nil (f : Facet Q F) : FaceWalk Q F F 0
  | step (path : FaceWalk Q F G k) (face : Facet Q H) (inter : Ridge G H) : FaceWalk Q F H (k+1)

theorem walkEnd (w : FaceWalk Q F G k) : Facet Q G := by
  cases w <;> assumption

theorem mask_eq {n a b : Nat} (ha : a < 2^n) (hb : b < 2^n)
    (h : ∀ i < n, a.testBit i = true ↔ b.testBit i = true) : a = b := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < n
  · exact Bool.eq_iff_iff.mpr (h i hi)
  · have pow : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (ha.trans_le pow),Nat.testBit_lt_two_pow (hb.trans_le pow)]

theorem project_walk {n : Nat} {p : Nat → R5} {Q : Set R5} {masks : List Nat}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (hcov : ∀ F, Facet Q F → ∃ m ∈ masks, ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (bound : ∀ m ∈ masks, m < 2^n)
    {F G k a b} (w : FaceWalk Q F G k)
    (ha : a ∈ masks) (lbA : ∀ i < n, p i ∈ F ↔ a.testBit i = true)
    (hb : b ∈ masks) (lbB : ∀ i < n, p i ∈ G ↔ b.testBit i = true) :
    Walk n masks a b k := by
  induction w generalizing b with
  | nil f =>
    have eq := mask_eq (bound a ha) (bound b hb) (fun i hi => (lbA i hi).symm.trans (lbB i hi))
    subst b; exact .nil ha
  | @step G k H w fh ridge ih =>
    obtain ⟨g,hg,lbg⟩ := hcov G (walkEnd w)
    exact .step (ih hg lbg) hb (ridge_adjacent hQ (walkEnd w) lbg fh lbB ridge)

theorem dimension_three {n m l : Nat} {p : Nat → R5} {Q F G : Set R5}
    (hQ : Q = convexHull ℝ (p '' ↑(Finset.range n)))
    (f : Facet Q F) (lf : ∀ i < n, p i ∈ F ↔ m.testBit i = true)
    (g : Facet Q G) (lg : ∀ i < n, p i ∈ G ↔ l.testBit i = true)
    (count : (ids n (m &&& l)).card = 4)
    (i : Nat) (ps : Fin 3 → Nat) (hi : i ∈ ids n (m &&& l))
    (hp : ∀ j, ps j ∈ ids n (m &&& l)) (cols : Fin 3 → Fin 5)
    (M : Matrix (Fin 3) (Fin 3) ℚ)
    (eq : ∀ j k, (M j k : ℝ) = (p (ps j) - p i) (cols k)) (det : M.det ≠ 0)
    (diff : ∃ i < n, m.testBit i ≠ l.testBit i) : Ridge F G := by
  constructor
  · rintro rfl; obtain ⟨j,hj,ne⟩ := diff
    exact ne (Bool.eq_iff_iff.mpr ((lf j hj).symm.trans (lg j hj)))
  rw [inter_hull hQ f lf g lg,hullFor]
  let I := ids n (m &&& l)
  let S := p '' (I:Set Nat)
  have H (j) (hj : j ∈ I) : p j ∈ S := ⟨j,hj,rfl⟩
  rw [← direction_affineSpan,affineSpan_convexHull,direction_affineSpan]
  apply le_antisymm
  · have : Nonempty I := ⟨⟨i,hi⟩⟩
    have c := finrank_vectorSpan_range_add_one_le ℝ (fun j : I => p j)
    have t : Module.finrank ℝ (vectorSpan ℝ (p '' (I:Set Nat)))+1 ≤ I.card := by
      rw [image_eq_range]
      exact c.trans_eq (Fintype.card_coe I)
    change Module.finrank ℝ (vectorSpan ℝ (p '' (I:Set Nat))) ≤ 3
    change I.card = 4 at count
    omega
  · exact dim_lower S _ _ (H _ hi) (fun j => H _ (hp j)) cols M eq det

end HirschPrism
