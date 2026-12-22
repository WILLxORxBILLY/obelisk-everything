import Obelisk
import Obelisk.Readings.CellTouching
open Obelisk Obelisk.ThreeOrders Obelisk.Readings.CellTouching Lean.Grind
open Obelisk.Readings.PortRecovery
namespace Admission
abbrev V2 := Bool × Bool
abbrev P := V2 × V2
def zero : V2 := (false,false)
def t : V2 := (true,false)
def s : V2 := (false,true)
def r : V2 := (true,true)
def bit (a b : V2) := (a.1 && b.2) ^^ (a.2 && b.1)
def turn (a b : V2) := if bit a b then plusR a b else b
def J (u : V2) := turn r u
def E (u : V2) := plusR (J u) r
def live (p : P) := p.1 ≠ zero ∧ p.2 ≠ zero
def positive (p : P) := bit p.1 p.2 = true
def A (p : P) := (turn p.2 p.1,p.2)
def B (p : P) := (p.1,turn p.1 p.2)
def S (p : P) := (p.2,p.1)
def C (p : P) := S (B p)
def H (p : P) := S (A p)
def D (p : P) (x : V2) := turn p.1 (turn p.2 x)
def spectator (p : P) := plusR p.1 p.2
def beta (p : P) := bit t (D p r)
def out (p : P) := (J (E (D (p.1,J p.2) r)), J (E (D p r)))
def share (p q : P) := (out p).1 = (out q).1 ∨ (out p).2 = (out q).2
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 8192
theorem reciprocal : ∀ p, A (A p) = p ∧ B (B p) = p ∧ S (A (S p)) = B p ∧
    H (C p) = p ∧ C (H p) = p := by
  simp only [Prod.forall]; decide +kernel
theorem factor : ∀ p, live p →
    B (A p) = C p ∧ A (B p) = H p ∧ H (H p) = C p ∧ live (A p) ∧ live (B p) := by
  simp only [Prod.forall,live]; decide +kernel
theorem total : ∀ p z, D (C p) z = D p z ∧ D (H p) z = D p z ∧
    D (A p) z = D (S p) z ∧ D (B p) z = D (S p) z := by
  simp only [Prod.forall]; decide +kernel
theorem distinguish : ∀ p, positive p →
    D p (spectator p) = p.1 ∧ D (S p) (spectator p) = p.2 ∧
    p.1 ≠ p.2 ∧ beta p ≠ beta (S p) := by
  simp only [Prod.forall,positive]; decide +kernel
theorem contacts : ∀ p, positive p →
    share p (C p) ∧ share p (H p) ∧ ¬share p (A p) ∧ ¬share p (B p) ∧ share p (S p) := by
  simp only [Prod.forall,positive,share]; decide +kernel
theorem genuine : ∀ p, positive p → ∀ q,
    (q=A p ∨ q=B p ∨ q=C p ∨ q=H p) →
    ((∀ z, D q z = D p z) ↔ q=C p ∨ q=H p) := by
  intro p hp q k
  have d := distinguish p hp
  constructor
  · intro e
    have m := e (spectator p)
    have u := total p (spectator p)
    rcases k with h|h|h|h
    · rw [h,u.2.2.1,d.2.1,d.1] at m
      exact absurd m.symm d.2.2.1
    · rw [h,u.2.2.2,d.2.1,d.1] at m
      exact absurd m.symm d.2.2.1
    · exact .inl h
    · exact .inr h
  · rintro (rfl|rfl) z
    · exact (total p z).1
    · exact (total p z).2.1
def depth (v : V2) : Rat := if v=t then 2/7 else if v=s then 3/7 else 1/7
def cell (p : P) := withDepths (depth (out p).1) (depth (out p).2 + 3/7) ()
theorem valid : ∀ p, IsCell (cell p) := by
  simp only [cell, withDepths_isCell,Prod.forall]
  decide +kernel
theorem atCut : ∀ p, positive p →
    ShareLevel (cell p) (cell (C p)) ∧ ¬ShareLevel (cell p) (cell (A p)) := by
  simp only [ShareLevel,positive,cell,x_withDepths,y_withDepths,withDepths_isCell,Prod.forall]
  decide +kernel

