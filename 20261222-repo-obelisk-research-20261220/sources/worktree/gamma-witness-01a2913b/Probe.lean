import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace Witness
variable {X I Z : Type}
-- E is the admitted relation. Every successful send toggles its row.
structure Turns (X I : Type) where
  rel : X → I → X → Prop
  contact : X → I → Bool
  compare : I → I → Bool
  positive : ∀ {x a y}, rel x a y → contact x a = true
  self : ∀ a, compare a a = false
  write : ∀ {x a y}, rel x a y → ∀ i, contact y i = (contact x i ^^ compare i a)
variable (A : Turns X I)
def certified (a : I) (y : X) := ∀ z b, A.rel z b y → A.contact z a = true
theorem survives {x a y} (h : A.rel x a y) : A.contact y a = true := by
  rw [A.write h, A.positive h, A.self]
  rfl
theorem criterion {x a y} (h : A.rel x a y) :
    certified A a y ↔ ∀ z b, A.rel z b y → A.compare a b = false := by
  constructor
  · intro all z b t
    have e := survives A h
    rw [A.write t, all z b t] at e
    cases u : A.compare a b <;> simp_all
  · intro all z b t
    have e := survives A h
    rw [A.write t,all z b t] at e
    simpa using e
-- A required positive answer on a designated input is forced exactly
-- if no negative rival with the same observation has the same tag.
variable (post : X → Z) (ask pos : X → I → Prop)
def clash (x z : X) := post x = post z ∧ ∃ i, ask x i ∧ ¬pos z i
theorem coloring {T : Type} (tag : X → T) :
    (∀ x i, ask x i → ∀ z, post x = post z → tag x = tag z → pos z i) ↔
    (∀ x z, clash post ask pos x z → tag x ≠ tag z) := by
  constructor
  · rintro h x z ⟨e,i,q,n⟩ t
    exact n (h x i q z e t)
  · intro h x i q z a b
    apply Classical.byContradiction
    intro bad
    exact h x z ⟨a,i,q,bad⟩ b
theorem impossible {x z : X} (h : clash post ask pos x z) {T : Type} (f : Z → T) :
    ¬ (∀ p i, ask p i → ∀ q, post p = post q → f (post p) = f (post q) → pos q i) := by
  intro g
  exact (coloring post ask pos (fun p => f (post p))).mp g x z h (congrArg f h.1)
-- Invariance of a reciprocal factor on each fibre of the next preparation.
theorem after {T : Type} (z : X → T) (u : T → T)
    (step : ∀ x a y, A.rel x a y → z y = u (z x))
    (inj : ∀ i j, u i = u j → i = j)
    {x a v b y} (h : A.rel x a y) (k : A.rel v b y) : z x = z v := by
  exact inj _ _ ((step x a y h).symm.trans (step v b y k))
-- Countermodel on two comparison bits. The announced coordinate
-- stays positive but two distinct sends can explain the same result.
abbrev Pair := Bool × Bool
def read (x : Pair) (i : Bool) := if i then x.2 else x.1
def move (x : Pair) (i : Bool) := if i then (!x.1,x.2) else (x.1,!x.2)
def two : Turns Pair Bool where
  contact := read
  compare := fun i j => i ^^ j
  rel := fun x a y => read x a = true ∧ y = move x a
  positive := fun h => h.1
  self := by decide +kernel
  write := by
    intro x a y h i
    obtain ⟨_,rfl⟩ := h
    rcases x with ⟨j,k⟩
    cases i <;> cases a <;> cases j <;> cases k <;> rfl
theorem hidden : two.rel (true,false) false (true,true) ∧
    two.rel (false,true) true (true,true) ∧ ¬certified two false (true,true) := by
  refine ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,?_⟩
  intro h
  exact Bool.noConfusion (h (false,true) true ⟨rfl,rfl⟩)
theorem d4 {a : I} (h : ∀ x z, post x = post z → A.contact x a = A.contact z a) :
    Obelisk.Readings.Reciprocity.Arrow.Rec post (fun x => A.contact x a) :=
  (Obelisk.recovery_iff_constant_on_fibres _ _).mpr h
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms survives
#print axioms criterion
#print axioms coloring
#print axioms impossible
#print axioms after
#print axioms hidden
#print axioms d4
end Witness

namespace Witness
-- Restrict to one retained label inside one basin. Every source
-- reaches the same recurrent endpoint, possibly at different lengths.
variable {X Y : Type} (reach : X → Y → Prop) (pos : X → Prop)
def forcesAt (y : Y) := (∃ z, reach z y) ∧ ∀ z, reach z y → pos z
theorem common_endpoint {r : Y} (all : ∀ z, reach z r) (x : X) :
    ((∃ y, reach x y ∧ forcesAt reach pos y) →
        ∀ t, reach x t → forcesAt reach pos t) ↔
    ((∃ y, reach x y ∧ forcesAt reach pos y) → ∀ z, pos z) := by
  constructor
  · intro h witness z
    exact (h witness r (all x)).2 z (all z)
  · intro h witness t ht
    exact ⟨⟨x,ht⟩, fun z _ => h witness z⟩
#print axioms common_endpoint
end Witness

namespace Witness
-- A uniform policy has two possible sends in each of classes 11, 20, 22.
-- True means E at 11, E at 20, G at 22. Other classes are held fixed.
theorem residual {T : Type} (e f g i : T) (ok : Bool → Bool → Bool → Prop)
    (at86 : ∀ b c, e = f → ¬ ok true b c)
    (at69 : ∀ b c, g = i → ¬ ok false b c)
    (free20 : ∀ a b c, e ≠ f → ok a b c → ok a (!b) c)
    (free22 : ∀ a b c, g ≠ i → ok a b c → ok a b (!c))
    {a b c : Bool} (h : ok a b c) :
    ok a (!b) c ∨ ok a b (!c) := by
  cases a with
  | true => exact Or.inl (free20 true b c (fun t => at86 b c t h) h)
  | false => exact Or.inr (free22 false b c (fun t => at69 b c t h) h)
#print axioms residual
end Witness
