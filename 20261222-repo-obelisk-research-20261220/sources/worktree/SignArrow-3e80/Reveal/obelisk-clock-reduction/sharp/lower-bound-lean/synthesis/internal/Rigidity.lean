import Quantum
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Rigidity
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
variable {J : Type} [Fintype J] (U : Op X) (B : J → Op X)
-- All polarized data tests after ignoring all records.
def Clear := ∀ x p y q, gram B x p y q = ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ
def env (x p : X) : EuclideanSpace ℂ J := WithLp.toLp 2 fun j => ⟪p,B j x⟫_ℂ
theorem factor (s r : X) (anchor : ⟪r,U s⟫_ℂ = 1) :
    Clear U B ↔ ∃ c : J → ℂ, (∑ j, ⟪c j,c j⟫_ℂ) = 1 ∧ ∀ j, B j = c j • U := by
  constructor
  · intro h
    have dot (x p y q) :
        ⟪env B x p,env B y q⟫_ℂ = ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ := by
      rw [PiLp.inner_apply];exact h _ _ _ _
    have line (x p : X) : env B x p = ⟪p,U x⟫_ℂ • env B s r := by
      apply sub_eq_zero.mp
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      simp only [inner_sub_left,inner_sub_right,inner_smul_left,inner_smul_right,dot,anchor]
      simp only [RCLike.inner_apply,map_one];ring
    refine ⟨fun j => ⟪r,B j s⟫_ℂ,?_,?_⟩
    · have t := h s r s r
      rw [anchor] at t
      simpa [gram] using t
    · intro j
      apply LinearMap.ext
      intro x
      apply ext_inner_left ℂ
      intro p
      have t := congrArg (fun a : EuclideanSpace ℂ J => a j) (line x p)
      change ⟪p,B j x⟫_ℂ = ⟪p,U x⟫_ℂ * ⟪r,B j s⟫_ℂ at t
      rw [LinearMap.smul_apply,inner_smul_right,mul_comm,t]
  · rintro ⟨c,norm,e⟩ x p y q
    have a (j : J) : ⟪⟪p,B j x⟫_ℂ,⟪q,B j y⟫_ℂ⟫_ℂ =
        ⟪c j,c j⟫_ℂ * ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ := by
      rw [e,LinearMap.smul_apply,LinearMap.smul_apply,inner_smul_right,inner_smul_right]
      simp only [RCLike.inner_apply,map_mul]
      ring
    simp only [gram,a,← Finset.sum_mul,norm,one_mul]
theorem allTimes [FiniteDimensional ℂ X] {d : ℕ} (M : ClockDevice X d) (n : ℕ) :
    Clear (M.U^n) B ↔ ∃ c : J → ℂ, (∑ j, ⟪c j,c j⟫_ℂ) = 1 ∧
      ∀ j, B j = c j • (M.U^n) := by
  obtain ⟨x,h,_,_⟩ := Quantum.prepare M true
  have k : ⟪x,x⟫_ℂ ≠ 0 := fun e => h (inner_self_eq_zero.mp e)
  have t : ⟪(M.U^n) x,(M.U^n) x⟫_ℂ = ⟪x,x⟫_ℂ := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ',mul_apply_eq_comp,M.iso,ih]
  apply factor _ _ ((⟪x,x⟫_ℂ)⁻¹ • x) ((M.U^n) x)
  rw [map_smul,inner_smul_right,t,inv_mul_cancel₀ k]
#print axioms factor
#print axioms allTimes
