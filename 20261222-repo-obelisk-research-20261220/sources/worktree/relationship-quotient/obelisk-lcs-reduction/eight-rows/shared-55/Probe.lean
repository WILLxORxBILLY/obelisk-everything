import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace ArmStudy
section
variable {G : Type} [Group G]
-- Both neighbouring totals have the same adjoint action on a central tag.
theorem sameFlip (p q x : G) (e : p*x*p⁻¹=q*x*q⁻¹) (a : Commute p x) :
    Commute q x := by
  have h : q*x*q⁻¹=x := by rw [← e,a.eq,mul_assoc,mul_inv_cancel,mul_one]
  exact mul_inv_eq_iff_eq_mul.mp h
theorem centralOdd (p d c z : G) (pd : Commute p d) (dz : Commute d z)
    (neg : p*(d*c)=z*((d*c)*p)) : p*c=z*(c*p) := by
  rw [← mul_assoc,pd.eq,mul_assoc,mul_assoc d c,← mul_assoc z,← dz.eq,mul_assoc d z] at neg
  exact mul_left_cancel neg
theorem removeFixed (a b p : G) (h : Commute (a*b) p) (k : Commute a p) :
    Commute b p := by
  have t := h.eq
  rw [mul_assoc,← mul_assoc p,k.symm.eq,mul_assoc] at t
  exact mul_left_cancel t
-- A central ab tag commutes with the leaf's private product and total.
theorem rigidCenter (a c d l : G) (ad : Commute a d) (al : Commute a (d*l))
    (cl : Commute c l) : Commute (a*c) l := by
  exact (removeFixed d l a al.symm ad.symm).symm.mul_left cl
-- Flipping just one factor of a constrained product makes that ratio involutory.
theorem isolateRatio (x r z : G) (a : x*r=z) (b : x⁻¹*r=z) : x*x=1 := by
  have e : x=x⁻¹ := mul_right_cancel (a.trans b.symm)
  exact (congrArg (fun t => x*t) e).trans (mul_inv_cancel x)
-- If the complement of the b group and the star product are W-fixed,
-- the c product fixes the b group as well.
theorem armParity (w v a b : G) (wa : Commute w a) (whole : Commute w (a*b))
    (vb : Commute v b) : Commute (w*v) b := by
  exact (removeFixed a b w whole.symm wa.symm).symm.mul_left vb
end
#print axioms sameFlip
#print axioms centralOdd
#print axioms removeFixed
#print axioms rigidCenter
#print axioms isolateRatio
#print axioms armParity
def adj (i : Nat) := ([896,608,336,176,524,266,134,73,37,19] : List Nat)[i]!
abbrev Input := Bool × Bool
def erase (_ : Input) := [55,9,8]
def target (x : Input) := if x.1 then (if x.2 then 32 else 16) else 8
theorem collision : ¬ ∃ f : {y // ∃ x, erase x=y} → Nat,
    ∀ x, f ⟨erase x,x,rfl⟩ = target x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erase target).mp h
    (false,false) (true,true) rfl
  exact (by decide +kernel : target (false,false) ≠ target (true,true)) t
theorem oneInsufficient (p : Input → Bool) :
    ¬ ∃ f : {y // ∃ x, (erase x,p x)=y} → Nat,
      ∀ x, f ⟨(erase x,p x),x,rfl⟩ = target x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,p x)) target).mp h
  have ne (x y : Input) (k : target x ≠ target y) : p x ≠ p y :=
    fun e => k (t x y (Prod.ext rfl e))
  have a := ne (false,false) (true,false) (by decide +kernel)
  have b := ne (true,false) (true,true) (by decide +kernel)
  have c := ne (false,false) (true,true) (by decide +kernel)
  have impossible : ∀ i j k : Bool, i ≠ j → j ≠ k → i ≠ k → False := by decide +kernel
  exact impossible _ _ _ a b c
