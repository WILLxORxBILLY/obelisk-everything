import Mathlib
import Obelisk.Recovery

/-! A lower bound on the order needed for exact recovery. The input
says that every higher block of the linear reading sums to zero. -/
set_option autoImplicit false
namespace Otherness.OrderBound
open Module
variable {K X : Type} [Field K] [AddCommGroup X] [Module K X]
variable {m k : ℕ}

abbrev Record (K : Type) (m k : ℕ) :=
    (Fin (m+1) → K) × (Fin k → Fin (m+1) → K)

def drop (r : X →ₗ[K] Record K m k) :
    X →ₗ[K] ((Fin (m+1) → K) × (Fin k → Fin m → K)) where
  toFun x := ((r x).1, fun i j => (r x).2 i j.succ)
  map_add' x y := by rw [map_add]; rfl
  map_smul' a x := by rw [map_smul]; rfl

variable (r : X →ₗ[K] Record K m k)
variable (zeroSum : ∀ x i, ∑ j, (r x).2 i j = 0)
include zeroSum

theorem deletion (x y : X) (eq : drop r x = drop r y) : r x = r y := by
  apply Prod.ext
  · have first := congrArg Prod.fst eq
    exact first
  funext i
  have e : (fun j : Fin m => (r x).2 i j.succ) = fun j => (r y).2 i j.succ :=
    congrFun (congrArg Prod.snd eq) i
  funext j
  refine Fin.cases ?_ (fun a => congrFun e a) j
  have hx := zeroSum x i
  have hy := zeroSum y i
  rw [Fin.sum_univ_succ, e] at hx
  rw [Fin.sum_univ_succ] at hy
  exact add_right_cancel (hx.trans hy.symm)

theorem budget [FiniteDimensional K X]
    (enough : ∃ d : {u // ∃ x, r x = u} → X, ∀ x, d ⟨r x,x,rfl⟩ = x) :
    finrank K X ≤ m+1 + k*m := by
  have h : Function.Injective r :=
    (Obelisk.recovery_iff_constant_on_fibres r id).mp enough
  have keep : Function.Injective (drop r) :=
    fun {x y} e => h (deletion r zeroSum x y e)
  have b := LinearMap.finrank_le_finrank_of_injective keep
  simpa [finrank_prod,finrank_pi,Module.finrank_pi_fintype] using b

theorem earliest [FiniteDimensional K X]
    (dim : finrank K X = (m+1)*(m+2))
    (enough : ∃ d : {u // ∃ x, r x = u} → X, ∀ x, d ⟨r x,x,rfl⟩ = x) :
    m+3 ≤ k := by
  have h := budget r zeroSum enough
  rw [dim] at h
  by_contra bad
  have l : k ≤ m+2 := by omega
  nlinarith [Nat.mul_le_mul_right m l]

end Otherness.OrderBound
#print axioms Otherness.OrderBound.deletion
#print axioms Otherness.OrderBound.budget
#print axioms Otherness.OrderBound.earliest
