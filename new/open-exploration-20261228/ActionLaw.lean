import Std
set_option autoImplicit false
namespace ActionLaw

variable {X O A R : Type}

/-- Observing action a and its reply allows later controllers to depend on r.
    Each entry is a predicate on the requested original-label function. -/
def Preserves (now : (X → O) → Prop) (after : A → R → (X → O) → Prop) (a : A) :=
  ∀ f, now f → ∀ r, after a r f

/-- If a maximal report exists, testing that report suffices. -/
theorem maximal (now : (X → O) → Prop) (after : A → R → (X → O) → Prop)
    (m : X → O) (attained : now m)
    (factor : ∀ f, now f → ∃ g : O → O, f = g ∘ m)
    (post : ∀ a r f, after a r f → ∀ g : O → O, after a r (g ∘ f))
    (a : A) : Preserves now after a ↔ ∀ r, after a r m := by
  constructor
  · intro h
    exact h m attained
  · intro h f hf r
    obtain ⟨g,rfl⟩ := factor f hf
    exact post a r m (h r) g

/-- Stopping is an alternative to performing a question. -/
def Safe (now : (X → O) → Prop) (after : A → R → (X → O) → Prop) : Option A → Prop
  | none => ∀ f, now f → now f
  | some a => Preserves now after a

theorem alternative (now : (X → O) → Prop) (after : A → R → (X → O) → Prop)
    (q : A) (unique : ∀ a, Preserves now after a ↔ a = q) (u : Option A) :
    Safe now after u ↔ u = none ∨ u = some q := by
  cases u with
  | none => simp [Safe]
  | some a => simp [Safe, unique]

/-- Any nonempty prefix-closed collection admits the empty history. -/
theorem can_stop (admit : List A → Prop)
    (pref : ∀ u v, admit (u ++ v) → admit u) (existsRun : ∃ w, admit w) : admit [] := by
  obtain ⟨w,h⟩ := existsRun
  exact pref [] w h

variable {B Y : Type}
/-- A record adequate for selecting a unique safe action must distinguish
    distinct required actions, and this is sufficient on the attained image. -/
theorem controller (record : B → Y) (safe : B → A → Prop) (q : B → A)
    (unique : ∀ b a, safe b a ↔ a = q b) :
    (∃ d : {y // ∃ b, record b = y} → A, ∀ b, safe b (d ⟨record b,b,rfl⟩)) ↔
      ∀ b b', record b = record b' → q b = q b' := by
  constructor
  · rintro ⟨d,h⟩ b b' eq
    rw [← (unique b _).mp (h b), ← (unique b' _).mp (h b')]
    exact congrArg d (Subtype.ext eq)
  · intro h
    refine ⟨fun y => q (Classical.choose y.property), ?_⟩
    intro b
    exact (unique b _).mpr (h _ b (Classical.choose_spec (show ∃ c, record c = record b from ⟨b,rfl⟩)))

/-- The six-state symmetry obstruction. -/
theorem no_fixed_choice (T : A → A) (x y : A) (ne : x ≠ y)
    (swap : T x = y) (back : T y = x) (a : A) (ok : a = x ∨ a = y) : T a ≠ a := by
  rcases ok with rfl | rfl
  · rw [swap]; exact Ne.symm ne
  · rw [back]; exact ne

#print axioms maximal
#print axioms alternative
#print axioms can_stop
#print axioms controller
#print axioms no_fixed_choice
end ActionLaw
