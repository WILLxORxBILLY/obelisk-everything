import ForcedUpdate

/-! Explicit zero bulk. One fixed gate for all preparations. The extra
bit starts clear. B and C toggle it if the visible high bit is set.
No lookup table or hidden initial value enters this update. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint Return Circuit
set_option maxHeartbeats 10000000
variable {m : Machine} {c : Kit}
def high (x : X) := x.1.val.testBit 1
def countStep : Update := fun i y b => b ^^ (decide (i ≠ 0) && high y)
def corr (b : Bool) (g : G) := sign (index g) ^^ (b && g.val.testBit 1)

theorem high_step (m : Machine) (x : X) (w : Path) :
    high (Joint.actual m x w) = (high x ^^ (home w).val.testBit 1) := by
  have bit (v : V) (i : Key) (g : G) : (xor v (if i = 0 then 1 else if i = 1 then 2 else 3)).val.testBit 1 =
      ((v.val.testBit 1 ^^ g.val.testBit 1) ^^ (gmul (mark i) g).val.testBit 1) := by
    revert v i g; decide +kernel
  induction w with
  | nil => simp [home,Joint.actual]
  | cons i w ih =>
    have e : (Joint.actual m x (i::w)).1 =
        xor (Joint.actual m x w).1 (if i = 0 then 1 else if i = 1 then 2 else 3) := by
      rw [Joint.actual]; split
      · exact m.p.1 _
      · split
        · exact m.q.1 _
        · exact m.r.1 _
    change (Joint.actual m x (i::w)).1.val.testBit 1 = _
    unfold high at ih
    rw [e,bit _ i (home w),ih,home]
    exact (by decide : ∀ a b c : Bool, ((a ^^ b) ^^ b ^^ c) = (a ^^ c)) _ _ _

theorem count_sign (m : Machine) (x : X) (w : Path) :
    feed m x countStep false w =
    (sign (away false (wired false) w) ^^ corr (high x) (home w)) := by
  have step : ∀ (b : Bool) i g y, Two.vis (index g) = Two.vis y →
      ((sign y ^^ corr b g) ^^ (decide (i ≠ 0) && (b ^^ g.val.testBit 1))) =
      (sign (prod false (wired false i) y) ^^ corr b (gmul (mark i) g)) := by decide +kernel
  induction w with
  | nil => cases h : high x <;> rfl
  | cons i w ih =>
    rw [feed,ih,countStep,high_step,away,home]
    exact step _ _ _ _ (aligned false false w)

theorem count_resolves (p : Models c false (wired false)) (ok : m.Test) (x : X) :
    Resolved m x c (feed m x countStep false) := by
  intro u v e h
  have eq := (same m ok x u v).mp e
  rw [count_sign,count_sign,eq] at h
  apply (p u v).mpr
  apply unique
  · rw [← show Two.vis (index (home u)) = _ from aligned false false u,eq]
    exact aligned false false v
  · exact (by decide : ∀ i j k : Bool, (i ^^ k) = (j ^^ k) → i = j) _ _ _ h

theorem flat_control (ok : m.Test) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧
      Models c false (wired false) ∧ ¬ SameLaw c ∧
      ∀ x, Least m x c 32 ∧ ¬ Sufficient m x c ∧
        Resolved m x c (feed m x countStep false) ∧
        Joint.actual m x [0,0,1,1] = Joint.actual m x [] ∧
        feed m x countStep false [0,0,1,1] = true ∧ ¬ Equivalent c [0,0,1,1] [] := by
  obtain ⟨A,c,h,flat,l,a,p,_,bad,_⟩ := survives ok (0,0)
  refine ⟨A,c,h,flat,l,a,p,bad,fun x => ?_⟩
  have lower := (boundary zero controls.1 tt (by unfold Central; decide)
    (by decide) 0 0 h ok x l).2.2.2.2 a bad
  refine ⟨⟨(capacity p ok x _).mpr (one_bit _ _),lower⟩,
    fun q => bad ((sufficient_iff p a ok x).mp q),count_resolves p ok x,
    (same m ok x _ _).mpr loop.1,?_,?_⟩
  · rw [count_sign,loop.1,(loop.2 false).1]
    cases high x <;> rfl
  · rw [p,(loop.2 false).1,away]; decide

#print axioms high_step
#print axioms count_sign
#print axioms count_resolves
#print axioms flat_control
#print axioms realized
end TwistStudy.Memory.Auxiliary
