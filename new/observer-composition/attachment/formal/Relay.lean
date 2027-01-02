import Std
set_option autoImplicit false

namespace Relay48

/- Scope. Grade algebra only. The constructed term uses turn and binary fusion,
   with the actual input and actual returned value feeding the first difference.
   It does not supply these wires, schedule an occurrence, or prove a read authentic.
   For minimality a single fixed linear circuit may use y,z,D only after capture,
   plus at most one turn. There are no extra live constants, data-dependent
   coefficients, additional input grades, or receiver-side comparison gates. -/

structure Law (G : Type) where
  zero : G
  fuse : G → G → G
  ask : G → G → Bool
  commute : ∀ x y, fuse x y = fuse y x
  cancel : ∀ x y, fuse x (fuse x y) = y
  dark : ∀ x, fuse x x = zero
  unit : ∀ x, fuse zero x = x
  symm : ∀ x y, ask x y = ask y x
  linear : ∀ x y z, ask (fuse x y) z = (ask x z ^^ ask y z)

variable {G : Type} (L : Law G)

def turn (a b : G) : G := if L.ask a b then L.fuse a b else b

def delta (a b : G) : G := L.fuse (turn L a b) b

def relay (y z d : G) : G :=
  let r := delta L (L.fuse y z) d
  let s := delta L (L.fuse z r) d
  L.fuse r s

theorem right_unit (x : G) : L.fuse x L.zero = x := by
  rw [L.commute,L.unit]

theorem dark_ask (x : G) : L.ask x L.zero = false := by
  rw [L.symm, ← L.dark x, L.linear, Bool.xor_self]

theorem pulse (a b : G) :
    delta L a b = if L.ask a b then a else L.zero := by
  unfold delta turn
  split
  · rw [L.commute, L.commute a b, L.cancel]
  · rw [L.dark]

theorem left_dark (x : G) : L.ask L.zero x = false := by
  rw [L.symm,dark_ask]

theorem relay_hit (y z d : G) (h : L.ask y d = true) :
    relay L y z d = z := by
  unfold relay
  simp only [pulse,L.linear,h]
  cases ht : L.ask z d
  · simp [L.linear,h,ht,L.commute z (L.fuse y z), L.cancel]
  · simp [left_dark,right_unit,L.unit]

theorem relay_dark (y z d : G) (h : L.ask y d = false) :
    relay L y z d = if L.ask z d then L.fuse y z else L.zero := by
  unfold relay
  simp only [pulse,L.linear,h]
  cases ht : L.ask z d <;> simp [L.linear,h,ht,left_dark,right_unit,L.unit]

theorem skipped (y z : G) : relay L y z L.zero = L.zero := by
  rw [relay_dark L y z L.zero (dark_ask L y),dark_ask]
  rfl

theorem legitimate (x y z : G) :
    relay L y z (delta L x y) = if L.ask x y then z else L.zero := by
  rw [pulse]
  split
  · rename_i h
    exact relay_hit L y z x ((L.symm y x).trans h)
  · exact skipped L y z

theorem witness_iff (y d : G) :
    (∃ x, L.ask x y = true ∧ delta L x y = d) ↔ L.ask y d = true := by
  constructor
  · rintro ⟨x,h,e⟩
    rw [pulse, ite_eq_left h] at e
    rw [← e,L.symm,h]
  · intro h
    rw [L.symm] at h
    exact ⟨d,h,by rw [pulse,ite_eq_left h]⟩

theorem controlled (y z d : G) (bit : Bool)
    (h : if bit then L.ask y d = true else d = L.zero) :
    relay L y z d = if bit then z else L.zero := by
  cases bit
  · simp only [Bool.false_eq_true, ite_false] at h ⊢
    rw [h,skipped]
  · exact relay_hit L y z d h

/- If B(y,z) is supplied at compile time, a single turn suffices. -/
def calibrated (y z d : G) (p : Bool) : G :=
  L.fuse (delta L (L.fuse z d) y) (if p then z else d)

