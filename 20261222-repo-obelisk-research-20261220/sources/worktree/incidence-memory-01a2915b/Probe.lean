import Obelisk
import Obelisk.Readings.EdgeParity
import Obelisk.Readings.CellTouching
import Obelisk.SharedPorts
open Lean.Grind Obelisk Obelisk.ThreeOrders Obelisk.EdgeParity
open Obelisk.Readings.PortRecovery Obelisk.Readings.CellTouching
namespace Location
section Geometry
variable {α Θ : Type} [CommRing α]
theorem pairOnly (p q : Pt α Θ) (r : radialSetpoint p = radialSetpoint q)
    (v : verticalSetpoint p = verticalSetpoint q) : p = q := by
  cases p; cases q
  simp only [radialSetpoint,verticalSetpoint,Pt.mk.injEq] at r v ⊢
  grind
theorem unordered (p q : Pt α Θ)
    (h : (radialSetpoint p = radialSetpoint q ∧ verticalSetpoint p = verticalSetpoint q) ∨
      (radialSetpoint p = verticalSetpoint q ∧ verticalSetpoint p = radialSetpoint q)) :
    p=q ∨ p=swap q := by
  rcases h with ⟨a,b⟩|⟨a,b⟩
  · exact .inl (pairOnly _ _ a b)
  · exact .inr (pairOnly _ _ (a.trans (meridian_square q).1.symm)
      (b.trans (meridian_square q).2.1.symm))
variable [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]
theorem boundary (p : Pt α Θ) (h : OnLateralInterface p) (read : Pt α Θ → Bool) :
    read (swap p) ≠ !(read p) := interface_obstructs_flip read p h
theorem exteriorOnly (p q : Pt α Θ) (hp : IsCell p) (hq : IsCell q)
    (h : p = q ∨ p = swap q) : p = q := by
  rcases h with e|e
  · exact e
  · rw [e] at hp ⊢
    rcases (inCellDomain_iff_split q).mp ((isCell_iff_inCellDomain q).mp hq) with k|k
    · exact (swap_exchanges_strict_domains q).1 k
    · have r := (swap_exchanges_strict_domains q).2.1.mp k
      simp only [IsCell,IsExteriorSite,InStrictInterior] at hp r
      grind
end Geometry

-- Live external alphabet 0,t,s with the former profile r used inside the turns.
abbrev L := Bool × Bool
abbrev P := L × L
def z : L := (false,false)
def t : L := (true,false)
def s : L := (false,true)
def r : L := (true,true)
def bit (a b : L) := (a.1 && b.2) ^^ (a.2 && b.1)
def turn (a b : L) := if bit a b then plusR a b else b
def J (u : L) := turn r u
def E (u : L) := plusR (J u) r
def live (p : P) := p.1 ≠ r ∧ p.2 ≠ r
def C (p : P) := (E (turn (E p.1) (E p.2)),p.1)
def U (p : P) :=
  let y := turn (plusR p.1 (J p.1)) p.2
  let a := J (turn (E p.1) (E y))
  (E a,E (turn a (E p.1)))
def F (p : P) := (p.1,E (turn (J p.1) (E p.2)))
def G (p : P) := (turn (plusR p.2 (J p.2)) p.1,p.2)
def delta (p : P) := if p.1=z then z else if p.2=z then p.1 else p.2
def D (p : P) (w : L) := turn (E p.1) (turn (E p.2) w)
def total (p : P) (w : L) := turn (E (delta p)) (turn r w)
def goal (p : P) := bit t (total p r)
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 8192
theorem calibrated : ∀ a, a ≠ r → U (a,z) = (a,a) ∧ U (z,a) = (a,J a) := by
  simp only [Prod.forall]; decide +kernel
theorem encode : ∀ p, live p → live (U p) ∧ G (F (U p)) = U (C p) ∧
    ∀ w, total (U p) w = D p w := by
  simp only [Prod.forall,live]; decide +kernel
theorem invert : ∀ p q, live p → live q → U p = U q → p=q := by
  simp only [Prod.forall,live]; decide +kernel
theorem steps : ∀ p, live p → live (F p) ∧ live (G p) ∧
    F (F p) = p ∧ G (G p) = p ∧ F (G (F p)) = G (F (G p)) ∧
    delta (F p) = delta p ∧ delta (G p) = delta p ∧
    (F p = G p ↔ p.1=z) ∧ (p.1=z → F p = p ∧ G p = p) := by
  simp only [Prod.forall,live]; decide +kernel