theorem repair : ∃ f : {y // ∃ x, (erase x,x)=y} → Nat,
    ∀ x, f ⟨(erase x,x),x,rfl⟩ = target x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,x)) target).mpr
  exact fun _ _ h => congrArg target (congrArg Prod.snd h)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms oneInsufficient
#print axioms repair
open Obelisk.BinarySign
theorem compiled (a b : Word 6) (v : Mask 6) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 1365) 12) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)
def cm (x y : Nat) : Bool := prod (0,x) (0,y) == prod (0,y) (0,x)
theorem matching :
    ([0,7,1,5,2,4].map fun i => adj i &&& 183) = [128,1,32,2,16,4] ∧
    ([3,6,8,9].map adj) = [176,134,37,19] := by decide +kernel
#print axioms matching
def subsets : List Nat := [0,1,4,5,16,17,20,21]
def valid (x y : Bool) (u : Nat) : Bool :=
  let m := u ||| 128
  countBits (m &&& adj 3) 8 % 2 == 0 &&
  (!x || countBits (m &&& adj 9) 8 % 2 == 0) &&
  (!y || countBits (m &&& adj 8) 8 % 2 == 0)
def price (u : Nat) := (u%2) + (if u &&& 20 == 20 then 1 else 0)
def minimum (x y : Bool) := ((subsets.filter (valid x y)).map price).foldl Nat.min 4
theorem armCases :
    subsets.filter (valid false false) = [16,17,20,21] ∧
    subsets.filter (valid false true) = [16,21] ∧
    subsets.filter (valid true false) = [17,21] ∧
    subsets.filter (valid true true) = [21] := by decide +kernel
theorem dimensionTable : ∀ x y : Bool, 8 * 2^(minimum x y) = target (x,y) := by
  decide +kernel
theorem coreArms : (21 ^^^ 41 ^^^ 38 ^^^ (26 : Nat)) = 0 ∧
    cm 2 21 = false ∧ cm 2 41 = false ∧ cm 2 38 = true ∧ cm 2 26 = true :=
  by decide +kernel
#print axioms armCases
#print axioms dimensionTable
#print axioms coreArms
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 0), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 0), (0, 32), (0, 0), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 0), (0, 2), (0, 0), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 0), (0, 8), (0, 2), (0, 0), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 21), (0, 41), (0, 0), (0, 38), (0, 26), (0, 0), (2, 0)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 21), (0, 34), (0, 55)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 0), (0, 0), (0, 32), (0, 2), (0, 0), (0, 34)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 0), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 0), (0, 32), (0, 0), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 0), (0, 2), (0, 0), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 0), (0, 8), (0, 2), (0, 0), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 21), (0, 41), (0, 0), (0, 26), (0, 0), (2, 38)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 21), (0, 38), (0, 34), (0, 17)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 0), (0, 0), (0, 32), (0, 2), (0, 0), (0, 34)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 65), (0, 64), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 65), (0, 64), (0, 32), (0, 0), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 0), (0, 130), (0, 128), (0, 38)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 0), (0, 8), (0, 130), (0, 128), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 21), (0, 41), (0, 128), (0, 38), (0, 26), (0, 0), (2, 128)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 21), (0, 26), (0, 227), (2, 236)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 65), (0, 0), (0, 32), (0, 130), (0, 0), (0, 227)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 65), (0, 64), (0, 4), (0, 272), (0, 256), (0, 21)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 65), (0, 64), (0, 544), (0, 512), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 4), (0, 544), (0, 512), (0, 130), (0, 128), (0, 38)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 272), (0, 256), (0, 8), (0, 130), (0, 128), (0, 26)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 21), (0, 41), (0, 128), (0, 26), (0, 0), (2, 166)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 21), (0, 38), (0, 26), (0, 1011), (0, 986)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 65), (0, 272), (0, 544), (0, 130), (0, 0), (0, 1011)] 0 = true := by decide +kernel
#print axioms case3row7
end ArmStudy