theorem promised (x y z : G) :
    calibrated L y z (delta L x y) (L.ask y z) =
      if L.ask x y then z else L.zero := by
  unfold calibrated
  simp only [pulse, L.linear,L.symm y z]
  cases hx : L.ask x y <;> cases hz : L.ask z y <;>
    simp [L.symm L.zero y, dark_ask, hx, L.dark, right_unit, L.unit,
      L.commute (L.fuse x z) x, L.commute z x, L.cancel]

/- Two hyperbolic pairs, in grade order y, x, z, w. -/
abbrev V := Bool × Bool × Bool × Bool
def blank : V := (false,false,false,false)
def Y : V := (true,false,false,false)
def X : V := (false,true,false,false)
def Z : V := (false,false,true,false)
def W : V := (false,false,false,true)
def addV (u v : V) : V :=
  (u.1 ^^ v.1, u.2.1 ^^ v.2.1, u.2.2.1 ^^ v.2.2.1, u.2.2.2 ^^ v.2.2.2)
def bV (u v : V) : Bool :=
  (u.1 && v.2.1) ^^ (u.2.1 && v.1) ^^ (u.2.2.1 && v.2.2.2) ^^ (u.2.2.2 && v.2.2.1)

set_option maxHeartbeats 5000000 in
def four : Law V where
  zero := blank
  fuse := addV
  ask := bV
  commute := by simp only [Prod.forall]; decide +kernel
  cancel := by simp only [Prod.forall]; decide +kernel
  dark := by simp only [Prod.forall]; decide +kernel
  unit := by simp only [Prod.forall]; decide +kernel
  symm := by simp only [Prod.forall]; decide +kernel
  linear := by simp only [Prod.forall]; decide +kernel

abbrev Mask := Bool × Bool × Bool

def lin (m : Mask) (y z d : V) : V :=
  addV (if m.1 then y else blank)
    (addV (if m.2.1 then z else blank) (if m.2.2 then d else blank))

/- Normal form for a linear term around one primitive call. Every wire before
   the call belongs to the span of y,z,D. Each output wire belongs to the
   span of y,z,D and the one returned grade. This follows by induction over
   binary XOR, combining coefficients modulo two. We quantify directly over
   every choice of those coefficients. The three tested triples consist of
   two legal misses with opposite B(y,z) and one legal hit. -/
def one (a b c : Mask) (useGate : Bool) (y z d : V) : V :=
  addV (lin c y z d) (if useGate then
    turn four (lin a y z d) (lin b y z d) else blank)

theorem alternating : ∀ x, four.ask x x = false := by
  simp only [Prod.forall]
  decide +kernel

theorem inputs :
    delta four W Y = blank ∧ delta four X Y = X ∧
    four.ask W Y = false ∧ four.ask X Y = true := by decide +kernel

set_option maxHeartbeats 5000000 in
theorem obstruction :
    ∀ (a b c : Mask) (g : Bool),
      ¬ (one a b c g Y Z blank = blank ∧ one a b c g Y X blank = blank ∧
         one a b c g Y Z X = Z) := by simp only [Prod.forall]; decide +kernel

theorem at_least_two (a b c : Mask) (g : Bool) :
    ¬ ∀ x y z, one a b c g y z (delta four x y) =
      if four.ask x y then z else blank := by
  intro all
  exact obstruction a b c g ⟨all W Y Z, all W Y X, all X Y Z⟩
end Relay48

#print axioms Relay48.right_unit
#print axioms Relay48.dark_ask
#print axioms Relay48.pulse
#print axioms Relay48.left_dark
#print axioms Relay48.relay_hit
#print axioms Relay48.relay_dark
#print axioms Relay48.skipped
#print axioms Relay48.legitimate
#print axioms Relay48.witness_iff
#print axioms Relay48.controlled
#print axioms Relay48.promised
#print axioms Relay48.alternating
#print axioms Relay48.inputs
#print axioms Relay48.obstruction
#print axioms Relay48.at_least_two
