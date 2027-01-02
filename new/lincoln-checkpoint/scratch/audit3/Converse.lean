/- Converse.lean -- audit 3. Uses the author's own `Tab` rules and `target_turned` (Keeper.lean, unchanged copy).
If the actor squares to -1, then "leave it plus the actor" IS a product-keeping turn that carries the target onto the trace.
With `square_forced` (AuditKeeper.lean): the trace is the target moved by a product-keeping map EXACTLY when the actor squares to -1.
So K7's premise is the sign rule in other words. -/
import Keeper
open Keeper Keeper.Tab
variable {R : Type} [Tab R]
theorem halves (a : R) (sq : a * a = -one) : (one + -a) * (one + a) = one + one := by
  rw [mul_add, mul_one, add_mul, one_mul, neg_mul, sq, neg_neg]
  rw [show one + -a + (a + one) = (one + one) + (a + -a) by ac_rfl, add_neg, add_zero]
/-- twice the turn, as a map -/
def tw (a y : R) : R := (one + a) * y * (one + -a)
theorem turn_keeps_products (a : R) (sq : a * a = -one) (y z : R) : tw a y * tw a z = tw a (y * z) + tw a (y * z) := by
  have h : tw a y * tw a z = (one + a) * (y * (((one + -a) * (one + a)) * (z * (one + -a)))) := by simp only [tw, mul_assoc]
  have k : tw a (y * z) = (one + a) * (y * (z * (one + -a))) := by simp only [tw, mul_assoc]
  rw [h, k, halves a sq, add_mul one one, one_mul, mul_add y, mul_add (one + a)]
theorem sign_rule_gives_premise (a x : R) (sq : a * a = -one) (o : x * a = -(a * x)) :
    tw a x = a * x + a * x ∧ ∀ y z, tw a y * tw a z = tw a (y * z) + tw a (y * z) := ⟨target_turned a x sq o, turn_keeps_products a sq⟩
#print axioms sign_rule_gives_premise
