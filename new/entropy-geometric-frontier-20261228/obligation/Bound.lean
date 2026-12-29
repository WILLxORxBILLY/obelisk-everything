import Mathlib.NumberTheory.NumberField.House
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Root-of-unity obstruction. The two roots can be taken in a common
cyclotomic field. No restriction is placed on the period. -/
set_option autoImplicit false
open NumberField
namespace Obstruction
variable {K : Type} [Field K] [NumberField K]

theorem small (u x : K) (m : ℕ) (hm : 2 < m) (n : ℕ) (hn : 0 < n)
    (root : u^n = 1) (int : IsIntegral ℤ x) (eq : m * x = u - 1) : x = 0 := by
  by_contra h
  obtain ⟨s,hs⟩ := exists_conjugate_one_le_norm (K := K)
    (α := ⟨x,int⟩) (by intro e; apply h; exact congrArg (fun a : 𝓞 K => (a : K)) e)
  change 1 ≤ ‖s x‖ at hs
  have hr : ‖s u‖ = 1 :=
    Complex.norm_eq_one_of_pow_eq_one (by rw [← map_pow,root,map_one]) hn.ne'
  have q := congrArg s eq
  rw [map_mul,map_natCast,map_sub,map_one] at q
  have bound : (m : ℝ) * ‖s x‖ ≤ 2 := by
    calc
      _ = ‖(m : ℂ) * s x‖ := by rw [norm_mul,Complex.norm_natCast]
      _ = ‖s u - 1‖ := by rw [q]
      _ ≤ ‖s u‖ + ‖(1:ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [hr,norm_one]; norm_num
  have hm' : (2 : ℝ) < m := by exact_mod_cast hm
  nlinarith

variable (z w : K) (n : ℕ) (hn : 0 < n) (rz : z^n = 1) (rw' : w^n = 1)
    (iz : IsIntegral ℤ z) (iw : IsIntegral ℤ w)
include hn rz rw' iz iw

/-- One translated four-set with phases 1,1,1,z. -/
theorem four (eq : w*(3+z) = 1+3*z) : z^2 = 1 := by
  have k := small (w*z) (z-w) 3 (by decide) n hn
    (by rw [mul_pow,rw',rz,one_mul]) (iz.sub iw) (by
      push_cast
      linear_combination -eq)
  rw [← sub_eq_zero.mp k] at eq
  linear_combination eq

/-- One translated three-set with phases 1,1,z. -/
theorem shape (eq : w*(2+z) = 1+2*z) : z^2 = 1 ∨ z^3 = 1 := by
  have k := small ((w*z)^2) ((z-w)*((z-w)+1)) 4 (by decide) n hn
    (by rw [← pow_mul,Nat.mul_comm,pow_mul,mul_pow,rw',rz,one_mul,one_pow])
    ((iz.sub iw).mul ((iz.sub iw).add isIntegral_one)) (by
      push_cast
      linear_combination -(2*(z-w)+1+w*z)*eq)
  rcases mul_eq_zero.mp k with k|k
  · rw [← sub_eq_zero.mp k] at eq
    have e : z^2 = 1 := by linear_combination eq
    exact Or.inl e
  · have e : z^3 = 1 := by
      linear_combination (z-1)*eq + (z-1)*(2+z)*k
    exact Or.inr e

theorem three (eq : w*(2+z) = 1+2*z) : z^6 = 1 := by
  rcases shape z w n hn rz rw' iz iw eq with e|e
  · rw [show 6=2*3 by decide,pow_mul,e,one_pow]
  · rw [show 6=3*2 by decide,pow_mul,e,one_pow]

#print axioms shape
#print axioms small
#print axioms four
#print axioms three
end Obstruction
