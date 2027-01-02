import Osculation

namespace Anonymous
open Obelisk.One PortPairs PortChoice PortPairs.Line
noncomputable section
variable {t s' a b c : Pt}

theorem space : Room Pt := of_triple (show (none : Pt) ≠ some 0 by decide)
    (show (none : Pt) ≠ some 1 by decide) (by decide)

def Cross (t s' a b : Pt) := NS ((d t a*d s' a)*(d t b*d s' b))
def Path (t s' a b : Pt) := a ≠ t ∧ a ≠ s' ∧ b ≠ t ∧ b ≠ s' ∧
    ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v

theorem path_marks (ts : t ≠ s') (ab : a ≠ b) :
    marks OrderFree (pair table ts) (pair table ab) ↔ Path t s' a b := by
  have via : Via (pair table ts) (pair table ab) ↔
      ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v := by
    constructor
    · rintro ⟨w,i,j⟩
      obtain ⟨u,v,uv,e⟩ := w.property
      have k : w = pair table uv := Subtype.ext e
      rw [k,switch rational_model space] at i j
      exact ⟨u,v,uv,(spec ts u v).mp i,(spec ab u v).mp j⟩
    · rintro ⟨u,v,uv,i,j⟩
      exact ⟨pair table uv,(switch rational_model space _ uv).mpr ((spec ts u v).mpr i),
        (switch rational_model space _ uv).mpr ((spec ab u v).mpr j)⟩
  constructor
  · rintro ⟨ne,k⟩
    have apart : ¬ ∃ p, (pair table ts).val p = p ∧ (pair table ab).val p = p := by
      intro e
      exact ((elimination rational_model space _ _).mpr
        ((shared rational_model space _ _).mpr ⟨e,ne⟩)).2 k
    simp only [fixed rational_model space] at apart
    exact ⟨fun e => apart ⟨a,.inl e,.inl rfl⟩,fun e => apart ⟨a,.inr e,.inl rfl⟩,
      fun e => apart ⟨b,.inl e,.inr rfl⟩,fun e => apart ⟨b,.inr e,.inr rfl⟩,via.mp k⟩
  · rintro ⟨at',as',_,_,k⟩
    refine ⟨?_,via.mpr k⟩
    intro e
    have q := ((fixes_both rational_model space _ ab).mpr e).1
    exact as' (((fixed rational_model space ts a).mp q).resolve_left at')

theorem axis (a b : Pt) : Path none (some 0) a b ↔ Cross none (some 0) a b := by
  cases a with
  | none => simp [Path,Cross,d,NS]; exact fun _ n => Ne.symm (pow_ne_zero _ n)
  | some a =>
    cases b with
    | none => simp [Path,Cross,d,NS]; exact fun _ n => Ne.symm (pow_ne_zero _ n)
    | some b =>
      have eq : Cross none (some 0) (some a) (some b) ↔ NS (a*b) := by
        simp [Cross,d]
      rw [eq]
      constructor
      · rintro ⟨_,_,_,_,u,v,uv,i,j⟩
        cases u <;> cases v <;> simp [Harm,d] at i j uv
        next x y =>
          refine ⟨x,fun z => uv (by linarith),?_⟩
          have e : y = -x := by linarith
          subst y
          linarith
      · rintro ⟨r,n,e⟩
        have nz : a*b ≠ 0 := by rw [e]; exact pow_ne_zero _ n
        have rn : r ≠ -r := fun h => n (by linarith)
        refine ⟨by simp,by simp [(mul_ne_zero_iff.mp nz).1],by simp,
          by simp [(mul_ne_zero_iff.mp nz).2],some r,some (-r),by simpa using rn,?_,?_⟩
        · simp [Harm,d]
        · simp only [Harm,d]; linarith

def Natural (f : Pt ≃ Pt) := Pres f ∧
  ∀ t s' a b, Cross (f t) (f s') (f a) (f b) ↔ Cross t s' a b

theorem move_shift (x : ℚ) : Natural (shift x) := by
  refine ⟨shift_pres x,?_⟩
  have same (a b) : d (shift x a) (shift x b) = d a b := by
    cases a <;> cases b <;> simp [shift,d]
  intro t s' a b
  simp only [Cross,same]

theorem move_inv : Natural invInv.toPerm := by
  refine ⟨inv_pres,?_⟩
  intro t s' a b
  let r := weight t * weight s' * weight a * weight b
  have n : r ≠ 0 := mul_ne_zero (mul_ne_zero (mul_ne_zero (weight_ne _) (weight_ne _))
    (weight_ne _)) (weight_ne _)
  change Cross (invPt t) (invPt s') (invPt a) (invPt b) ↔ _
  unfold Cross
  refine Iff.trans ?_ (ns_cancel (x := r^2) ⟨r,n,rfl⟩)
  simp only [inv_d]
  unfold r
  apply iff_of_eq
  apply congrArg NS
  ring

theorem move_comp {f g : Pt ≃ Pt} (hf : Natural f) (hg : Natural g) :
    Natural (f.trans g) :=
  ⟨fun u v x y => (hg.1 _ _ _ _).trans (hf.1 u v x y),
    fun u v x y => (hg.2 _ _ _ _).trans (hf.2 u v x y)⟩

theorem coordinates (ab : a ≠ b) :
    ∃ f : Pt ≃ Pt, Natural f ∧ f a = none ∧ f b = some 0 := by
  have first : ∃ e : Pt ≃ Pt, Natural e ∧ e a = none := by
    cases a with
    | none => exact ⟨Equiv.refl _,⟨fun _ _ _ _ => Iff.rfl,fun _ _ _ _ => Iff.rfl⟩,rfl⟩
    | some x =>
      refine ⟨_,move_comp (move_shift x) move_inv,?_⟩
      change invPt (some (x-x)) = none
      simp [invPt]
  obtain ⟨e,he,ea⟩ := first
  obtain ⟨x,hx⟩ : ∃ x, e b = some x := by
    cases h : e b with
    | none => exact (ab (e.injective (ea.trans h.symm))).elim
    | some x => exact ⟨x,rfl⟩
  refine ⟨_,move_comp he (move_shift x),?_,?_⟩
  · rw [Equiv.trans_apply,ea]; rfl
  · rw [Equiv.trans_apply,hx]; change some (x-x) = some 0; rw [sub_self]

theorem square_test (ts : t ≠ s') (ab : a ≠ b) :
    marks OrderFree (pair table ts) (pair table ab) ↔ Cross t s' a b := by
  obtain ⟨f,h,ft,fs⟩ := coordinates ts
  have tr : Path (f t) (f s') (f a) (f b) ↔ Path t s' a b := by
    simp only [Path,ne_eq,f.injective.eq_iff]
    have step : (∃ u v, u ≠ v ∧ Harm (f t) (f s') u v ∧ Harm (f a) (f b) u v) ↔
        ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v := by
      rw [f.surjective.exists]
      apply exists_congr
      intro u
      rw [f.surjective.exists]
      simp only [ne_eq,f.injective.eq_iff,h.1 _ _ _ _]
    exact and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr_right fun _ => step
  rw [path_marks ts ab,← tr,← h.2,ft,fs,axis]

theorem rational_cycles : cycles table := by
  intro a b c ab ac bc t x y
  obtain ⟨u,v,uv,e⟩ := t.property
  have eq : t = pair table uv := Subtype.ext e
  rw [eq,square_test uv ab] at x
  rw [eq,square_test uv ac] at y
  rw [eq,square_test uv bc]
  unfold Cross at *
  have nz : d u a * d v a ≠ 0 := (mul_ne_zero_iff.mp (ne_of_gt (ns_pos x))).1
  apply (ns_cancel (x := (d u a * d v a)^2) ⟨_,nz,rfl⟩).mp
  convert ns_mul x y using 1
  ring
end
end Anonymous
-- AUDIT
#print axioms Anonymous.space
#print axioms Anonymous.path_marks
#print axioms Anonymous.axis
#print axioms Anonymous.move_shift
#print axioms Anonymous.move_inv
#print axioms Anonymous.move_comp
#print axioms Anonymous.coordinates
#print axioms Anonymous.square_test
#print axioms Anonymous.rational_cycles
