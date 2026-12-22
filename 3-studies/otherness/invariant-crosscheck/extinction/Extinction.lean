import Obelisk.Readings.PortAxiom
import Obelisk.Recovery
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Prod

namespace Extinction
open Obelisk.One
abbrev Row (P : Type) := P × P × P
abbrev Net (P : Type) := Row P × Row P
variable {P : Type} {H : Op P}

-- Each answer is an exchange on its own previous payload. The other two
-- columns of the opposite row supply both controls. All reads precede writes.
def side (f : P → P → P → P) (x y : Row P) : Row P :=
  (f y.2.1 y.2.2 x.1, f y.2.2 y.1 x.2.1, f y.1 y.2.1 x.2.2)

noncomputable def step (H : Op P) (r : Net P) : Net P :=
  (side (s H) r.1 r.2,side (s H) r.2 r.1)

theorem local_inverse (h : Axiom H) (x y : Row P) :
    side (s H) (side (s H) x y) y = x := by
  simp only [side,((axiom_iff H).mp h).twice]

theorem indispensable (h : Axiom H) (x y : P) : Function.Injective (s H x y) := by
  intro u v e
  have a := congrArg (s H x y) e
  rwa [((axiom_iff H).mp h).twice,((axiom_iff H).mp h).twice] at a

-- The very same two row operations with immediate writes.
noncomputable def first (H : Op P) (r : Net P) : Net P := (side (s H) r.1 r.2,r.2)
noncomputable def second (H : Op P) (r : Net P) : Net P := (r.1,side (s H) r.2 r.1)

theorem serial (h : Axiom H) :
    Function.LeftInverse (first H ∘ second H) (second H ∘ first H) := by
  intro r
  simp only [Function.comp_apply,first,second,local_inverse h]

-- Analysis coordinates. The network above sees no bits.
def pick (a b : P) (t : Bool) := if t then b else a
def liftRow (a b : P) (x : Row Bool) : Row P :=
  (pick a b x.1,pick a b x.2.1,pick a b x.2.2)
def liftNet (a b c d : P) (r : Net Bool) : Net P :=
  (liftRow a b r.1,liftRow c d r.2)

def switch (i j u : Bool) := if i == j then u else !u
def act (r : Net Bool) : Net Bool := (side switch r.1 r.2,side switch r.2 r.1)

theorem gate {a b c d : P} (h : Axiom H)
    (u : s H a b c = d) (v : s H a b d = c) (i j k : Bool) :
    s H (pick a b i) (pick a b j) (pick c d k) = pick c d (switch i j k) := by
  have t := ((axiom_iff H).mp h).sym b a
  cases i <;> cases j <;> cases k <;> simp [pick,switch,t,u,v]

