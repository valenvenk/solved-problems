import Landmark
open Inc
namespace Landmark

def coverOK (z : Data) (pairs : List (Nat × Nat)) (v : Nat) : Bool :=
  let c := z.cov v
  (pairs.any (fun p => p.1 == v) ||
    (c < z.count && z.cap c < z.D && z.bit v c (z.D-1-z.cap c))) &&
  pairs.all (fun p =>
    let h := z.slot p.1
    h < z.count && z.c h == p.1 && z.bit v h z.D &&
    (z.bit v h (z.D-1) == !pairs.contains (p.1,v)))

theorem answers {t z} (hC : centersOK t z) (ok : ∀ v, v<t.N → coreOK t z v = true)
    (pairs : List (Nat×Nat)) (covers : ∀ v, v<t.N → coverOK z pairs v = true)
    {V : Type*} (E : V → V → Prop) (sym : ∀ {x y}, E x y → E y x)
    (q : Fin t.N → V) (inj : Function.Injective q)
    (next : Fin t.N → Fin t.d → Fin t.N) (hv : ∀ v i, (next v i).val = t.dest v i)
    (ha : ∀ (v : Fin t.N) (y : V), E (q v) y ↔ ∃ i, y=q (next v i))
    (v w : Fin t.N) :
    Within E (q v) (q w) z.D ∧ (Within E (q v) (q w) (z.D-1) ↔ (v.val,w.val) ∉ pairs) := by
  have hW := covers _ w.isLt
  have hV := covers _ v.isLt
  simp only [coverOK,Bool.and_eq_true,Bool.or_eq_true,List.all_eq_true,List.any_eq_true,
    beq_iff_eq,decide_eq_true_eq] at hV hW
  by_cases exceptional : ∃ p ∈ pairs, p.1 = v.val
  · obtain ⟨p,hp,eq⟩ := exceptional
    have h := hW.2 p hp
    rw [eq] at h
    let c : Fin z.count := ⟨z.slot v.val,h.1.1.1⟩
    have eqv : (⟨z.c c,(hC.2 c).1⟩ : Fin t.N) = v := Fin.ext h.1.1.2
    have full := (exact_from_center hC ok E q inj next hv ha w c z.D (Nat.le_refl _)).mp h.1.2
    rw [eqv] at full
    refine ⟨within_symm sym full, ?_⟩
    have sc := exact_from_center hC ok E q inj next hv ha w c (z.D-1) (by omega)
    rw [eqv] at sc
    have reverse : Within E (q w) (q v) (z.D-1) ↔ Within E (q v) (q w) (z.D-1) :=
      ⟨within_symm sym,within_symm sym⟩
    rw [← reverse,← sc]
    change z.bit w.val (z.slot v.val) (z.D-1) = true ↔ _
    rw [h.2]
    simp
  · have h := hV.1.resolve_left exceptional
    let c : Fin z.count := ⟨z.cov v,h.1.1⟩
    have cap : z.cap c < z.D := h.1.2
    have l := (exact_from_center hC ok E q inj next hv ha v c (z.D-1-z.cap c) (by omega)).mp h.2
    have r := (exact_from_center hC ok E q inj next hv ha w c (z.cap c) (by omega)).mp
      (cover_cap hC c.isLt (ok _ w.isLt))
    have route := within_trans l (within_symm sym r)
    have short := within_mono (show z.D-1-z.cap c + z.cap c ≤ z.D-1 by omega) route
    exact ⟨within_mono (by omega) short,⟨fun _ hp => exceptional ⟨_,hp,rfl⟩,fun _ => short⟩⟩
#print axioms answers
end Landmark
