import Std
namespace EdgeFlow
-- Two endpoint indicators and two mutually exclusive action indicators.
def flow (p c a b : Bool) := xor (p && a) (c && b)
theorem factor (p c a b : Bool) (states : (p && c) = false)
    (events : (a && b) = false) :
    ((xor p b) && (xor c a)) = flow p c a b := by
  cases p <;> cases c <;> cases a <;> cases b <;> simp_all [flow]

-- The child's descendant cut toggles on precisely that edge.
theorem cut (inside beforeParent beforeChild push pop : Bool)
    (states : (beforeParent && beforeChild) = false)
    (events : (push && pop) = false) :
    xor inside ((xor beforeParent pop) && (xor beforeChild push)) =
    xor inside (flow beforeParent beforeChild push pop) := by
  rw [factor _ _ _ _ states events]

-- Recover every edge coefficient from the pop column and idle column.
variable {V : Type} (root : V)
def transfer (w : V → Bool) (x : V) (pop : Bool) := w x && pop
theorem independent (w : V → Bool) (atRoot : w root = false)
    (s : V → Bool) (u : Bool → Bool)
    (separable : ∀ x b, transfer w x b = xor (s x) (u b)) :
    ∀ x, w x = false := by
  intro x
  have a := separable root false
  have b := separable root true
  have c := separable x false
  have d := separable x true
  simp only [transfer,atRoot] at a b c d
  revert a b c d
  generalize s root = p; generalize s x = q
  generalize u false = i; generalize u true = j
  generalize w x = k
  cases p <;> cases q <;> cases i <;> cases j <;> cases k <;> decide
end EdgeFlow
#print axioms EdgeFlow.factor
#print axioms EdgeFlow.cut
#print axioms EdgeFlow.independent
