import Access
namespace PrivateWire
open Access LoopPair Device Four
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 1500
set_option synthInstance.maxHeartbeats 4000000

/-- A different circuit with private access to the right old bit. -/
def renameBC : X → X
  | (a,b,c,f,g,t) => (a,c,b,f,g,t)
def sw (b : Bool) (x : X) := if b then renameBC x else x
def relabel (s : S) : S := (sw (past s.2) s.1, s.2)
def choice (s : S) := sw (past s.2) (q (relabel s))
def update (s : S) : S := (turn (choice s) s.1,(act s).2)

theorem initial : ∀ a b : Bool, relabel (start a b) = start a b := by decide +kernel
theorem first : ∀ a b : Bool,
    choice (start a b) = (if a = b then B else C) ∧
    (update (start a b)).1.2.1 = agreement a b := by decide +kernel

theorem same : ∀ i : Fin 10, ∀ a b : Bool,
    publicBits (relabel (row i a b)) = publicBits (row i a b) ∧
    secret (relabel (row i a b)) = (a,b) ∧
    update (relabel (row i a b)) = relabel (row (i+1) a b) := by decide +kernel

theorem traj (n : Nat) (a b : Bool) :
    update^[n] (start a b) = relabel (row (phase n) a b) := by
  induction n with
  | zero =>
    change start a b = relabel (row 0 a b)
    rw [← base,initial]
  | succ n ih => rw [Function.iterate_succ_apply', ih, (same _ _ _).2.2, phase]

theorem indistinguishable (n : Nat) (a b : Bool) :
    publicBits (update^[n] (start a b)) = publicBits (path a b n) := by
  unfold path
  rw [traj, step_n]
  exact (same _ _ _).1
#print axioms first
#print axioms indistinguishable
end PrivateWire
