import Shear
open Physical Physical.Twist ChangeQuestion Return Reuse
namespace Joint
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 4000000
def edge (x y : P) : T := (add (add x y) Y, x)
def arrow (m : Law) (x y : P) := left m (edge x y)
theorem arrows : ∀ x y, g (backF (edge x y)) = edge y x ∧
    (f (backF (edge x y))).2 = x := by
  simp only [Option.forall]; decide +kernel

theorem reverse (m : Law) (x y : P) : right m (edge x y) = arrow m y x := by
  unfold right arrow left
  rw [← (arrows y x).1,(perm _).2.2.1]

theorem onto (s : T) : ∃ x y, s = edge x y := by
  have h : ∀ t : T, t = edge t.2 (add t.2 (add t.1 Y)) := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  exact ⟨_,_,h s⟩

theorem current (m : Law) :
    left m = right m ↔ ∀ x y, arrow m x y = arrow m y x := by
  constructor
  · intro e x y; rw [← reverse,← e]; rfl
  · intro h; funext t; obtain ⟨x,y,rfl⟩ := onto t
    rw [reverse]; exact h x y

def outflow (m : Law) (x : P) := arrow m x none + arrow m x X + arrow m x Z + arrow m x Y
def inflow (m : Law) (x : P) := arrow m none x + arrow m X x + arrow m Z x + arrow m Y x

theorem sum (m : Law) (x : P) : marginal m x =
    m (edge x none) + m (edge x X) + m (edge x Z) + m (edge x Y) := by
  have h : ∀ p : P, p = none ∨ p = X ∨ p = Z ∨ p = Y := by
    simp only [Option.forall]; decide +kernel
  rcases h x with rfl|rfl|rfl|rfl <;>
    simp [marginal,edge,add,N,Sharp.native,Sharp.third,X,Z,Y] <;> omega

theorem balance (m : Law) :
    marginal (left m) = marginal (right m) ↔ ∀ x, outflow m x = inflow m x := by
  rw [funext_iff]
  apply forall_congr'
  intro x
  rw [sum,sum,reverse,reverse,reverse,reverse]
  rfl

theorem joint_only (m : Law) :
    (first (left m) = first (right m) ∧ marginal (left m) = marginal (right m) ∧
      left m ≠ right m) ↔
    (∀ x, outflow m x = inflow m x) ∧ ∃ x y, arrow m x y ≠ arrow m y x := by
  simp only [same_first, true_and, balance, ne_eq, current, Classical.not_forall]
end Joint
#print axioms Joint.arrows
#print axioms Joint.reverse
#print axioms Joint.onto
#print axioms Joint.current
#print axioms Joint.balance
#print axioms Joint.joint_only
