import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign

namespace Three
section
variable {G : Type} [Group G]

theorem wedge (m n m' n' : G) (h : m' * n = n' * m)
    (mn : Commute m n) (hm : m'=m) : n'=n := by
  apply mul_right_cancel (b := m)
  rw [← h, hm, mn.eq]

theorem transport (c a f a' m : G)
    (fa : c*a*c = f*a'*f) (ff : f*f=1) (aa : a*a=1)
    (h : m=c*a*c*a) : a'=f*m*a*f := by
  rw [h, fa, ← mul_assoc f (f*a'*f), ← mul_assoc f (f*a'),
    ← mul_assoc f f, ff, one_mul, mul_assoc (a'*f), aa, mul_one,
    mul_assoc, ff, mul_one]

theorem reverseProjection (a a' f f' d : G)
    (da : Commute d a) (h : f'*a*f*a'=d) (aa : a'*a'=1) :
    a*f'*a*f=d*(a*a') := by
  have u : f'*a*f=d*a' := by rw [← h,mul_assoc (f'*a*f),aa,mul_one]
  rw [mul_assoc a f', mul_assoc a (f'*a), u, ← mul_assoc, ← da.eq, mul_assoc]

theorem signedFlip (p v g s : G)
    (pv : v*p=s*(p*v)) (sg : Commute s g)
    (vg : Commute v g) (sp : Commute s p) (ss : s*s=1) :
    Commute v (p*g*p) := by
  show v*(p*g*p)=p*g*p*v
  rw [← mul_assoc, ← mul_assoc, pv, mul_assoc s, mul_assoc p v, vg.eq,
    ← mul_assoc p, mul_assoc s, mul_assoc (p*g), pv, ← mul_assoc (p*g),
    (sp.mul_right sg).symm.eq, mul_assoc s (p*g), ← mul_assoc s s, ss, one_mul, ← mul_assoc]

theorem flipTransfer (q c x v : G)
    (qc : Commute q c) (qq : q*q=1)
    (h : (q*c)*x*(q*c)=v*x*v) (hx : c*x*c=v*x*v) :
    Commute q x := by
  have a : c*(q*x*q)*c=c*x*c := by
    rw [← hx] at h
    conv at h => lhs; lhs; lhs; rw [qc.eq]
    simpa only [mul_assoc] using h
  have b := mul_left_cancel (mul_right_cancel a)
  show q*x=x*q
  have e := congrArg (fun t => t*q) b
  change q*x*q*q=x*q at e
  rwa [mul_assoc (q*x), qq, mul_one] at e

theorem commonSquare (a b g v : G)
    (h : v*g*v=a*a*g) (k : v*g*v=b*b*g) : a*a=b*b :=
  mul_right_cancel (h.symm.trans k)
theorem corrected (f r s : G) (comm : Commute (f*f) s)
    (sq : s*s=r*r) (ok : f*f*r*(f*f*r)=1)
    (fr : Commute (f*f) r) : f*f*s*(f*f*s)=1 := by
  rw [mul_assoc (f*f), ← mul_assoc s, ← comm.eq, mul_assoc (f*f), sq]
  rw [mul_assoc (f*f), ← mul_assoc r, ← fr.eq, mul_assoc (f*f)] at ok
  exact ok
end
#print axioms wedge
#print axioms transport
#print axioms reverseProjection
#print axioms signedFlip
#print axioms flipTransfer
#print axioms commonSquare
#print axioms corrected
def erased (_ : Bool) := [7,32,1,4,16,21,32,8,41,2,38,26]
def signedFlag (moved : Bool) := if moved then 0 else 1
theorem collision : ¬ ∃ f : {y // ∃ x, erased x=y} → Nat,
    ∀ x, f ⟨erased x,x,rfl⟩ = signedFlag x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erased signedFlag).mp h false true rfl
  exact (by decide +kernel : signedFlag false ≠ signedFlag true) t
theorem repair : ∃ f : {y // ∃ x, (erased x,x)=y} → Nat,
    ∀ x, f ⟨(erased x,x),x,rfl⟩ = signedFlag x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erased x,x)) signedFlag).mpr
  exact fun _ _ h => congrArg signedFlag (congrArg Prod.snd h)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms repair
open Obelisk.BinarySign
theorem compiled (a b : Word 5) (v : Mask 5) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled
-- Exact real two-coordinate correction for the rational instance
theorem rationalRotation : (3:Int)*3-4*4 = -7 ∧ (2:Int)*3*4=24 ∧
    (-7:Int)^2+24^2=25^2 ∧ (-7:Int)^2-24^2 ≠ 25^2 := by decide +kernel
#print axioms rationalRotation
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 341) 10) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)
-- Concrete cases
theorem shape7row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms shape7row0
theorem shape7row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms shape7row1
theorem shape7row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms shape7row2
theorem shape7row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms shape7row3
theorem shape7row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms shape7row4
theorem shape7row5 : check [(0, 21), (0, 41), (0, 38), (0, 26), (0, 0), (2, 0)] 0 = true := by decide +kernel
#print axioms shape7row5
theorem shape7row6 : check [(0, 32), (0, 8), (0, 2), (0, 0), (0, 42)] 0 = true := by decide +kernel
#print axioms shape7row6
theorem shape7row7 : check [(0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms shape7row7
theorem shape19row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms shape19row0
theorem shape19row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms shape19row1
theorem shape19row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms shape19row2
theorem shape19row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms shape19row3
theorem shape19row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms shape19row4
theorem shape19row5 : check [(0, 16), (0, 8), (0, 2), (0, 26), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms shape19row5
theorem shape19row6 : check [(0, 21), (0, 41), (0, 38), (0, 0), (2, 26)] 0 = true := by decide +kernel
#print axioms shape19row6
theorem shape19row7 : check [(0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms shape19row7
theorem shape21row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms shape21row0
theorem shape21row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms shape21row1
theorem shape21row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms shape21row2
theorem shape21row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms shape21row3
theorem shape21row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms shape21row4
theorem shape21row5 : check [(0, 4), (0, 2), (0, 18), (0, 20)] 0 = true := by decide +kernel
#print axioms shape21row5
theorem shape21row6 : check [(0, 21), (0, 41), (0, 38), (0, 26), (0, 26), (2, 26)] 0 = true := by decide +kernel
#print axioms shape21row6
theorem shape21row7 : check [(0, 8), (0, 18), (0, 26)] 0 = true := by decide +kernel
#print axioms shape21row7
theorem shape28row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms shape28row0
theorem shape28row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms shape28row1
theorem shape28row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms shape28row2
theorem shape28row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms shape28row3
theorem shape28row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms shape28row4
theorem shape28row5 : check [(0, 1), (0, 4), (0, 36), (0, 33)] 0 = true := by decide +kernel
#print axioms shape28row5
theorem shape28row6 : check [(0, 8), (0, 41), (0, 26), (0, 0), (2, 59)] 0 = true := by decide +kernel
#print axioms shape28row6
theorem shape28row7 : check [(0, 2), (0, 38), (0, 36), (0, 0)] 0 = true := by decide +kernel
#print axioms shape28row7
theorem shape119row0 : check [(0, 512), (0, 513), (0, 4), (0, 16), (0, 21), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms shape119row0
theorem shape119row1 : check [(0, 512), (0, 513), (0, 32), (0, 8), (0, 41), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms shape119row1
theorem shape119row2 : check [(0, 4), (0, 32), (0, 2), (0, 38), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms shape119row2
theorem shape119row3 : check [(0, 16), (0, 8), (0, 2), (0, 384), (0, 282), (0, 128)] 0 = true := by decide +kernel
#print axioms shape119row3
theorem shape119row4 : check [(0, 21), (0, 41), (0, 38), (0, 384), (0, 282), (0, 128)] 1 = true := by decide +kernel
#print axioms shape119row4
theorem shape119row5 : check [(0, 16), (0, 8), (0, 2), (0, 384), (0, 576), (2, 986)] 0 = true := by decide +kernel
#print axioms shape119row5
theorem shape119row6 : check [(0, 21), (0, 41), (0, 38), (0, 282), (0, 64), (2, 320)] 0 = true := by decide +kernel
#print axioms shape119row6
theorem shape119row7 : check [(0, 512), (0, 576), (0, 64)] 0 = true := by decide +kernel
#print axioms shape119row7

def neigh : List Nat := [896, 608, 336, 176, 524, 266, 134, 73, 37, 19]
def ordinaryAt (holes i : Nat) : Bool :=
  !holes.testBit i && countBits (neigh[i]! &&& holes) 10 == 1
def covered (holes : Nat) : Bool :=
  (List.range 10).all fun g => !holes.testBit g ||
    (List.range 10).any fun i => (neigh[g]!).testBit i && ordinaryAt holes i
theorem ordinaryWitness : [7,19,21,28].all covered = true := by decide +kernel
#print axioms ordinaryWitness

theorem lastCrossing (u v w : Bool) (h : (u || v) = true) :
    ∃ a b : Bool, ((w ^^ (u && a)) ^^ (v && b)) = true := by
  cases u <;> cases v <;> cases w <;> revert h <;> decide +kernel
#print axioms lastCrossing
end Three
