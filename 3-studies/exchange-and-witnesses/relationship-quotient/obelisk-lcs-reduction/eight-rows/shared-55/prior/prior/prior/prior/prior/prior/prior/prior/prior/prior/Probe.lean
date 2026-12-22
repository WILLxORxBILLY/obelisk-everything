import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Data.Fintype.Card
import Obelisk
import Obelisk.Readings.BinarySign
namespace Overlap
variable {G : Type} [Group G]

-- If two total products induce the same conjugation, the two local actions agree.
theorem localAction (x p r q s : G) (cp : Commute r x) (cq : Commute s x)
    (h : (p*r)*x*(p*r)⁻¹ = (q*s)*x*(q*s)⁻¹) :
    p*x*p⁻¹ = q*x*q⁻¹ := by
  rw [mul_assoc p r x, cp.eq, mul_assoc q s x, cq.eq] at h
  simpa [mul_assoc] using h
theorem pairedAction (x p q : G) (pp : p*p=1)
    (h : p*x*p⁻¹ = q*x*q⁻¹) : Commute x (p*q) := by
  have e := congrArg (fun z => p*z*q) h
  have a : p⁻¹=p := inv_eq_of_mul_eq_one_right pp
  change x * (p*q) = p*q*x
  change p*(p*x*p⁻¹)*q=p*(q*x*q⁻¹)*q at e
  rw [← mul_assoc p (p*x), ← mul_assoc p p x, pp, one_mul, a] at e
  simpa [mul_assoc] using e

-- Apply to any X,Y pair, and again to F,F.
def ex (x y : G) := x*y*x⁻¹*y⁻¹
theorem bypassComm (x y r z : G) (yy : y*y=1)
    (h : Commute x (y*r))
    (a : Commute z x) (b : Commute z r) : Commute z (ex x y) := by
  have t : y*x*y=r*x*r⁻¹ := by
    have k : x*(y*r)=y*r*x := h.eq
    have j := congrArg (fun u => y*u*r⁻¹) k
    change y*(x*(y*r))*r⁻¹ = y*(y*r*x)*r⁻¹ at j
    rw [← mul_assoc y (y*r), ← mul_assoc y y r, yy, one_mul] at j
    simpa [mul_assoc] using j
  have yi : y⁻¹=y := inv_eq_of_mul_eq_one_right yy
  have eq : ex x y = x*(r*x*r⁻¹)⁻¹ := by
    rw [← t,ex,mul_inv_rev,mul_inv_rev,yi]
    simp only [mul_assoc]
  rw [eq]
  exact a.mul_right ((b.mul_right a).mul_right b.inv_right).inv_right

-- Prefix invariant Cprefix = σ Fprefix Bprefix Aprefix.
theorem collect (f b a g d v s : G)
    (cross : b*a*(g*d) = s*(g*d)*(b*a))
    (hs : Commute f s) (hd : Commute b d) :
    (f*b*a)*(g*d*v) = s*(f*g)*(b*d)*(a*v) := by
  calc
    _ = f * (b*a*(g*d)) * v := by simp only [mul_assoc]
    _ = _ := by
      rw [cross, ← mul_assoc f (s*(g*d)), ← mul_assoc f s, hs.eq]
      simp only [mul_assoc]
      rw [← mul_assoc d b, hd.symm.eq]
      simp only [mul_assoc]

