import SourceClass

/-! Start with a strict run and no selector at all. A single return of the live state plus prediction from the endpoint recovers the replacement choice. Branches are allowed to come from any implementation. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

abbrev Stream := Nat → State

def Strict (x : Stream) := ∀ n, ∃ d, x (n+1) = go (x n) d
def nextLabel (x : Stream) (n : Nat) := (x (n+1)).2
def endpoint (x : Stream) (n : Nat) := (x n).1
def Predicts (x : Stream) := Recovers (endpoint x) (nextLabel x)
def Back (x : Stream) := ∃ p, x (p+1) = x 0

variable {x : Stream} {s : Key}

theorem future (t : Strict x) (h : Predicts x) {i j : Nat}
    (e : endpoint x i = endpoint x j) : ∀ k, x (i+(k+1)) = x (j+(k+1)) := by
  have step (m n : Nat) (eq : endpoint x m = endpoint x n) : x (m+1) = x (n+1) := by
    obtain ⟨d,q⟩ := t m
    obtain ⟨b,w⟩ := t n
    have y := criterion.mp h _ _ eq
    unfold nextLabel at y
    rw [q,w] at y ⊢
    change issue (x m) d = issue (x n) b at y
    unfold endpoint at eq
    apply Prod.ext _ y
    change gmul (mark (issue (x m) d)) (x m).1 = gmul (mark (issue (x n) b)) (x n).1
    rw [y,eq]
  intro k
  induction k with
  | zero => exact step _ _ e
  | succ k ih => exact step _ _ (congrArg Prod.fst ih)

theorem retained (t : Strict x) (h : Predicts x) (a : Back x) :
    Recovers (endpoint x) x := by
  obtain ⟨p,b⟩ := a
  have shift (i : Nat) : x (i+(p+1)) = x i := by
    cases i with
    | zero => simpa using b
    | succ i =>
      rw [Nat.add_comm]
      exact (future t h (i := p+1) (j := 0) (congrArg Prod.fst b) i).trans (by simp)
  exact criterion.mpr fun i j e => (shift i).symm.trans ((future t h e p).trans (shift j))

theorem synthesize (t : Strict x) (h : Predicts x) (a : Back x) :
    ∃ r : Rule, ∀ n, x (n+1) = tick r (x n) := by
  classical
  let test (g : G) := ∃ n, endpoint x n = g ∧ x (n+1) = go (x n) true
  let r : Rule := fun g => decide (test g)
  refine ⟨r,fun n => ?_⟩
  have e : r (x n).1 = true ↔ test (x n).1 := decide_eq_true_iff
  unfold tick
  cases d : r (x n).1 with
  | true =>
    obtain ⟨m,q,b⟩ := e.mp d
    have k := criterion.mp (retained t h a) m n q
    rw [← future t h (i := m) (j := n) q 0,b,k]
  | false =>
    obtain ⟨b,w⟩ := t n
    cases b with
    | false => exact w
    | true => exact False.elim (Bool.false_ne_true (d.symm.trans (e.mpr ⟨n,rfl,w⟩)))

def Whole (x : Stream) := ∀ g, ∃ n, endpoint x n = g

theorem origin (beginAt : x 0 = seed s) (t : Strict x) (h : Predicts x) (a : Back x)
    (c : Whole x) :
    ∃ i : Fin 4, i ≠ 0 ∧ ∃ b, x = orbit (orient b (graphBit i)) (seed s) := by
  obtain ⟨r,e⟩ := synthesize t h a
  have eq : x = orbit r (seed s) := by
    funext n
    induction n with
    | zero => exact beginAt
    | succ n ih => rw [e,ih,orbit]
  subst x
  obtain ⟨i,n,b,rfl⟩ := (classification r).mp ⟨s,c,h⟩
  exact ⟨i,n,b,rfl⟩

#print axioms future
#print axioms retained
#print axioms synthesize
#print axioms origin
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
