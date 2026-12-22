import Memory
open Module ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Interference
def stay : Word 3 := fun _ => false
def go : Word 3 := fun i => decide (i.val = 1)
def source (w : Word 3) := ket (start w)
def u := source stay
def v := source go
def weight (a : Bool) (x : H 3) :=
  ∑ t : Word 3, if escape t = a then ‖path (model 3) t x‖^2 else 0
theorem sharpBit (w : Word 3) (a : Bool) :
    weight a (source w) = if escape w = a then 1 else 0 := by
  unfold weight
  rw [Finset.sum_eq_single w]
  · simp only [source,Monitor.path,follows,scripted];simp [ket]
  · intro t _ e;simp only [source,Monitor.path,follows,scripted,ite_eq_right (Ne.symm e)];simp
  · simp
lemma labels : escape stay = false ∧ escape go = true := by decide +kernel
lemma orth : ⟪u,v⟫_ℂ = 0 := by
  have h : start stay ≠ start go := by
    intro e
    have g := congrArg (fun p : Slot 3 => escape p.2.1) e
    change escape stay = escape go at g
    rw [labels.1,labels.2] at g
    contradiction
  simp [u,v,source,ket,PiLp.inner_apply,h]
def ideal := ((model 3).U)^3
lemma isom (x y : H 3) : ⟪ideal x,ideal y⟫_ℂ = ⟪x,y⟫_ℂ := by
  simp only [ideal,pow_succ,pow_zero,one_mul,mul_apply_eq_comp,iso]
-- The unnormalised minus probe has squared norm 2.
def fringe (x : H 3) : ℝ := ‖⟪ideal (u-v),ideal x⟫_ℂ‖^2
lemma dark : fringe u = 1 ∧ fringe v = 1 ∧ fringe (u+v) = 0 := by
  have r : ⟪v,u⟫_ℂ = 0 := by rw [← inner_conj_symm,orth];simp
  have a : ⟪u,u⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,u,source,ket]
  have b : ⟪v,v⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,v,source,ket]
  simp only [fringe,isom,inner_add_right,inner_sub_left,orth,r,a,b];simp
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
def faithful (B : Bool → H 3 →ₗ[ℂ] Y) :=
  ∀ a x, ‖B a x‖^2 = weight a x
def score (B : Bool → H 3 →ₗ[ℂ] Y) (R : Bool → Y →ₗ[ℂ] Z) (x : H 3) : ℝ :=
  ‖R false (B false x)‖^2 + ‖R true (B true x)‖^2
theorem loss (B : Bool → H 3 →ₗ[ℂ] Y) (ok : faithful B)
    (R : Bool → Y →ₗ[ℂ] Z) :
    score B R (u+v) = score B R u + score B R v ∧
    score B R (u-v) = score B R (u+v) := by
  have a : B true u = 0 := by
    have t := ok true u
    simp [u,sharpBit,labels.1] at t
    exact t
  have b : B false v = 0 := by
    have t := ok false v
    simp [v,sharpBit,labels.2] at t
    exact t
  simp [score,a,b]
theorem noTransparent (B : Bool → H 3 →ₗ[ℂ] Y) (ok : faithful B)
    (R : Bool → Y →ₗ[ℂ] Z) : ¬∀ x, score B R x = fringe x := by
  intro h
  have g := (loss B ok R).1
  rw [h,h,h,dark.1,dark.2.1,dark.2.2] at g
  norm_num at g
theorem phaseRepair {A : Type} (tag : Bool → A) :
    (∃ dec : {a // ∃ b, tag b = a} → ℝ, ∀ b, dec ⟨tag b,b,rfl⟩ =
      fringe (if b then u+v else u-v)) ↔ tag true ≠ tag false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have p : fringe (u-v) = 4 := by
    have r : ⟪v,u⟫_ℂ = 0 := by rw [← inner_conj_symm,orth];simp
    have a : ⟪u,u⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,u,source,ket]
    have b : ⟪v,v⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,v,source,ket]
    simp only [fringe,isom,inner_sub_right,inner_sub_left,orth,r,a,b];norm_num
  constructor
  · intro h e
    have q := h true false e
    simp [dark.2.2,p] at q
  · intro h x y e
    have eq : Function.Injective tag := by
      intro i j f
      cases i <;> cases j <;> first | rfl | exact (h f).elim | exact (h f.symm).elim
    rw [eq e]
#print axioms sharpBit
#print axioms labels
#print axioms orth
#print axioms isom
#print axioms dark
#print axioms loss
#print axioms noTransparent
#print axioms phaseRepair
