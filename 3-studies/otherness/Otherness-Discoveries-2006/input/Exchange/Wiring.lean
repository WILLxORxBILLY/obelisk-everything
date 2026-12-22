import Copy

/-!
A move is a word over six distinct control-target pairs on (X,Y,C).
Every letter reads one fixed reference and one other live value.
The final three calls address (X,B,C), (Y,X,C), (B,Y,C), respectively.
No routing gate is included in the instruction set.
-/
set_option autoImplicit false
namespace Wiring
open Obelisk.One Obelisk.Duplication
noncomputable section
variable {P : Type}

/-- First letter is target, second is control. -/
inductive Gate (P : Type) where
  | cx (a : P) | yc (a : P) | xy (a : P)
  | yx (a : P) | cy (a : P) | xc (a : P)
open Gate

abbrev State (P : Type) := P × P × P

def step (H : Op P) : Gate P → State P → State P
  | cx a, (x,y,c) => (x,y,s H a x c)
  | yc a, (x,y,c) => (x,s H a c y,c)
  | xy a, (x,y,c) => (s H a y x,y,c)
  | yx a, (x,y,c) => (x,s H a x y,c)
  | cy a, (x,y,c) => (x,y,s H a y c)
  | xc a, (x,y,c) => (s H a c x,y,c)

def run (H : Op P) : List (Gate P) → State P → State P
  | [], v => v
  | g :: gs, v => run H gs (step H g v)

theorem run_append (H : Op P) (u v : List (Gate P)) (z : State P) :
    run H (u ++ v) z = run H v (run H u z) := by
  induction u generalizing z with
  | nil => rfl
  | cons g gs ih => exact ih (step H g z)

def before (i o : P) := [cx o,yc i,cx o]
def after (i o : P) := [cy o,xc i,cy o]
def short (H : Op P) (i o e : P) := [xy (s H i e o),yx (s H o i e),xy (s H e o i)]
def narrow (i o e : P) := [yx e,yx o,xy o,yx e,xy i,yx i,yx e]
def move (i o : P) (mid : List (Gate P)) := (before i o ++ mid) ++ after i o

def circuit (H : Op P) (w : List (Gate P)) (x y b c : P) :=
  let (x₁,b₁,c₁) := run H w (x,b,c)
  let (y₂,x₂,c₂) := run H w (y,x₁,c₁)
  let (b₃,y₃,c₃) := run H w (b₁,y₂,c₂)
  (x₂,y₃,b₃,c₃)

variable {H : Op P} (h : Axiom H) {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem fixes (a x : P) : s H a x x = x := by
  by_cases ax : a = x
  · simp [ax]
  exact (((axiom_iff H).mp h).fixed (of_triple io ie oe) a x ax x).mpr (.inr rfl)

theorem short_path :
    run H (short H i o e) (i,o,i) = (o,i,i) := by
  let k := (axiom_iff H).mp h
  have p : s H (s H i e o) o i = e :=
    (k.sym _ _ _).trans (h.fourth i e o ie io oe.symm).2.2.2.2.1
  have q : s H (s H o i e) e o = i :=
    (k.sym _ _ _).trans (h.fourth o i e io.symm oe ie).2.2.2.2.1
  have r : s H (s H e o i) i e = o :=
    (k.sym _ _ _).trans (h.fourth e o i oe.symm ie.symm io.symm).2.2.2.2.1
  simp only [short,run,step,p,q,r]

theorem narrow_path :
    run H (narrow i o e) (i,o,i) = (o,i,i) := by
  let k := (axiom_iff H).mp h
  let d := s H i o e
  have di : d ≠ i := (h.fourth i o e io ie oe).1
  have dO : d ≠ o := (h.fourth i o e io ie oe).2.1
  have ti : s H i o i = i := k.anchor (of_triple io ie oe) i o io
  have to' : s H i o o = o := fixes h io ie oe i o
  have ei : s H e d i = o := (h.fourth i o e io ie oe).2.2.2.2.1
  have eo : s H e d o = i := (h.fourth i o e io ie oe).2.2.2.2.2.1
  have ed : s H e d d = d := fixes h io ie oe e d
  have two : s H o i (s H e i o) = s H i d o := by
    rw [k.sym o i,k.sym e i,k.carry,ti,to']
  have three : s H o (s H i d o) i = d := (h.fourth i d o di.symm io dO).2.2.2.2.1
  have four : s H e d (s H i d o) = s H o d i := by rw [k.carry,ei,ed,eo]
  have five : s H i (s H o d i) d = o := (h.fourth o d i dO.symm io.symm di).2.2.2.2.2.1
  have six : s H i o (s H o d i) = s H e o i := by
    rw [k.carry,to',show s H i o d = e from k.twice i o e,ti,k.sym o e]
  simp only [narrow,run,step,two,three,four,five,six,k.twice]

theorem move_clean (mid : List (Gate P))
    (eq : ∀ x, run H mid (x,x,i) = (x,x,i))
    (ex : run H mid (i,o,i) = (o,i,i)) (x : P) :
    run H (move i o mid) (x,o,i) = (o,x,i) := by
  let k := (axiom_iff H).mp h
  rw [move,run_append,run_append]
  by_cases xi : x = i
  · subst x
    simp only [before,run,step,fixes h io ie oe o i,diag,id_eq,ex,after]
  · have p := center_read h io x xi
    have q : s H i (s H o x i) x = o := by
      have r := k.twice i (s H o x i) o
      rwa [p] at r
    simp only [before,run,step,k.twice,p,eq,after,q]

omit h io ie oe in
theorem rotate (w : List (Gate P)) (hm : ∀ x, run H w (x,o,i) = (o,x,i)) (x y : P) :
    circuit H w x y o i = (y,x,o,i) := by
  simp only [circuit,hm]

theorem swap27 (x y : P) :
    let w := move i o (short H i o e)
    3 * w.length = 27 ∧ circuit H w x y o i = (y,x,o,i) := by
  refine ⟨rfl,rotate _ (move_clean h io ie oe _ ?_ (short_path h io ie oe)) x y⟩
  intro z
  simp only [short,run,step,fixes h io ie oe]

theorem swap39 (x y : P) :
    let w := move i o (narrow i o e)
    3 * w.length = 39 ∧ circuit H w x y o i = (y,x,o,i) := by
  refine ⟨rfl,rotate _ (move_clean h io ie oe _ ?_ (narrow_path h io ie oe)) x y⟩
  intro z
  simp only [narrow,run,step,fixes h io ie oe]

#print axioms swap27
#print axioms swap39
end
end Wiring
