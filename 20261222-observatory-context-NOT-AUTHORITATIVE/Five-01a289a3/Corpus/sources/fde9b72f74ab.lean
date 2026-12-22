import Obelisk.Recovery
import Std
namespace Reality
open Obelisk
set_option autoImplicit false

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

variable {X S M : Type}
-- Full information in an unchanged table, including arbitrarily derived readings.
theorem static (s : S) (m : Bool → M) :
    Recovers (fun b => (s,m b)) id ↔ m false ≠ m true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext rfl e))
  · intro sep a b e
    have t : m a = m b := (Prod.mk.inj e).2
    cases a <;> cases b
    · rfl
    · exact False.elim (sep t)
    · exact False.elim (sep t.symm)
    · rfl

theorem erased (s : S) (k : S → M) : ¬ Recovers (fun _ : Bool => k s) id := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)

-- What survives identifying all realizations of the same B?
abbrev Rel (A : Type) := A → A → Prop
def Event (B : Rel X) := {E : Rel X // ∀ x y, E x y → B x y}
def off (B : Rel X) : Event B := ⟨fun _ _ => False,fun _ _ h => h.elim⟩
def on (B : Rel X) : Event B := ⟨B,fun _ _ h => h⟩

theorem possible_iff (B : Rel X) (x y : X) :
    (∃ e : Event B, e.val x y) ↔ B x y :=
  ⟨fun ⟨e,h⟩ => e.property x y h,fun h => ⟨on B,h⟩⟩
theorem necessary_none (B : Rel X) (x y : X) : ¬ ∀ e : Event B, e.val x y :=
  fun h => h (off B)

theorem descends (B : Rel X) (x y : X) :
    Recovers (fun _ : Event B => B) (fun e => e.val x y) ↔ ¬ B x y := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h pos
    exact Eq.mp (h (on B) (off B) rfl) pos
  · intro neg e f _
    exact propext ⟨fun h => (neg (e.property x y h)).elim,
      fun h => (neg (f.property x y h)).elim⟩

-- Classify by triangle support. The triangle alone does not mandate execution.
def common (R : Rel X) (x y : X) := ∃ z, R x z ∧ R y z
def ordinary (B : Rel X) (x y : X) := B x y ∧ common B x y
def special (B : Rel X) (x y : X) := B x y ∧ ¬ common B x y

-- This is a hypothesis about the allowed family, not a consequence of arbitrary B.
def homogeneous (B E : Rel X) :=
  ∀ x y u v, B x y → B u v → (common B x y ↔ common B u v) → (E x y ↔ E u v)

-- Connectivity implies a link leaving any proper component of the special matching.
theorem classify (B E : Rel X) (sub : ∀ x y, E x y → B x y)
    (uniform : homogeneous B E) (active : ∃ x y, E x y ∧ common B x y) :
    E = ordinary B ∨ E = B := by
  obtain ⟨a,b,h,c⟩ := active
  have core (x y : X) (p : ordinary B x y) : E x y :=
    (uniform a b x y (sub a b h) p.1 (iff_of_true c p.2)).mp h
  by_cases extra : ∃ x y, E x y ∧ ¬ common B x y
  · right
    obtain ⟨u,v,s,t⟩ := extra
    funext x y
    apply propext
    refine ⟨sub x y,fun pos => ?_⟩
    by_cases k : common B x y
    · exact core x y ⟨pos,k⟩
    · exact (uniform u v x y (sub u v s) pos (iff_of_false t k)).mp s
  · left
    funext x y
    apply propext
    refine ⟨fun e => ⟨sub x y e,?_⟩,core x y⟩
    exact Classical.byContradiction fun n => extra ⟨x,y,e,n⟩

-- Decoder uses only E and equality of names.
def reconstruct (E : Rel X) (x y : X) :=
  E x y ∨ (x ≠ y ∧ ¬ common E x y)

theorem inverse (B E : Rel X) (silent : ∀ x, ¬ B x x)
    (dense : ∀ x y, x ≠ y → ¬ B x y → common (ordinary B) x y)
    (choice : E = ordinary B ∨ E = B) : reconstruct E = B := by
  have sub : ∀ x y, E x y → B x y := by
    rcases choice with h|h <;> rw [h]
    · exact fun _ _ p => p.1
    · exact fun _ _ p => p
  have incl : ∀ x y, ordinary B x y → E x y := by
    rcases choice with h|h <;> rw [h]
    · exact fun _ _ p => p
    · exact fun _ _ p => p.1
  funext x y
  apply propext
  constructor
  · rintro (e|⟨ne,none⟩)
    · exact sub x y e
    · apply Classical.byContradiction
      intro n
      obtain ⟨z,l,r⟩ := dense x y ne n
      exact none ⟨z,incl _ _ l,incl _ _ r⟩
  · intro pos
    by_cases e : E x y
    · exact Or.inl e
    · refine Or.inr ⟨fun h => silent x (h ▸ pos),?_⟩
      rintro ⟨z,l,r⟩
      exact e (incl x y ⟨pos,z,sub _ _ l,sub _ _ r⟩)

-- A locally decidable occurrence bit must agree on all positive pairs.
theorem pair_only (B E : Rel X) (sub : ∀ x y, E x y → B x y)
    (live : ∃ x y, E x y) :
    Recovers (fun p : X × X => B p.1 p.2) (fun p => E p.1 p.2) ↔ E = B := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h
    obtain ⟨x,y,e⟩ := live
    funext u v
    exact propext ⟨sub u v,fun p =>
      Eq.mp (h (x,y) (u,v) (propext (iff_of_true (sub x y e) p))) e⟩
  · intro eq a b h
    rw [eq]
    exact h
end Reality
#print axioms Reality.descends
#print axioms Reality.static
#print axioms Reality.erased
#print axioms Reality.classify
#print axioms Reality.inverse
#print axioms Reality.pair_only

namespace Reality
open Obelisk
set_option autoImplicit false
variable {X W : Type}

theorem backward (B E : W → Rel X) (recover : ∀ w, reconstruct (E w) = B w) :
    Recovers E B := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro x y e
  rw [← recover x,← recover y,e]

theorem forward_cost {M : Type} (B : Rel X) (a b : X) (p : special B a b)
    (m : Bool → M) :
    Recovers (fun i => (B,m i)) (fun i => if i then B else ordinary B) ↔
      m false ≠ m true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have eq : ordinary B = B := h false true (Prod.ext rfl e)
    have edge : ordinary B a b := by rw [eq]; exact p.1
    exact p.2 edge.2
  · intro sep i j e
    have h := (recovery_iff_constant_on_fibres _ _).mp ((Reality.static B m).mpr sep) i j e
    change i = j at h
    rw [h]

end Reality
#print axioms Reality.backward
#print axioms Reality.forward_cost
