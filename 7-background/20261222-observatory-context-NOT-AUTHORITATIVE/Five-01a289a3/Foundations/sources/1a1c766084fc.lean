import Obelisk
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace Sq
open Finset
open scoped Classical
variable {X R : Type}
def Works (f : X → R) : Prop :=
  ∃ d : {r // ∃ x, f x = r} → X, ∀ x, d ⟨f x,x,rfl⟩ = x

theorem criterion (r : X → R) : Works r ↔ Function.Injective r := by
  unfold Works
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ => h _ _,fun h _ _ e => h e⟩

abbrev D := Fin 4
abbrev L := Fin 6
abbrev State := L × L × D
abbrev Q := D × D × D
def lin (a : L) (i : D) : Nat :=
  if i.val = 0 then 0 else if i.val = 1 then a.val/2+1
  else if i.val = 2 then (if a.val%2 = 0 then (if a.val < 2 then 2 else 1)
    else (if a.val < 4 then 3 else 2))
  else (if a.val%2 = 1 then (if a.val < 2 then 2 else 1)
    else (if a.val < 4 then 3 else 2))

def asks (q : Q) (a : State) : Bool :=
  (lin a.1 q.1 ^^^ lin a.2.1 q.2.1 ^^^ a.2.2.val) == q.2.2.val

def word (qs : List Q) (a : State) := qs.map (fun q => asks q a)

def first : List Q := [(2,3,3),(1,2,3),(2,1,0),(3,1,2),(2,3,2),(3,0,2),
  (3,0,3),(2,3,1),(0,2,3),(2,1,2),(1,1,0),(1,2,0),(0,0,3)]
def second : List Q := [(3,1,2),(2,3,2),(1,3,2),(0,2,3),(1,2,1),
  (0,2,1),(1,3,1),(3,1,3),(2,1,2),(3,2,3)]

def test (qs : List Q) (give : Bool) (x y : State) : Bool :=
  (give && x.2.2 != y.2.2) || x == y || word qs x != word qs y

def allStates (p : State → Bool) : Bool :=
  (List.finRange 6).all fun x => (List.finRange 6).all fun y =>
    (List.finRange 4).all fun d => p (x,y,d)
theorem allCases (p : State → Bool) (ok : allStates p = true) (x : State) :
    p x = true := by
  simp [allStates, List.all_eq_true] at ok
  exact ok x.1 x.2.1 x.2.2

set_option maxHeartbeats 6000000 in
set_option maxRecDepth 4096 in
theorem blocks :
    (allStates fun x => allStates (test first false x)) = true ∧
    (allStates fun x => allStates (test second true x)) = true := by
  decide +kernel

theorem block1 {x y : State} (e : word first x = word first y) : x = y := by
  have h := allCases _ (allCases _ blocks.1 x) y
  simpa [test,e] using h

theorem block2 {x y : State} (e : word second x = word second y)
    (d : x.2.2 = y.2.2) : x = y := by
  have h := allCases _ (allCases _ blocks.2 x) y
  simpa [test,e,d] using h

def triple (d : Nat) := [d == 1,d == 2,d == 3]
def delta (x y z : D) := x.val ^^^ y.val ^^^ z.val
def read (a b : List Q) (s : State × State × D) :=
  (word a s.1,word b s.2.1,triple s.2.2.val,triple (delta s.1.2.2 s.2.1.2.2 s.2.2))
theorem offsets : (∀ x y : D, triple x.val = triple y.val → x = y) ∧
    (∀ x y y' z : D, triple (delta x y z) = triple (delta x y' z) → y = y') := by
  decide

theorem panel29 : first.length + second.length + 6 = 29 ∧ Works (read first second) := by
  refine ⟨rfl,(criterion _).mpr ?_⟩
  rintro ⟨x,y,z⟩ ⟨a,b,c⟩ e
  simp only [read,Prod.mk.injEq] at e
  obtain ⟨u,v,r,s⟩ := e
  obtain rfl := block1 u
  obtain rfl := offsets.1 z c r
  obtain rfl := block2 v (offsets.2 _ _ _ _ s)
  rfl
end Sq
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Sq.criterion
#print axioms Sq.allCases
#print axioms Sq.blocks
#print axioms Sq.block1
#print axioms Sq.block2
#print axioms Sq.offsets
#print axioms Sq.panel29