theorem neither :
    ¬ (∃ d : L → Bool, ∀ p, live p → d p.1 = goal p) ∧
    ¬ (∃ d : L → Bool, ∀ p, live p → d p.2 = goal p) := by
  constructor
  · rintro ⟨d,h⟩
    exact absurd ((h (t,t) (by unfold live; decide)).symm.trans (h (t,s) (by unfold live; decide))) (by decide)
  · rintro ⟨d,h⟩
    exact absurd ((h (t,z) (by unfold live; decide)).symm.trans (h (s,z) (by unfold live; decide))) (by decide)

def low (a : L) : Rat := if a=t then 2/7 else if a=s then 3/7 else 1/7
def high (a : L) : Rat := low a + 3/7
def site (p : P) := withDepths (low p.1) (high p.2) ()
def inside (p : P) := swap (site p)
theorem strict : ∀ p, InStrictExterior (site p) ∧ InStrictInterior (inside p) := by
  intro p
  have h : ∀ q, InStrictExterior (site q) := by
    simp only [Prod.forall,InStrictExterior,site,withDepths]; decide +kernel
  exact ⟨h p,(swap_exchanges_strict_domains _).2.1.mp (h p)⟩
theorem shared (p : P) :
    radialSetpoint (site p) = verticalSetpoint (inside (F p)) ∧
    radialSetpoint (inside p) = verticalSetpoint (site (G p)) := by
  exact ⟨(meridian_square (site (F p))).2.1.symm,(meridian_square (site p)).1⟩
theorem cellMoves (p : P) :
    ShareLevel (site p) (site (F p)) ∧ ShareLevel (site p) (site (G p)) := by
  have h (q : P) : IsCell (site q) :=
    (isCell_iff_inCellDomain _).mpr ((inCellDomain_iff_split _).mpr (.inr (strict q).1))
  exact ⟨⟨h p,h _,.inl rfl⟩,⟨h p,h _,.inr rfl⟩⟩
def loc (a : P × Bool) := if a.2 then inside a.1 else site a.1
def step (a : P × Bool) : P × Bool := if a.2 then (G a.1,false) else (F a.1,true)
def back (a : P × Bool) : P × Bool := if a.2 then (F a.1,false) else (G a.1,true)
theorem reciprocal : ∀ p b, live p →
    back (step (p,b))=(p,b) ∧ step (back (p,b))=(p,b) ∧
    delta (step (p,b)).1=delta p := by
  simp only [Prod.forall,live]; decide +kernel
theorem noTag : ∀ p b q c, live p → live q → loc (p,b) = loc (q,c) → p=q ∧ b=c := by
  simp only [Prod.forall,live,loc,inside,site,swap,withDepths]
  decide +kernel
theorem forward (p : P) (h : live p) :
    step (step (U p,false)) = (U (C p),false) := by
  exact congrArg (fun q => (q,false)) (encode p h).2.1
theorem lost :
    ¬(∃ decode : {w // ∃ b : Bool, (fun _ : Bool => (t,t)) b = w} → P,
       ∀ b : Bool, decode ⟨(t,t),b,rfl⟩ = (step ((t,t),b)).1) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => (t,t))
    (fun b : Bool => (step ((t,t),b)).1)]
  intro k
  exact absurd (k false true rfl) (by decide)
end Location
#print axioms Location.pairOnly
#print axioms Location.unordered
#print axioms Location.boundary
#print axioms Location.exteriorOnly
#print axioms Location.calibrated
#print axioms Location.encode
#print axioms Location.invert
#print axioms Location.steps
#print axioms Location.neither
#print axioms Location.strict
#print axioms Location.shared
#print axioms Location.cellMoves
#print axioms Location.reciprocal
#print axioms Location.noTag
#print axioms Location.forward
#print axioms Location.lost
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Location
open Obelisk.ExteriorField Obelisk.SharedPorts
def rev (a : P × Bool) := (a.1,!a.2)
theorem mirrorReverse (a : P × Bool) :
    loc (rev a) = swap (loc a) ∧ rev (step (rev a)) = back a := by
  rcases a with ⟨p,b⟩
  cases b <;> simp [loc,rev,step,back,inside,swap_involutive]
