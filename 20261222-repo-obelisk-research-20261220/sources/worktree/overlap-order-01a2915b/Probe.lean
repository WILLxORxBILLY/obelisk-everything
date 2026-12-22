import Obelisk
import Obelisk.Readings.CellTouching
import Obelisk.SharedPorts
open Obelisk Obelisk.ThreeOrders Obelisk.Readings.CellTouching
open Obelisk.ExteriorField Obelisk.SharedPorts
namespace LiveOverlap
set_option maxHeartbeats 6000000
-- Three disjoint banks of depths, with a single shared middle point.
abbrev K := Fin 3
abbrev Pair := K × K
abbrev Triple := K × K × K
def d (x : K) : Rat := if x=0 then 1/10 else if x=1 then 2/10 else 3/10
def left (a b : K) := withDepths (d a) (d b + 3/10) ()
def right (b c : K) := withDepths (d b + 3/10) (d c + 6/10) ()
def dir (p : Pt Rat Unit) : Port Rat := ⟨p.r,1⟩
def edge (p : Pt Rat Unit) : Excitation Rat :=
  ⟨dir (radialSetpoint p),dir (verticalSetpoint p)⟩
theorem banks : ∀ a b c, IsCell (left a b) ∧ IsCell (right b c) ∧
    InStrictInterior (swap (left a b)) ∧ InStrictInterior (swap (right b c)) ∧
    verticalSetpoint (left a b) = radialSetpoint (right b c) := by
  intro a b c
  have localbank : ∀ x y, IsCell (left x y) ∧ IsCell (right x y) ∧
      InStrictInterior (swap (left x y)) ∧ InStrictInterior (swap (right x y)) := by
    simp only [left,right,withDepths_isCell,InStrictInterior,swap]
    decide +kernel
  refine ⟨(localbank a b).1,(localbank b c).2.1,(localbank a b).2.2.1,
    (localbank b c).2.2.2,?_⟩
  clear localbank; revert a b c; decide +kernel
theorem overlap (a b c : K) : Shares (edge (left a b)) (edge (right b c)) ∧
    Shares (edge (right b c)) (edge (left a b)) := by
  suffices h : Shares (edge (left a b)) (edge (right b c)) from ⟨h,(shares_symm _ _).mp h⟩
  apply shares_of_common _ _ (dir (verticalSetpoint (left a b)))
  · exact .inr (by change (1 : Rat) ≠ 0; decide)
  · exact wired_q _
  · rw [(banks a b c).2.2.2.2]
    exact wired_p _
def W (p : Pair) : Pair :=
  if p.2=0 then p else if p.1=0 then (p.2,p.2)
  else if p.1=p.2 then (p.1,-p.2) else (0,p.2)
def U (p : Pair) : Pair :=
  if p.1=0 then (p.2,-p.2) else if p.2=0 then (p.1,p.1)
  else if p.1=p.2 then (p.1,0) else (0,p.1)
def C (p : Pair) : Pair := (2*p.1-p.2,p.1)
def P (p : Pair) := W (W p)
def R (u : Triple) : Triple := (u.1,-u.2.1,u.2.2)
def L (f : Pair → Pair) (u : Triple) : Triple :=
  let q := f (u.1,u.2.1)
  (q.1,q.2,u.2.2)
def H (f : Pair → Pair) (u : Triple) : Triple := (u.1,f u.2)
theorem action : ∀ p, P (U p) = U (C p) ∧ U (p.1,-p.2) = ((U p).2,(U p).1) ∧
    ((W p).1 = p.1 ∨ (W p).2=p.2) := by
  simp only [Prod.forall]; decide +kernel
theorem chart : ∀ p q, U p = U q → p=q := by
  simp only [Prod.forall]; decide +kernel
theorem reciprocal : ∀ u,
    L W (R (L W u)) = R u ∧ H W (R (H W u)) = R u ∧
    L C (H C (L C u)) = H C (L C (H C u)) := by
  simp only [Prod.forall]; decide +kernel
