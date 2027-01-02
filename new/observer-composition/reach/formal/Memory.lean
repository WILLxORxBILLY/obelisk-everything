import Std
set_option autoImplicit false
namespace Memory53

variable {C V Y : Type}

def Retains (after : C → Y) (old : C → Bool) :=
  ∀ x y, after x = after y → old x = old y

theorem decoder (after : C → Y) (old : C → Bool) :
    Retains after old ↔ ∃ read : Y → Bool, ∀ x, read (after x) = old x := by
  classical
  constructor
  · intro h
    refine ⟨fun z => decide (∃ c, after c = z ∧ old c = true), fun x => ?_⟩
    cases hx : old x
    · have a : ¬ ∃ c, after c = after x ∧ old c = true := by
        rintro ⟨c,hc,b⟩
        have := h c x hc
        simp [hx,b] at this
      simp [a]
    · simp only [decide_eq_true_eq]
      exact ⟨x,rfl,hx⟩
  · rintro ⟨read,h⟩ x y he
    rw [← h x, ← h y, he]

theorem swap_loss (read : V → Bool) (former : V → Bool) (s : V → V)
    (inv : ∀ v, read (s v) = read v)
    (x : V) (moved : former (s x) ≠ former x) :
    ¬ ∀ v, read v = former v := by
  intro h
  apply moved
  rw [← h, inv, h]

-- Samples of the three adjacent old-value differences at the ambiguous cuts.
-- Separating the three pairs is equivalent to parity up to complement.
theorem colors (a b c d : Bool) :
    (a ≠ b ∧ b ≠ c ∧ c ≠ d) ↔ (b = !a ∧ c = a ∧ d = !a) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

variable {X A : Type}
-- Every finite derivation from a seed is sound in every such partial service.
inductive Must (seed : X → A → Prop) (step : X → A → X)
    (same : X → A → X → A → Prop) (apart : A → A → Prop) : X → A → Prop
  | base (x a) (h : seed x a) : Must seed step same apart x a
  | transport {x a y b} (h : Must seed step same apart x a) (e : same x a y b) :
    Must seed step same apart y b
  | keep {x a b} (h : Must seed step same apart x a)
    (k : Must seed step same apart x b) (e : apart a b) :
    Must seed step same apart (step x a) b

theorem least (seed : X → A → Prop) (step : X → A → X)
    (same : X → A → X → A → Prop) (apart : A → A → Prop) (domain : X → A → Prop)
    (first : ∀ x a, seed x a → domain x a)
    (anon : ∀ x a y b, domain x a → same x a y b → domain y b)
    (stable : ∀ x a b, domain x a → domain x b → apart a b → domain (step x a) b)
    (x a) (h : Must seed step same apart x a) : domain x a := by
  induction h with
  | base w v h => exact first w v h
  | transport _ e ih => exact anon _ _ _ _ ih e
  | keep _ _ e h k => exact stable _ _ _ h k e

-- Actual reverse and forward updates are separate hypotheses.
theorem fixes_prior (f : X → A → X) (px : X → X) (pa : A → A)
    (equiv : ∀ x a, px (f x a) = f (px x) (pa a))
    (inv : ∀ x a, f (f x a) a = x)
    (x : X) (a : A) (hn : px (f x a) = f x a) (ha : pa a = a) :
    px x = x := by
  calc
    px x = px (f (f x a) a) := congrArg px (inv x a).symm
    _ = f (px (f x a)) (pa a) := equiv _ _
    _ = x := by rw [hn,ha,inv]

theorem forced_parent (parent : X → Option A) (px : X → X) (pa : A → A)
    (comm : ∀ y, parent (px y) = (parent y).map pa)
    (y : X) (a : A) (ha : parent y = some a) (fixed : px y = y) :
    pa a = a := by
  have e := comm y
  rw [fixed,ha] at e
  exact (Option.some.inj e).symm

#print axioms decoder
#print axioms swap_loss
#print axioms colors
#print axioms least
#print axioms fixes_prior
#print axioms forced_parent
end Memory53
