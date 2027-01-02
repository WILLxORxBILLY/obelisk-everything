import Std
namespace Projection
/-- Under a fixed prefix, capacity bounds distinct live answers.
    A nonempty large fibre must spend a suffix on inactivity. -/
theorem pay (points active answers labels : Nat)
    (size : points = 0 ∨ 16 ≤ points)
    (possible : active ≤ answers + 1)
    (live : active ≤ points) (nonempty : answers ≤ active)
    (bound : answers ≤ labels) (slots : labels ≤ 8)
    (reserved : active < points → answers < labels) :
    answers ≤ 7 := by omega

theorem total (m : Nat) (f : Fin m → Nat) (hf : ∀ i, f i ≤ 7) :
    (List.ofFn f).sum ≤ 7*m := by
  induction m with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.sum_cons, Nat.mul_succ]
    have h := ih (fun i => f i.succ) (fun i => hf i.succ)
    have z := hf 0
    simp only [Function.comp_def] at *
    omega
end Projection
#print axioms Projection.pay
#print axioms Projection.total
