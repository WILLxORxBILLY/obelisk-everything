import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace ParityGrid
set_option autoImplicit false
variable {K : Type} [Field K]

def Word : Nat → Type
| 0 => Unit
| n+1 => Bool × Word n

instance wordFinite : (n : Nat) → Fintype (Word n)
| 0 => inferInstanceAs (Fintype Unit)
| n+1 =>
  letI := wordFinite n
  inferInstanceAs (Fintype (Bool × Word n))

def dot : (n : Nat) → Word n → Word n → Nat
| 0,_,_ => 0
| n+1,(b,x),(c,y) => (if b && c then 1 else 0) + dot n x y

def applyGrid (w : K) (n : Nat) (f : Word n → K) (x : Word n) :=
  ∑ y : Word n, w ^ dot n x y * f y

theorem split (w : K) (n : Nat) (f : Word (n+1) → K) (b : Bool) (x : Word n) :
    applyGrid w (n+1) f (b,x) =
      applyGrid w n (fun y => f (false,y)) x +
      (if b then w else 1) * applyGrid w n (fun y => f (true,y)) x := by
  unfold applyGrid
  change (∑ p : Bool × Word n, w ^ dot (n+1) (b,x) p * f p) = _
  rw [Fintype.sum_prod_type, Fintype.sum_bool, add_comm, Finset.mul_sum]
  cases b <;> simp [dot,pow_add,mul_assoc]

theorem gridKernel (w : K) (hw : w ≠ 1) (n : Nat) (f : Word n → K)
    (h : ∀ x, applyGrid w n f x = 0) : ∀ y, f y = 0 := by
  induction n with
  | zero =>
    intro y
    have a := h ()
    unfold applyGrid at a
    change (∑ t : Unit, w ^ dot 0 () t * f t) = 0 at a
    rw [Fintype.sum_unique] at a
    change Unit at y
    cases y
    simpa [dot] using a
  | succ n ih =>
    have both (x : Word n) :
        applyGrid w n (fun y => f (false,y)) x = 0 ∧
        applyGrid w n (fun y => f (true,y)) x = 0 := by
      have a := h (false,x)
      have b := h (true,x)
      rw [split] at a b
      simp only [Bool.false_eq_true,↓reduceIte, one_mul] at a b
      have c := add_left_cancel (b.trans a.symm)
      have d := (mul_eq_zero.mp (show (w - 1) * applyGrid w n (fun y => f (true,y)) x = 0 by
        rw [sub_mul, one_mul, c, sub_self])).resolve_left (sub_ne_zero.mpr hw)
      rw [d, add_zero] at a
      exact ⟨a,d⟩
    rintro ⟨b,y⟩
    cases b
    · exact ih (fun t => f (false,t)) (fun x => (both x).1) y
    · exact ih (fun t => f (true,t)) (fun x => (both x).2) y

#print axioms split
#print axioms gridKernel
end ParityGrid
