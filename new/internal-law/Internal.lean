import Std
set_option autoImplicit false
namespace Internal
class Bank (V : Type) extends Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x
  assoc : ∀ x y z : V, (x+y)+z=x+(y+z)
open Bank
variable {V : Type} [Bank V]
def turn (a b : V) := if B a b then b+a else b
def active (a : V) := ∃ z, B a z = true
theorem right (a b c : V) : B a (b+c) = (B a b ^^ B a c) := by
  rw [recp,lin,recp b,recp c]

theorem ne (x y : V) (h : B x y = true) : x ≠ y := by
  rintro rfl
  simp [silent] at h

theorem noPartner (x : V) (f : V → V)
    (eqv : ∀ a b, f (turn a b) = turn a (f b)) : B x (f x) = false := by
  cases h : B x (f x)
  · rfl
  · have e := eqv x x
    simp [turn,silent,h] at e
    have t := congrArg (fun z => B z (f x)) e
    simp [lin,silent,h] at t

def cycle (p : V × V) := (p.1+p.2,p.1)
theorem orderThree (p q : V) : cycle (cycle (cycle (p,q))) = (p,q) := by
  simp [cycle,show p+q+p=q by rw [comm p q,cancel],show q+(p+q)=p by rw [comm q,cancel]]
theorem distinct (p q : V) (h : B p q = true) : cycle (p,q) ≠ cycle (cycle (p,q)) := by
  intro e
  have f := congrArg (fun z => B p z.2) e
  simp [cycle,right,silent,h] at f

def push (x u v : V) := (x+u,turn (x+v) x + x,u)
theorem idle (x o : V) (e : ∀ a : V, a+o=a) (z : x+x=o) :
    push x o o = (x,o,o) := by simp [push,turn,e,silent,z]
theorem receive (x y o : V) (e : ∀ a : V, a+o=a) (z : x+x=o) :
    push x y o = (x+y,o,y) := by simp [push,turn,e,silent,z]
theorem act (x y o : V) (e : ∀ a : V, a+o=a) (h : B x y = true) :
    push x o y = (x,x+y,o) := by
  simp [push,turn,e,lin,recp y x,h,silent]
  rw [comm x (x+y),cancel]

inductive Code (W : Type) where
 | idle : W → Code W
 | recv : W → W → Code W
 | act : W → W → Code W
def window : Code V → V × V × V
 | .idle x => (x,x,x)
 | .recv x y => (x,x+y,x+y)
 | .act x y => (x,x,x+y)
def decode (z : V × V × V) [DecidableEq V] : Code V :=
 if z.1 ≠ z.2.1 then .recv z.1 (z.2.1+z.1) else
 if z.1 ≠ z.2.2 then .act z.1 (z.2.2+z.1) else .idle z.1
def ok : Code V → Prop
 | .idle _ => True
 | .recv x y | .act x y => B x y = true
theorem recover [DecidableEq V] (c : Code V) (h : ok c) : decode (window c) = c := by
  have aux : ∀ x y : V, B x y = true → x ≠ x+y := by
    intro x y b eq
    have f := congrArg (fun z => B x z) eq
    simp [right,silent,b] at f
  have add : ∀ x y : V, x+y+x=y := by intro x y; rw [comm x y,cancel]
  cases c with
  | idle x => simp [window,decode]
  | recv x y => simp [window,decode,aux x y h,add]
  | act x y => simp [window,decode,aux x y h,add]

theorem repeated {S D : Type} (R : S → D) (F : S → S)
    (h : ∀ x y, R x = R y → R (F x) = R (F y)) (n : Nat) (x y : S) (e : R x = R y) :
    R (Nat.repeat F n x) = R (Nat.repeat F n y) := by
  induction n with
  | zero => exact e
  | succ n ih => exact h _ _ ih

inductive Phase | a | b | c deriving DecidableEq
open Phase
theorem two (p q r : Phase) (hp : p ≠ a) (hq : q ≠ b) (hr : r ≠ c)
  (m : p ≠ q) (n : q ≠ r) (k : p ≠ r) :
  (p,q,r)=(b,c,a) ∨ (p,q,r)=(c,a,b) := by
  cases p <;> cases q <;> cases r <;> simp_all

#print axioms noPartner
#print axioms orderThree
#print axioms distinct
#print axioms idle
#print axioms receive
#print axioms act
#print axioms recover
#print axioms repeated
#print axioms two
theorem noSpread {S D : Type} (R : S → D) (F : S → S)
    (h : ∀ x y, R x = R y → R (F x) = R (F y))
    (m : Nat) (ret : ∀ x, Nat.repeat F m (F x) = x) (x y : S) :
    R (F x) = R (F y) ↔ R x = R y := by
  constructor
  · intro eq
    have e := repeated R F h m _ _ eq
    simpa only [ret] using e
  · exact h x y

theorem reveal {S D : Type} (R : S → D) (F : S → S)
    (h : ∀ x y, R x = R y → R (F x) = R (F y))
    (x y : S) (n : Nat) (diff : R (Nat.repeat F n x) ≠ R (Nat.repeat F n y)) :
    R x ≠ R y := fun e => diff (repeated R F h n x y e)
#print axioms noSpread
#print axioms reveal
end Internal
