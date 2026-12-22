import Obelisk.Recovery
import Std
namespace Configuration
open Obelisk
set_option autoImplicit false

def Recovers {A R T : Type} (r : A → R) (t : A → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x, x, rfl⟩ = t x

variable {H Q : Type} (start finish : H → Q) (event : H → Bool)

def ends (h : H) := (start h, finish h)

-- Every observed starting configuration admits a silent, stationary alternative.
def idle := ∀ h, ∃ k, start k = start h ∧ finish k = start h ∧ event k = false

theorem exact_boundary (i : idle start finish event) :
    (∀ h, event h = true ↔ start h ≠ finish h) ↔
    Recovers (ends start finish) event ∧
      (∀ h, event h = false → start h = finish h) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro spec
    constructor
    · intro h k e
      obtain ⟨a,b⟩ := Prod.mk.inj e
      have w := spec h
      rw [a,b,← spec k] at w
      cases u : event h <;> cases v : event k <;> simp_all
    · intro h f
      apply Classical.byContradiction
      intro ne
      have t := (spec h).mpr ne
      simp [f] at t
  · rintro ⟨same,still⟩ h
    constructor
    · intro yes eq
      obtain ⟨k,a,b,f⟩ := i h
      have w := same k h (Prod.ext a (b.trans eq))
      simp [f,yes] at w
    · intro ne
      cases e : event h
      · exact False.elim (ne (still h e))
      · rfl

-- The two hypotheses are independent even with idle alternatives.
def initial (_ : Bool) := false
example : idle initial initial id ∧
    (∀ h, id h = false → initial h = initial h) ∧
    ¬ Recovers (ends initial initial) id := by
  refine ⟨fun _ => ⟨false,rfl,rfl,rfl⟩,fun _ _ => rfl,?_⟩
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro same
  exact Bool.false_ne_true (same false true rfl)

example : idle initial id initial ∧ Recovers (ends initial id) initial ∧
    ¬ (∀ h, initial h = false → initial h = id h) := by
  refine ⟨fun _ => ⟨false,rfl,rfl,rfl⟩,?_,?_⟩
  · rw [Recovers, recovery_iff_constant_on_fibres]
    exact fun _ _ _ => rfl
  · intro still
    exact Bool.false_ne_true (still true rfl)

variable {X P M : Type} (r : X → P → Bool)
def delta (x y : X) (p : P) := r x p ^^ r y p

theorem compose (x y z : X) (p : P) :
    (delta r x y p ^^ delta r y z p) = delta r x z p := by
  unfold delta
  cases r x p <;> cases r y p <;> cases r z p <;> rfl

theorem zero_iff (x y : X) :
    (∀ p, delta r x y p = false) ↔ r x = r y := by
  constructor
  · intro h
    funext p
    have t := h p
    unfold delta at t
    cases a : r x p <;> cases b : r y p <;> simp_all
  · intro e p
    unfold delta
    rw [e]
    simp

-- R is the exact allowed endpoint relation, plus a stationary control.
def Run (R : X → X → Prop) := {z : X × X // z.1 = z.2 ∨ R z.1 z.2}

def stored (R : X → X → Prop) (m : X → M) (h : Run R) := (m h.val.1, h.val.2)
def changed (R : X → X → Prop) (h : Run R) : Prop := h.val.1 ≠ h.val.2

theorem net_iff (R : X → X → Prop) (m : X → M) :
    Recovers (stored R m) (changed R) ↔ ∀ x y, R x y → x ≠ y → m x ≠ m y := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same x y edge ne e
    have w := same ⟨(x,y),Or.inr edge⟩ ⟨(y,y),Or.inl rfl⟩ (Prod.ext e rfl)
    exact (Eq.mp w ne) rfl
  · intro sep
    have spec : ∀ h : Run R, changed R h ↔ m h.val.1 ≠ m h.val.2 := by
      rintro ⟨⟨x,y⟩,valid⟩
      change (x ≠ y ↔ m x ≠ m y)
      constructor
      · intro n
        exact sep x y (valid.resolve_left n) n
      · exact fun n e => n (congrArg m e)
    intro h k e
    obtain ⟨a,b⟩ := Prod.mk.inj e
    apply propext
    rw [spec,spec,a,b]

theorem two_steps {S : Type} (R : X → X → Prop) (s : X → S)
    (all : ∀ x y, R x y ↔ x = y ∨ s x ≠ s y) (m : X → M) :
    Recovers (stored R m) (changed R) ↔ ∀ x y, m x = m y → s x = s y := by
  rw [net_iff]
  constructor
  · intro sep x y e
    apply Classical.byContradiction
    intro n
    exact sep x y ((all x y).mpr (Or.inr n)) (fun a => n (congrArg s a)) e
  · intro h x y a n e
    exact ((all x y).mp a |>.resolve_left n) (h x y e)

theorem full (R : X → X → Prop) (all : ∀ x y, R x y) (m : X → M) :
    Recovers (stored R m) (changed R) ↔ ∀ x y, m x = m y → x = y := by
  rw [net_iff]
  constructor
  · intro sep x y e
    apply Classical.byContradiction
    intro n
    exact sep x y (all x y) n e
  · exact fun h x y _ n e => n (h x y e)

end Configuration
#print axioms Configuration.exact_boundary
#print axioms Configuration.compose
#print axioms Configuration.zero_iff
#print axioms Configuration.net_iff
#print axioms Configuration.two_steps
#print axioms Configuration.full

namespace Configuration
open Obelisk
set_option autoImplicit false
variable {H X : Type}

theorem loop_collision (s f : H → X) (e : H → Bool) (i : idle s f e)
    {h : H} (loop : s h = f h) (yes : e h = true) :
    ¬ Recovers (ends s f) e := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro same
  obtain ⟨k,a,b,no⟩ := i h
  have w := same k h (Prod.ext a (b.trans loop))
  simp [no,yes] at w

theorem flag_suffices (s f : H → X) (e : H → Bool) :
    Recovers (fun h => (ends s f h, e h)) e := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  exact fun _ _ eq => (Prod.mk.inj eq).2

theorem reversed_pair (s f : H → X) (e : H → Bool) (i : idle s f e)
    (nonempty : ∃ h, e h = true)
    (rev : ∀ h, e h = true → ∃ k, s k = f h ∧ f k = s h ∧ e k = true)
    (join : ∀ h k, e h = true → e k = true → f h = s k →
      ∃ l, s l = s h ∧ f l = f k ∧ e l = true) :
    ¬ Recovers (ends s f) e := by
  obtain ⟨h,yes⟩ := nonempty
  obtain ⟨k,a,b,y⟩ := rev h yes
  obtain ⟨l,c,d,z⟩ := join h k yes y a.symm
  exact loop_collision s f e i (c.trans (d.trans b).symm) z

end Configuration
#print axioms Configuration.loop_collision
#print axioms Configuration.flag_suffices
#print axioms Configuration.reversed_pair
