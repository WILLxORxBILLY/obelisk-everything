import Half
namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 400000

theorem autonomous (u v : G) (h : active u v) (k r e : Bool) :
    let x := seat r u v e
    let n := lengthOf k r e
    runSteps k r x (n+n) = x ∧
    (∀ i, safe k r e (runSteps k r x i) = true) ∧
    (∃ i, i ≤ n ∧ report e (runSteps k r x i) = true) := by
  intro x n
  have p := half u v h k r e
  have a : active (mark e u) v := (by decide +kernel : ∀ y z j, active y z → active (mark j y) z) u v e h
  have t := half _ _ a k r e
  have m : mark e (mark e u) = u := (by decide : ∀ j w, mark j (mark j w) = w) _ _
  have d : runSteps k r x (n+n) = x := by
    rw [add,p.1]
    exact t.1.trans (congrArg (fun w => seat r w v e) m)
  refine ⟨d,?_,p.2.2⟩
  intro i
  have pos : n > 0 := by unfold n lengthOf;split <;> decide
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases lt : i < n
    · exact p.2.1 i lt
    by_cases lt2 : i < n+n
    · rw [show i = n+(i-n) by omega,add,p.1]
      exact t.2.1 _ (by change i-n < n;omega)
    · rw [show i = (n+n)+(i-(n+n)) by omega, add,d]
      exact ih _ (by omega)

