import Std
namespace Causal

/-! The transcript comparison after teleportation, in integer units.
Each guessed transcript contributes at most one independent replay weight.
The density and causal arguments are supplied in CAUSAL.md. -/
theorem transcript (weights : List Nat) (scale : Nat)
    (bound : ∀ w ∈ weights, 256*w ≤ scale) :
    256*weights.sum ≤ weights.length * scale := by
  induction weights with
  | nil => simp
  | cons w ws ih =>
    rw [List.sum_cons, List.length_cons,Nat.add_mul,Nat.one_mul,Nat.mul_add]
    have b := bound w (by simp)
    have z := ih (fun v hv => bound v (by simp [hv]))
    omega

-- A sharp constructive equality for ANY number n of data qubits.
-- q are sent directly, l teleported and the rest measured or discarded.
def usable (n q c s : Nat) :=
  let l := min s (n-q)
  let tele := min c (2*l)
  let z := min (c-tele) (n-q-l)
  2*q+tele+z

theorem capacity (n q c s : Nat) (fit : q ≤ n) :
    usable n q c s = min (2*n) (min (2*q+c) (n+q+s)) := by
  unfold usable
  dsimp only
  omega

theorem perfect_iff (n q c s : Nat) (fit : q ≤ n) :
    usable n q c s = 2*n ↔ 2*n ≤ 2*q+c ∧ n ≤ q+s := by
  rw [capacity n q c s fit]
  omega

theorem endpoint_gap (p before cap d : Nat) (limit : before ≤ cap)
    (measurement : p ≤ before+d) : p-cap ≤ d := by omega

theorem seven (k n : Nat) (bound : 256*k ≤ 2^7*n) :
    2*k ≤ n := by omega

#print axioms transcript
#print axioms capacity
#print axioms perfect_iff
#print axioms endpoint_gap
#print axioms seven
end Causal