-- Apply after quotienting by scalar signs. The inner defect k is moved
-- through earlier B letters but never through the B at its own site.
theorem nested (b a u v y k : G)
    (h : Commute (b*a) y) (t : v*y=k*y*v)
    (z : u*k*y=y*u) (m : Commute b k) (ak : Commute a k) :
    Commute ((u*b)*(a*v)) y := by
  change _ * _ = _ * _
  calc
    _ = u*(b*a)*(v*y) := by simp only [mul_assoc]
    _ = u*(b*a)*(k*y*v) := by rw [t]
    _ = y*((u*b)*(a*v)) := by
      have e := (m.mul_left ak).eq
      calc
        _ = u*((b*a)*k)*y*v := by simp only [mul_assoc]
        _ = u*(k*(b*a))*y*v := by rw [e]
        _ = (u*k)*((b*a)*y)*v := by simp only [mul_assoc]
        _ = (u*k)*(y*(b*a))*v := by rw [h.eq]
        _ = (u*k*y)*(b*a)*v := by simp only [mul_assoc]
        _ = _ := by rw [z]; simp only [mul_assoc]
#print axioms nested
open Obelisk.BinarySign
theorem compiled (a b : Word 3) (v : Mask 3) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]

abbrev Input := Fin 8 × Fin 16
theorem repairLower {n : Nat} (aux : Input → Fin n)
    (h : ∃ d : {y // ∃ x : Input, (x.1,aux x) = y} → Input,
      ∀ x, d ⟨(x.1,aux x),x,rfl⟩ = x) : 16 ≤ n := by
  have k := (Obelisk.recovery_iff_constant_on_fibres (fun x : Input => (x.1,aux x)) id).mp h
  have inj : Function.Injective (fun i : Fin 16 => aux (0,i)) := by
    intro i j he
    exact congrArg Prod.snd (k (0,i) (0,j) (Prod.ext rfl he))
  simpa using Fintype.card_le_of_injective _ inj

theorem repairUpper : ∃ d : {y // ∃ x : Input, (x.1,x.2) = y} → Input,
    ∀ x, d ⟨(x.1,x.2),x,rfl⟩ = x := by
  exact (Obelisk.recovery_iff_constant_on_fibres (fun x : Input => (x.1,x.2)) id).mpr (fun _ _ h => h)

def meet (a b : Nat) := (a &&& b) != 0
def sites := [3,5,9,17,6,10,18,12,20,24]
def nb (e : Nat) := sites.filter fun f => !(meet e f)
theorem girth : sites.all (fun e => (nb e).all (fun f =>
    ((nb f).filter (fun j => j != e && (nb e).all (fun k => k == f || meet j k))).length == 2))
    = true := by decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms localAction
#print axioms pairedAction
#print axioms bypassComm
#print axioms collect
#print axioms compiled
#print axioms repairLower
#print axioms repairUpper
#print axioms girth
theorem sixFails (q : Fin 128 → Fin 64)
    (sep : ∀ i j, q i = q j → i = j) : False := by
  have h := Fintype.card_le_of_injective q sep
  simp at h
#print axioms sixFails

-- Reduced computational basis integer, control in bit 4 and two low register pairs.
def swap (a i : Nat) := if i=0 then a else if i=a then 0 else i
def L (r x : Nat) :=
  let a := 1 + x/16
  let j := x%4
  let k := x/4%4
  16*(x/16) + (if r%2=1 then swap a j else j) +
    4*(if r/2=1 then swap a k else k)
def parity (m : Nat) := (m%2 + m/2%2 + m/4%2 + m/8%2)%2
def switched (q x : Nat) := x ^^^ (q &&& 16)
def differs (q r x : Nat) : Bool :=
  L r (switched q x) != switched q (L r x) ||
  parity (x &&& q) != parity ((L r x) &&& q)
-- Both orders give precisely the same signed output at x=15.
-- A disagreement somewhere else therefore excludes even projective equality.
set_option maxHeartbeats 4000000
theorem directionTests : (List.range 31).all (fun i =>
    !(differs (i+1) 3 15) && [0,3,12,16,19,28].any (fun x => differs (i+1) 3 x)) = true := by
  decide +kernel
theorem centerTests : [1,2,3].all (fun r =>
    !(differs 5 r 15) && [0,3,12].any (fun x => differs 5 r x)) = true := by
  decide +kernel
#print axioms directionTests
#print axioms centerTests
end Overlap