theorem wire (a : P × Bool) :
    radialSetpoint (loc a) = verticalSetpoint (loc (step a)) := by
  rcases a with ⟨p,b⟩
  cases b
  · exact (shared p).1
  · exact (shared p).2
def direction (x : Pt Rat Unit) : Port Rat := ⟨x.r,1⟩
def ports (p : Pt Rat Unit) : Excitation Rat :=
  ⟨direction (radialSetpoint p),direction (verticalSetpoint p)⟩
theorem joined (a : P × Bool) :
    Shares (ports (loc a)) (ports (loc (step a))) := by
  apply shares_of_common _ _ (direction (radialSetpoint (loc a)))
  · exact .inr (by change (1 : Rat) ≠ 0; decide)
  · exact wired_p _
  · rw [wire]
    exact wired_q _
theorem sameForm (a : P × Bool) (w : Port Rat) :
    form (ports (loc (rev a))) w = form (ports (loc a)) w := by
  rw [(mirrorReverse a).1]
  unfold ports
  rw [(meridian_square (loc a)).1,(meridian_square (loc a)).2.1]
  exact form_flip (ports (loc a)) w

-- An ordered shared incidence turns two answers from the same sensor into
-- the two setpoints of the successor. Requires no finite-state hypothesis.
theorem delayed {α Θ X : Type} [CommRing α]
    (siteOf : X → Pt α Θ) (go : X → X)
    (separates : ∀ a b, siteOf (go a) = siteOf (go b) → a=b)
    (link : ∀ a, radialSetpoint (siteOf a) = verticalSetpoint (siteOf (go a)))
    (a b : X)
    (first : radialSetpoint (siteOf a) = radialSetpoint (siteOf b))
    (next : radialSetpoint (siteOf (go a)) = radialSetpoint (siteOf (go b))) : a=b := by
  exact separates a b (pairOnly _ _ next ((link a).symm.trans (first.trans (link b))))
theorem delayedLive (p q : P) (b c : Bool) (hp : live p) (hq : live q)
    (start : radialSetpoint (loc (p,b)) = radialSetpoint (loc (q,c)))
    (after : radialSetpoint (loc (step (p,b))) = radialSetpoint (loc (step (q,c)))) :
    (p,b) = (q,c) := by
  have spots := pairOnly _ _ after ((wire (p,b)).symm.trans (start.trans (wire (q,c))))
  have stays (x : P) (k : Bool) (hx : live x) : live (step (x,k)).1 := by
    cases k
    · exact (steps x hx).1
    · exact (steps x hx).2.1
  have eq := noTag _ _ _ _ (stays p b hp) (stays q c hq) spots
  have e : step (p,b) = step (q,c) := Prod.ext eq.1 eq.2
  exact (reciprocal p b hp).1.symm.trans ((congrArg back e).trans (reciprocal q c hq).1)
end Location
#print axioms Location.mirrorReverse
#print axioms Location.wire
#print axioms Location.joined
#print axioms Location.sameForm
#print axioms Location.delayed
#print axioms Location.delayedLive
namespace Location
-- Exact criterion when the next step is an authorized probe.
theorem immediateFails :
    ¬(∃ d : Pt Rat Unit → Bool, ∀ p b, live p →
       d (radialSetpoint (loc (p,b))) = goal p) := by
  rintro ⟨d,h⟩
  have a := h (t,t) false (by unfold live; decide)
  have b := h (t,s) false (by unfold live; decide)
  exact absurd (a.symm.trans b) (by decide)
theorem mixedForced {X Y Z : Type} (m : X → Y) (n : X → Z) (c : X → X)
    (mid : X → Y × Z) (left : ∀ x, (mid x).1 = m x)
    (right : ∀ x, (mid x).2 = n (c x))
    (undo : Y × Z → X) (rev : ∀ x, undo (mid x) = x)
    (x y : X) (h : m x = m y) (k : n (c x) = n (c y)) : x=y := by
  have a : mid x = mid y :=
    Prod.ext ((left x).trans (h.trans (left y).symm))
      ((right x).trans (k.trans (right y).symm))
  exact (rev x).symm.trans ((congrArg undo a).trans (rev y))
end Location
#print axioms Location.immediateFails
#print axioms Location.mixedForced
