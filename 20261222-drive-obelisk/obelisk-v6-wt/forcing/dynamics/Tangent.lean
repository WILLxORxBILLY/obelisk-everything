import Mathlib.Analysis.Quaternion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The labels in the previous signed lift occur in the order iX, iZ, iY.
Three oriented products AB=C, BC=A, CA=B impose nine independent scalar
conditions on the twelve components of a first-order change. The proof
uses no a priori norm preservation and no prescribed Hamiltonian.
-/
namespace Obelisk.Dynamics
noncomputable section
open scoped Quaternion
def A : ℍ := ⟨0,1,0,0⟩
def B : ℍ := ⟨0,0,1,0⟩
def C : ℍ := ⟨0,0,0,1⟩

theorem cyclic : A*B = C ∧ B*C = A ∧ C*A = B := by
  simp [A,B,C]

def comm (K x : ℍ) := K*x - x*K

/-- Derivative of the three cyclic identities at the original frame. -/
def Tangent (u v w : ℍ) : Prop :=
  u*B + A*v = w ∧ v*C + B*w = u ∧ w*A + C*u = v

/-- A pure quaternion is reconstructed from three scalar components. -/
def recover (u v : ℍ) : ℍ := ⟨0, v.imK/2, -u.imK/2, u.imJ/2⟩

def Generates (K u v w : ℍ) : Prop :=
  K.re = 0 ∧ u = comm K A ∧ v = comm K B ∧ w = comm K C

theorem recover_tangent {u v w : ℍ} (h : Tangent u v w) :
    Generates (recover u v) u v w := by
  simp [Tangent, Quaternion.ext_iff,A,B,C] at h
  simp [Generates, comm, recover, Quaternion.ext_iff, A,B,C]
  (repeat' apply And.intro) <;> linarith

theorem recover_comm (K : ℍ) (h : K.re = 0) :
    recover (comm K A) (comm K B) = K := by
  simp [Quaternion.ext_iff, recover,comm,A,B,h]

theorem comm_product (K x y : ℍ) :
    comm K x * y + x * comm K y = comm K (x*y) := by
  simp only [comm, mul_sub, sub_mul, mul_assoc]
  abel

theorem tangent_iff (u v w : ℍ) :
    Tangent u v w ↔ ∃! K : ℍ, Generates K u v w := by
  constructor
  · intro h
    refine ⟨recover u v, recover_tangent h, ?_⟩
    rintro K ⟨hz, ha, hb, _⟩
    rw [ha, hb, recover_comm K hz]
  · rintro ⟨K, ⟨_,rfl,rfl,rfl⟩, _⟩
    simp only [Tangent, comm_product, cyclic.1, cyclic.2.1, cyclic.2.2, and_self]

/-- A normalized real-linear velocity respecting these products is inner
on the entire algebra. -/
theorem linear_generator (D : ℍ →ₗ[ℝ] ℍ) (h₁ : D 1 = 0)
    (h : Tangent (D A) (D B) (D C)) :
    ∃! K : ℍ, K.re = 0 ∧ ∀ x : ℍ, D x = comm K x := by
  obtain ⟨K,⟨hz,ha,hb,hc⟩,unique⟩ := (tangent_iff _ _ _).mp h
  refine ⟨K,⟨hz,?_⟩,?_⟩
  · intro x
    have hx : x = x.re • (1 : ℍ) + x.imI • A + x.imJ • B + x.imK • C := by
      simp [Quaternion.ext_iff,A,B,C]
    conv => lhs; arg 2; rw [hx]
    simp only [map_add, map_smul, h₁, ha, hb, hc, smul_zero, zero_add]
    simp [Quaternion.ext_iff,comm,A,B,C]
    (repeat' apply And.intro) <;> ring
  · rintro L ⟨hL,e⟩
    exact unique L ⟨hL,e A,e B,e C⟩

end
end Obelisk.Dynamics
#print axioms Obelisk.Dynamics.cyclic
#print axioms Obelisk.Dynamics.tangent_iff
#print axioms Obelisk.Dynamics.linear_generator
