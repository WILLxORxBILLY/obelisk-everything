import Obelisk.Recovery
import Std

namespace Onset
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

-- Histories include their endpoints and every performed step.
theorem lower (r : X → Y) (plane : X → Z)
    (collision : ∃ p q, r p = r q ∧ plane p ≠ plane q) :
    ¬ Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨p,q,h,e⟩ := collision
  exact fun f => e (f p q h)

theorem upper (r : X → Y) (plane : X → Z) (decode : Y → Z)
    (ok : ∀ p, decode (r p) = plane p) : Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  rw [← ok p, ← ok q, h]

-- A positive directed contact and images of 1,2,4,8.
abbrev Edge := Nat × Nat
abbrev Basis := Nat × Nat × Nat × Nat
def B (x y : Nat) : Bool :=
  ((x.testBit 0 && y.testBit 1) != (x.testBit 1 && y.testBit 0)) !=
  ((x.testBit 2 && y.testBit 3) != (x.testBit 3 && y.testBit 2))
def img (b : Basis) (x : Nat) : Nat :=
  (if x.testBit 0 then b.1 else 0) ^^^ (if x.testBit 1 then b.2.1 else 0) ^^^
  (if x.testBit 2 then b.2.2.1 else 0) ^^^ (if x.testBit 3 then b.2.2.2 else 0)
def allV := List.range 16
def legal (l : List Nat) (e : Edge) :=
  l.contains e.1 && l.contains e.2 && B e.1 e.2
def move (l : List Nat) (e : Edge) := (e.1 ^^^ e.2) :: l.erase e.2

def opens (u v : Bool) := (!v) && (u != v)
def holds (u v : Bool) := v && (u != v)
theorem localLaw (u v : Bool) :
    opens u v = (u && !v) ∧ holds u v = (!u && v) ∧
    (u != (u != v)) = v := by
  cases u <;> cases v <;> decide

-- On a triangle of fixed actors the current target has two active links.
-- Firing index i turns off i-1 and turns on i+1.
def ring (i j : Nat) := (j == i || j == (i+2)%3)
def advance (i j : Nat) := ring i j != (i != j)
def cycleCheck := (List.range 3).all fun i => (List.range 3).all fun j =>
  (advance i j == ring ((i+1)%3) j) &&
  ((!ring i j && advance i j) == (j == (i+1)%3))
theorem triangle : cycleCheck = true := by native_decide

def cert (l : List Nat) (m : Basis) :=
  (m.1 > 3 || m.2.1 > 3) && allV.all fun x =>
    img m x < 16 && l.count x == l.count (img m x) &&
    allV.all fun y => B x y == B (img m x) (img m y)
def seed := move (allV.drop 1) (1,2)
def second := move seed (3,5)
def examples :=
  opens (B 1 6) (B 2 6) &&
  cert (move seed (3,6)) (7,2,4,10) &&
  cert (move seed (6,3)) (11,2,14,6) &&
  holds (B 1 5) (B 2 5) &&
  holds (B 3 7) (B 5 7) &&
  cert (move second (6,7)) (1,7,4,9)
theorem badBranches : examples = true := by native_decide

-- The old actor supplies a common neighbor after the first step.
-- With one opening, all d-2 other non-target neighbors close.
theorem drift (d edges after : Nat) (h : 3 ≤ d)
    (count : after + (d-2) = edges + 1) :
    after ≤ edges ∧ (after = edges ↔ d = 3) := by omega

-- A repeated vertex would have two surviving neighbors, the actor and
-- the newly linked target, all distinct. A three-neighbor row cannot hold these.
theorem noFour {V : Type} (N : List V) (hn : N.length = 3)
    (a b c d : V) (distinct : [a,b,c,d].Nodup)
    (sub : [a,b,c,d] ⊆ N) : False := by
  have ha : a ∈ N := sub (by simp)
  have hb : b ∈ N := sub (by simp)
  have hc : c ∈ N := sub (by simp)
  have hd : d ∈ N := sub (by simp)
  clear sub
  match N with
  | [_,_,_] => simp at distinct ha hb hc hd; grind
  | [] | [_] | [_,_] | _::_::_::_::_ => simp at hn
end Onset
