import Operational
namespace Dynamics
open Operational
set_option maxHeartbeats 14000000
set_option maxRecDepth 16384
set_option synthInstance.maxSize 4096

/-- Relabelling of the state commutes with the common act and matches every release. -/
theorem gauge {X Y U O : Type} (step : X → U → X) (next : Y → U → Y)
    (see : X → O) (peek : Y → O) (τ : X → Y)
    (law : ∀ x u, τ (step x u) = next (τ x) u)
    (reads : ∀ x, peek (τ x) = see x) (x : X) (w : List U) :
    peek (w.foldl next (τ x)) = see (w.foldl step x) := by
  induction w generalizing x with
  | nil => exact reads x
  | cons a l ih =>
    simp only [List.foldl_cons, ← law]
    exact ih _

/-- In the symmetric prefix walk, scaled diagonal data on root-incident launches
    contain the new moment with coefficient one and terms fixed by older data. -/
theorem recover (old : Nat → (Nat → Int) → Int)
    (prior : ∀ t f g, (∀ k, k < t → f k = g k) → old t f = old t g)
    (f g : Nat → Int) (T : Nat)
    (same : ∀ t, t ≤ T → f t + old t f = g t + old t g) :
    ∀ t, t ≤ T → f t = g t := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro h
    have lower := prior t f g (fun k hk => ih k hk (by omega))
    have eq := same t h
    omega

/-- Actual integer recurrence on the five-cut square. Inputs are eight times X. -/
abbrev Seed := Nat → Nat → Int
def first (i j : Nat) : Int :=
  if (i=0 ∧ j=1) ∨ (i=1 ∧ j=0) then 8 else 0
def alt (i j : Nat) : Int :=
  first i j + (if (i=1 ∧ j=4) ∨ (i=4 ∧ j=1) then 9 else 0)
    - (if (i=2 ∧ j=3) ∨ (i=3 ∧ j=2) then 3 else 0)
    + (if (i=3 ∧ j=4) ∨ (i=4 ∧ j=3) then 3 else 0)
def cell (s : Seed) : Nat → Nat → Nat → Int
  | 0, i,j => s i j
  | t+1,i,j =>
      (if i=0 then 0 else cell s t (i-1) j) + (if i=4 then 0 else cell s t (i+1) j) +
      (if j=0 then 0 else cell s t i (j-1)) + (if j=4 then 0 else cell s t i (j+1))
def record (s : Seed) (u : Nat) : List Int :=
  [cell s 1 0 0,cell s 1 1 1,cell s 1 u u,cell s 2 0 0,cell s 2 1 1,
   cell s 3 0 0,cell s 3 1 1,cell s 3 u u,cell s 4 0 0,cell s 4 1 1]
theorem alias : record first 2 = record alt 3 := by decide +kernel
theorem separate : cell first 5 0 0 = 560 ∧ cell alt 5 0 0 = 590 := by decide +kernel

/-- Coordinates of an unknown frame, with pins first. -/
abbrev State := Col × Bool × Bool × Bool
def tick (u v w : Col) (h : BitVec 3) (s : State) : State :=
  let (p,x,y,z) := s
  let a := h.getLsbD 0
  let b := h.getLsbD 1
  let c := h.getLsbD 2
  (((p <<< 1) ^^^ (p >>> 1)) ^^^ (if x then u else 0) ^^^
    (if y then v else 0) ^^^ (if z then w else 0),
   dot5 p u ^^ (y && a) ^^ (z && b),
   dot5 p v ^^ (x && a) ^^ (z && c),
   dot5 p w ^^ (x && b) ^^ (y && c))
def responses (u v w : Col) (h : BitVec 3) (p : Col) : Col × Col :=
  let act := tick u v w h
  let y := act (act (p,false,false,false))
  (y.1,(act y).1)
def tests (u v w : Col) (h : BitVec 3) :=
  responses u v w h 1 = (1,2) ∧ responses u v w h 8 = (8,20)
instance (u v w : Col) (h : BitVec 3) : Decidable (tests u v w h) := by
  unfold tests
  infer_instance
def U (s : Bool) : Col := if s then 14 else 10
def V (s j k : Bool) : Col := 1 + (if j then 2 else 0) + (if s then 8 else 0) + (if k then 16 else 0)
def gramBit (a b : BitVec 3) :=
  let z := a &&& b
  z.getLsbD 0 ^^ z.getLsbD 1 ^^ z.getLsbD 2

/-- After renaming the three exterior lanes, first row 110 and middle high bit set. -/
theorem normalize : ∀ b c d e : BitVec 3, c.getLsbD 2 = true →
    gramBit 6 b = false → gramBit 6 c = true → gramBit 6 d = false → gramBit 6 e = false →
    gramBit d b = true → gramBit d c = false → gramBit d d = true → gramBit d e = false →
    (b = 1 ∨ b = 7) ∧ ((c=4 ∧ d=1) ∨ (c=5 ∧ d=7)) ∧ (e=0 ∨ e=6) := by
  decide +kernel

theorem select : ∀ s j k : Bool, ∀ h : BitVec 3,
    tests (U s) (V s j k) (V s j k + 4) h →
    oddCount (U s) (V s j k) (V s j k + 4) h = 120 →
    s=false ∧ j=false ∧ k=true ∧ h=1 := by decide +kernel
theorem attain : tests 10 17 21 1 ∧ oddCount 10 17 21 1 = 120 := by decide +kernel
end Dynamics
#print axioms Dynamics.gauge
#print axioms Dynamics.recover
#print axioms Dynamics.alias
#print axioms Dynamics.separate
#print axioms Dynamics.normalize
#print axioms Dynamics.select
#print axioms Dynamics.attain
