import Std

set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace Substrate46

-- Only association, a unit and one central nontrivial sign. No inverses required.
structure Product (M : Type) where
  mul : M → M → M
  one : M
  sign : M
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  left : ∀ a, mul one a = a
  right : ∀ a, mul a one = a
  sign_sq : mul sign sign = one
  central : ∀ a, mul a sign = mul sign a
  distinct : sign ≠ one

namespace Product
variable {M : Type} (p : Product M)
local infixl:70 " •ₘ " => p.mul

theorem hitSquare {x y : M} (xx : x •ₘ x = p.one) (yy : y •ₘ y = p.one)
    (yx : y •ₘ x = p.sign •ₘ (x •ₘ y)) :
    (x •ₘ y) •ₘ (x •ₘ y) = p.sign := by
  rw [p.assoc, ← p.assoc y x y, yx, p.assoc p.sign, p.assoc x y, yy, p.right,
      ← p.assoc, p.central, p.assoc, xx, p.right]

theorem factorSquare {k z : M} (comm : z •ₘ k = k •ₘ z) :
    (k •ₘ z) •ₘ (k •ₘ z) = (k •ₘ k) •ₘ (z •ₘ z) := by
  rw [p.assoc k z, ← p.assoc z k, comm, p.assoc k z, ← p.assoc k k]

-- The sum representative must square to +1 for the fourth-root conclusion.
theorem root_iff {x y z k : M} (xx : x •ₘ x = p.one) (yy : y •ₘ y = p.one)
    (yx : y •ₘ x = p.sign •ₘ (x •ₘ y))
    (fac : x •ₘ y = k •ₘ z) (comm : z •ₘ k = k •ₘ z) :
    k •ₘ k = p.sign ↔ z •ₘ z = p.one := by
  have h := p.hitSquare xx yy yx
  rw [fac, p.factorSquare comm] at h
  constructor
  · intro hk
    rw [hk] at h
    have h' := congrArg (fun u => p.sign •ₘ u) h
    rw [← p.assoc, p.sign_sq, p.left] at h'
    exact h'
  · intro hz
    rwa [hz, p.right] at h

theorem noSignOnly {z k : M} (kk : k •ₘ k = p.sign)
    (hz : z = p.one ∨ z = p.sign) : k ≠ z := by
  intro h
  rcases hz with e | e
  · rw [h, e, p.left] at kk
    exact p.distinct kk.symm
  · rw [h, e, p.sign_sq] at kk
    exact p.distinct kk.symm

theorem fourPhases {k : M} (kk : k •ₘ k = p.sign) :
    k ≠ p.one ∧ k ≠ p.sign ∧ p.sign •ₘ k ≠ p.one ∧ p.sign •ₘ k ≠ p.sign ∧
    k ≠ p.sign •ₘ k ∧ p.one ≠ p.sign := by
  have neg : (p.sign •ₘ k) •ₘ (p.sign •ₘ k) = p.sign := by
    rw [p.factorSquare (p.central k), p.sign_sq, p.left, kk]
  refine ⟨p.noSignOnly kk (.inl rfl), p.noSignOnly kk (.inr rfl),
    p.noSignOnly neg (.inl rfl), p.noSignOnly neg (.inr rfl), ?_, p.distinct.symm⟩
  intro e
  have h := congrArg (fun a => a •ₘ k) e
  rw [p.assoc, kk, p.sign_sq] at h
  exact p.distinct h

end Product

-- Any target with no 3-torsion suffices. No field needed.
theorem tritObstruction {A B : Type} (zeroA : A) (zeroB : B)
    (plus : A → A → A) (add : B → B → B)
    (torsion : ∀ x, plus (plus x x) x = zeroA)
    (free : ∀ y, add (add y y) y = zeroB → y = zeroB)
    (f : A → B) (zero : f zeroA = zeroB)
    (linear : ∀ x y, f (plus x y) = add (f x) (f y)) :
    ∀ x, f x = zeroB := by
  intro x
  apply free
  rw [← linear, ← linear, torsion, zero]

theorem fromMixer {A B : Type} (zeroA : A) (zeroB : B)
    (plus : A → A → A) (sub : A → A → A) (add : B → B → B) (diff : B → B → B)
    (torsion : ∀ x, plus (plus x x) x = zeroA)
    (free : ∀ y, add (add y y) y = zeroB → y = zeroB)
    (f : A → B) (zero : f zeroA = zeroB)
    (lift : ∀ x y, (f (plus x y), f (sub x y)) =
      (add (f x) (f y), diff (f x) (f y))) :
    ∀ x, f x = zeroB :=
  tritObstruction zeroA zeroB plus add torsion free f zero
    (fun x y => congrArg Prod.fst (lift x y))

theorem sq (n : Int) : 0 ≤ n*n := by
  by_cases h : 0 ≤ n
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -n := by omega
    have h2 := Int.mul_nonneg hn hn
    rw [Int.neg_mul, Int.mul_neg, Int.neg_neg] at h2
    exact h2

-- Scaled Gram matrix with 4 on the diagonal and -3 at every other entry.
def qPair (x y : Int) := 4*x*x + 4*y*y - 6*x*y
def qTriple (x y z : Int) := 4*x*x + 4*y*y + 4*z*z - 6*x*y - 6*y*z - 6*z*x

theorem pair_positive (x y : Int) : x*x + y*y ≤ qPair x y := by
  have h : qPair x y = x*x + y*y + 3*((x-y)*(x-y)) := by unfold qPair; grind
  rw [h]
  have h' := sq (x-y)
  omega

theorem triple_fails : qTriple 1 1 1 = -6 := by decide

-- Three definite relative signs have a common orientation iff their cycle closes.
theorem triangle (a b c : Bool) :
    (∃ x y z : Bool, a = (x ^^ y) ∧ b = (y ^^ z) ∧ c = (z ^^ x)) ↔
    (a ^^ b ^^ c) = false := by
  constructor
  · rintro ⟨x,y,z,rfl,rfl,rfl⟩
    cases x <;> cases y <;> cases z <;> decide
  · intro h
    refine ⟨false,a,c,?_,?_,?_⟩ <;> cases a <;> cases b <;> cases c <;> simp_all

end Substrate46

#print axioms Substrate46.Product.hitSquare
#print axioms Substrate46.Product.factorSquare
#print axioms Substrate46.Product.root_iff
#print axioms Substrate46.Product.noSignOnly
#print axioms Substrate46.Product.fourPhases
#print axioms Substrate46.tritObstruction
#print axioms Substrate46.fromMixer
#print axioms Substrate46.sq
#print axioms Substrate46.pair_positive
#print axioms Substrate46.triple_fails
#print axioms Substrate46.triangle
