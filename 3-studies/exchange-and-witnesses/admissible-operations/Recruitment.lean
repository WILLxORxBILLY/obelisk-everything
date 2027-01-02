import Obelisk.Recovery
import Std

namespace Recruitment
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
  ([(1,7)], (1,7,4,9)), ([(5,3)], (5,2,4,10)),
  ([(3,6)], (7,2,4,10)), ([(6,3)], (11,2,14,6))]
def B (x y : Nat) : Bool :=
  ((x.testBit 0 && y.testBit 1) != (x.testBit 1 && y.testBit 0)) !=
  ((x.testBit 2 && y.testBit 3) != (x.testBit 3 && y.testBit 2))
def img (b : Basis) (x : Nat) : Nat :=
  (if x.testBit 0 then b.1 else 0) ^^^ (if x.testBit 1 then b.2.1 else 0) ^^^
  (if x.testBit 2 then b.2.2.1 else 0) ^^^ (if x.testBit 3 then b.2.2.2 else 0)
def allV := List.range 16
def seed := (allV.drop 1).map fun x => if x == 2 then 3 else x
def legal (l : List Nat) (e : Edge) :=
  l.contains e.1 && l.contains e.2 && B e.1 e.2
def move (l : List Nat) (e : Edge) := (e.1 ^^^ e.2) :: l.erase e.2
def check (p : List Edge × Basis) : Bool :=
  let b := p.2
  let first := p.1.headD (0,0)
  let final := move seed first
  legal seed first && (b.1 > 3 || b.2.1 > 3) &&
  allV.all fun x => img b x < 16 && final.count x == final.count (img b x) &&
    allV.all fun y => B x y == B (img b x) (img b y)
-- Signature is (held side acts, newcomer sees both). The acting edge is positive.
def kind (e : Edge) :=
  let out := e.1 == 1 || e.1 == 3
  let t := if out then e.2 else e.1
  (out, B 1 t && B 3 t)
def cover := [true,false].all fun u => [true,false].all fun v =>
  testCases.any fun p => kind (p.1.headD (0,0)) == (u,v)
theorem certificates : (testCases.all check && cover) = true := by native_decide

-- Role bit on the positive held endpoint of a one-link offer.
def resultSide (e : Edge) := e.1 == 3
def permit (e : Edge) := (kind e == (true,false)) && resultSide e
theorem roleLower (r : Edge → Z) (h : Recovers (fun e => (kind e,r e)) permit) :
    r (3,5) ≠ r (1,7) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres] at h
  intro he
  have eq : kind (3,5) = kind (1,7) := by native_decide
  exact (by native_decide : permit (3,5) ≠ permit (1,7))
    (h (3,5) (1,7) (Prod.ext eq he))

theorem roleUpper : Recovers (fun e => (kind e,resultSide e)) permit := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  have e : kind p = kind q := congrArg Prod.fst h
  have f : resultSide p = resultSide q := congrArg Prod.snd h
  simp only [permit,e,f]

theorem nativeRound : (allV.all fun t =>
  if t != 1 && B 3 t && !B 1 t then
    (t % 4 == 1 && t >= 5 && B 1 (3 ^^^ t) && B 3 (3 ^^^ t) &&
      (3 ^^^ (3 ^^^ t)) == t)
  else true) = true := by native_decide

-- u and v are the two old comparisons. After the encounter they are u and u XOR v.
theorem earlierParity (u v : Bool) :
    (((u != v) && (u != (u != v))) = ((!u) && (u != v))) := by
  cases u <;> cases v <;> rfl

-- One-link offers with the held endpoint acting. No old endpoint ordering is read.
def oneLink (t : Nat) := B 1 t != B 3 t
def before (t : Nat) := B 1 t != B 2 t
def wanted (t : Nat) := (!B 1 t) && B 3 t
theorem parityRepair :
    Recovers (fun t => (oneLink t, before t)) wanted := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  have f : ∀ t, wanted t = (oneLink t && before t) := by
    intro t
    have e : B 3 t = (B 1 t != B 2 t) := by
      unfold B
      cases t.testBit 0 <;> cases t.testBit 1 <;> rfl
    unfold wanted oneLink before
    rw [e]
    cases B 1 t <;> cases B 2 t <;> rfl
  intro p q h
  have a : oneLink p = oneLink q := congrArg Prod.fst h
  have b : before p = before q := congrArg Prod.snd h
  rw [f p, f q, a, b]
end Recruitment
