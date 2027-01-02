import Polar
/- Leading connected coefficient in a Virasoro chain. False is a tau
tube and true is a vacuum tube. Row index is the outgoing level. -/
set_option autoImplicit false
namespace Interaction
structure Two where
  a : ℚ
  b : ℚ
  c : ℚ
  d : ℚ
def det (p : Two) := p.a*p.d-p.b*p.c
def join (p q : Two) : Two := ⟨p.a*q.a+p.b*q.c,p.a*q.b+p.b*q.d,
    p.c*q.a+p.d*q.c,p.c*q.b+p.d*q.d⟩
theorem mult (p q : Two) : det (join p q) = det p * det q := by
  unfold det join
  dsimp
  ring
def h : ℚ := -1/5
def c : ℚ := -22/5
def weight (v : Bool) := if v then 0 else h
def step (v : Bool) : ℚ := if v then 2 else 1
def gram (v : Bool) := if v then c/2 else 2*h
def tube (v : Bool) (t : ℚ) : Two := ⟨1,0,0,t/gram v⟩
def cap : Two := ⟨1,h,1,h+h⟩
def cup : Two := ⟨1,1,h,h+h⟩
def vertex (u v : Bool) : Two :=
  let l := weight u
  let r := weight v
  let i := step u
  let j := step v
  let a := l-r+i*h
  let b := r-l+j*h
  let z := if i = j then gram v else if i < j then (i+j)*(r-l+(j-i)*h) else 0
  ⟨1,b,a,(a-j)*b+z⟩
theorem vertices (u v : Bool) (ok : ¬(u = true ∧ v = true)) :
    det (vertex u v) = h * (if u then -2 else 1) * (if v then -2 else 1) := by
  cases u <;> cases v <;> first | exact False.elim (ok ⟨rfl,rfl⟩) | norm_num [vertex,gram,weight,step,c,h,det]

def chain (u : Bool) : List (Bool × ℚ) → Two
  | [] => cup
  | (v,t)::xs => join (vertex u v) (join (tube v t) (chain v xs))
def legal (u : Bool) : List (Bool × ℚ) → Prop
  | [] => u = false
  | (v,_)::xs => ¬(u = true ∧ v = true) ∧ legal v xs
def factors : List (Bool × ℚ) → ℚ
  | [] => 1
  | (v,t)::xs => (t/2) * (if v then 8/11 else 1) * factors xs

theorem chainDet (u : Bool) (xs) (ok : legal u xs) :
    det (chain u xs) = h * (if u then -2 else 1) * factors xs := by
  induction xs generalizing u with
  | nil =>
    change u = false at ok
    subst u
    norm_num [chain,cup,det,factors,h]
  | cons p xs ih =>
    obtain ⟨v,t⟩ := p
    change ¬(u = true ∧ v = true) ∧ legal v xs at ok
    rw [chain,mult,mult,vertices u v ok.1,ih v ok.2,factors]
    cases u <;> cases v <;> norm_num [tube,det,gram,c,h] <;> ring

theorem connected (t : ℚ) (xs) (ok : legal false xs) :
    det (join cap (join (tube false t) (chain false xs))) = -(t/10) * factors xs := by
  rw [mult,mult,chainDet false xs ok]
  norm_num [cap,tube,det,gram,h]
  ring
#print axioms mult
#print axioms vertices
#print axioms chainDet
#print axioms connected
end Interaction
