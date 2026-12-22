import Obelisk
import Obelisk.SharedPorts
import Obelisk.Readings.PortRecovery
import ObeliskV6.Bridges.FourStates
import ForceDictionary
import StandardComplexity

open Obelisk.ExteriorField Obelisk.Distinctions Obelisk.SharedPorts
open ObeliskV6.Bridges.FourStates
open ObeliskDictionary
namespace Reciprocal
set_option maxHeartbeats 4000000

theorem oriented (a b : Excitation Int) (w : Port Int) :
    cross b a w = -cross a b w := cross_swap a b w
open Obelisk.Readings.PortRecovery in
theorem reverseOrder (p q : Rel) : rev (join p q) = join (rev q) (rev p) := reflect p q

-- Force over the two possible completions. The extra reading is their square defect.
def bit (i : Fin 2) := decide (i.val = 1)
theorem completions :
    evalForce (fun _ : Fin 2 => false) false bit = .free 0 1 ∧
    evalForce (fun i => otherBit true (bit i)) false bit = .forcedTrue 1 := by decide +kernel
def affine (a b c l r : Bool) := otherBit c (otherBit (changeBit a l) (changeBit b r))
theorem balanced : ∀ a b c : Bool,
    affine a b c false false = false → affine a b c true true = false →
    affine a b c false true = true → ∀ l r : Bool, affine a b c l r = otherBit l r := by decide +kernel
theorem paid : ∀ l r : Bool,
    otherBit r (changeBit l r) = (!l && r) := by decide +kernel

-- F18, F19. No chosen dimension or coordinates.
section
variable {P : Type} (T : P → P → P)
abbrev Three (A : Type) := A × A × A
def front (t : Three P) : Three P := (T t.1 t.2.1,t.1,t.2.2)
def back (t : Three P) : Three P := (t.1,T t.2.1 t.2.2,t.2.1)
def undoFront (t : Three P) : Three P := (t.2.1,T t.2.1 t.1,t.2.2)
def undoBack (t : Three P) : Three P := (t.1,t.2.2,T t.2.2 t.2.1)
def delta (t : Three P) := front T (back T (front T t))
def invDelta (t : Three P) := undoFront T (undoBack T (undoFront T t))
def shared (t : Three P) : Three P := (T t.2.1 t.1,t.2.1,T t.2.1 t.2.2)
def mirror (t : Three P) : Three P := (t.2.2,t.2.1,t.1)
theorem mirror_shared (t : Three P) :
    mirror (shared T (mirror t)) = shared T t := rfl
theorem pre (x y z : P) (zy : T z y = y) :
    invDelta T (x,y,z) = (z,y,T z (T y x)) := by
  simp only [invDelta,undoFront,undoBack,zy]
theorem enabled (B : P → P → Bool) 
    (iso : ∀ a u v, B (T a u) (T a v) = B u v)
    (fix : ∀ a, T a a = a)
    (x y z : P) (zy : T z y = y) (p : B y x = true) (q : B y z = false) :
    let t := invDelta T (x,y,z)
    B t.2.1 t.1 = false ∧ B t.2.1 t.2.2 = true := by
  rw [pre T x y z zy]
  have h := iso z y (T y x)
  have k := iso y y x
  rw [zy] at h
  rw [fix] at k
  exact ⟨q,h.trans (k.trans p)⟩
theorem transport (inv : ∀ u v, T u (T u v) = v)
    (pass : ∀ u v w, T u (T v w) = T (T u v) (T u w))
    (x y z : P) (zy : T z y = y) (yz : T y z = z) :
    delta T (shared T (invDelta T (x,y,z))) = shared T (x,y,z) := by
  rw [pre T x y z zy]
  have h := pass z y x
  rw [zy] at h
  simp only [delta,front,back,shared,zy,yz,h,inv]
end

abbrev S2 := Bool × Bool
def plus (x y : S2) : S2 := (otherBit x.1 y.1,otherBit x.2 y.2)
def det (x y : S2) := otherBit (changeBit x.1 y.2) (changeBit x.2 y.1)
def turn (x y : S2) := if det x y then plus x y else y
def charge (x : S2) := ChargeVal.ofBits (x.1 ^^ x.2,x.2)
def digit (x : S2) : Nat := (if x.1 then 0 else 1) + (if x.2 then 2 else 0)
def rho (x y : S2) := plus x (turn (false,true) (plus x y))
theorem chart : ∀ a b c d : Bool,
    let x := (a,b)
    let y := (c,d)
    Bq (digit x,digit y) = (digit (rho x y),digit x) ∧
    rho x y = (c,d ^^ a ^^ c) ∧
    charge (plus x y) = ChargeVal.fuse (charge x) (charge y) ∧
    det x y = ChargeVal.chi (charge x) (charge y) := by decide +kernel
def add3 (a b : Three S2) : Three S2 := (plus a.1 b.1,plus a.2.1 b.2.1,plus a.2.2 b.2.2)
theorem synthesis : ∀ a b c d e f : Bool,
    let t := ((a,b),(c,d),(e,f))
    let u := front rho t
    add3 t (add3 (front rho u) (front rho (back rho u))) = mirror t := by decide +kernel
end Reciprocal
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Reciprocal.oriented
#print axioms Reciprocal.reverseOrder
#print axioms Reciprocal.completions
#print axioms Reciprocal.balanced
#print axioms Reciprocal.paid
#print axioms Reciprocal.mirror_shared
#print axioms Reciprocal.pre
#print axioms Reciprocal.enabled
#print axioms Reciprocal.transport
#print axioms Reciprocal.chart
#print axioms Reciprocal.synthesis
