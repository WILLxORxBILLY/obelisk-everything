import Obelisk.Recovery
import Std

namespace ResultClosure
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
def testCases : List (List Edge × Basis) := [
  ([(1,3)], (1,6,4,9)), ([(7,5)], (10,9,15,7)),
  ([(4,8)], (4,8,1,2)), ([(5,6)], (5,6,4,11)),
  ([(6,3)], (11,2,14,6)), ([(3,6)], (7,2,4,10))]
def B (x y : Nat) : Bool :=
  ((x.testBit 0 && y.testBit 1) != (x.testBit 1 && y.testBit 0)) !=
  ((x.testBit 2 && y.testBit 3) != (x.testBit 3 && y.testBit 2))
def img (b : Basis) (x : Nat) : Nat :=
  (if x.testBit 0 then b.1 else 0) ^^^ (if x.testBit 1 then b.2.1 else 0) ^^^
  (if x.testBit 2 then b.2.2.1 else 0) ^^^ (if x.testBit 3 then b.2.2.2 else 0)
def allV := List.range 16
def seed := (allV.drop 1).map fun x => if x == 2 then 3 else x
def sig (l : List Nat) (e : Edge) :=
  ((l.filter (B e.1)).length, (l.filter (B e.2)).length,
   (l.filter fun x => B e.1 x && B e.2 x).length)
def legal (l : List Nat) (e : Edge) :=
  l.contains e.1 && l.contains e.2 && B e.1 e.2
def move (l : List Nat) (e : Edge) := (e.1 ^^^ e.2) :: l.erase e.2
def occ (l : List Nat) (e : Edge) :=
  (l.count e.1, l.count e.2, l.count (e.1 ^^^ e.2))
def check (p : List Edge × Basis) : Bool :=
  let b := p.2
  let first := p.1.headD (0,0)
  let final := move seed first
  legal seed first && (b.1 > 3 || b.2.1 > 3) &&
  allV.all fun x => img b x < 16 && final.count x == final.count (img b x) &&
    allV.all fun y => B x y == B (img b x) (img b y)
def cover := seed.all fun x => seed.all fun y =>
  !B x y || occ seed (x,y) == (2,1,0) ||
  testCases.any fun p => occ seed (x,y) == occ seed (p.1.headD (0,0))
theorem certificates : (testCases.all check && cover) = true := by native_decide

def existsResult (e : Edge) := seed.contains (e.1 ^^^ e.2)
theorem carrier_unreadable : ¬ Recovers (sig seed) existsResult := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e := h (3,5) (7,5) (by native_decide)
  exact (by native_decide : existsResult (3,5) ≠ existsResult (7,5)) e

theorem carrier_repair_lower (extra : Edge → Z)
    (ok : Recovers (fun e => (sig seed e, extra e)) existsResult) :
    extra (3,5) ≠ extra (7,5) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro same
  have hs : sig seed (3,5) = sig seed (7,5) := by native_decide
  have e := ok (3,5) (7,5) (Prod.ext hs same)
  exact (by native_decide : existsResult (3,5) ≠ existsResult (7,5)) e

theorem carrier_repair_upper :
    Recovers (fun e => (sig seed e, existsResult e)) existsResult := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  exact congrArg Prod.snd h

-- Each new observable is generated from the same input.
theorem no_gain (r : X → Y) (f : Y → Z) {T : Type} (t : X → T) :
    Recovers (fun x => (r x, f (r x))) t ↔ Recovers r t := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h p q e
    exact h p q (Prod.ext e (congrArg f e))
  · intro h p q e
    exact h p q (congrArg Prod.fst e)

-- Per stationary outside port, after any sequence of either orientation.
def trial (leftActs : Bool) (p : Bool × Bool) :=
  if leftActs then (p.1, p.1 != p.2) else (p.1 != p.2, p.2)
def response (word : List Bool) (p : Bool × Bool) := word.foldl (fun q d => trial d q) p
theorem all_words (word : List Bool) (p q : Bool × Bool) (e : p = q) :
    response word p = response word q := congrArg (response word) e
theorem held (other : Nat) (h : other = 1 ∨ other = 2) :
    ((3 ^^^ other) = 1 ∨ (3 ^^^ other) = 2) ∧ (other ^^^ 3) = (if other = 1 then 2 else 1) := by
  rcases h with e | e <;> subst other <;> native_decide
end ResultClosure
