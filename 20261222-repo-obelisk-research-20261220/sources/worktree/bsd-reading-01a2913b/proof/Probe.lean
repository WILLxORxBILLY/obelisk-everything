import Obelisk
open Lean.Grind
namespace Frame
variable {R : Type} [CommRing R]
structure Quad (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  f : R
  g : R
  h : R
  i : R
  j : R

def eval (q : Quad R) (w x y z : R) : R :=
  q.a*w*w + q.b*w*x + q.c*w*y + q.d*w*z + q.e*x*x + q.f*x*y + q.g*x*z + q.h*y*y + q.i*y*z + q.j*z*z
def r0 (q : Quad R) : R := eval q 1 0 0 0
def r1 (q : Quad R) : R := eval q 1 (-1) 0 0
def r2 (q : Quad R) : R := eval q 0 0 0 1
def r3 (q : Quad R) : R := eval q 0 0 (-1) 1
def r4 (q : Quad R) : R := eval q 0 1 0 1
def r5 (q : Quad R) : R := eval q 1 0 1 0
def r6 (q : Quad R) : R := eval q 0 (-1) (-1) 0
def r7 (q : Quad R) : R := eval q (-1) 0 0 1
def r8 (q : Quad R) : R := eval q (-1) 0 (-1) 1
def r9 (q : Quad R) : R := eval q (-1) 1 0 1

def decode (f : Nat → R) : Quad R where
  a := (1) * f 0
  b := (-1) * f 2 + (1) * f 4 + (1) * f 7 + (-1) * f 9
  c := (1) * f 2 + (-1) * f 3 + (-1) * f 7 + (1) * f 8
  d := (1) * f 0 + (1) * f 2 + (-1) * f 7
  e := (-1) * f 0 + (1) * f 1 + (-1) * f 2 + (1) * f 4 + (1) * f 7 + (-1) * f 9
  f := (2) * f 0 + (-1) * f 1 + (2) * f 2 + (-1) * f 3 + (-1) * f 4 + (-1) * f 5 + (1) * f 6 + (-2) * f 7 + (1) * f 8 + (1) * f 9
  g := (1) * f 0 + (-1) * f 1 + (-1) * f 7 + (1) * f 9
  h := (-1) * f 0 + (-1) * f 2 + (1) * f 3 + (1) * f 5 + (1) * f 7 + (-1) * f 8
  i := (-1) * f 0 + (1) * f 5 + (1) * f 7 + (-1) * f 8
  j := (1) * f 2
def read (q : Quad R) : Nat → R
  | 0 => r0 q
  | 1 => r1 q
  | 2 => r2 q
  | 3 => r3 q
  | 4 => r4 q
  | 5 => r5 q
  | 6 => r6 q
  | 7 => r7 q
  | 8 => r8 q
  | 9 => r9 q
  | _ => 0

theorem roundtrip (q : Quad R) : decode (read q) = q := by
  cases q
  simp only [decode, read, r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, eval]
  congr 1 <;> grind
theorem recovery :
    ∃ d : {r // ∃ q : Quad R, read q = r} → Quad R,
      ∀ q, d ⟨read q, q, rfl⟩ = q := by
  rw [Obelisk.recovery_iff_constant_on_fibres read (fun q : Quad R => q)]
  intro q q' h
  exact (roundtrip q).symm.trans ((congrArg decode h).trans (roundtrip q'))

theorem pair_cancel (a b c d : R) : (a+b+c+d)-(a+b)-(a+c)+a = d := by grind

theorem rankOneInvisible (x y u v : R) : x*u*(y*v) - x*v*(y*u) = 0 := by grind

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Frame.roundtrip
#print axioms Frame.recovery
#print axioms Frame.pair_cancel
#print axioms Frame.rankOneInvisible
end Frame

namespace Exchange
open Lean.Grind Obelisk.ExteriorField Obelisk.Distinctions
variable {R : Type} [CommRing R]
-- For the six ordered pairs used below [k,p] is +1 or -1, hence its own inverse.
def cut (p k w : Port R) : Port R :=
  ⟨p.u * bracket k w * bracket k p, p.v * bracket k w * bracket k p⟩
def diff (p q : Port R) : Port R := ⟨p.u - q.u,p.v - q.v⟩
theorem X (w : Port R) :
    diff (cut both isNot w) (cut is both w) = exchIs w := by
  simp only [cut, diff, is, isNot, both, exchIs, bracket, Port.mk.injEq]; grind
theorem Z (w : Port R) :
    diff (cut isNot is w) (cut is isNot w) = exchBoth w := by
  simp only [cut, diff, is, isNot, exchBoth, bracket, Port.mk.injEq]; grind
theorem harmonicReturn :
    diff (cut isNot is (both : Port R)) (cut is isNot both) = neither := by
  rw [Z, exchBoth_both]
#print axioms Exchange.X
#print axioms Exchange.Z
#print axioms Exchange.harmonicReturn
end Exchange
