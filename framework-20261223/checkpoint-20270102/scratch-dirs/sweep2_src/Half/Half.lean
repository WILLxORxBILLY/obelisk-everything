import Walk
namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 400000

def lengthOf (k r e : Bool) : Nat := if e && k != r then 8 else 6

theorem half (u v : G) (h : active u v) (k r e : Bool) :
    let x := seat r u v e
    let n := lengthOf k r e
    runSteps k r x n = arrival r e u v ∧
    (∀ i, i < n → safe k r e (runSteps k r x i) = true) ∧
    ∃ i, i ≤ n ∧ report e (runSteps k r x i) = true := by
  have t : correct k r e u v = true := by
    cases k <;> cases e
    · exact segment0 _ _ h r
    · exact segment1 _ _ h r
    · exact segment2 _ _ h r
    · exact segment3 _ _ h r
  simp only [correct,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at t
  obtain ⟨⟨⟨w,y⟩,z⟩,m⟩ := t
  have f := pathFacts _ _ _ _ _ w
  simp only [lengthOf,Bool.and_eq_true]
  rw [← m]
  exact ⟨f.2.1 _ z,f.1,f.2.2 y⟩

