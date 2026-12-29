import Recover
import OrientedPast
open WhatIsCounted OrientedPast Projection Bridge Preservation ObeliskDictionary ObeliskBridge
namespace OrientedPhase

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "pos" => positive D seed
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Q" => P n × P n

-- These are the projected ordered pairs in OrientedPast.trail. The
-- output here names the slot for the fresh item, not its full syntax.
def step (q : Q) : Bool → Q
  | false => (q.1 +ₒ q.2, q.1)
  | true => (q.2, q.1 +ₒ q.2)

theorem bridge {p : Act} (e : pos p) (i : Bool) :
    step (label D seed p) i = label D seed (child p i) := by
  cases i
  · exact Prod.ext (hit D seed e).symm rfl
  · exact Prod.ext rfl (hit D seed e).symm

theorem undo (q : Q) (i : Bool) : step (step q i) (!i) = q := by
  cases i
  · change (q.1, (q.1 +ₒ q.2) +ₒ q.1) = q
    rw [Activity.comm _ q.1,Activity.cancel]
  · change (q.2 +ₒ (q.1 +ₒ q.2),q.2) = q
    rw [Activity.comm q.1,Activity.cancel]

theorem twice (q : Q) (i : Bool) : step (step q i) i = step q (!i) := by
  cases i
  · change ((q.1 +ₒ q.2) +ₒ q.1, q.1 +ₒ q.2) = (q.2,q.1 +ₒ q.2)
    rw [Activity.comm _ q.1,Activity.cancel]
  · change (q.1 +ₒ q.2,q.2 +ₒ (q.1 +ₒ q.2)) = (q.1 +ₒ q.2,q.1)
    rw [Activity.comm q.1,Activity.cancel]

-- A stopping request is explicit. This is stronger than ending a prefix.
def finishes (f : Q → Option Bool) : Q → List Bool → Prop
  | q, [] => f q = none
  | q, i::s => f q = some i ∧ finishes f (step q i) s

theorem unique {f : Q → Option Bool} {q : Q} {s t : List Bool}
    (a : finishes f q s) (b : finishes f q t) : s = t := by
  induction s generalizing q t with
  | nil =>
    cases t with
    | nil => rfl
    | cons i t =>
      have bad := (show f q = none from a).symm.trans b.1
      contradiction
  | cons i s ih =>
    cases t with
    | nil =>
      have bad := a.1.symm.trans (show f q = none from b)
      contradiction
    | cons j t =>
      have eq := Option.some.inj (a.1.symm.trans b.1)
      subst j
      exact congrArg (List.cons i) (ih a.2 b.2)

def short (s : List Bool) : Prop := s = [] ∨ ∃ i, s = [i] ∨ s = [i,i]

theorem bound {f : Q → Option Bool} {q : Q} {s : List Bool}
    (a : finishes f q s) : short s := by
  obtain _|⟨i,s⟩ := s
  · exact .inl rfl
  obtain _|⟨j,s⟩ := s
  · exact .inr ⟨i,.inl rfl⟩
  have eq : j = i := by
    by_cases h : j = i
    · exact h
    have diff : j = !i := by cases i <;> cases j <;> simp_all
    have b := a.2.2
    rw [diff,undo] at b
    have fail := congrArg List.length (unique a b)
    simp at fail; omega
  subst j
  obtain _|⟨k,s⟩ := s
  · exact .inr ⟨i,.inr rfl⟩
  have b := a.2.2.2
  by_cases h : k = i
  · rw [h,twice,undo] at b
    have fail := congrArg List.length (unique a b)
    simp at fail; omega
  · have diff : k = !i := by cases i <;> cases k <;> simp_all
    rw [diff,undo] at b
    have fail := congrArg List.length (unique a.2 b)
    simp at fail; omega


include sym diag

theorem separate {a b : P n} (h : B a b = true) (i : Bool) :
    step (a,b) i ≠ (a,b) ∧ step (a,b) (!i) ≠ (a,b) ∧
      step (a,b) (!i) ≠ step (a,b) i := by
  have d : a ≠ b := fun e => Oriented.apart D sym diag h (fun _ => by rw [e])
  have v := (Oriented.both D sym diag h).2
  have s : a +ₒ b ≠ b := fun e => v.1 (fun _ => by rw [e])
  have t : a ≠ a +ₒ b := fun e => v.2.1 (fun x => congrArg (B x) e)
  cases i <;> simp [step,d,d.symm,s,s.symm,t,t.symm]

-- All and only the five terminating direction strings are realizable
-- under deterministic choice from the ordered profile pair on this plane.
theorem exact_stop {a b : P n} (h : B a b = true) (s : List Bool) :
    (∃ f : Q → Option Bool, finishes f (a,b) s) ↔ short s := by
  classical
  refine ⟨fun ⟨_,e⟩ => bound e,?_⟩
  rintro (rfl|⟨i,rfl|rfl⟩)
  · exact ⟨fun _ => none,rfl⟩
  · have l := separate D sym diag h i
    exact ⟨fun z => if z = (a,b) then some i else none,by simp [finishes,l.1]⟩
  · have l := separate D sym diag h i
    exact ⟨fun z => if z = (a,b) ∨ z = step (a,b) i then some i else none,
      by simp [finishes,twice,l.2.1,l.2.2]⟩
end OrientedPhase
#print axioms OrientedPhase.bridge
#print axioms OrientedPhase.undo
#print axioms OrientedPhase.twice
#print axioms OrientedPhase.unique
#print axioms OrientedPhase.bound
#print axioms OrientedPhase.separate
#print axioms OrientedPhase.exact_stop
