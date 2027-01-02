import Shears
import Mathlib.Tactic.Linarith
namespace Handoff
open Obelisk.Transfer.Shears
def tri (n : ℤ) := n*(n-1)/2
theorem twice (n : ℤ) : 2 * tri n = n*(n-1) := by
  unfold tri
  apply Int.mul_ediv_cancel'
  by_cases h : n%2=0
  · exact dvd_mul_of_dvd_left (by omega) _
  · exact dvd_mul_of_dvd_right (by omega) _
def turn (x : Form) : Form := ⟨-x.b,x.a-x.b,x.c+tri x.b-x.a*x.b⟩
theorem product (x y : Form) : turn (x*y) = turn x * turn y := by
  simp only [turn,mul_def,Form.mk.injEq]
  refine ⟨by ring, by ring, ?_⟩
  linarith only [twice (x.b+y.b),twice x.b,twice y.b]
theorem returns (x : Form) : turn (turn (turn x)) = x := by
  rcases x with ⟨a,b,c⟩
  simp only [turn,Form.mk.injEq]
  refine ⟨by ring, by ring, ?_⟩
  linarith only [twice b, twice (a-b), twice (-b-(a-b))]
theorem centre (n : ℤ) : turn ⟨0,0,n⟩ = ⟨0,0,n⟩ := by simp [turn,tri]
#print axioms product
#print axioms returns
#print axioms centre
end Handoff
