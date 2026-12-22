import Observer
namespace Observer
open Otherness.Return
noncomputable section
variable {A : Type} [Fintype A] [AddCommGroup A] [Module F A]

def signF (u : F) : ℝ := if u = 0 then 1 else -1

theorem orthogonal (r a : A →ₗ[F] F) [Decidable (r = a)] :
    ∑ z, signF (r z) * signF (a z) = if r = a then (Fintype.card A : ℝ) else 0 := by
  have mult (u v : F) : signF u * signF v = signF (u+v) := by
    rcases binary u with e|e <;> rcases binary v with h|h <;>
      simp [signF,e,h,show (1:F)+1=0 by decide]
  simp_rw [mult]
  split
  · rename_i eq
    simp [eq,show ∀ u : F, u+u=0 by decide,signF]
  · rename_i ne
    obtain ⟨x,h⟩ : ∃ x, (r+a) x = 1 := by
      by_contra! allx
      apply ne
      ext z
      have eq := (binary ((r+a) z)).resolve_right (allx z)
      exact sum_zero.mp eq
    exact cancel (r+a) x h

theorem invert [Fintype (A →ₗ[F] F)] (w : (A →ₗ[F] F) → ℝ)
    (a : A →ₗ[F] F) (c : ℝ) (norm : ∑ r, w r = 1)
    (flat : ∀ z : A, z ≠ 0 → ∑ r, w r * signF (r z) = c) :
    (Fintype.card A : ℝ) * w a = 1-c + c * ∑ z, signF (a z) := by
  classical
  have coeff (z : A) : ∑ r, w r * signF (r z) = (if z = 0 then 1-c else 0) + c := by
    by_cases h : z = 0
    · simp [h,signF,norm]
    simp [h,flat z h]
  calc
    _ = ∑ r, w r * ∑ z, signF (r z) * signF (a z) := by
      simp_rw [orthogonal _ a]
      simp [mul_ite,mul_comm]
    _ = ∑ z, (∑ r, w r * signF (r z)) * signF (a z) := by
      simp_rw [Finset.mul_sum,Finset.sum_mul,mul_assoc]
      exact Finset.sum_comm
    _ = _ := by
      simp_rw [coeff,add_mul,Finset.sum_add_distrib,← Finset.mul_sum]
      simp only [ite_mul,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,↓reduceIte]
      simp [signF]
#print axioms invert
end
end Observer
