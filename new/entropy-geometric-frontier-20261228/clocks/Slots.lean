import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! One finite permutation per arrival. A slot of none is ready to start. -/
set_option autoImplicit false
namespace Slots
variable {I X : Type*} [DecidableEq I]

def act (a : I) : Equiv.Perm (Option I) := Equiv.swap none (some a)

theorem fresh (a : I) : act a none = some a := by simp [act]
theorem hit (a : I) : act a (some a) = none := by simp [act]
theorem miss {a b : I} (h : b ≠ a) : act a (some b) = some b :=
  Equiv.swap_apply_of_ne_of_ne (by simp) (by simpa)

theorem twice (a : I) (s : Option I) : act a (act a s) = s := by simp [act]

/-- The next state on a hit is forced even from injectivity alone. -/
theorem forced (a : I) (g : Option I → Option I) (inj : Function.Injective g)
    (start : g none = some a) (hold : ∀ b, b ≠ a → g (some b) = some b) :
    g = act a := by
  funext s
  cases s with
  | none => exact start.trans (fresh a).symm
  | some b =>
    by_cases eq : b = a
    · subst b
      rw [hit]
      cases h : g (some a) with
      | none => rfl
      | some c =>
        by_cases e : c = a
        · subst c
          exact absurd (inj (h.trans start.symm)) (by simp)
        · exact absurd (inj (h.trans (hold c e).symm)) (by simp [Ne.symm e])
    · exact (hold b eq).trans (miss eq).symm

def path : List I → Equiv.Perm (Option I)
  | [] => Equiv.refl _
  | a :: w => (act a).trans (path w)

/-- A pointwise identity in the input word. No product law of its letters. -/
theorem uniform [Fintype I] (w : List I) (f : Option I → ℝ) :
    ∑ s, f (path w s) = ∑ s, f s :=
  Equiv.sum_comp (path w) f

theorem stationary [Fintype I] [Fintype X] (P : X → I → X → ℝ) (π : X → ℝ)
    (bal : ∀ y, ∑ x, ∑ a, π x * P x a y = π y)
    (u : ℝ) (y : X) (t : Option I) :
    ∑ x, ∑ a, ∑ s : Option I, (if act a s = t then u * π x * P x a y else 0)
    = u * π y := by
  have key (a : I) (s : Option I) : act a s = t ↔ s = act a t := by
    constructor <;> intro h
    · rw [← h, twice]
    · rw [h, twice]
  simp only [key, Finset.sum_ite_eq', Finset.mem_univ, ite_true,mul_assoc,
    ← Finset.mul_sum]
  simpa only [← Finset.mul_sum] using congrArg (fun z => u * z) (bal y)

/-- Exchange rank with the external guest only on active starts and closures. -/
def wire (a : I) (moving : Bool) (s : Option I) (x y : X) : Option I × X × X :=
  (act a s, if moving ∧ (s = none ∨ s = some a) then (y,x) else (x,y))

theorem reversible (a : I) (d : Bool) (s : Option I) (x y : X) :
    let r := wire a d s x y
    wire a d r.1 r.2.1 r.2.2 = (s,x,y) := by
  cases s with
  | none => cases d <;> simp [wire,fresh,hit]
  | some b =>
    by_cases h : b = a
    · subst b
      cases d <;> simp [wire,fresh,hit]
    · simp [wire, miss h,h]

#print axioms fresh
#print axioms hit
#print axioms miss
#print axioms twice
#print axioms forced
#print axioms uniform
#print axioms stationary
#print axioms reversible
end Slots
