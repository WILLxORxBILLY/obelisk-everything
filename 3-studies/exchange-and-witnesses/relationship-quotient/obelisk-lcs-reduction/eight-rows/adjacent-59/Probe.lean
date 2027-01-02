import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace JointStudy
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
theorem blocked (tag d c : G) (h : Commute tag (d*c)) (k : Commute tag d) :
    Commute tag c := (removeFixed d c tag h.symm k.symm).symm
-- The ratio of the other hole drops out of the remote commutation test.
theorem remote (u v b : G) (h : Commute (u*v) b) (k : Commute v b) : Commute u b := by
  have t := h.eq
  rw [mul_assoc u,k.eq,← mul_assoc,← mul_assoc] at t
  exact mul_right_cancel t
theorem correctedRatio (f q : G) (h : f*f=q) : (f*f)⁻¹*q=1 := by
  rw [h,inv_mul_cancel]
theorem oddCycle (a b c d e z : G) (zz : z*z=1)
    (ab : a=z*b) (bc : b=z*c) (cd : c=z*d) (de : d=z*e) (ea : e=z*a) :
    z=1 := by
  have ac : a=c := by rw [ab,bc,← mul_assoc,zz,one_mul]
  have ce : c=e := by rw [cd,de,← mul_assoc,zz,one_mul]
  apply mul_right_cancel (b := a)
  rw [← ea, one_mul, ac, ce]
-- The product of the two negative companions acquires the core minus sign.
theorem companions (p q a b z : G) (hz : Commute z (q*p)) (pq : p*q=z*(q*p)) (qa : Commute q a)
    (pb : Commute p b) (cross : (p*a)*(q*b)=(q*b)*(p*a)) (zz : z*z=1) :
    a*b=z*(b*a) := by
  rw [mul_assoc p, ← mul_assoc a, ← qa.eq, mul_assoc q a, ← mul_assoc p, pq,
    mul_assoc z, mul_assoc q b, ← mul_assoc b, ← pb.eq, mul_assoc p b, ← mul_assoc q] at cross
  have e := congrArg (fun t => z*t) cross
  change z*(z*(q*p*(a*b)))=z*(q*p*(b*a)) at e
  rw [← mul_assoc z z,zz,one_mul] at e
  rw [← mul_assoc z, hz.eq, mul_assoc (q*p)] at e
  exact mul_left_cancel e
theorem lastSign (w g p z : G) (fix : Commute w g) (prod : Commute w (g*p))
    (neg : w*p=z*(p*w)) (nontriv : z ≠ 1) : False := by
  have e := (blocked w g p prod fix).eq.symm.trans neg
  apply nontriv
  apply mul_right_cancel (b := p*w)
  exact e.symm.trans (one_mul _).symm
end
#print axioms sameFlip
#print axioms centralOdd
#print axioms removeFixed
#print axioms rigidCenter
#print axioms isolateRatio
#print axioms blocked
#print axioms remote
#print axioms correctedRatio
#print axioms oddCycle
#print axioms companions
#print axioms lastSign
def adj (i : Nat) := ([896,608,336,176,524,266,134,73,37,19] : List Nat)[i]!
abbrev Input := Bool × Bool
def erase (_ : Input) := [59,7,8]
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
def single (i g u : Nat) := adj i &&& u == 1 <<< g
theorem pathSchedule :
    adj 7 &&& 59 = 9 ∧ adj 8 &&& 59 = 33 ∧
    single 6 1 50 ∧ single 2 4 50 ∧ single 8 5 50 ∧
    single 6 1 26 ∧ single 2 4 26 ∧ single 7 3 26 := by decide +kernel
theorem secondarySchedules :
    single 7 3 56 ∧ single 9 4 56 ∧ single 8 5 56 ∧
    single 6 1 26 ∧ single 7 3 26 ∧ single 9 4 16 ∧
    single 6 2 44 ∧ single 7 3 44 ∧ single 8 5 32 ∧
    single 2 4 177 ∧ single 1 5 177 ∧ single 6 7 177 ∧ single 8 0 1 ∧
    single 8 2 220 ∧ single 5 3 220 ∧ single 9 4 220 ∧
    single 1 6 220 ∧ single 0 7 220 ∧
    single 5 3 88 ∧ single 9 4 88 ∧ single 1 6 88 ∧
    single 8 2 76 ∧ single 5 3 76 ∧ single 1 6 76 := by decide +kernel
theorem coreWitness :
    (16 ^^^ 2 ^^^ 26 : Nat) = 8 ∧ cm 16 41 = false ∧ cm 8 41 = true ∧
    cm 8 16 = true ∧ cm 64 128 = false ∧ cm 256 512 = false := by decide +kernel
theorem totalPatterns :
    642+30+60+60+60+60+12+60+10+30 = 2^10 := by decide +kernel
#print axioms pathSchedule
#print axioms secondarySchedules
#print axioms coreWitness
#print axioms totalPatterns
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 0), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 0), (0, 0), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 0), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 41), (0, 26), (0, 8), (2, 59)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 0), (0, 2), (0, 38), (0, 24), (2, 60)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 16), (0, 0), (0, 0), (0, 8), (0, 24)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 8), (0, 0), (0, 0), (0, 41)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 0), (0, 8), (0, 0), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 0), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 41), (0, 38), (0, 26), (0, 0), (2, 21)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 0), (0, 2), (0, 38), (0, 24), (2, 60)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 16), (0, 8), (0, 0), (0, 0), (0, 24)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 1), (0, 4), (0, 80), (0, 64), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 169), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 80), (0, 64), (0, 0), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 169), (0, 128), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 128), (0, 2), (0, 26), (1, 174), (3, 54)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 64), (0, 38), (3, 87), (3, 49)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 80), (0, 0), (0, 169), (1, 174), (3, 87)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 1), (0, 4), (0, 80), (0, 64), (0, 21)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 32), (0, 520), (0, 512), (0, 169), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 80), (0, 64), (0, 520), (0, 512), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 169), (0, 128), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 128), (0, 2), (0, 38), (0, 26), (0, 422), (0, 280)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 64), (0, 38), (2, 855), (2, 817)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 80), (0, 520), (0, 169), (0, 422), (2, 855)] 0 = true := by decide +kernel
#print axioms case3row7
end JointStudy
