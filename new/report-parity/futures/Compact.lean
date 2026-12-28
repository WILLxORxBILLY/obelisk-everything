import Undo

/-! Concrete signed-word control, with every signed reading as an actor.
XI, IX, -ZI, -IZ have masks 8, 4, 2, 1 and hence indices 7, 3, 1, 0.
-/
namespace Compact
open Turns Future
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h x => by cases x; exact h _ _,fun h a b => h (a,b)⟩

def sign (x : X) := x.1
abbrev step := R phase
def jx : X := (false,13)
def xi : X := (false,7)
def ix : X := (false,3)
def negZI : X := (true,1)
def negIZ : X := (true,0)
def zi : X := (false,1)
abbrev Code := Bool × Bool × Bool × Bool × Bool
def tape (x : X) : Code :=
  (row step sign x [], row step sign x [xi], row step sign x [xi,ix],
   row step sign x [xi,ix,negZI],row step sign x [xi,ix,negZI,negIZ])

def decode (p : Code) : Code :=
  let z₁ := p.1 ^^ p.2.1
  let z₂ := p.2.1 ^^ p.2.2.1
  (z₁ ^^ p.2.2.1 ^^ p.2.2.2.1, z₂ ^^ p.2.2.2.1 ^^ p.2.2.2.2,z₁,z₂,p.1)

def bits (x : X) : Code := (b x.2 3,b x.2 2,b x.2 1,b x.2 0,x.1)
theorem order : Order phase := by unfold Order; decide +kernel
theorem decode_tape : ∀ x, decode (tape x) = bits x := by decide +kernel
theorem bits_inj : ∀ x y, bits x = bits y → x = y := by decide +kernel

theorem tape_inj : Function.Injective tape := by
  intro x y e
  exact bits_inj x y (by rw [← decode_tape,← decode_tape,e])

theorem separates (x y : X) : Same step sign x y ↔ x = y := by
  constructor
  · intro e
    apply tape_inj
    unfold tape
    rw [e [],e [xi],e [xi,ix],e [xi,ix,negZI],e [xi,ix,negZI,negIZ]]
  · rintro rfl w; rfl

theorem after_any (w : List X) : Function.Injective (fun x => tape (run step w x)) := by
  intro x y h
  have z : run step w x = run step w y := tape_inj h
  rw [← Undo.left phase w x,← Undo.left phase w y,z]

theorem square : ∀ a x, step a (step a x) =
    if B x.2 a.2 && phase a.2 a.2 then flip x else x := by decide +kernel

theorem pair : Active zi jx ∧ Active zi xi ∧
    step jx (step jx zi) = flip zi ∧ step xi (step xi zi) = zi := by decide +kernel

/-- Even with independent state and actor names, and no requirement that the
    readout itself be preserved, no change of names takes JX to either XI. -/
theorem obstruction (F : X → X) (a b : X) (ha : a.2 = jx.2) (hb : b.2 = xi.2)
    (injF : Function.Injective F) (conj : ∀ x, F (step a x) = step b (F x)) : False := by
  have diff : step a (step a zi) ≠ zi := by
    rw [square,ha]
    decide +kernel
  apply diff
  apply injF
  rw [conj,conj,square,hb,show phase xi.2 xi.2 = false from rfl]
  simp

def Relabel (F : X → X) := (Function.Injective F ∧ Function.Surjective F) ∧ ∀ a x, F (step a x) = step (F a) (F x)
def Interchangeable := ∀ g h : G, ∃ F : X → X, Relabel F ∧ (F (false,g)).2 = h

theorem not_interchangeable : ¬Interchangeable := by
  intro t
  obtain ⟨F,⟨bij,conj⟩,hb⟩ := t jx.2 xi.2
  exact obstruction F jx (F jx) rfl hb bij.1 (conj jx)

theorem counterexample :
    Order phase ∧ (∀ (O : Type) (v : X → O) p, Keeps step v p) ∧
    (∀ p, Function.Injective (fun x => tape (run step p x))) ∧ ¬Interchangeable :=
  ⟨order,fun _ v => Undo.keeps phase v,after_any,not_interchangeable⟩

#print axioms order
#print axioms decode_tape
#print axioms bits_inj
#print axioms tape_inj
#print axioms separates
#print axioms after_any
#print axioms square
#print axioms pair
#print axioms obstruction
#print axioms not_interchangeable
#print axioms counterexample
end Compact
