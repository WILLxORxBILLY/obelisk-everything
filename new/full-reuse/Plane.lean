import Std
namespace Plane
inductive C where | a | b | c deriving DecidableEq, Repr
open C
def t : C → C → C
 | a,a => a | b,b => b | c,c => c
 | a,b | b,a => c
 | b,c | c,b => a
 | a,c | c,a => b

def encode : C → Bool × Bool
 | a => (true,false) | b => (false,true) | c => (true,true)

def f18 (x y : Bool × Bool) :=
 if ((x.1 && y.2) ^^ (x.2 && y.1)) then (x.1 ^^ y.1,x.2 ^^ y.2) else y

theorem actual (x y : C) : encode (t x y) = f18 (encode x) (encode y) := by
  cases x <;> cases y <;> rfl
theorem reverse (u x : C) : t u (t u x) = x := by
  cases u <;> cases x <;> rfl
theorem allPairs (x y : C) : t (t x y) x = y := by
  cases x <;> cases y <;> rfl
theorem uniqueActor (x u v : C) (h : t u x = t v x) : u = v := by
  cases x <;> cases u <;> cases v <;> first | rfl | contradiction

def tri (x y z : C) :=
 let q := t x z
 let r := t q x
 let s := t r y
 let u := t s r
 let v := t u s
 let w := t q v
 let h := t w q
 ((u,w,h),decide (x ≠ z ∧ q ≠ x ∧ r ≠ y ∧ s ≠ r ∧ u ≠ s ∧ q ≠ v ∧ w ≠ q))
theorem positiveSwap (x y z : C) (h : x ≠ z) (j : y ≠ z) :
    tri x y z = ((y,x,z),true) := by
  cases x <;> cases y <;> cases z <;> first | contradiction | rfl

abbrev V := Array C
abbrev W := List (Nat × Nat)
def round (v : V) (w : W) : V × Bool :=
 w.foldl (fun (u,f) (i,j) =>
  let x := u[i]?.getD a
  let y := u[j]?.getD a
  (u.setIfInBounds j (t x y), f && decide (i < u.size ∧ j < u.size ∧ x ≠ y))) (v,true)
def loop (s : V) (w : W) :=
 (List.range 12).foldl (fun (v,f,R) _ =>
   let (u,h) := round v w
   (u, f && h, ((v[0]?.getD a,u[0]?.getD a)::R))) (s,true,([] : List (C × C)))
def complete (R : List (C × C)) :=
 [a,b,c].all fun x => [a,b,c].all fun y => R.contains (x,y)
def cold := #[a,a,b,a]
def hot := #[a,a,b,c,b,c]
def word4 : W := [(0,1),(1,2),(3,0),(2,3)]
def word6 : W := [(0,2),(1,3),(1,5),(2,0),(5,1),(4,1),(1,3),(2,1),(1,2),
 (3,2),(2,3),(4,3),(0,3),(3,0),(5,0),(0,5),(4,5),(5,4)]
theorem four : (loop cold word4).1 = cold ∧ complete (loop cold word4).2.2 := by decide
set_option maxRecDepth 12000 in
set_option maxHeartbeats 1000000 in
theorem six : (loop hot word6).1 = hot ∧ (loop hot word6).2.1 ∧ complete (loop hot word6).2.2 := by decide
#print axioms actual
#print axioms reverse
#print axioms allPairs
#print axioms uniqueActor
#print axioms positiveSwap
#print axioms four
#print axioms six
end Plane

-- An m-letter word determining its successor promotes closure at m+1 to
-- genuine closure of entire futures. Histories are already rooted at all phases.
namespace Window
variable {X : Type} (R : (Nat → X) → Prop) (m : Nat)
def deterministic : Prop :=
  ∀ x y, R x → R y → ∀ i, (∀ j < m, x (i+j) = y (i+j)) → x (i+m) = y (i+m)
def fits (u : Nat → X) : Prop :=
  ∀ i, ∃ x, R x ∧ ∀ j ≤ m, x (i+j) = u (i+j)

theorem extension (h : deterministic R m) (u : Nat → X) (g : fits R m u) :
    ∃ x, R x ∧ ∀ n, x n = u n := by
  obtain ⟨x,hx,base⟩ := g 0
  refine ⟨x,hx,?_⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases b : n ≤ m
    · simpa only [Nat.zero_add] using base n b
    let i := n-m
    have hi : i+m = n := by omega
    obtain ⟨y,hy,matchY⟩ := g i
    have agree : ∀ j < m, x (i+j) = y (i+j) := by
      intro j hj
      exact (ih (i+j) (by omega)).trans (matchY j (by omega)).symm
    have fin := (h x y hx hy i agree).trans (matchY m (by omega))
    rwa [hi] at fin
#print axioms extension
end Window
