import Obelisk.Recovery
import Mathlib.Data.Fintype.Prod
namespace Sharp
abbrev P := Bool × Bool
def a : P := (true,false)
def b : P := (false,true)
def c : P := (true,true)
def cmp (u x : P) := (u.1 && x.2) ^^ (u.2 && x.1)
def t (u x : P) : P := if cmp u x then (u.1 ^^ x.1,u.2 ^^ x.2) else x
def menu (flag : Bool) (u : P) := u == a || u == b || (flag && u == c)
def closed (f : Bool) := ∀ u v : P, menu f u = true → menu f v = true → menu f (t v u) = true
instance (f : Bool) : Decidable (closed f) := by unfold closed; infer_instance
theorem exactMenu : ∀ f : Bool, closed f ↔ f = true := by decide
theorem composite : ∀ x : P, t b (t a (t b x)) = t c x := by decide
theorem sameOutcome : ∀ u v x : P, t v (t u x) = t (t v u) (t v x) := by decide
def fire (u v x : P) := cmp u x || cmp v (t u x)
theorem invariant : ∀ u v x : P, fire u v x = fire v (t v u) x := by decide
theorem difference : cmp c c = false ∧ fire b a c = true := by decide

-- Retraction through a countable memory. At c the chart is the identity.
def enter (x : P) (n : Nat) := if x == c then n else n+1
def leave (x : P) (n : Nat) := if x == c then n else n.pred
theorem split (x : P) (n : Nat) : leave x (enter x n) = n := by
  unfold leave enter
  split <;> rfl
def step (u x : P) (n : Nat) := if cmp u x then enter (t u x) (leave x n) else n
def pair (u v x : P) (n : Nat) := step v (t u x) (step u x n)
theorem normal (u v x : P) (n : Nat) :
    pair u v x n = if fire u v x then enter (t v (t u x)) (leave x n) else n := by
  cases e : cmp u x <;> cases d : cmp v (t u x) <;>
    simp only [pair,step,fire,e,d,Bool.false_eq_true,ite_false,ite_true,
      Bool.false_or,Bool.true_or,split]
  · rw [show t u x = x by simp [t,e]]
  · have idle (i j : P) (h : cmp i j = false) : t i j = j := by simp [t,h]
    rw [idle _ _ d]
theorem everyCrossing (u v x : P) (n : Nat) :
    pair u v x n = pair v (t v u) x n := by
  rw [normal, normal, invariant, sameOutcome]
theorem oneFusion (x : P) (n : Nat) :
    step b (t a (t b x)) (pair b a x n) = step c x n := by
  rcases x with ⟨i,j⟩
  cases i <;> cases j <;> rfl
theorem retained : t b (t b a) = a ∧ pair b b a 0 ≠ 0 := by decide
#print axioms exactMenu
#print axioms composite
#print axioms sameOutcome
#print axioms invariant
#print axioms difference
#print axioms everyCrossing
#print axioms oneFusion
#print axioms retained
end Sharp
