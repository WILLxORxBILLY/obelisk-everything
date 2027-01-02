import Mathlib.Basic.Real.Basic
import Obelisk.Pairs
import Obelisk.SwapFields
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Linarith

/-!
Standalone study. The first declaration uses actual setpoint pairs. The
algebra declarations use a chosen ring of transformations with local
involutions. Record lemmas also use compression and mean bounds.
No primitive postulates an action.
-/
namespace SideExchange
open Obelisk

theorem lifts (a b : Rat) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) :
    let p := ofPair a b ()
    let q := ofPair b a ()
    IsCell p ∧ InStrictInterior q ∧ swap p = q ∧ swap q = p ∧
    p ≠ q ∧ ∀ z : Pt Rat Unit, ((pairX z = a ∧ pairY z = b) ∨
           (pairX z = b ∧ pairY z = a)) ↔ z = p ∨ z = q := by
  simp only [ofPair, pairX, pairY, swap, IsCell, IsExteriorSite,
    TwoSetpointAdmissible, InCone, radialSetpoint, verticalSetpoint, InStrictInterior]
  refine ⟨by grind, by grind, by grind, by grind, by grind, ?_⟩
  rintro ⟨r,θ,h⟩
  simp only [Pt.mk.injEq]
  grind

section Algebra
variable {A : Type} [Ring A]
def defect (u z : A) : A := u*z*u*z

theorem undo (u x : A) (hu : u*u=1) : u*(u*x)=x := by
  rw [← mul_assoc,hu,one_mul]

theorem rightUndo (u x : A) (hu : u*u=1) : x*u*u=x := by
  rw [mul_assoc,hu,mul_one]

theorem cut (u v z w : A) (hu : u*u=1) (hv : v*v=1)
    (hz : z*z=1) (hw : w*w=1) (zw : z*w=w*z) (uz : u*w=w*u) (vz : v*z=z*v)
    (replay : v*u*(z*w)=(z*w)*(v*u)) :
    defect u z = w*v*w*v := by
  have e : u*(z*w)*u = v*(z*w)*v := by
    have h := congrArg (fun t => v*t*u) replay
    simpa only [← mul_assoc, hv, one_mul, rightUndo _ _ hu] using h
  rw [zw] at e
  have e' : w*(u*z*u)= (v*w*v)*z := by
    calc
      _ = u*(w*z)*u := by simp only [← mul_assoc, ← uz]
      _ = v*(w*z)*v := e
      _ = _ := by rw [← mul_assoc, mul_assoc (v*w) z v, ← vz, ← mul_assoc]
  have h := congrArg (fun t => w*t*z) e'
  rw [undo w _ hw, ← mul_assoc w (v*w*v), rightUndo z _ hz] at h
  simpa only [defect, ← mul_assoc] using h

theorem localComm (u z a : A) (ua : u*a=a*u) (za : z*a=a*z) :
    defect u z * a = a * defect u z := by
  change Commute (u*z*u*z) a
  exact (((show Commute u a from ua).mul_left za).mul_left ua).mul_left za

theorem sector (u z : A) (hu : u*u=1) (hz : z*z=1)
    (hc : defect u z*u=u*defect u z) :
    defect u z = defect z u ∧ defect u z * defect u z = 1 ∧
      u*z=defect u z*(z*u) := by
  have e : defect u z = defect z u := by
    have h := congrArg (fun t => t*u) hc
    rw [rightUndo u _ hu] at h
    simpa only [defect, ← mul_assoc, hu, one_mul] using h
  refine ⟨e, ?_, ?_⟩
  · nth_rw 2 [e]
    simp only [defect, ← mul_assoc, rightUndo z _ hz, rightUndo u _ hu, hu]
  · simp only [defect, ← mul_assoc, rightUndo z _ hz, rightUndo u _ hu]

theorem neighboring (p q : A) (hp : p*p=1) (anti : p*q= -(q*p)) :
    (1+p)*(1+q)*(1+p) = 2*(1+p) := by
  have h : p*q*p= -q := by rw [anti, neg_mul, rightUndo p q hp]
  calc
    _ = 1+p+p+p*p+q+p*q+q*p+p*q*p := by noncomm_ring
    _ = _ := by rw [hp,h,anti]; noncomm_ring

/-- From local control and a single cut replay, both moves have the
same conserved involution. This holds even with hidden multiplicities. -/
theorem dichotomy (u v z w : A) (hu : u*u=1) (hv : v*v=1)
    (hz : z*z=1) (hw : w*w=1) (zw : z*w=w*z) (uw : u*w=w*u)
    (vz : v*z=z*v) (replay : v*u*(z*w)=(z*w)*(v*u)) :
    let d := defect u z
    d = defect v w ∧ d*d=1 ∧ d*u=u*d ∧ d*v=v*d ∧
    d*z=z*d ∧ d*w=w*d ∧ u*z=d*(z*u) ∧ v*w=d*(w*v) := by
  dsimp only
  have h : defect u z = defect w v := cut u v z w hu hv hz hw zw uw vz replay
  have dz : defect u z * z = z * defect u z := by
    rw [h]; exact localComm w v z zw.symm vz
  have dw : defect u z * w = w * defect u z := localComm u z w uw zw
  have es := (sector w v hw hv (by rw [← h]; exact dw)).1
  have eq : defect u z = defect v w := h.trans es
  have dv : defect u z * v = v * defect u z := by
    -- Move v past its defect by the equality with its reverse.
    have a : defect v w*v=v*defect w v := by simp only [defect, mul_assoc]
    rw [eq,a,es]
  have du : defect u z*u=u*defect u z := by
    have b : defect z u*z=z*defect u z := by simp only [defect, mul_assoc]
    have e : defect z u = defect u z := by
      have f := congrArg (fun t => t*z) (b.trans dz.symm)
      simpa only [rightUndo z _ hz] using f
    nth_rw 2 [← e]
    simp only [defect, mul_assoc]
  have ds := sector u z hu hz du
  have dt := sector v w hv hw (by rw [← eq]; exact dv)
  exact ⟨eq, ds.2.1, du, dv, dz, dw, ds.2.2, by rw [eq]; exact dt.2.2⟩

