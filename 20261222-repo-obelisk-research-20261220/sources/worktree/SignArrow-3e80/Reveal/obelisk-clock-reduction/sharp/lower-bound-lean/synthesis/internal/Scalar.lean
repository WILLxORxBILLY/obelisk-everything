import Live
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Rigidity
open scoped InnerProductSpace
noncomputable section
namespace Scalar
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d : ℕ} (M : ClockDevice X d)
lemma power (n : ℕ) (x y : X) : ⟪(M.U^n) x,(M.U^n) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ',mul_apply_eq_comp,mul_apply_eq_comp,M.iso,ih]
def possible (n : ℕ) (E : Op X) : Prop :=
  ∃ (J : Type) (_ : Fintype J) (B : J → Op X) (tag : J → Bool),
    Clear (M.U^n) B ∧ ∀ x y, (∑ j, if tag j then ⟪B j x,B j y⟫_ℂ else 0) = ⟪x,E y⟫_ℂ
lemma square (z : ℂ) : ⟪z,z⟫_ℂ = ((‖z‖ ^ 2 : ℝ) : ℂ) := by
  simp [inner_self_eq_norm_sq_to_K]
omit [FiniteDimensional ℂ X] in
lemma scaled (z : ℂ) (x y : X) :
    ⟪z • x,z • y⟫_ℂ = ((‖z‖^2 : ℝ) : ℂ) * ⟪x,y⟫_ℂ := by
  rw [← square,inner_smul_left,inner_smul_right,RCLike.inner_apply]
  ring
theorem scalar (n : ℕ) (E : Op X) : possible M n E ↔
    ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ E = (p : ℂ) • (1 : Op X) := by
  constructor
  · rintro ⟨J,inst,B,tag,h,f⟩
    obtain ⟨c,norm,e⟩ := (allTimes B M n).mp h
    have unit : (∑ j, ‖c j‖^2) = 1 := by
      apply Complex.ofReal_injective
      simp only [Complex.ofReal_sum,← square,norm,Complex.ofReal_one]
    let p := ∑ j, if tag j then ‖c j‖^2 else (0 : ℝ)
    have pos : 0 ≤ p := by
      apply Finset.sum_nonneg
      intro j _
      split <;> positivity
    have le : p ≤ 1 := by
      rw [← unit]
      apply Finset.sum_le_sum
      intro j _
      split <;> simp
    refine ⟨p,pos,le,?_⟩
    apply LinearMap.ext
    intro y
    apply ext_inner_left ℂ
    intro x
    rw [← f,LinearMap.smul_apply,inner_smul_right]
    unfold p
    rw [Complex.ofReal_sum,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    cases h : tag j <;> simp [e,scaled,power]
  · rintro ⟨p,pos,le,rfl⟩
    let c : Bool → ℂ := fun b => if b then Real.sqrt p else Real.sqrt (1-p)
    have a : ‖c true‖^2 = p := by simp [c,Real.sq_sqrt pos]
    have b : ‖c false‖^2 = 1-p := by
      simp [c,Real.sq_sqrt (sub_nonneg.mpr le)]
    refine ⟨Bool,inferInstance,fun j => c j • (M.U^n),fun j => j,?_,?_⟩
    · apply (allTimes _ M n).mpr
      refine ⟨c,?_,fun _ => rfl⟩
      rw [Fintype.sum_bool,square,square,a,b]
      simp
    · intro x y
      rw [Fintype.sum_bool]
      simp only [ite_true,Bool.false_eq_true,ite_false,add_zero,LinearMap.smul_apply]
      rw [scaled,power,a,inner_smul_right]
      rfl
theorem escape_iff (n : ℕ) : possible M n (M.effect n covered) ↔
    ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ M.effect n covered = (p : ℂ) • (1 : Op X) :=
  scalar M n _
#print axioms power
#print axioms square
#print axioms scaled
#print axioms scalar
#print axioms escape_iff
