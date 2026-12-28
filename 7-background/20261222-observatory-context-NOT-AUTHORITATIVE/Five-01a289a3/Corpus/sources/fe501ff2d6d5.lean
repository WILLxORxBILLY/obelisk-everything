import Obelisk.Recovery
import Std

namespace Consequence
open Obelisk
set_option autoImplicit false

variable {X M Y : Type}

def Recovers {A R T : Type} (r : A → R) (t : A → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x, x, rfl⟩ = t x

-- E specifies possible event outcomes. The alternative leaves the input alone.
inductive Trial (E : X → X → Prop) where
  | absent (x : X)
  | occurred (x y : X) (h : E x y)

variable (E : X → X → Prop)

def happened : Trial E → Bool
  | .absent _ => false
  | .occurred _ _ _ => true

def readout (m : X → M) (q : X → Y) : Trial E → M × Y
  | .absent x => (m x, q x)
  | .occurred x y _ => (m x, q y)

theorem criterion (m : X → M) (q : X → Y) :
    Recovers (readout E m q) (happened E) ↔
    ∀ x y z, E x y → q y = q z → m x ≠ m z := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same x y z h e f
    have bad := same (.occurred x y h) (.absent z) (Prod.ext f e)
    cases bad
  · intro sep a b eq
    cases a <;> cases b
    · rfl
    · obtain ⟨f,e⟩ := Prod.mk.inj eq
      exact False.elim (sep _ _ _ (by assumption) e.symm f.symm)
    · obtain ⟨f,e⟩ := Prod.mk.inj eq
      exact False.elim (sep _ _ _ (by assumption) e f)
    · rfl

theorem invisible (m : X → M) (q : X → Y) {x y : X}
    (step : E x y) (silent : q y = q x) :
    ¬ Recovers (readout E m q) (happened E) := by
  intro h
  exact (criterion E m q).mp h x y x step silent rfl

theorem bit_repair {A R : Type} (r : A → R) (t : A → Bool) :
    Recovers (fun a => (r a,t a)) t := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro a b eq
  exact (Prod.mk.inj eq).2

theorem coloring (m : X → M) :
    Recovers (readout E m id) (happened E) ↔
    ∀ x y, E x y → m x ≠ m y := by
  rw [criterion]
  constructor
  · intro h x y p
    exact h x y y p rfl
  · intro h x y z p e
    exact (show y = z from e) ▸ h x y p

-- Any test after the event that depends only on an unchanged reading fails.
theorem future {F : Type} (q : X → Y) (k : Y → F) (m : X → M)
    {x y : X} (step : E x y) (silent : q y = q x) :
    ¬ Recovers (readout E m (k ∘ q)) (happened E) :=
  invisible E m _ step (congrArg k silent)

-- The same positive encounter B(x,p) can be evaluated and its answer discarded.
def discard (B : X → X → Bool) (x y : X) :=
  (∃ p, B x p = true) ∧ y = x

theorem no_trace (B : X → X → Bool) {x p : X} (h : B x p = true)
    (m : X → M) (q : X → Y) :
    ¬ Recovers (readout (discard B) m q) (happened (discard B)) :=
  invisible _ m q (x := x) (y := x) ⟨⟨p,h⟩,rfl⟩ rfl

-- Actual movement can be invisible even to every internal pair comparison.
def exchange (x y : Bool × Bool) := x.1 ≠ x.2 ∧ y = (x.2,x.1)
def internal (x : Bool × Bool) := (x.1 != x.1,x.1 != x.2,x.2 != x.1,x.2 != x.2)
theorem swap_blind (m : Bool × Bool → M) :
    ¬ Recovers (readout exchange m internal) (happened exchange) :=
  invisible _ m internal (x := (false,true)) (y := (true,false)) (by exact ⟨by decide,rfl⟩) rfl

-- A positive edge traversed out and back leaves the same named endpoint.
def twice (B : X → X → Bool) (x z : X) := ∃ y, B x y = true ∧ B y z = true
theorem return_blind (B : X → X → Bool) {x y : X}
    (a : B x y = true) (b : B y x = true) (m : X → M) (q : X → Y) :
    ¬ Recovers (readout (twice B) m q) (happened (twice B)) :=
  invisible _ m q (x := x) (y := x) ⟨y,a,b⟩ rfl

-- If a positive move is granted, its departure point separates the two worlds.
theorem positive (B : X → X → Bool) (diag : ∀ x, B x x = false) :
    Recovers (readout (fun x y => B x y = true) id id)
      (happened (fun x y => B x y = true)) := by
  rw [coloring]
  intro x y h e
  change x = y at e
  subst y
  rw [diag] at h
  contradiction

end Consequence
#print axioms Consequence.criterion
#print axioms Consequence.coloring
#print axioms Consequence.bit_repair
#print axioms Consequence.future
#print axioms Consequence.no_trace
#print axioms Consequence.swap_blind
#print axioms Consequence.return_blind
#print axioms Consequence.positive
