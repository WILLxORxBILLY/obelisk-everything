import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace Support
open Obelisk.Readings.Reciprocity.Arrow
inductive Profile where
  | a | b | d
  deriving DecidableEq
open Profile
abbrev State := Profile × Profile
def dbl (p : Profile) := decide (p = d)
def available (p : State) := dbl p.1 || dbl p.2
def left (p : State) := !dbl p.1 || dbl p.2
def act (rev : Bool) : Profile → Profile
  | a => if rev then a else d
  | b => if rev then d else b
  | d => if rev then b else a
def step (p : State) (rev : Bool) : State := (act rev p.1, p.2)
def next (p q : State) := (left p = true ∧ ∃ r, q = step p r) ∨
  (left p.swap = true ∧ ∃ r, q.swap = step p.swap r)
theorem keep (p q : State) (h : next p q) (e : available p = true) :
    available q = true := by
  rcases h with ⟨l,r,rfl⟩|⟨l,r,hr⟩
  · rcases p with ⟨x,y⟩; cases x <;> cases y <;> cases r <;> simp [available, left, dbl, step, act] at *
  · have eq := congrArg Prod.swap hr
    change q = _ at eq
    subst q
    rcases p with ⟨x,y⟩; cases x <;> cases y <;> cases r <;> simp [available, left, dbl, step, act] at *
inductive Path : State → State → Prop where
  | nil (p) : Path p p
  | add {p q r} : Path p q → next q r → Path p r
theorem forever {p q} (h : Path p q) (e : available p = true) : available q = true := by
  induction h with
  | nil => exact e
  | add _ n ih => exact keep _ _ n ih
theorem handoff (p : State) (r : Bool) (h : p = (d,d)) :
    left p = true ∧ (step p r).2 = d ∧ (step p r).1 ≠ d := by
  subst p; cases r <;> decide +kernel
-- At fixed own contacts the availability of the left pair needs two distinguishable labels.
def sample (i : Fin 2) : State := (a, if i.val = 0 then a else d)
theorem two (m : Nat) :
    (∃ tag : State → Fin m, Rec (fun p => (p.1,tag p)) (fun p => dbl p.2)) ↔ 2 ≤ m := by
  apply exactRepair Prod.fst (fun p : State => dbl p.2) sample
    (fun _ _ => rfl) _ (fun p => if dbl p.2 then 1 else 0)
  · intro x y _ h
    rcases x with ⟨_,x⟩; rcases y with ⟨_,y⟩
    cases x <;> cases y <;> simp [dbl] at *
  · unfold Inj
    decide +kernel
-- A positive send adds one row to another and likewise on columns.
-- The row-addition operation on coefficients is its own inverse.
def shear {I : Type} [DecidableEq I] (s t : I) (x : I → Bool) (i : I) :=
  if i = s then x s ^^ x t else x i
theorem involutive {I : Type} [DecidableEq I] {s t : I} (h : s ≠ t) (x : I → Bool) :
    shear s t (shear s t x) = x := by
  funext i
  by_cases e : i = s
  · subst i
    simp [shear, Ne.symm h]
  · simp [shear,e]
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms keep
#print axioms forever
#print axioms handoff
#print axioms two
#print axioms involutive
end Support
namespace Support
open Profile
-- When the other side is double, either the first ordered turn or the second
-- makes this side double too, assuming this pair continues in F19 order.
theorem withinTwo (p : Profile) (r : Bool) :
    p = d ∨ act r p = d ∨ act (!r) (act r p) = d := by
  cases p <;> cases r <;> decide +kernel
-- For an unmarked extra port, membership in any sector already has one zero-exterior
-- marker. Each of the other sectors has at least one member.
theorem noSlack (own other extra : Nat)
    (extraBound : extra ≤ 2) (ownBound : 2 ≤ own) (otherBound : 1 ≤ other)
    (guard : own + other - 1 ≤ extra) : extra = 2 ∧ own = 2 ∧ other = 1 := by
  omega
-- Actor-contact is the exact branch predicate for a single side to become double.
theorem changeToDouble (u v : Bool) (h : (u || v) = true) :
    (u && (u ^^ v)) = !v := by
  cases u <;> cases v <;> first | rfl | contradiction
#print axioms withinTwo
#print axioms noSlack
#print axioms changeToDouble
end Support
namespace Support
open Profile
theorem noSerial (r : Bool) : left (step (d,d) r).swap = false ∧
    available (step (d,d) r) = true := by
  cases r <;> decide +kernel
theorem distinct (r s : Bool) : available ((act r d),(act s d)) = false := by
  cases r <;> cases s <;> decide +kernel
#print axioms noSerial
#print axioms distinct
end Support
