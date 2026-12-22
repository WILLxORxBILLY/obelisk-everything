import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Split
section
variable {G : Type} [Group G]
theorem oddTransfer (a b v y : G) (ab : Commute a b)
    (vb : Commute v b) (yb : Commute y b) :
    Commute (y*(v*a*v)*y) b :=
  (yb.mul_left ((vb.mul_left ab).mul_left vb)).mul_left yb

theorem rectangle (a b c d s : G) (sc : Commute s c)
    (h : a*b = s*(c*d)) (ac : Commute a c) :
    a*c⁻¹ = s*(d*b⁻¹) := by
  have t : c*(a*c⁻¹*b)=c*(s*(d*b⁻¹)*b) := by
    rw [← mul_assoc, ← mul_assoc c a, ← ac.eq, mul_assoc a c,
        mul_inv_cancel, mul_one, h, mul_assoc s (d*b⁻¹),
        mul_assoc d,inv_mul_cancel,mul_one,← mul_assoc c s, ← sc.eq,mul_assoc]
  exact mul_right_cancel (mul_left_cancel t)

theorem rotateInverse (a f a' f' d : G)
    (h : d=a'*f*a*f') (da : Commute d a')
    (aa : a⁻¹=a) (ff : f⁻¹=f) (u : a'⁻¹=a') (v : f'⁻¹=f') :
    f'*a*f*a'=d⁻¹ ∧ a'*f'*a*f=d⁻¹ := by
  have r : f'*a*f*a'=d⁻¹ := by
    rw [h]
    simp only [mul_inv_rev,aa,ff,u,v,mul_assoc]
  refine ⟨r, ?_⟩
  apply mul_right_cancel (b := a')
  rw [da.inv_left.eq, ← r]
  simp only [mul_assoc]

theorem squareTransport (p q x y : G)
    (xy : Commute x y) (py : Commute p y) (qx : Commute q x)
    (pq : Commute p q)
    (h : p⁻¹*x*(q*y)=q⁻¹*y*(p*x)) :
    p*p=q*q := by
  have t : p⁻¹*q=q⁻¹*p := by
    apply mul_right_cancel (b := x*y)
    simpa only [← mul_assoc, qx.symm.right_comm, py.symm.right_comm,
      xy.symm.right_comm] using h
  have u := congrArg (fun z => p*z*q) t
  change p*(p⁻¹*q)*q=p*(q⁻¹*p)*q at u
  rw [← mul_assoc p p⁻¹, mul_inv_cancel,one_mul, ← mul_assoc p q⁻¹,
       pq.inv_right.eq, mul_assoc q⁻¹ p, mul_assoc q⁻¹,
       (pq.mul_left pq).eq, ← mul_assoc, inv_mul_cancel,one_mul] at u
  exact u.symm

theorem twice (a b d : G) (ha : a*a=1) (hd : d*d=1)
    (ad : Commute a d) (e : b=a*d) : b*b=1 := by
  rw [e,mul_assoc,← mul_assoc d,← ad.eq,mul_assoc a d,hd,mul_one,ha]
theorem reverseMove (a a' f f' d : G) (df : Commute d a')
    (dd : d*d=1) (left : a*f=d*(f'*a')) (right : a'*f'=d*(f*a)) :
    a'*a*f=f*(a*a') := by
  rw [mul_assoc,left,← mul_assoc a' d,← df.eq,mul_assoc d a',
    ← mul_assoc a' f',right,mul_assoc d (f*a),← mul_assoc d d,dd,one_mul,mul_assoc]

theorem pairedChange (r a b : G) (flip : a*r=r⁻¹*a) : r*a*(r*b)=a*b := by
  rw [← mul_assoc, mul_assoc r a,flip,← mul_assoc, mul_inv_cancel,one_mul]
theorem ratioChange (r a b : G) (flip : a*r=r⁻¹*a) :
    r⁻¹*a*(r*b)=(r⁻¹*r⁻¹)*(a*b) := by
  rw [← mul_assoc,mul_assoc r⁻¹ a,flip,mul_assoc,mul_assoc,mul_assoc]
end
#print axioms oddTransfer
#print axioms rectangle
#print axioms rotateInverse
#print axioms squareTransport
#print axioms twice
#print axioms reverseMove
#print axioms pairedChange
#print axioms ratioChange
def erased (_ : Bool) := [1,4,16,21,32,8,41,2,38,26]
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
-- Exact witnesses
theorem escape0row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms escape0row0
theorem escape0row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms escape0row1
theorem escape0row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms escape0row2
theorem escape0row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms escape0row3
theorem escape0row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms escape0row4
theorem escape0row5 : check [(0, 32), (0, 8), (0, 41), (0, 0), (0, 1)] 0 = true := by decide +kernel
#print axioms escape0row5
theorem escape0row6 : check [(0, 2), (0, 38), (0, 26), (0, 0), (2, 62)] 0 = true := by decide +kernel
#print axioms escape0row6
theorem escape0row7 : check [(0, 1), (0, 4), (0, 16), (0, 21), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms escape0row7
theorem escape1row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms escape1row0
theorem escape1row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms escape1row1
theorem escape1row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms escape1row2
theorem escape1row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms escape1row3
theorem escape1row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms escape1row4
theorem escape1row5 : check [(0, 32), (0, 8), (0, 41), (0, 1), (0, 0)] 0 = true := by decide +kernel
#print axioms escape1row5
theorem escape1row6 : check [(0, 2), (0, 38), (0, 26), (0, 0), (2, 62)] 0 = true := by decide +kernel
#print axioms escape1row6
theorem escape1row7 : check [(0, 4), (0, 16), (0, 21), (0, 1), (0, 0)] 0 = true := by decide +kernel
#print axioms escape1row7
theorem escape2row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms escape2row0
theorem escape2row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms escape2row1
theorem escape2row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms escape2row2
theorem escape2row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms escape2row3
theorem escape2row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms escape2row4
theorem escape2row5 : check [(0, 1), (0, 4), (0, 21), (0, 16), (0, 0)] 0 = true := by decide +kernel
#print axioms escape2row5
theorem escape2row6 : check [(0, 41), (0, 38), (0, 26), (0, 26), (2, 15)] 0 = true := by decide +kernel
#print axioms escape2row6
theorem escape2row7 : check [(0, 8), (0, 2), (0, 16), (0, 26)] 0 = true := by decide +kernel
#print axioms escape2row7
theorem escape3row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms escape3row0
theorem escape3row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms escape3row1
theorem escape3row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms escape3row2
theorem escape3row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms escape3row3
theorem escape3row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms escape3row4
theorem escape3row5 : check [(0, 16), (0, 8), (0, 2), (0, 26), (0, 26), (0, 26)] 0 = true := by decide +kernel
#print axioms escape3row5
theorem escape3row6 : check [(0, 32), (0, 41), (0, 38), (0, 15), (2, 32)] 0 = true := by decide +kernel
#print axioms escape3row6
theorem escape3row7 : check [(0, 21), (0, 26), (0, 15)] 0 = true := by decide +kernel
#print axioms escape3row7
theorem escape4row0 : check [(0, 129), (0, 128), (0, 528), (0, 512), (0, 4), (0, 21)] 0 = true := by decide +kernel
#print axioms escape4row0
theorem escape4row1 : check [(0, 41), (0, 129), (0, 128), (0, 288), (0, 256), (0, 8)] 0 = true := by decide +kernel
#print axioms escape4row1
theorem escape4row2 : check [(0, 66), (0, 38), (0, 64), (0, 288), (0, 256), (0, 4)] 0 = true := by decide +kernel
#print axioms escape4row2
theorem escape4row3 : check [(0, 66), (0, 26), (0, 64), (0, 528), (0, 512), (0, 8)] 0 = true := by decide +kernel
#print axioms escape4row3
theorem escape4row4 : check [(0, 41), (0, 38), (0, 26), (0, 21)] 1 = true := by decide +kernel
#print axioms escape4row4
theorem escape4row5 : check [(0, 41), (0, 38), (0, 26), (0, 64), (0, 0), (2, 85)] 0 = true := by decide +kernel
#print axioms escape4row5
theorem escape4row6 : check [(0, 41), (0, 38), (0, 26), (0, 1011), (2, 998)] 0 = true := by decide +kernel
#print axioms escape4row6
theorem escape4row7 : check [(0, 66), (0, 129), (0, 528), (0, 288), (0, 0), (0, 1011)] 0 = true := by decide +kernel
#print axioms escape4row7

theorem forcedParity (x y z : Bool) (a : x=true) (b : (x ^^ y)=false)
    (c : (y ^^ z)=false) : x=true ∧ y=true ∧ z=true := by
  cases x <;> cases y <;> cases z <;> revert c b a <;> decide +kernel
#print axioms forcedParity
end Split
