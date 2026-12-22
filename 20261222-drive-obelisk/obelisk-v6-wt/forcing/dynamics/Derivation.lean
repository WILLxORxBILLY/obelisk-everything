import Tangent
import Flow

/-! Link the three finite exchange identities directly to an autonomous flow.
The hypotheses do not specify a generator or a norm-preserving map. -/
namespace Obelisk.Dynamics
noncomputable section
open scoped Quaternion

variable (T : ℝ → ℍ →ₗ[ℝ] ℍ)

def Respect : Prop :=
  ∀ t, T t A * T t B = T t C ∧ T t B * T t C = T t A ∧ T t C * T t A = T t B

def SmoothAtStart : Prop := ∀ x : ℍ, DifferentiableAt ℝ (fun t => T t x) 0

def velocity (hd : SmoothAtStart T) : ℍ →ₗ[ℝ] ℍ where
  toFun x := deriv (fun t => T t x) 0
  map_add' x y := by
    simpa only [map_add, Pi.add_def] using
      ((hd x).hasDerivAt.add (hd y).hasDerivAt).deriv
  map_smul' c x := by
    simpa only [map_smul, RingHom.id_apply, Pi.smul_def] using
      ((hd x).hasDerivAt.const_smul c).deriv

theorem at_start (hd : SmoothAtStart T) (x : ℍ) :
    HasDerivAt (fun t => T t x) (velocity T hd x) 0 :=
  (hd x).hasDerivAt

theorem product_at_start (hd : SmoothAtStart T) (init : ∀ x, T 0 x = x)
    (x y z : ℍ) (h : ∀ t, T t x * T t y = T t z) :
    velocity T hd x * y + x * velocity T hd y = velocity T hd z := by
  have hx := (at_start T hd x).mul (at_start T hd y)
  have he : (fun t => T t x) * (fun t => T t y) = (fun t => T t z) := by
    funext t
    exact h t
  rw [he,init x,init y] at hx
  exact hx.unique (at_start T hd z)

/-- The main theorem. A differentiable real-linear action fixing the unit
and carrying the three cyclic products is conjugation by a unique pure
quaternion generator. Only differentiability at zero is required. -/
theorem dynamics (hd : SmoothAtStart T)
    (init : ∀ x, T 0 x = x)
    (law : ∀ s t x, T (s+t) x = T s (T t x))
    (unit : ∀ t, T t 1 = 1) (table : Respect T) :
    ∃! K : ℍ, K.re = 0 ∧ ∀ t x, T t x = evolve K t x := by
  have hz : velocity T hd 1 = 0 := by
    have h := at_start T hd 1
    simp only [unit] at h
    exact h.unique (hasDerivAt_const 0 (1 : ℍ))
  have ht : Tangent (velocity T hd A) (velocity T hd B) (velocity T hd C) :=
    ⟨product_at_start T hd init A B C (fun t => (table t).1),
     product_at_start T hd init B C A (fun t => (table t).2.1),
     product_at_start T hd init C A B (fun t => (table t).2.2)⟩
  obtain ⟨K, ⟨hK,hv⟩,hu⟩ := linear_generator (velocity T hd) hz ht
  have hh (x : ℍ) : HasDerivAt (fun t => T t x) (K * x - x * K) 0 := by
    rw [← show velocity T hd x = K * x - x * K from hv x]
    exact at_start T hd x
  have eq := evolve_from_generator K (fun t x => T t x) init law hh
  refine ⟨K, ⟨hK,fun t x => congrFun (congrFun eq t) x⟩, ?_⟩
  rintro L ⟨hl,el⟩
  apply hu
  refine ⟨hl, ?_⟩
  intro x
  have h := at_start T hd x
  simp only [el] at h
  simpa only [evolve_zero,comm] using h.unique (evolve_deriv L x 0)

end
end Obelisk.Dynamics
#print axioms Obelisk.Dynamics.dynamics
