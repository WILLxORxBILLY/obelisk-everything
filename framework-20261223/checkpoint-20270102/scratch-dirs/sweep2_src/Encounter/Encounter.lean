import ObeliskV6.Bridges.FourStates
namespace RecordCycle
open ObeliskV6.Bridges.FourStates
abbrev T := Nat × Nat × Nat
def triples := L4.flatMap fun a => L4.flatMap fun b => L4.map fun c => (a,b,c)
def live (a b : Nat) := Bq (Bq (a,b)) != (a,b)
def left (s : T) := live s.1 s.2.1
def right (s : T) := live s.2.1 s.2.2
def mixed (s : T) := left s || right s
def hit (s : T) := s.1 == s.2.1 || s.1 == s.2.2 || s.2.1 == s.2.2
def phase (s : T) := 2 * (hit s).toNat + (left s && right s).toNat
def move (s : T) (l f : Bool) : T :=
  if l then
    let p := (if f then Bqinv else Bq) (s.1,s.2.1)
    (p.1,p.2,s.2.2)
  else
    let p := (if f then Bq else Bqinv) (s.2.1,s.2.2)
    (s.1,p.1,p.2)
def checkEdge (s : T) (l f : Bool) :=
  let u := move s l f
  !(if l then left s else right s) ||
    (mixed u && (phase u == (phase s + (if f then 1 else 3)) % 4) &&
      (move u l (!f) == s))
theorem same_test : pairs4.all (fun p => live p.1 p.2 == (p.1%2 != p.2%2)) = true := by decide
theorem every_choice : triples.all (fun s => checkEdge s true true && checkEdge s false true &&
    checkEdge s true false && checkEdge s false false) = true := by decide +kernel
theorem visible : triples.all (fun s => !(mixed s) || (hit s == (decide (phase s ≥ 2)))) = true := by decide +kernel
#print axioms same_test
#print axioms every_choice
#print axioms visible
end RecordCycle

namespace RecordCycle
-- Same Boolean operations as FromReplies.swap and compareInput.
def S (p : Bool × Bool) := (p.2,p.1)
def D (p : Bool × Bool) := (p.1 != false,p.2 != true)
def code (s : T) := (hit s, hit s != (left s && right s))
def law (s : T) (l : Bool) :=
  !(if l then left s else right s) ||
    ((code (move s l true) == D (S (code s))) &&
     (code (move s l false) == S (D (code s))))
theorem liveRow : triples.all (fun s => law s true && law s false) = true := by decide +kernel
theorem square (p : Bool × Bool) : D (S (D (S p))) = (!p.1,!p.2) := by
  obtain ⟨a,b⟩ := p; cases a <;> cases b <;> decide

-- No labels, quandle or geometry in the reduction. Successor uniformity matters.
theorem responseLaw {α : Type} (R : α → α → Prop) (now next : α → Bool)
    (readable : ∀ x y, R x y → now y = next x) (total : ∀ y, ∃ z, R y z) :
    (∀ x y z, R x y → R y z → now z = !(now x)) ↔
    (∀ x y, R x y → (now y,next y) = D (S (now x,next x))) := by
  constructor
  · intro h x y xy
    obtain ⟨z,yz⟩ := total y
    change (_,_) = (next x != false,now x != true)
    rw [readable x y xy, ← readable y z yz, h x y z xy yz]
    cases next x <;> cases now x <;> decide
  · intro h x y z xy yz
    rw [readable y z yz]
    have e := congrArg Prod.snd (h x y xy)
    change next y = (now x != true) at e
    exact e.trans (by cases now x <;> decide)
#print axioms liveRow
#print axioms square
#print axioms responseLaw
end RecordCycle

namespace RecordCycle
-- Observable on transitions, without a choice of successor.
theorem consecutive {α : Type} (R : α → α → Prop) (m : α → Bool) :
    (∀ x y z, R x y → R y z → m z = !(m x)) ↔
    (∀ x y z, R x y → R y z → (m y,m z) = D (S (m x,m y))) := by
  constructor
  · intro h x y z a b
    rw [h x y z a b]
    cases m x <;> cases m y <;> decide
  · intro h x y z a b
    have e := congrArg Prod.snd (h x y z a b)
    change m z = (m x != true) at e
    exact e.trans (by cases m x <;> decide)
#print axioms consecutive
end RecordCycle
