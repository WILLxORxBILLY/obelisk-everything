import Mathlib
import Triad

/-!
In any group realization of the active products, the two signs over
every meaning differ by a single common factor. The table determines
all squares. No values on inactive pairs need to be preserved.
-/
set_option autoImplicit false
namespace ForcedSquares
open Triad

variable {G : Type*} [Group G] {t : Table} {f : V → G}

def Preserves (t : Table) (f : V → G) : Prop :=
  ∀ x y, Active x y → f (mul t x y) = f x * f y

def delta (f : V → G) (x : V) := (f x)⁻¹ * f (flip x)
def sign (f : V → G) := delta f x0

theorem active_witness (x : V) : Active (false,cycle x.2) x :=
  (show ∀ i : M, cycle i ≠ i by decide +kernel) x.2

theorem move_flip (t : Table) (x y : V) (a : Active x y) :
    mul t (flip x) y = mul t x (flip y) := by
  have left : Active (flip x) y := a
  have right : Active x (flip y) := a
  rw [mul,mul,ite_eq_left left,ite_eq_left right]
  change ((!x.1) ^^ y.1 ^^ bit t x.2 y.2,third x.2 y.2) =
    (x.1 ^^ (!y.1) ^^ bit t x.2 y.2,third x.2 y.2)
  cases x.1 <;> cases y.1 <;> rfl

variable (h : Preserves t f)
include h

theorem compare_ratios (x y : V) (a : Active x y) :
    delta f x = f (flip y) * (f y)⁻¹ := by
  have eq : f (flip x) * f y = f x * f (flip y) := by
    rw [← h (flip x) y a,← h x (flip y) a,move_flip t x y a]
  apply mul_right_cancel (b := f y)
  rw [delta,mul_assoc,eq,inv_mul_cancel_left,inv_mul_cancel_right]

/-- There is a third meaning distinct from each of any two labels. -/
theorem common (x : V) : delta f x = sign f := by
  have third_label : ∀ i j : M, ∃ k : M, i ≠ k ∧ j ≠ k := by
    intro i j
    cases i <;> cases j <;> first | exact ⟨.X,by decide⟩ | exact ⟨.Y,by decide⟩ | exact ⟨.Z,by decide⟩
  obtain ⟨k,ax,az⟩ := third_label x.2 x0.2
  exact (compare_ratios h x (false,k) ax).trans (compare_ratios h x0 (false,k) az).symm

theorem flip_right (x : V) : f (flip x) = f x * sign f := by
  rw [← common h x,delta,mul_inv_cancel_left]

theorem flip_left (x : V) : f (flip x) = sign f * f x := by
  have eq := compare_ratios h _ _ (active_witness x)
  rw [common h] at eq
  rw [eq,inv_mul_cancel_right]

theorem commutes (x : V) : Commute (sign f) (f x) :=
  (flip_left h x).symm.trans (flip_right h x)

theorem sign_sq : sign f ^ 2 = 1 := by
  have eq : flip (flip x0) = x0 := rfl
  apply mul_left_cancel (a := f x0)
  rw [pow_two,← mul_assoc,← flip_right h,← flip_right h,eq,mul_one]

theorem nontrivial (inj : Function.Injective f) : sign f ≠ 1 := by
  intro eq
  have bad := flip_right h x0
  rw [eq,mul_one] at bad
  exact (show flip x0 ≠ x0 by decide) (inj bad)

theorem exchange (x y : V) (a : Active x y) :
    f y * f x = sign f * (f x * f y) := by
  rw [← h y x a.symm,(order_sign t x y a).1,flip_left h,h x y a]

/-- Applying the right turn twice reads the square of its actor. -/
theorem square (x : V) : (f x)^2 = if axisBit t x.2 then sign f else 1 := by
  let y : V := (false,cycle x.2)
  have a : Active y x := active_witness x
  have eq := twice t x y a
  unfold R at eq
  apply mul_left_cancel (a := f y)
  rw [pow_two,← mul_assoc,← h y x a,← h _ _ (active_output t y x a).2,eq]
  cases axisBit t x.2 <;> simp [flip_right h]

theorem forced : ∃ z : G, z^2 = 1 ∧
    (∀ x, Commute z (f x)) ∧ (∀ x, f (flip x) = z * f x) ∧
    (∀ x, (f x)^2 = if axisBit t x.2 then z else 1) ∧
    (Function.Injective f → z ≠ 1) :=
  ⟨sign f,sign_sq h,commutes h,flip_left h,square h,nontrivial h⟩

#print axioms compare_ratios
#print axioms common
#print axioms sign_sq
#print axioms exchange
#print axioms square
#print axioms forced
end ForcedSquares
