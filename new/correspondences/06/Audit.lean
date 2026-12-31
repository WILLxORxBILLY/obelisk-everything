import Std
namespace Audit

-- Idempotent generators force zero commutator on an overlapping argument.
theorem overlap {V : Type} (m : V → V → V) (x y : V)
    (comm : ∀ a b, m a b = m b a) (diag : m x x = x)
    (pass : ∀ b, m x (m x b) = m x b) :
    m x (m y x) = m y (m x x) := by
  rw [diag, comm y x, pass]

-- Restricted multipliers match the product in all directions because the
-- quotient has a single remaining generator, whose repeated leg vanishes.
theorem extend {V : Type} (D : V → V → V → Bool) (H : V → Prop) (z : V)
    (zero : ∀ h, H h → ∀ y w, D h y w = false)
    (coset : ∀ x, ¬ H x → ∀ y w, D x y w = D z y w)
    (symm : ∀ x y w, D x y w = D y x w)
    (rep : ∀ w, D z z w = false) (x y w : V) : D x y w = false := by
  by_cases h : H x
  · exact zero x h y w
  rw [coset x h, symm z y]
  by_cases k : H y
  · exact zero y k z w
  rw [coset y k, rep]

-- If at least 7/16 pass and all lie in one hyperplane, the restriction
-- cannot be a nonzero degree-two polynomial on that hyperplane.
theorem hyperplane (n good : Nat) (pos : 0 < n)
    (many : 7*n ≤ 16*good) (nonzero : 8*good ≤ 3*n) : False := by omega

-- The four-axis count and the alternating-rank factor, cleared denominators.
theorem slice (bad wt : Nat) (bias : 9*4 + 6*6 ≤ wt) (dual : wt ≤ 8*bad) :
    9 ≤ bad := by omega

theorem vectorBound (n k m reject : Nat)
    (p : 9*n ≤ 16*k) (rankTwo : 3*k*m ≤ 4*reject) : 27*n*m ≤ 64*reject := by
  have h := Nat.mul_le_mul_right m p
  rw [Nat.mul_assoc, Nat.mul_assoc] at h
  rw [Nat.mul_assoc] at rankTwo ⊢
  omega

-- Mixed block rank arithmetic after the two Sylvester bounds.
theorem mixed (m n a b p q t d : Nat) (left : 2*p ≤ m+a)
    (right : 2*q ≤ n+b) (slots : m+n ≤ a+b+t)
    (sum : d+a+b ≤ p+q) : d ≤ t/2 := by omega

-- Identity of the decoded quantity and the receipt follows from an
-- injective stack. This statement does not assert that taps exist.
theorem receipt {X Y T P : Type} (data : X → Y) (tag : X → T) (answer : X → P)
    (inj : Function.Injective (fun v => (data v, tag v))) (x z : X)
    (s : data x = data z) (u : tag x = tag z) : answer x = answer z := by
  exact congrArg answer (inj (Prod.ext s u))

#print axioms overlap
#print axioms extend
#print axioms hyperplane
#print axioms slice
#print axioms vectorBound
#print axioms mixed
#print axioms receipt
end Audit

namespace Confidence

-- Passing an idempotence test calibrates the image even without a mixed test.
theorem childImage {V : Type} (M : V → V) (C : V → V → V → Bool)
    (g : V → V → Bool) (x a b : V)
    (slice : ∀ u v, C x u v = g (M u) v)
    (proj : ∀ u, M (M u) = M u)
    (mem : ∃ t, a = M t) : C x a b = g a b := by
  obtain ⟨t, rfl⟩ := mem
  rw [slice, proj]

theorem childKernel {V : Type} (M : V → V) (C : V → V → V → Bool)
    (g : V → V → Bool) (x u ux zero a b : V)
    (lin : C ux a b = (C u a b ^^ C x a b))
    (unit : C u a b = g a b)
    (slice : C x a b = g (M a) b)
    (z : g zero b = false) (mem : M a = zero) :
    C ux a b = g a b := by
  rw [lin, unit, slice, mem, z]
  cases g a b <;> rfl

-- Clear denominators for the cost contraction on an invalid restriction.
theorem potential (cost parent child : Nat) (half : 2*cost = parent)
    (survival : 16*child ≤ 7*parent) : cost + child ≤ parent := by omega

#print axioms childImage
#print axioms childKernel
#print axioms potential
end Confidence
