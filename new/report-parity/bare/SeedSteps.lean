import Bonus

/-! Elementary moves with a fixed actor. The witness equations for
the products of three different meanings include the silent result. -/
namespace SeedSteps
open Bonus TwoIsForced TwoIsForced.Reading SeedActors
set_option autoImplicit false
variable {R : Reading} {i j k p q c : R.S} {m₁ m₂ : M}

def value (R : Reading) (a : S) := R.say (rep a)

theorem meaning (R : Reading) (a : S) : R.m (value R a) = read.m a :=
  (R.say_mean _ (legal a)).trans
    ((read.say_mean _ (legal a)).symm.trans (congrArg read.m (represented a)))

theorem output (a : R.m i = m₁) (b : R.m j = m₂) (o : m₁ ≠ m₂) :
    R.m (R.op i j) = third m₁ m₂ := by
  rw [R.m_op _ _ (by rw [a,b]; exact o),a,b]

theorem exchange (h : By R c) (a : R.m i = m₁) (b : R.m j = m₂)
    (o : m₁ ≠ m₂) (e : R.op i j = k) (s : R.turn c i = p) (t : R.turn c j = q) :
    R.op p q = R.turn c k := by
  rw [← s,← t,← e]
  exact (h i j (by rw [a,b]; exact o)).symm

theorem act (a : R.m i = m₁) (b : R.m c = m₂) (o : m₁ ≠ m₂) (e : R.op i c = k) :
    R.turn c i = k := by
  rw [turn,if_neg (by rw [a,b]; exact o),e]

theorem hold (a : R.m i = m₁) (b : R.m c = m₁) : R.turn c i = i :=
  if_pos (a.trans b.symm)

theorem adjust {A : Type} (f : A → A → A) {i j k u v w : A}
    (e : f i j = k) (a : i = u) (b : j = v) (d : k = w) : f u v = w := by
  rw [← a,← b,e,d]

#print axioms meaning
#print axioms output
#print axioms exchange
#print axioms act
#print axioms hold
#print axioms adjust
end SeedSteps
