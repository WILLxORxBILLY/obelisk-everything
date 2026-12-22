import Obelisk.Recovery
import Mathlib.Data.Fintype.Prod
namespace Generated
abbrev P := Bool × Bool
def o (x y : P) : P := (x.1 ^^ y.1, x.2 ^^ y.2)
def b (a x : P) := (a.1 && x.2) ^^ (a.2 && x.1)
def T (a x : P) := if b a x then o x a else x
def F (a x : P) := if b a x then o x a else (false,false)
def K (a x : P) := o (T a x) (F a x)
theorem silent (a x : P) : K a x = if b a x then (false,false) else x := by
  revert a x
  decide
def keep (w : List P) (x : P) := w.foldl (fun y a => K a y) x
theorem allSilent (w : List P) (x : P) :
    keep w x = if w.all (fun a => !(b a x)) then x else (false,false) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    change keep w (K a x) = _
    rw [silent, List.all_cons]
    cases h : b a x <;> simp [ih]
def gap (a d x : P) := o (K (T d a) x) (K d (K a (K d x)))
theorem localLaw : ∀ a d x : P, b a d = true →
    T (T d a) x = T d (T a (T d x)) ∧
    gap a d x = (if b a x && b d x then T d a else (false,false)) := by decide
inductive Pos | left | right | both | zero deriving DecidableEq
def arg (a d : P) : Pos → P
  | .left => a
  | .right => d
  | .both => T d a
  | .zero => (false,false)
def step (a d x : P) : P × P × P :=
  let c := T d a
  let w := T (gap a d x) d
  (T w c, w, T w (T c x))
theorem phases : ∀ a d : P, b a d = true →
    step a d a = (a,d,d) ∧ step a d d = (a,d,T d a) ∧
    step a d (T d a) = (d,a,d) ∧ step a d (false,false) = (a,d,(false,false)) := by decide
theorem positive : ∀ a d x : P, b a d = true →
    b (T (gap a d x) d) (T d a) = true := by decide
theorem lost (a d : P) (h : b a d = true) :
    ¬ ∃ decode : {y // ∃ i : Bool, (fun _ : Bool => T d a) i = y} → P,
      ∀ i : Bool, decode ⟨T d a,i,rfl⟩ = (if i then a else d) := by
  intro H
  have eq := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => T d a)
    (fun i : Bool => if i then a else d)).mp H true false rfl
  change a = d at eq
  subst d
  have no : ∀ p : P, b p p = false := by decide
  rw [no] at h
  contradiction
#print axioms silent
#print axioms allSilent
#print axioms localLaw
#print axioms phases
#print axioms positive
#print axioms lost
end Generated
namespace Generated
def word (p c : P) := [p,T p c,p]
def endpoint (p c x : P) := (word p c).foldl (fun y a => T a y) x
theorem conjugate : ∀ p c x : P, endpoint p c x = T c x := by decide
def cycle (d c p : P) : P × P × P × P :=
  let y := keep (word p c) c
  let w := T y d
  let n := T w (endpoint p c c)
  (y,w,n,T d n)
theorem feedback : ∀ a d : P, b a d = true →
    let c := T d a
    cycle d c c = (c,a,d,d) ∧ cycle d c d = ((false,false),d,a,c) ∧
    ∀ p : P, p = c ∨ p = d → (cycle d c p).2.2.2 = T a p := by decide
#print axioms conjugate
#print axioms feedback
end Generated
