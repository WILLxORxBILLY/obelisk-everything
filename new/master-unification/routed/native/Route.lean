import Std

set_option autoImplicit false
namespace Routed
variable {X H : Type}

/-- An interface theorem. Each compiler macro must separately discharge local. -/
structure Macro (X H : Type) where
  update : X → X
  record : X → H
  blind : ∀ x y, x ≠ y → record x = record y → update x = x ∧ update y = y

def execute : List (Macro X H) → X → X
  | [], x => x
  | a :: w, x => execute w (a.update x)

def audit : List (Macro X H) → X → List H
  | [], _ => []
  | a :: w, x => a.record x :: audit w (a.update x)

/-- A causal equality on the executed path is equivalent to a static conjunction. -/
theorem static_iff (w : List (Macro X H)) (x y : X) (hne : x ≠ y) :
    audit w x = audit w y ↔ ∀ a ∈ w, a.record x = a.record y := by
  induction w with
  | nil => simp [audit]
  | cons a w ih =>
    simp only [audit, List.cons.injEq, List.forall_mem_cons]
    constructor
    · rintro ⟨h, ht⟩
      obtain ⟨hx, hy⟩ := a.blind x y hne h
      rw [hx, hy] at ht
      exact ⟨h, ih.mp ht⟩
    · rintro ⟨h, ht⟩
      obtain ⟨hx, hy⟩ := a.blind x y hne h
      rw [hx, hy]
      exact ⟨h, ih.mpr ht⟩

theorem fixed (w : List (Macro X H)) (x y : X) (hne : x ≠ y)
    (eq : audit w x = audit w y) : execute w x = x ∧ execute w y = y := by
  induction w with
  | nil => exact ⟨rfl, rfl⟩
  | cons a w ih =>
    simp only [audit, List.cons.injEq] at eq
    obtain ⟨hx, hy⟩ := a.blind x y hne eq.1
    simp only [execute, hx, hy]
    rw [hx, hy] at eq
    exact ih eq.2

theorem moving_singleton (w : List (Macro X H)) (x : X) (moves : execute w x ≠ x)
    (y : X) (eq : audit w x = audit w y) : x = y := by
  by_cases h : x = y
  · exact h
  · exact False.elim (moves (fixed w x y h eq).1)

/-- Preserving just the operator's own permutation edges forces an identity word. -/
theorem invariant_iff_identity (w : List (Macro X H)) :
    (∀ x, audit w x = audit w (execute w x)) ↔ ∀ x, execute w x = x := by
  constructor
  · intro h x
    by_cases e : execute w x = x
    · exact e
    · exact (moving_singleton w x e _ (h x)).symm
  · intro h x
    rw [h x]

#print axioms static_iff
#print axioms fixed
#print axioms moving_singleton
#print axioms invariant_iff_identity
end Routed
