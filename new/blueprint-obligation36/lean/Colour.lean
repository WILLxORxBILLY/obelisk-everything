import Std
namespace Colour36

def norm (x : Nat) : Nat :=
  let a := x &&& 1
  let b := (x >>> 1) &&& 1
  let c := (x >>> 2) &&& 1
  let d := (x >>> 3) &&& 1
  let p := a &&& c
  let q := b &&& d
  let r := (a ^^^ b) &&& (c ^^^ d)
  (a ^^^ b ^^^ p ^^^ q ^^^ d) + 2*(b ^^^ r ^^^ p ^^^ c)

set_option maxHeartbeats 6000000
theorem code : ∀ i : Fin 15, 0 < norm (i.val+1) ∧ norm (i.val+1) < 4 := by decide +kernel
theorem line : ∀ i j : Fin 15, i ≠ j →
    norm (i.val+1) = norm (j.val+1) →
    norm ((i.val+1) ^^^ (j.val+1)) ≠ norm (i.val+1) := by decide +kernel

-- The alternating five-step grade return in a three-element hot plane.
def T (u v : Nat) := if u = v then v else u ^^^ v
def arm (p : Nat × Nat) := (p.1,T p.1 p.2)
def hub (p : Nat × Nat) := (T p.2 p.1,p.2)
def path (p : Nat × Nat) :=
  let q := arm p
  let r := hub q
  let s := arm r
  let t := hub s
  [q.2,r.2,s.2,t.2,(arm t).2]

theorem away : ∀ i j : Fin 3, i ≠ j →
    let a := i.val+1
    let x := j.val+1
    path (a,x) = [a ^^^ x,a ^^^ x,a,a,x] ∧ a ^^^ x ≠ x := by decide +kernel

-- For a binary colouring of the edges of K6, fix a vertex. Three of
-- its incident edges agree. Those three endpoints must give a
-- monochromatic triangle among the four vertices.
theorem three (a b c d e : Bool) :
    (a=b ∧ b=c) ∨ (a=b ∧ b=d) ∨ (a=b ∧ b=e) ∨ (a=c ∧ c=d) ∨
    (a=c ∧ c=e) ∨ (a=d ∧ d=e) ∨ (b=c ∧ c=d) ∨ (b=c ∧ c=e) ∨
    (b=d ∧ d=e) ∨ (c=d ∧ d=e) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide +kernel
theorem triangle (spoke p q r : Bool) :
    p=spoke ∨ q=spoke ∨ r=spoke ∨ (p=q ∧ q=r) := by
  cases spoke <;> cases p <;> cases q <;> cases r <;> decide +kernel

#print axioms code
#print axioms line
#print axioms away
#print axioms three
#print axioms triangle
end Colour36
