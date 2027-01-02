import Std
namespace Wire

-- One local inequality per reached prefix. List length and order are unrestricted.
theorem firstFailure {α : Type} (l : List α) (paid fault : α → Rat) (r : Rat)
    (step : ∀ x, r * fault x ≤ paid x) :
    r * (l.map fault).sum ≤ (l.map paid).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons,List.sum_cons]
    have := step x
    grind

theorem odds (bad success reject : Rat) (first : 112 * bad ≤ reject)
    (stop : reject + success ≤ 1) (part : bad ≤ success) :
    bad ≤ 1/113 ∧ 112 * bad ≤ 1 - success := by grind

theorem selection (p b a g t : Rat)
    (ideal : g ≤ t) (cost : p * a ≤ g + b)
    (unit : a ≤ 1) (accept : p ≤ 1) : a-t ≤ 1-p+b := by
  have := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1-p by grind)
  grind

-- Number of assignments for a grade that is the most frequently missed.
theorem average (d k : Nat) (silent : 15*d ≤ 135*k) :
    (d+8)/9 ≤ k := by omega

def words : List Nat := List.range 127
def hits (i : Nat) := (words.filter fun j => j%9 == i).length
theorem allotment : (List.range 9).map hits = [15,14,14,14,14,14,14,14,14] := by
  decide +kernel

theorem rounds (x : Rat) (recurrence : x = 1/128 + 15/128*x) : x = 1/113 := by grind

theorem six (d : Nat) (h : d ≤ 63) : 1+d-(d+8)/9 ≤ 57 := by omega

-- Complementary frame verification on the three simultaneous eigenspaces.
theorem frames (a b c : Rat) (mass : a+b+c = 1) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    1-(a+b/2) ≤ 1-a ∧ 1-a ≤ 2*(1-(a+b/2)) := by grind

-- A signed cross term vanishes for every paired key.
theorem cancellation (a b c d : Rat) :
   ((a+b)*(c+d)+(a-b)*(c-d))/2 = a*c+b*d := by grind

#print axioms firstFailure
#print axioms odds
#print axioms selection
#print axioms average
#print axioms allotment
#print axioms rounds
#print axioms six
#print axioms frames
#print axioms cancellation
end Wire