/-- Composition of commutators for a merged pair of involutions.
Neither commutativity of u and v nor an involution law on u*v is assumed. -/
theorem transport (u v w : A) (hu : u*u=1) (hw : w*w=1) :
    u*v*w*v*u*w = u*defect v w*u*defect u w := by
  simp only [defect, ← mul_assoc, rightUndo u _ hu, rightUndo w _ hw]

/-- Vanishing diagonal compressions for both certain outcomes give
anticommutation, with no initial assumption on dimension. -/
theorem fromCompressions (u z : A) (hp : (1+u)*z*(1+u)=0)
    (hm : (1-u)*z*(1-u)=0) (cancel : ∀ x : A, 2*x=0 → x=0) :
    u*z = -(z*u) := by
  have h : 2*(u*z+z*u) = (1+u)*z*(1+u)-(1-u)*z*(1-u) := by noncomm_ring
  rw [hp, hm, sub_zero] at h
  have g := cancel _ h
  rw [← sub_neg_eq_add] at g
  exact sub_eq_zero.mp g

/-- The sum and difference are twice the comparison-preserving and
comparison-changing parts of a sharp sign. -/
theorem parts (u z : A) (hu : u*u=1) (hz : z*z=1) :
    let a := u+z*u*z
    let b := u-z*u*z
    z*a=a*z ∧ z*b= -(b*z) ∧ a*b= -(b*a) ∧ a*a+b*b=1+1+1+1 ∧
    u*(b*b)=b*b*u ∧ z*(b*b)=b*b*z := by
  have hv : z*u*z*(z*u*z)=1 := by
    simp only [← mul_assoc, rightUndo z _ hz, rightUndo u _ hu, hz]
  have anti : (u+z*u*z)*(u-z*u*z)= -((u-z*u*z)*(u+z*u*z)) := by
    simp only [add_mul, sub_mul, mul_sub, mul_add, hu, hv]
    noncomm_ring
  have zz : z*(u-z*u*z)= -((u-z*u*z)*z) := by
    rw [mul_sub,sub_mul, rightUndo z _ hz, ← mul_assoc, ← mul_assoc, hz,one_mul]
    noncomm_ring
  dsimp only
  refine ⟨?_,zz,anti,?_,?_,?_⟩
  · rw [mul_add,add_mul, rightUndo z _ hz, ← mul_assoc, ← mul_assoc, hz,one_mul,add_comm]
  · simp only [add_mul, sub_mul, mul_sub, mul_add, hu, hv]
    noncomm_ring
  · have r : (u-z*u*z)*(u-z*u*z) = 1+1-u*(z*u*z)-(z*u*z)*u := by
      rw [sub_mul, mul_sub, mul_sub, hu,hv]
      noncomm_ring
    rw [r, mul_sub, mul_sub, sub_mul, sub_mul, undo u _ hu, rightUndo u _ hu,
        mul_assoc u (z*u*z) u]
    noncomm_ring
  · rw [← mul_assoc, zz, neg_mul, mul_assoc, zz, mul_neg, neg_neg]
    simp only [mul_assoc]

theorem crossParts (u z v : A) (uv : u*v=v*u) (zv : z*v=v*z) :
    (u+z*u*z)*v=v*(u+z*u*z) ∧ (u-z*u*z)*v=v*(u-z*u*z) := by
  have h : z*u*z*v=v*(z*u*z) := by
    rw [mul_assoc (z*u) z v,zv,← mul_assoc,mul_assoc z u v,uv,
      ← mul_assoc,← mul_assoc,zv]
    simp only [mul_assoc]
  rw [add_mul,mul_add,sub_mul,mul_sub,h,uv]
  exact ⟨rfl,rfl⟩

end Algebra

theorem meanBound (a b d : ℝ) (l : |a-b| ≤ d) (r : |a+b| ≤ d) :
    |a| ≤ d ∧ |b| ≤ d := by
  rw [abs_le] at l r
  rw [abs_le,abs_le]
  constructor <;> constructor <;> linarith

#print axioms fromCompressions
#print axioms parts
#print axioms crossParts
#print axioms meanBound

theorem leakage (p q t : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1) (ht : t < 1/2)
    (h : p+q-2*p*q ≤ t) : (p ≤ t ∧ q ≤ t) ∨ (1-t ≤ p ∧ 1-t ≤ q) := by
  rcases le_total p (1/2) with a|a
  · have b : p ≤ t := by nlinarith [mul_nonneg (sub_nonneg.mpr a) hq]
    have c : q ≤ 1/2 := by
      by_contra! e
      nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr e.le)]
    exact Or.inl ⟨b, by nlinarith [mul_nonneg (sub_nonneg.mpr c) hp]⟩
  · have b : 1-t ≤ p := by
      nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr hq')]
    have c : 1/2 ≤ q := by
      by_contra! e
      nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr e.le)]
    exact Or.inr ⟨b, by nlinarith [mul_nonneg (sub_nonneg.mpr c) (sub_nonneg.mpr hp')]⟩

#print axioms dichotomy
#print axioms transport
#print axioms leakage

#print axioms lifts
#print axioms cut
#print axioms localComm
#print axioms sector
#print axioms neighboring
end SideExchange
