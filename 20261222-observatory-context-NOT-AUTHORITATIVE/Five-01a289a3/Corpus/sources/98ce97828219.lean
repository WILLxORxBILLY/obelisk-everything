import Obelisk.Recovery
import Std

namespace Joint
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
  ([(1,3)], (1,6,4,9)), ([(1,6)], (1,6,4,9)),
  ([(7,5)], (10,9,15,7)), ([(3,6)], (7,2,4,10)),
  ([(4,8)], (4,8,1,2)), ([(4,10),(5,8)], (4,10,5,2)),
  ([(4,11),(5,9)], (4,11,5,6)), ([(6,5)], (6,5,4,11)),
  ([(6,3)], (11,2,14,6)), ([(6,8)], (6,8,9,2)),
  ([(6,10),(5,8)], (15,2,6,10)), ([(7,8),(5,9)], (10,9,7,8)),
  ([(7,11)], (7,11,13,14))]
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
def check (p : List Edge × Basis) : Bool :=
  let b := p.2
  let first := p.1.headD (0,0)
  let k := sig seed first
  let mid := move seed first
  let last := p.1.getD 1 (0,0)
  let final := if p.1.length == 1 then mid else move mid last
  legal seed first &&
  (p.1.length == 1 || (p.1.length == 2 && legal mid last && sig mid last == k)) &&
  (b.1 > 3 || b.2.1 > 3) &&
  allV.all fun x => img b x < 16 && final.count x == final.count (img b x) &&
    allV.all fun y => B x y == B (img b x) (img b y)
def cover := seed.all fun x => seed.all fun y =>
  !B x y || testCases.any fun p => sig seed (x,y) == sig seed (p.1.headD (0,0))
theorem certificates : testCases.all check && cover = true := by native_decide
end Joint
