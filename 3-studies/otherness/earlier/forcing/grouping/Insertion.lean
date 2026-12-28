import Interchange

/-!
A comparison may be neutral under insertion of an identical copy at
either end of the second input. With one-sided splitting these restricted
tests already imply the entire second split law.
-/
namespace Obelisk.Grouping.Interchange
variable {X M : Type*} [Mul X] [Monoid M] {K : X → X → M}

/-- Once comparisons in reverse order are mutual inverses, left
splitting gives right splitting with the factors initially reversed.
Interchange removes the reversal without any ambient cancellation. -/
theorem split_of_reverse (self : ∀ a, K a a = 1)
    (left : ∀ a b c, K (a*b) c = K a c * K b c)
    (inv : ∀ a b, K a b * K b a = 1) : Split K := by
  have unit (a b : X) : IsUnit (K a b) :=
    isUnit_iff_exists.mpr ⟨K b a,inv a b,inv b a⟩
  have rev (a b c : X) : K a (b*c) = K a c * K a b := by
    apply (unit (b*c) a).mul_right_cancel
    rw [inv,left,mul_assoc,← mul_assoc (K a b),inv,one_mul,inv]
  have swap (a b c d : X) : K a c * K b d = K b d * K a c := by
    have eq := left a b (c*d)
    rw [rev,rev,rev,left,left] at eq
    apply (unit a d).mul_left_cancel
    apply (unit b c).mul_right_cancel
    simpa only [mul_assoc] using eq.symm
  exact ⟨self,left,fun a b c => (rev a b c).trans (swap a a c b)⟩

theorem insertion_iff :
    Split K ↔ (∀ a, K a a = 1) ∧
      (∀ a b c, K (a*b) c = K a c * K b c) ∧
      (∀ a b, K a (a*b) = K a b) ∧ (∀ a b, K a (b*a) = K a b) := by
  constructor
  · intro h
    exact ⟨h.self,h.left,fun a b => by rw [h.right,h.self,one_mul],
      fun a b => by rw [h.right,h.self,mul_one]⟩
  · rintro ⟨self,left,front,back⟩
    apply split_of_reverse self left
    intro a b
    have fold := left a b (a*b)
    rw [self,front,back b a] at fold
    exact fold.symm

end Obelisk.Grouping.Interchange
#print axioms Obelisk.Grouping.Interchange.split_of_reverse
#print axioms Obelisk.Grouping.Interchange.insertion_iff
