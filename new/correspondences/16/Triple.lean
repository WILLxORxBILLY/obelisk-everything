import Std
namespace Cut
-- Local plane in the ordered basis (entry A, entry X).
abbrev V := Bool × Bool
def add (x y : V) : V := (x.1 ^^ y.1, x.2 ^^ y.2)
def b (x y : V) := (x.1 && y.2) ^^ (x.2 && y.1)
def q (x : V) := x.1 && x.2
abbrev Bank := V × V × V
def pair (r : Bank) := b r.2.1 r.2.2
def pinned (r : Bank) := (r.1.2 ^^ r.2.1.2) ^^ r.2.2.1
def intrinsic (r : Bank) := (b r.1 r.2.2 ^^ q r.1) ^^ q r.2.1
def live (s : Bool) : Bank := ((true,false),(s,true),(false,true))
inductive Act where | idle | ax | aj | xa | xj | ja | jx
deriving DecidableEq, Repr
open Act
def turn (x y : V) := if b x y then add y x else y
def act (e : Act) (r : Bank) : Bank :=
 let (a,x,j) := r
 match e with
 | idle => r
 | ax => (a,turn a x,j)
 | aj => (a,x,turn a j)
 | xa => (turn x a,x,j)
 | xj => (a,x,turn x j)
 | ja => (turn j a,x,j)
 | jx => (a,turn j x,j)
def diag (v : V) := v.1 ^^ v.2
def single (r : Bank) := (b r.1 r.2.2 ^^ diag r.1) ^^ diag r.2.1
theorem diagonal (s : Bool) (e : Act) :
 single (act e (live s)) = intrinsic (act e (live s)) := by
 cases s <;> cases e <;> decide +kernel
#print axioms diagonal

def obs (m : Bool) (r : Bank) := (pair r, if m then pinned r else intrinsic r)
abbrev accept (m s : Bool) (r : Bank) :=
 obs m r = obs m (live s) ∨ (s = false ∧ obs m r = obs m (live true))
theorem firstDeviation (m s : Bool) (e : Act) :
 accept m s (act e (live s)) ↔
 act e (live s) = live s ∨ (s = false ∧ e = ax) := by
 cases m <;> cases s <;> cases e <;> decide +kernel

inductive Pass (m : Bool) : Bank → List Act → Bank → Prop where
 | stop (r) : Pass m r [] r
 | more (r e l t) (h : accept m (pair r) (act e r)) (p : Pass m (act e r) l t) :
     Pass m r (e::l) t

inductive Clean : Bool → List Act → Bank → Prop where
 | stop (s) : Clean s [] (live s)
 | wait (s e l t) (h : act e (live s) = live s) (p : Clean s l t) : Clean s (e::l) t
 | fire (l t) (p : Clean true l t) : Clean false (ax::l) t

theorem sound (m s : Bool) (l : List Act) (r : Bank)
    (h : Pass m (live s) l r) : Clean s l r := by
 induction l generalizing s with
 | nil => cases h; exact .stop s
 | cons e l ih =>
   cases h with
   | more _ _ _ _ a p =>
     have hp : pair (live s) = s := by cases s <;> decide
     rw [hp] at a
     rcases (firstDeviation m s e).mp a with eq | ⟨rfl,rfl⟩
     · rw [eq] at p
       exact .wait _ _ _ _ eq (ih s p)
     · exact .fire _ _ (ih true p)

theorem reset : act ax (act ax (live false)) = live false := by decide +kernel

theorem hidden {X Y : Type} (obs0 : X → Y) (goal : X → Bool) (u v : X)
    (e : obs0 u = obs0 v) (d : goal u ≠ goal v) :
    ¬ ∃ f : Y → Bool, ∀ x, f (obs0 x) = goal x := by
 rintro ⟨f,h⟩
 exact d ((h u).symm.trans ((congrArg f e).trans (h v)))

#print axioms firstDeviation
#print axioms sound
#print axioms reset
#print axioms hidden
end Cut
