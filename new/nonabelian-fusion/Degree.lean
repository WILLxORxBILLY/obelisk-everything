import Mathlib.Tactic.Ring
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace FifthRoot
variable {K I : Type*} [Field K] {ω : K}

-- Comparing the all-active line with just one edge changed detects
-- each coordinate of a chart stabilizer even modulo common phase.
theorem faithful (prim : IsPrimitiveRoot ω 5) (m : I → Fin 5)
    (active scalar : K) (unit : active ≠ 0)
    (top : active = scalar)
    (oneVac : ∀ i, active * ω ^ (m i).val = scalar) : ∀ i, m i = 0 := by
  intro i
  apply Fin.ext
  apply prim.pow_inj (m i).isLt (show (0 : Fin 5).val < 5 from (0 : Fin 5).isLt)
  apply mul_left_cancel₀ unit
  rw [oneVac]
  exact top.symm.trans (by simp)

-- Equivariance of the first nonzero term and the divisor budget.
-- eps is the TARGET tangent exponent, 1 for upper tau and 4 for vacuum.
theorem local_order (prim : IsPrimitiveRoot ω 5) (eps k : ℕ)
    (choice : eps = 1 ∨ eps = 4) (pos : 0 < k)
    (equiv : ω ^ k = ω ^ eps) (budget : k - 1 < 2) :
    k = 1 ∧ eps = 1 := by
  have eq := prim.pow_inj (i := k) (j := eps) (by omega) (by omega) equiv
  omega

-- All zero orders measured upstairs, ordinary zeros counted separately.
theorem triangle (prim : IsPrimitiveRoot ω 5) (k eps : Fin 3 → ℕ)
    (choice : ∀ i, eps i = 1 ∨ eps i = 4) (pos : ∀ i, 0 < k i)
    (equiv : ∀ i, ω ^ k i = ω ^ eps i) (ordinary : ℕ) (l : ℝ)
    (positive : 0 < l)
    (degree : (k 0 : ℝ) + k 1 + k 2 - 3 + 5 * ordinary = 2 - 10*l) :
    (∀ i, k i = 1 ∧ eps i = 1) ∧ ordinary = 0 ∧ l = 1/5 := by
  have sum : k 0 + k 1 + k 2 + 5*ordinary < 5 := by
    have h : (k 0 : ℝ) + k 1 + k 2 + 5 * ordinary < 5 := by linarith
    exact_mod_cast h
  have h0 := pos 0
  have h1 := pos 1
  have h2 := pos 2
  have all (i : Fin 3) : k i = 1 ∧ eps i = 1 := by
    apply local_order prim _ _ (choice i) (pos i) (equiv i)
    have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases h with rfl | rfl | rfl <;> omega
  have no : ordinary = 0 := by omega
  refine ⟨all,no,?_⟩
  rw [(all 0).1, (all 1).1, (all 2).1, no] at degree
  simp only [Nat.cast_zero,Nat.cast_one] at degree
  linarith

-- Kernel tests for the averaged effective divisor's boundary coefficients.
theorem six (a b : ℝ) (x : 3*a-b=0) (y : -a+2*b=0) :
    a=0 ∧ b=0 := by constructor <;> linarith

theorem seven (a b : ℝ) (x : 3*a-b=0) (y : b=0) :
    a=0 ∧ b=0 := by constructor <;> linarith

theorem eight (a b c : ℝ) (x : 3*a-b=0) (y : 2*b-c=0) (z : a-2*b+2*c=0) :
    a=0 ∧ b=0 ∧ c=0 := by refine ⟨?_,?_,?_⟩ <;> linarith

theorem nine (a b c : ℝ) (x : 3*a-b=0) (y : 2*b-c=0) (z : a-b+c=0) :
    a=0 ∧ b=0 ∧ c=0 := by refine ⟨?_,?_,?_⟩ <;> linarith

#print axioms faithful
#print axioms local_order
#print axioms triangle
#print axioms six
#print axioms seven
#print axioms eight
#print axioms nine

-- Both four-point twists have distinct eigenvalues. Move to the second
-- fusion frame (r*x+b*y, b*x-r*y), with r=-phi, b^2=-phi.
private theorem axis {a b l x y : K} (ab : a ≠ b)
    (hx : a*x = l*x) (hy : b*y = l*y) : x = 0 ∨ y = 0 := by
  by_cases h : x = 0
  · exact .inl h
  right
  by_contra j
  exact ab ((mul_right_cancel₀ h hx).trans (mul_right_cancel₀ j hy).symm)

theorem no_line (r b a d l t x y : K) (hr : r ≠ 0) (hb : b ≠ 0)
    (hd : a ≠ d) (hx : a*x=l*x) (hy : d*y=l*y)
    (hu : a*(r*x+b*y)=t*(r*x+b*y)) (hv : d*(b*x-r*y)=t*(b*x-r*y)) :
    x=0 ∧ y=0 := by
  have hz := axis hd hu hv
  rcases axis hd hx hy with h | h
  · subst x
    simp only [mul_zero,zero_add,zero_sub,neg_eq_zero] at hz
    exact ⟨rfl,hz.elim (fun e => (mul_eq_zero.mp e).resolve_left hb)
                         (fun e => (mul_eq_zero.mp e).resolve_left hr)⟩
  · subst y
    simp only [mul_zero,add_zero,sub_zero] at hz
    exact ⟨hz.elim (fun e => (mul_eq_zero.mp e).resolve_left hr)
                   (fun e => (mul_eq_zero.mp e).resolve_left hb),rfl⟩

-- Orthogonality of the F columns for a diagonal Hermitian form.
-- Entries are c*r*b + d*conj(b)*(-r), r real and conj(b) = -b.
theorem opposite (r b c d : K) (hr : r ≠ 0) (hb : b ≠ 0)
    (orth : c*r*b + d*(-b)*(-r) = 0) : c+d=0 := by
  have hz : (c+d)*r*b = 0 := by
    rw [← orth]
    ring
  exact (mul_eq_zero.mp ((mul_eq_zero.mp hz).resolve_right hb)).resolve_right hr

#print axioms no_line
#print axioms opposite
end FifthRoot
