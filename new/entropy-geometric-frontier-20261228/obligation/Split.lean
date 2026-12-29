import Bound
import Mathlib.Data.Fintype.Pigeonhole

/-! Local calculations at a single Fourier frequency. The integer six is
    independent of the number of ticks and the choice of frequency. -/
set_option autoImplicit false
namespace Obstruction
open NumberField

/-- Compare the three squared singleton moduli, three pair moduli and
    one triple modulus. A,B,C are changes in twice the scalar products
    with the fixed mask. The conclusion is the change of diagonal sum. -/
theorem diagonal (a b c x y z A B C : ℝ)
    (sa : a-A=0) (sb : b-B=0) (sc : c-C=0)
    (ab : a+b+x=0) (ac : a+c+y=0) (bc : b+c+z=0)
    (tri : a+b+c+x+y+z-A-B-C=0) : a+b+c=0 := by
  linarith

/-- Alternative argument with quartets. Subtract the six squared pair moduli from the squared quartet
    modulus. The inputs represent changes of the four diagonal entries
    and twice the real parts of the six off-diagonal entries. -/
theorem quartet (a b c d x y z p q r : ℝ)
    (ab : a+b+x = 0) (ac : a+c+y = 0) (ad : a+d+z = 0)
    (bc : b+c+p = 0) (bd : b+d+q = 0) (cd : c+d+r = 0)
    (t : a+b+c+d+x+y+z+p+q+r = 0) : a+b+c+d = 0 := by
  linarith

variable {K : Type} [Field K] [NumberField K]
/-- Two phases p,q. Take b here equal to twice the original mask
    coefficient minus 3(p+q), x = p-q. The equations are the rotations
    for mixed and homogeneous triples respectively. -/
theorem off_center (b x u v : K) (n : ℕ) (hn : 0 < n)
    (ru : u^n = 1) (rv : v^n = 1)
    (iu : IsIntegral ℤ u) (iv : IsIntegral ℤ v) (nz : b-x ≠ 0)
    (one : u*(b-x) = b+x) (triple : v*(b-3*x) = b+3*x) :
    u^6 = 1 ∧ v^6 = 1 := by
  have e : -v*(2+(-u)) = 1+2*(-u) := by
    apply mul_right_cancel₀ nz
    linear_combination (v+2)*one - triple
  have power (a : K) (ha : a^n = 1) : (-a)^(2*n) = 1 := by
    rw [pow_mul,neg_sq,← pow_mul,Nat.mul_comm,pow_mul,ha,one_pow]
  have h := three (-u) (-v) (2*n) (by omega) (power u ru) (power v rv) iu.neg iv.neg e
  rw [show 6=2*3 by decide,pow_mul,neg_sq,← pow_mul] at h
  have r := three v u n hn rv ru iv iu (by linear_combination e)
  exact ⟨h,r⟩

omit [NumberField K] in
/-- For unit phases relative to 1, preservation of a pair distance
    under a common translation means the ratio is the old ratio or
    its inverse. Applying this to the three pairs on a binary plane
    leaves at most four values. -/
theorem rectangle (x y z : K) (x0 : x ≠ 0) (hn : y ≠ 0)
    (a : z = x*y ∨ z*y = x)
    (b : z = y*x ∨ z*x = y)
    (c : z*y = x ∨ z*x = y) :
    x^2 = 1 ∨ y^2 = 1 ∨ x^2 = y^2 := by
  rcases c with h|h
  · rcases b with t|t
    · right;left
      apply mul_right_cancel₀ x0
      rw [t] at h
      linear_combination h
    · right;right
      linear_combination y*t - x*h
  · rcases a with t|t
    · left
      apply mul_right_cancel₀ hn
      rw [t] at h
      linear_combination h
    · right;right
      linear_combination y*h - x*t

/-- At most six distinct rotations can be fixed by the sixth power
    of their own shifts. The integer equation expresses divisibility
    by the primitive period. -/
theorem capacity {A : Type} [Fintype A] (P : ℕ) (s : A → ℕ)
    (short : ∀ a, s a < P) (inj : Function.Injective s)
    (six : ∀ a, P ∣ 6*s a) : Fintype.card A ≤ 6 := by
  choose d eq using six
  have bound (a : A) : d a < 6 := by
    have h : 6*s a < P*6 := by rw [Nat.mul_comm P]; have := short a; omega
    rw [eq] at h
    exact Nat.lt_of_mul_lt_mul_left h
  let f (a : A) : Fin 6 := ⟨d a,bound a⟩
  have h : Function.Injective f := by
    intro a b e
    apply inj
    have t : d a = d b := congrArg Fin.val e
    have v := eq a
    rw [t,← eq b] at v
    omega
  simpa using Fintype.card_le_of_injective _ h

#print axioms diagonal
#print axioms quartet
#print axioms off_center
#print axioms rectangle
#print axioms capacity
end Obstruction
