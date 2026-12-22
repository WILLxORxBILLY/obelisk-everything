import Init
set_option autoImplicit false

namespace CommonReturn

variable {A X R W S Q : Type}

/-- L is the public signal and ok includes all rows, permissions and deadlines. -/
def Realizes (ok : A → W → Prop) (L : A → R) :=
  ∃ policy : R → W, ∀ a, ok a (policy (L a))

/-- R is the used alphabet, or a default word is available at unused labels. -/
theorem fibres (ok : A → W → Prop) (L : A → R) :
    Realizes ok L ↔ ∀ r, ∃ w, ∀ a, L a = r → ok a w := by
  constructor
  · rintro ⟨f,h⟩ r
    refine ⟨f r, ?_⟩
    intro a e
    rw [← e]
    exact h a
  · intro h
    exact ⟨fun r => Classical.choose (h r),
      fun a => Classical.choose_spec (h (L a)) a rfl⟩

/-- One legal word must restore all initial rows, observed through the promised record. -/
def good (legal : W → Prop) (act : W → S → S) (obs : S → Q)
    (post : A → X → S) (initial : X → S) (a : A) (w : W) :=
  legal w ∧ ∀ x, obs (act w (post a x)) = obs (initial x)

theorem observed_effects
    (legal : W → Prop) (act : W → S → S) (obs : S → Q)
    (post : A → X → S) (initial : X → S) (L : A → R)
    (used : ∀ r, ∃ a, L a = r)
    (preserveReflect : ∀ w, legal w → ∀ s t,
      obs (act w s) = obs (act w t) ↔ obs s = obs t)
    (individual : ∀ a, ∃ w, good legal act obs post initial a w) :
    Realizes (good legal act obs post initial) L ↔
      ∀ a b, L a = L b → ∀ x, obs (post a x) = obs (post b x) := by
  rw [fibres]
  constructor
  · intro h a b eq x
    obtain ⟨w, works⟩ := h (L b)
    have ha := works a eq
    have hb := works b rfl
    exact (preserveReflect w ha.1 _ _).mp ((ha.2 x).trans (hb.2 x).symm)
  · intro h r
    obtain ⟨b, hb⟩ := used r
    obtain ⟨w, hw⟩ := individual b
    refine ⟨w, ?_⟩
    intro a ha
    refine ⟨hw.1, ?_⟩
    intro x
    have e := h a b (ha.trans hb.symm) x
    exact ((preserveReflect w hw.1 _ _).mpr e).trans (hw.2 x)

-- Pairwise common returns need not give a joint return.
inductive Three where | a | b | c
deriving instance DecidableEq for Three
open Three

theorem triples :
    (∀ x y : Three, ∃ z : Three, x ≠ z ∧ y ≠ z) ∧
    ¬ (∃ z : Three, ∀ x : Three, x ≠ z) := by
  constructor
  · intro x y
    cases x <;> cases y <;>
      first | exact ⟨a, by decide⟩
            | exact ⟨b, by decide⟩
            | exact ⟨c, by decide⟩
  · rintro ⟨z, h⟩
    exact h z rfl

#print axioms fibres
#print axioms observed_effects
#print axioms triples
end CommonReturn
