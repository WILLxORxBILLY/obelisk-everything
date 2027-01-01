import Stream
namespace R45

def tick : Equiv.Perm (Fin 20) := Equiv.addRight 1
def bits (u : ℕ) (i : Fin 20) : Bool := u.testBit i.val
def moments (w : Windows (Fin 20)) : ℤ × ℤ × ℤ × ℤ × ℤ × ℤ :=
  (tot (answer w), pair w 0, triple w, single w 0, four w 0, tot (r0 w))
def measured (u : ℕ) := moments (stream tick (bits u))

theorem balanced_iff (u : ℕ) :
    (both (stream tick (bits u)) ∧ tot (r0 (stream tick (bits u))) = 0 ∧
      tot (r1 (stream tick (bits u))) = 0) ↔ measured u = (0,0,0,0,0,0) := by
  rw [stream_iff, ← rim_equal (stream_overlap tick (bits u))]
  simp only [measured, moments, Prod.mk.injEq]
  tauto

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

macro "exact_sample" : tactic =>
  `(tactic| (
    unfold measured moments pair triple single four
    simp only [tot, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
    decide +kernel))

theorem control : measured 14070 = (0,0,0,0,0,0) := by exact_sample
theorem miss_sign : measured 20406 = (-4,0,0,0,0,0) := by exact_sample
theorem miss_pair : measured 16058 = (0,8,0,0,0,0) := by exact_sample
theorem miss_triple : measured 14814 = (0,0,8,0,0,0) := by exact_sample
theorem miss_single : measured 8974 = (0,0,0,8,0,0) := by exact_sample
theorem miss_four : measured 36574 = (0,0,0,0,-8,0) := by exact_sample
theorem miss_centre : measured 25566 = (0,0,0,0,0,-4) := by exact_sample

end R45

#print axioms R45.balanced_iff
#print axioms R45.control
#print axioms R45.miss_sign
#print axioms R45.miss_pair
#print axioms R45.miss_triple
#print axioms R45.miss_single
#print axioms R45.miss_four
#print axioms R45.miss_centre
