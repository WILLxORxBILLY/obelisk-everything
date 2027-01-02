import Partner
import Local
import Fiber
import Slice

/-!
Which functions preserve the original possibility comparison?
The partner construction also gives an obstruction without diagonal calls.
-/
namespace Obelisk.Composition
open Obelisk.One Function

variable {P : Type} {H : Op P}

/-- Only one four-name comparison in each frame. -/
def Frames (H : Op P) (f : P → P) : Prop :=
  ∀ a b c : P, a ≠ b → a ≠ c → b ≠ c → ∀ p,
    (f a ≠ p ∨ f b ≠ p) ↔ (f c ≠ p ∨ f (s H a b c) ≠ p)

def Uniform (f : P → P) : Prop := Injective f ∨ ∃ b, ∀ x, f x = b

theorem frames_iff (h : Axiom H) (f : P → P) : Frames H f ↔ Uniform f := by
  constructor
  · intro stable
    by_cases inj : Injective f
    · exact .inl inj
    have col : ∃ a b, a ≠ b ∧ f a = f b := by
      by_contra bad
      exact inj (fun {a b} eq => by_contra (fun ne => bad ⟨a,b,ne,eq⟩))
    obtain ⟨a,b,ne,eq⟩ := col
    right
    refine ⟨f b,fun x => ?_⟩
    by_cases ax : a = x
    · exact ax ▸ eq
    by_cases bx : b = x
    · rw [bx]
    by_contra miss
    exact ((stable a b x ne ax bx (f b)).mpr (.inl miss)).elim (fun no => no eq)
      (fun no => no rfl)
  · intro ok a b c ab ac bc p
    exact Local.no_live_anchor ab (h.fourth a b c ab ac bc).2.2.1.symm ok p

theorem uniform_comp {f g : P → P} (u : Uniform f) (v : Uniform g) :
    Uniform (g ∘ f) := by
  rcases v with inj|⟨b,h⟩
  · rcases u with id'|⟨a,h⟩
    · exact .inl (inj.comp id')
    · exact .inr ⟨g a,fun x => congrArg g (h x)⟩
  · exact .inr ⟨b,fun x => h (f x)⟩

theorem table_maps {i o e : P} (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    {f : P → P} (hom : ∀ a b c, f (s H a b c) = s H (f a) (f b) (f c)) :
    Frames H f := by
  apply (frames_iff h f).mpr
  by_cases col : ∃ x y, x ≠ y ∧ f x = f y
  · obtain ⟨x,y,ne,eq⟩ := col
    exact .inr ⟨f y,Duplication.Slice.collision h io ie oe hom ne eq⟩
  exact .inl fun {x y} eq => by_contra fun ne => col ⟨x,y,ne,eq⟩

/-- On a domain of trials, require all live-anchor calls to avoid
coincident anchors. This is stricter than the original total table. -/
inductive Apart (H : Op P) (U : Set P) : (P → P) → Prop
  | id : Apart H U _root_.id
  | probe {f : P → P} (a b : P) (h : Apart H U f) (ne : a ≠ b) :
      Apart H U (fun x => s H a b (f x))
  | anchor {f : P → P} (a b : P) (h : Apart H U f) (ne : ∀ x ∈ U, a ≠ f x) :
      Apart H U (fun x => s H a (f x) b)

theorem apart_safe (h : Axiom H) (room : Room P) {U : Set P} {f : P → P}
    (term : Apart H U f) :
    Set.InjOn f U ∨ ∃ b, ∀ x ∈ U, f x = b := by
  let k := (axiom_iff H).mp h
  induction term with
  | id => exact .inl fun _ _ _ _ eq => eq
  | @probe f a b _ _ ih =>
    rcases ih with good|⟨c,hc⟩
    · have t : Involutive (s H a b) := k.twice a b
      exact .inl fun _ hx _ hy eq => good hx hy (t.injective eq)
    exact .inr ⟨s H a b c,fun x hx => congrArg (s H a b) (hc x hx)⟩
  | @anchor f a b _ ne ih =>
    by_cases eq : a = b
    · subst b
      exact .inr ⟨a,fun x hx => k.anchor room a (f x) (ne x hx)⟩
    rcases ih with good|⟨c,hc⟩
    · exact .inl fun x hx y hy clash =>
        good hx hy (anchor_unique h eq (ne x hx) (ne y hy) clash)
    exact .inr ⟨s H a c b,fun x hx => congrArg (fun u => s H a u b) (hc x hx)⟩

/-- A second occurrence supplies the actual partner as the other anchor.
All the calls in J and in the final exchange have distinct anchors. -/
noncomputable def paired (H : Op P) (i o e x : P) := s H x (J H i o e x) o

theorem paired_split (h : Axiom H) {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    let d := s H i o e
    let f := paired H i o e
    e ≠ d ∧ (∀ x, x ≠ J H i o e x) ∧ f o = o ∧ f i = o ∧ f e = i ∧ f d = i := by
  have k := (axiom_iff H).mp h
  obtain ⟨ij,oj,ej,dj⟩ := h.original io ie oe
  obtain ⟨_,_,de,_,_,trade,_⟩ := h.fourth i o e io ie oe
  refine ⟨de.symm,fun x => (h.no_fixed io ie oe x).symm,?_,?_,?_,?_⟩
  · unfold paired
    rw [oj,k.anchor (of_triple io ie oe) o i io.symm]
  · unfold paired
    rw [ij,k.sym i o,k.anchor (of_triple io ie oe) o i io.symm]
  · unfold paired
    rw [ej,trade]
  · unfold paired
    rw [dj,k.sym (s H i o e) e,trade]

end Obelisk.Composition
#print axioms Obelisk.Composition.frames_iff
#print axioms Obelisk.Composition.uniform_comp
#print axioms Obelisk.Composition.table_maps
#print axioms Obelisk.Composition.apart_safe
#print axioms Obelisk.Composition.paired_split
