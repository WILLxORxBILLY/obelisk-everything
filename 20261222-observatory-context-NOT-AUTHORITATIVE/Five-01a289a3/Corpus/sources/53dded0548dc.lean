import Mathlib.Tactic.NormNum

namespace ScheduleAudit
noncomputable section
inductive State where
  | zero | rising | rightMid | leftMid | folded | last | hit
  deriving DecidableEq
open State
def nextS (p : State) (solo : Bool) : State :=
  match p with
  | .zero => if solo then rising else folded
  | .rising => if solo then hit else rightMid
  | .rightMid => if solo then hit else leftMid
  | .leftMid => if solo then folded else rising
  | .folded => last
  | .last => zero
  | .hit => hit
def runS (p : State) : List Bool → State
  | [] => p
  | b::w => runS (nextS p b) w
/- Complete classification at exactly two singles per three rounds. -/
def rank : State → ℤ
  | .zero => 0
  | .rising => 1
  | .rightMid => -1
  | .leftMid => -3
  | .folded => -2
  | .last => -1
  | .hit => -9
def cost (b : Bool) : ℤ := if b then 1 else -2
def balance : List Bool → ℤ
  | [] => 0
  | b::w => cost b + balance w
def tight (p : State) : List Bool → Prop
  | [] => True
  | b::w => rank (nextS p b) = rank p + cost b ∧ tight (nextS p b) w
theorem absorbing (w : List Bool) : runS hit w = hit := by
  induction w with
  | nil => rfl
  | cons b w ih => exact ih

theorem local_loss (p : State) (b : Bool) (ok : nextS p b ≠ hit) :
    rank (nextS p b) = rank p + cost b ∨ rank p + cost b + 3 ≤ rank (nextS p b) := by
  cases p <;> cases b <;> norm_num [nextS,rank,cost] at *

theorem path_loss (p : State) (w : List Bool) (safe : runS p w ≠ hit) :
    (rank (runS p w) = rank p + balance w ∧ tight p w) ∨
      rank p + balance w + 3 ≤ rank (runS p w) := by
  induction w generalizing p with
  | nil => exact .inl ⟨by simp [runS,balance],trivial⟩
  | cons b w ih =>
    rw [runS] at safe
    have ok : nextS p b ≠ hit := by intro e; rw [e,absorbing] at safe; exact safe rfl
    rw [runS,balance,tight]
    rcases local_loss p b ok with e|e <;> rcases ih _ safe with ⟨a,d⟩|a
    · exact .inl ⟨by omega,e,d⟩
    all_goals exact .inr (by omega)

inductive Blocks : List Bool → Prop
  | empty : Blocks []
  | short {w} : Blocks w → Blocks (false::true::true::w)
  | long {w} : Blocks w → Blocks (true::false::false::true::true::true::w)
def finish : State → List Bool
  | .zero => []
  | .rising => [false,false,true,true,true]
  | .rightMid => [false,true,true,true]
  | .leftMid => [true,true,true]
  | .folded => [true,true]
  | .last => [true]
  | .hit => []

theorem completion (p : State) (w : List Bool) (e : runS p w = zero)
    (t : tight p w) : ∃ v, Blocks v ∧ w = finish p ++ v := by
  induction w generalizing p with
  | nil =>
    change p = zero at e
    subst p
    exact ⟨[],.empty,rfl⟩
  | cons b w ih =>
    rw [runS] at e
    rw [tight] at t
    obtain ⟨v,hv,rfl⟩ := ih _ e t.2
    have a := t.1
    cases p <;> cases b <;> norm_num [nextS,cost,rank] at a
    all_goals first | exact ⟨_,Blocks.short hv,rfl⟩ | exact ⟨_,Blocks.long hv,rfl⟩ |
      exact ⟨v,hv,rfl⟩

theorem critical (w : List Bool) :
    (balance w = 0 ∧ runS zero w ≠ hit) ↔ Blocks w := by
  constructor
  · rintro ⟨bal,ok⟩
    rcases path_loss zero w ok with ⟨a,t⟩|a
    · have h : runS zero w = zero := by
        rw [bal] at a
        generalize runS zero w = p at ok a ⊢
        cases p <;> norm_num [rank] at *
      obtain ⟨v,hv,e⟩ := completion zero w h t
      rw [e]
      exact hv
    · rw [bal] at a
      cases e : runS zero w <;> rw [e] at a <;> norm_num [rank] at a
  · intro tiles
    have result : balance w = 0 ∧ runS zero w = zero := by
      induction tiles with
      | empty => exact ⟨rfl,rfl⟩
      | short h ih => exact ⟨by simp [balance,cost,ih.1],ih.2⟩
      | long h ih => exact ⟨by simp [balance,cost,ih.1],ih.2⟩
    exact ⟨result.1,by rw [result.2]; decide⟩

end
#print axioms absorbing
#print axioms local_loss
#print axioms path_loss
#print axioms completion
#print axioms critical
end ScheduleAudit
