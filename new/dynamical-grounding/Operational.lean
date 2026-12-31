import Std
namespace Operational

variable {X Y A R : Type}

/-- Any adaptive experiment on the common state, including a public refusal. -/
inductive Plan (A R : Type)
| stop
| call (a : A) (next : R → Plan A R)

def trace (step : X → A → R × X) (x : X) : Plan A R → List R
| .stop => []
| .call a k => let (r,y) := step x a; r :: trace step y (k r)

theorem indistinguishable (f : X → A → R × X) (g : Y → A → R × Y)
    (same : X → Y → Prop)
    (law : ∀ x y, same x y → ∀ a, (f x a).1 = (g y a).1 ∧ same (f x a).2 (g y a).2)
    (p : Plan A R) (x : X) (y : Y) (h : same x y) :
    trace f x p = trace g y p := by
  induction p generalizing x y with
  | stop => rfl
  | call a k ih =>
    obtain ⟨eq,st⟩ := law x y h a
    simp only [trace]
    rw [eq, ih _ _ _ st]

theorem fixedDelta : ∀ old hit reads : Bool,
    (old ^^ (old ^^ (hit && reads))) = (hit && reads) := by decide +kernel
theorem quadraticDelta : ∀ old hit qa : Bool,
    (old ^^ (old ^^ (hit && (qa ^^ true)))) = (hit && (!qa)) := by decide +kernel
theorem diagonal : ∀ old hit reads : Bool,
    ((old ^^ (hit && reads)) ^^ (hit && reads)) = old := by decide +kernel

/-- A product of forbidden perturbations preserves a local update. -/
inductive Steps (edge : X → X → Prop) : X → X → Prop
| refl (x) : Steps edge x x
| cons {x y z} : edge x y → Steps edge y z → Steps edge x z

theorem periods (edge : X → X → Prop) (write : X → Y) :
    (∀ x y, edge x y → write x = write y) ↔
    (∀ x y, Steps edge x y → write x = write y) := by
  constructor
  · intro h x y chain
    induction chain with
    | refl => rfl
    | cons step _ ih => exact (h _ _ step).trans ih
  · intro h x y e
    exact h x y (.cons e (.refl y))

/-- A gate locality query tests whether the sensor vanishes on all forbidden vertices. -/
theorem oneRow (probe allowed : X → Bool) :
    (∀ x, allowed x = false → probe x = false) ↔
    (∀ x, probe x = true → allowed x = true) := by
  constructor
  · intro h x eq
    cases y : allowed x
    · rw [h x y] at eq; contradiction
    · rfl
  · intro h x eq
    cases y : probe x
    · rfl
    · rw [h x y] at eq; contradiction

theorem exactOne : ∀ a b c : Bool,
    ((a ^^ b) ^^ (c ^^ (a && b && c))) =
    decide (a.toNat + b.toNat + c.toNat = 1) := by decide +kernel

theorem maj : ∀ a b c : Bool,
    (((a && b) ^^ (a && c)) ^^ (b && c)) =
    decide (2 ≤ a.toNat + b.toNat + c.toNat) := by decide +kernel

theorem gauge (x y z : Int) (xy : x+y = 0) (yz : y+z = 0) (zx : z+x = 0) :
    x=0 ∧ y=0 ∧ z=0 := by omega

/-- Seven actual interval probes. The five low bits are incidence with the pins. -/
abbrev Col := BitVec 5
def dot5 (a b : Col) : Bool :=
  let z := a &&& b
  z.getLsbD 0 ^^ z.getLsbD 1 ^^ z.getLsbD 2 ^^ z.getLsbD 3 ^^ z.getLsbD 4
def unique (a b c j : Col) : Bool :=
  let x := dot5 a j
  let y := dot5 b j
  let z := dot5 c j
  (x ^^ y) ^^ (z ^^ (x && y && z))
def observed (a b c : Col) : Bool :=
  unique a b c 2 && !unique a b c 3 && unique a b c 8 &&
  unique a b c 15 && !unique a b c 24 && unique a b c 30 && unique a b c 31

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
theorem twoTables : ∀ a b c : Col, a ≤ b → b ≤ c → observed a b c = true →
    (a=9 ∧ b=18 ∧ c=21) ∨ (a=10 ∧ b=17 ∧ c=21) := by decide +kernel

-- Charge on P + three outside vertices, internal edges ab, ac, bc.
def oddAt (a b c : Col) (h : BitVec 3) (z : Nat) : Bool :=
  let p : Col := BitVec.ofNat 5 z
  let w : BitVec 3 := BitVec.ofNat 3 (z / 32)
  let x := w.getLsbD 0
  let y := w.getLsbD 1
  let t := w.getLsbD 2
  dot5 p 31 ^^ dot5 p (p >>> 1) ^^ x ^^ y ^^ t ^^
    (x && dot5 a p) ^^ (y && dot5 b p) ^^ (t && dot5 c p) ^^
    (x && y && h.getLsbD 0) ^^ (x && t && h.getLsbD 1) ^^ (y && t && h.getLsbD 2)
def oddCount (a b c : Col) (h : BitVec 3) :=
  ((List.range 256).filter (oddAt a b c h)).length

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
theorem reject : ∀ h : BitVec 3, oddCount 9 18 21 h ≠ 120 := by decide +kernel
theorem select : ∀ h : BitVec 3, oddCount 10 17 21 h = 120 ↔ h = 1 := by decide +kernel

theorem cube (a b c : Col) (h : BitVec 3) (ab : a ≤ b) (bc : b ≤ c)
    (charge : oddCount a b c h = 120) :
    observed a b c = true ↔ (a=10 ∧ b=17 ∧ c=21 ∧ h=1) := by
  constructor
  · intro obs
    rcases twoTables a b c ab bc obs with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
    · exact False.elim (reject h charge)
    · exact ⟨rfl,rfl,rfl,(select h).mp charge⟩
  · rintro ⟨rfl,rfl,rfl,rfl⟩
    decide +kernel
end Operational
#print axioms Operational.indistinguishable
#print axioms Operational.fixedDelta
#print axioms Operational.quadraticDelta
#print axioms Operational.diagonal
#print axioms Operational.periods
#print axioms Operational.oneRow
#print axioms Operational.exactOne
#print axioms Operational.maj
#print axioms Operational.gauge
#print axioms Operational.twoTables
#print axioms Operational.reject
#print axioms Operational.select
#print axioms Operational.cube