theorem collision :
    ¬ (∃ f : Pair → Pair, ∀ p : Pair, f ((P p).1,p.2)=P p) ∧
    ¬ (∃ f : Pair → Pair, ∀ p : Pair, f (p.1,(P p).2)=P p) := by
  constructor
  · rintro ⟨f,h⟩
    exact absurd ((h (0,1)).symm.trans (h (2,1))) (by decide)
  · rintro ⟨f,h⟩
    exact absurd ((h (1,1)).symm.trans (h (1,2))) (by decide)
theorem neitherOrder (f : Pair → Pair) (g : Pair → Pair)
    (a : ∀ p, (f p).2=p.2) (b : ∀ p, (g p).1=p.1) :
    (¬ ∀ p, g (f p) = P p) ∧ (¬ ∀ p, f (g p) = P p) := by
  constructor
  · intro h
    apply collision.1
    refine ⟨g,fun p => ?_⟩
    have k : ((P p).1,p.2) = f p := Prod.ext (by rw [← h p]; exact b _) (a p).symm
    rw [k,h]
  · intro h
    apply collision.2
    refine ⟨f,fun p => ?_⟩
    have k : (p.1,(P p).2) = g p := Prod.ext (b p).symm (by rw [← h p]; exact a _)
    rw [k,h]
section General
variable {A : Type}
def l (f : A × A → A × A) (u : A × A × A) :=
  let q := f (u.1,u.2.1)
  (q.1,q.2,u.2.2)
def h (f : A × A → A × A) (u : A × A × A) := (u.1,f u.2)
theorem obstruct (f : A × A → A × A) (t s : A)
    (inj : ∀ x y, f x=f y → x=y)
    (ts : f (t,s)=(s,s)) (st : f (s,t)=(t,t)) (ex : f (t,t) ≠ (t,s)) :
    l f (h f (l f (t,s,t))) ≠ h f (l f (h f (t,s,t))) := by
  intro eq
  simp only [l,h,ts,st,Prod.mk.injEq] at eq
  have q := inj _ _ (eq.2.symm.trans st.symm)
  exact ex (Prod.ext eq.1.symm (congrArg Prod.fst q))
-- Every mixed pair decodes exactly when its fibre is a singleton.
theorem mixed (f : A × A → A × A) (inj : ∀ x y, f x=f y → x=y)
    (read : A × A → A × A) :
    (∃ d : {v // ∃ p, read p = v} → A × A, ∀ p, d ⟨read p,p,rfl⟩ = f p) ↔
    (∀ x y, read x=read y → x=y) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun k x y e => inj x y (k x y e),fun k x y e => congrArg f (k x y e)⟩
-- The three allowed positions form an orbit. Its total excludes the other orbit.
theorem forcedRoot {B D : Type} (w p : B → B) (v : B → D)
    (sq : ∀ x, w (w x) = p x) (keep : ∀ x, v (w x)=v x)
    (x : B) (active : p x ≠ x) (three : p (p (p x))=x)
    (fibre : ∀ y, v y=v x → y=x ∨ y=p x ∨ y=p (p x)) :
    w x = p (p x) := by
  rcases fibre _ (keep x) with e|e|e
  · exact (active (by rw [← sq, e, e])).elim
  · have u : p x = p (p x) := by
      calc
        _ = w (w x) := (sq x).symm
        _ = w (p x) := congrArg w e
        _ = p (w x) := by rw [← sq, ← sq]
        _ = _ := congrArg p e
    apply False.elim
    apply active
    exact (u.trans (congrArg p u)).trans three
  · exact e
end General
end LiveOverlap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms LiveOverlap.banks
#print axioms LiveOverlap.overlap
#print axioms LiveOverlap.action
#print axioms LiveOverlap.chart
#print axioms LiveOverlap.reciprocal
#print axioms LiveOverlap.collision
#print axioms LiveOverlap.neitherOrder
#print axioms LiveOverlap.obstruct
#print axioms LiveOverlap.mixed
#print axioms LiveOverlap.forcedRoot
