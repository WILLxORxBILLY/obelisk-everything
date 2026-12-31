import Std
namespace Concrete
set_option autoImplicit false
abbrev T := Bool × Bool × Bool
abbrev R := Bool × Bool
def z : T := (false,false,false)
def rotate (u v : T) : T :=
  if u.1 then v else if u.2.1 then (v.2.1,v.1,v.2.2)
    else if u.2.2 then (v.2.2,v.2.1,v.1) else v
def tail (u v : R) := (u.1 && v.1) ^^ (u.2 && v.2)
def pair (u v : T) := (u.1 && v.1) ^^ tail u.2 v.2
def store (s u v : T) : T × T × R :=
  let p := rotate u v
  if u=z ∧ p.1=true then (z,s,p.2) else (s,u,p.2)
def recover (a : T × T × R) : T × T × T :=
  let (s,u,r) := a
  let g := decide (s=z)
  let row := if g then u else s
  let w := if g then z else u
  let b := g ^^ tail (rotate w w).2 r
  (row,w,rotate w (b,r))

theorem self (u v : T) : rotate u (rotate u v) = v := by
  obtain ⟨a,b,c⟩ := u
  cases a <;> cases b <;> cases c <;> rfl

theorem basis (u v : T) : pair (rotate u u) (rotate u v) = pair u v := by
  obtain ⟨a,b,c⟩ := u
  obtain ⟨x,y,w⟩ := v
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases w <;> decide

theorem pivot (u : T) (h : u ≠ z) : (rotate u u).1=true := by
  obtain ⟨a,b,c⟩ := u
  cases a <;> cases b <;> cases c <;> simp_all [z,rotate]

theorem forced (u v : T) (nz : u ≠ z) (plus : pair u v=false) :
    (rotate u v).1 = tail (rotate u u).2 (rotate u v).2 := by
  rw [←basis] at plus
  unfold pair at plus
  rw [pivot u nz,Bool.true_and] at plus
  cases e : (rotate u v).1 <;> cases f : tail (rotate u u).2 (rotate u v).2 <;> simp_all

theorem codec (s u v : T) (nz : s ≠ z) (plus : pair u v=false) :
    recover (store s u v) = (s,u,v) := by
  by_cases e : u=z
  · subst u
    obtain ⟨x,y,w⟩ := v
    cases x <;> simp [store,recover,rotate,tail,z] at nz ⊢ <;> simp [nz]
  · simp [store,recover,nz,e,←forced u v e plus]
    exact self u v

theorem unique (s u v t p q : T) (nz : s ≠ z) (plus : pair u v=false)
    (nt : t ≠ z) (positive : pair p q=false) (eq : store s u v = store t p q) :
    (s,u,v)=(t,p,q) := by
  rw [←codec s u v nz plus,eq,codec t p q nt positive]

#print axioms basis
#print axioms forced
#print axioms codec
#print axioms unique
end Concrete