-- Reuse of an incoming observation when a move may or may not have occurred.
section Read
variable {X Y Z : Type}
def Cut (G : X → X → Prop) := {w : X × X // w.1=w.2 ∨ G w.1 w.2}
def current (G : X → X → Prop) (q : X → Y) (w : Cut G) := q w.val.2
def incoming (G : X → X → Prop) (f : X → Z) (w : Cut G) := f w.val.1
theorem unreported (G : X → X → Prop) (q : X → Y) (f : X → Z) :
    (∃ decode : {y // ∃ w, current G q w = y} → Z,
       ∀ w, decode ⟨current G q w,w,rfl⟩ = incoming G f w) ↔
    (∀ p p', q p = q p' → f p = f p') ∧ (∀ p p', G p p' → f p = f p') := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    exact ⟨fun p p' e => h ⟨(p,p),.inl rfl⟩ ⟨(p',p'),.inl rfl⟩ e,
      fun p p' e => h ⟨(p,p'),.inr e⟩ ⟨(p',p'),.inl rfl⟩ rfl⟩
  · rintro ⟨k,a⟩ ⟨⟨p,u⟩,h⟩ ⟨⟨p',v⟩,h'⟩ e
    have b (x y : X) (w : x=y ∨ G x y) : f x=f y := w.elim (congrArg f) (a x y)
    exact (b p u h).trans ((k u v e).trans (b p' v h').symm)
theorem reflect (j : X → X) (m : Y → Y) (f : X → Z) (b : X → Bool)
    (q : X → Y) (cov : ∀ p, q (j p) = m (q p))
    (sep : ∀ p u, b p = b u → b (j p) = b (j u) → f p = f u)
    (read : ∀ p u, q p = q u → b p = b u) :
    ∀ p u, q p = q u → f p = f u := by
  intro p u h
  exact sep p u (read p u h) (read _ _ (by rw [cov,cov,h]))
end Read
end Admission
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Admission.reciprocal
#print axioms Admission.factor
#print axioms Admission.total
#print axioms Admission.distinguish
#print axioms Admission.contacts
#print axioms Admission.genuine
#print axioms Admission.valid
#print axioms Admission.atCut
#print axioms Admission.unreported
#print axioms Admission.reflect
namespace Admission
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 8192
def jpair (p : P) := (J p.1,J p.2)
theorem natural : ∀ p, live p → live (jpair p) ∧ live (E (out p).2,r) ∧
    beta p = beta (E (out p).2,r) ∧ beta (jpair p) = beta (jpair (E (out p).2,r)) := by
  simp only [Prod.forall, live]; decide +kernel
theorem sep : ∀ p u, live p → live u →
    beta p = beta u → beta (jpair p) = beta (jpair u) →
    (out p).2 = (out u).2 ∧ ∀ z, D p z = D u z := by
  simp only [Prod.forall,live]; decide +kernel
theorem single (q : P → V2)
    (cal : ∀ x, x ≠ zero → q (x,r) = E x)
    (rangeQ : ∀ p, live p → q p ≠ r)
    (cov : ∀ p, live p → q (jpair p) = J (q p))
    (read : ∀ p u, live p → live u → q p = q u → beta p = beta u) :
    ∀ p, live p → q p = (out p).2 := by
  intro p hp
  let u : P := (E (q p),r)
  have law : ∀ a, a ≠ r → E a ≠ zero ∧ E (E a) = a ∧ (out (E a,r)).2 = a := by
    simp only [Prod.forall]; decide +kernel
  have k := law _ (rangeQ p hp)
  have hu : live u := ⟨k.1,by change r ≠ zero; decide⟩
  have e : q p = q u := by
    change q p = q (E (q p),r)
    rw [cal _ k.1,k.2.1]
  have h := sep p u hp hu (read p u hp hu e) (read _ _ (natural p hp).1
    (natural u hu).1 (by rw [cov _ hp,cov _ hu,e]))
  exact k.2.2.symm.trans h.1.symm
theorem noDecoder :
    ¬ (∃ decode : {v // ∃ b : Bool, (fun _ : Bool => C (t,r)) b = v} → Bool,
      ∀ b : Bool, decode ⟨C (t,r),b,rfl⟩ = beta (if b then A (t,r) else H (t,r))) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => C (t,r))
    (fun b : Bool => beta (if b then A (t,r) else H (t,r)))]
  intro h
  exact absurd (h false true rfl) (by decide)
end Admission
#print axioms Admission.natural
#print axioms Admission.sep
#print axioms Admission.single
#print axioms Admission.noDecoder

namespace Admission
set_option maxHeartbeats 8000000
theorem generated : ∀ a b, J (plusR a b) = plusR (J a) (J b) ∧
     J (turn a b) = turn (J a) (J b) ∧ bit (J a) (J b) = bit a b := by
  simp only [Prod.forall]; decide +kernel
-- One read obligation at an unidentified cut forces both equalities.
theorem law (G : P → P → Prop) (q : P → V2)
    (casesLive : ∀ x y, G x y → live x ∧ live y)
    (rest : ∀ p, live p → G p p)
    (cal : ∀ x, x ≠ zero → q (x,r) = E x)
    (rangeQ : ∀ p, live p → q p ≠ r)
    (cov : ∀ p, live p → q (jpair p) = J (q p))
    (symG : ∀ p u, G p u → G (jpair p) (jpair u))
    (decoder : V2 → Bool)
    (ok : ∀ p u, G p u → decoder (q u) = beta p) :
    ∀ p u, G p u → q p = q u ∧ ∀ z, D p z = D u z := by
  have read (p u : P) (hp : live p) (hu : live u) (h : q p = q u) :
      beta p = beta u := by rw [← ok _ _ (rest p hp),h,ok _ _ (rest u hu)]
  have keep (p u : P) (h : G p u) : beta p = beta u := by
    exact (ok p u h).symm.trans (ok _ _ (rest u (casesLive p u h).2))
  intro p u h
  obtain ⟨hp,hu⟩ := casesLive _ _ h
  have e := sep p u hp hu (keep _ _ h) (keep _ _ (symG _ _ h))
  have k := single q cal rangeQ cov read
  exact ⟨(k _ hp).trans (e.1.trans (k _ hu).symm), e.2⟩
-- A control supplied only by the current wire incidence, with no clock.
def fixedLead (x : P × Bool) := if x.2 then (B x.1,false) else (A x.1,true)
def passedLead (x : P × Bool) := (H x.1,!x.2)
def reverseFixed (x : P × Bool) := if x.2 then (A x.1,false) else (B x.1,true)
theorem closed (p : P) (hp : live p) :
    fixedLead (fixedLead (p,false)) = (C p,false) ∧
    passedLead (passedLead (p,false)) = (C p,false) := by
  exact ⟨congrArg (fun x => (x,false)) (factor p hp).1,
    congrArg (fun x => (x,false)) (factor p hp).2.2.1⟩
theorem reverses (p : P) (b : Bool) :
    reverseFixed (fixedLead (p,b)) = (p,b) ∧ fixedLead (reverseFixed (p,b)) = (p,b) := by
  cases b <;> simp [fixedLead,reverseFixed,(reciprocal p).1,(reciprocal p).2.1]
end Admission
#print axioms Admission.generated
#print axioms Admission.law
#print axioms Admission.closed
#print axioms Admission.reverses