theorem realization (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (r : Net Bool) :
    let E := liftNet a b c (s H a b c)
    step H (E r) = E (act r) := by
  obtain ⟨_,_,_,u,v,w,_⟩ := h.fourth a b c ab ac bc
  have z : s H a b c = s H a b c := rfl
  simp only [step,liftNet,liftRow,side,act,gate h z u,gate h v w]

abbrev Pattern := Bool × Bool
def pattern (x : Row Bool) : Pattern := (x.1 != x.2.1,x.1 != x.2.2)
def cmp (p q : Pattern) : Pattern := (p.1 != q.1,p.2 != q.2)
def parity (x : Row Bool) := (x.1 != x.2.1) != x.2.2
def flat {A : Type} (b : A) : Row A := (b,b,b)

theorem propagation : ∀ r : Net Bool,
    pattern (act r).1 = cmp (pattern r.1) (pattern r.2) ∧
    pattern (act r).2 = cmp (pattern r.1) (pattern r.2) := by
  simp only [Prod.forall]
  decide

theorem extinguish : ∀ r : Net Bool,
    act (act r) = (flat (parity r.1),flat (parity r.2)) := by
  simp only [Prod.forall]
  decide

theorem fixed : ∀ a b : Bool, act (flat a,flat b) = (flat a,flat b) := by decide

theorem port_result (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (r : Net Bool) :
    let E := liftNet a b c (s H a b c)
    step H (step H (E r)) = E (flat (parity r.1),flat (parity r.2)) ∧
    step H (step H (step H (E r))) = step H (step H (E r)) := by
  simp only [realization h a b c ab ac bc,extinguish,fixed,and_self]

-- Four representatives per row. All have even parity, so even the named
-- raw states of the sixteen different inputs literally coalesce.
def rep (p : Pattern) : Row Bool := (p.1 != p.2,p.2,p.1)
abbrev Label := Pattern × Pattern
def seed (w : Label) : Net Bool := (rep w.1,rep w.2)
def read1 (w : Label) := act (seed w)
def read2 (w : Label) := act (read1 w)
def zero : Pattern := (false,false)

theorem stages : ∀ w : Label,
    pattern (seed w).1 = w.1 ∧ pattern (seed w).2 = w.2 ∧
    read1 w = seed (cmp w.1 w.2,cmp w.1 w.2) ∧ read2 w = seed (zero,zero) := by
  simp only [Prod.forall]
  decide

-- Each relational input is essential with its partner held fixed.
theorem self_sensitive : ∀ p q r, cmp p r = cmp q r ↔ p = q := by
  simp only [Prod.forall]
  decide

-- Applying the second set of gates to the fresh results instead.
def fresh (r : Net Bool) : Net Bool :=
  let a := side switch r.1 r.2
  (a,side switch r.2 a)

theorem fresh_rule : ∀ r : Net Bool,
    pattern (fresh r).1 = cmp (pattern r.1) (pattern r.2) ∧
    pattern (fresh r).2 = pattern r.1 ∧ fresh (fresh (fresh r)) = r := by
  simp only [Prod.forall]
  decide

theorem fresh_realization (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (r : Net Bool) :
    let E := liftNet a b c (s H a b c)
    second H (first H (E r)) = E (fresh r) := by
  obtain ⟨_,_,_,u,v,w,_⟩ := h.fourth a b c ab ac bc
  have z : s H a b c = s H a b c := rfl
  simp only [first,second,liftNet,liftRow,side,fresh,gate h z u,gate h v w]

theorem raw_reset (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (w : Label) :
    step H (step H (liftNet a b c (s H a b c) (seed w))) = (flat a,flat c) := by
  rw [realization h a b c ab ac bc,realization h a b c ab ac bc]
  have eq : act (act (seed w)) = seed (zero,zero) := (stages w).2.2.2
  rw [eq]
  rfl

def Rec {X Y : Type} (r : X → Y) : Prop :=
  ∃ f : {v // ∃ x, r x = v} → X, ∀ x, f ⟨r x,x,rfl⟩ = x

theorem repair1_lower {K : Type} [Fintype K] (tag : Label → K)
    (ok : Rec (fun w => (read1 w,tag w))) : 4 ≤ Fintype.card K := by
  have hi : Function.Injective (fun p : Pattern => tag (p,p)) := by
    intro a b e
    have eq : read1 (a,a) = read1 (b,b) := by
      rw [(stages (a,a)).2.2.1,(stages (b,b)).2.2.1]
      have z : ∀ p, cmp p p = zero := by simp only [Prod.forall]; decide
      simp only [z]
    exact congrArg Prod.fst ((Obelisk.recovery_iff_constant_on_fibres _ id).mp ok
      (a,a) (b,b) (Prod.ext eq e))
  simpa [Pattern] using Fintype.card_le_of_injective _ hi

theorem repair1_upper : Rec (fun w => (read1 w,w.1)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
  intro x y e
  have f : ∀ a b : Label, (read1 a,a.1) = (read1 b,b.1) → a = b := by
    simp only [Prod.forall]
    decide
  exact f x y e

theorem repair2_lower {K : Type} [Fintype K] (tag : Label → K)
    (ok : Rec (fun w => (read2 w,tag w))) : 16 ≤ Fintype.card K := by
  have hi : Function.Injective tag := by
    intro a b e
    have eq := (stages a).2.2.2.trans (stages b).2.2.2.symm
    exact (Obelisk.recovery_iff_constant_on_fibres _ id).mp ok a b (Prod.ext eq e)
  simpa [Label,Pattern] using Fintype.card_le_of_injective _ hi

theorem repair2_upper : Rec (fun w => (read2 w,w)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
  exact fun _ _ e => congrArg Prod.snd e

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms local_inverse
#print axioms indispensable
#print axioms serial
#print axioms gate
#print axioms realization
#print axioms propagation
#print axioms extinguish
#print axioms fixed
#print axioms port_result
#print axioms stages
#print axioms self_sensitive
#print axioms fresh_rule
#print axioms fresh_realization
#print axioms raw_reset
#print axioms repair1_lower
#print axioms repair1_upper
#print axioms repair2_lower
#print axioms repair2_upper
end Extinction
