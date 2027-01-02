import Trace0
import Trace1
import Trace2
import Trace3
import Basis

namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 120000

attribute [local irreducible] move safe report pick route
def runSteps (k r : Bool) (x : Sites) : Nat → Sites
  | 0 => x
  | n+1 => runSteps k r (move k r x) n
theorem add (k r : Bool) (x : Sites) (n m : Nat) :
    runSteps k r x (n+m) = runSteps k r (runSteps k r x n) m := by
  induction n generalizing x with
  | zero => rw [Nat.zero_add];rfl
  | succ n ih => rw [Nat.succ_add];exact ih (move k r x)

theorem pathFacts (k r e : Bool) (x : Sites) (p : List Sites)
    (t : verifies k r e x p = true) :
    (∀ n, n < p.length → safe k r e (runSteps k r x n) = true) ∧
    (∀ y, p.getLast? = some y → runSteps k r x p.length = y) ∧
    (p.any (report e) = true → ∃ n, n ≤ p.length ∧ report e (runSteps k r x n) = true) := by
  induction p generalizing x with
  | nil =>
    refine ⟨by simp,by simp,?_⟩
    intro h;contradiction
  | cons y p ih =>
    simp only [verifies,Bool.and_eq_true,decide_eq_true_eq] at t
    obtain ⟨⟨s,rfl⟩,h⟩ := t
    obtain ⟨a,b,c⟩ := ih _ h
    refine ⟨?_,?_,?_⟩
    · intro n hn
      cases n with
      | zero => exact s
      | succ n => exact a n (Nat.lt_of_succ_lt_succ hn)
    · intro y j
      cases p with
      | nil => exact Option.some.inj j
      | cons z zs => exact b y j
    · rw [List.any_cons,Bool.or_eq_true]
      rintro (v|v)
      · exact ⟨1,Nat.succ_le_succ (Nat.zero_le _),v⟩
      · obtain ⟨m,d,w⟩ := c v
        exact ⟨m+1,Nat.succ_le_succ d,w⟩

