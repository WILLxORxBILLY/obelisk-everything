import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/- A state may be subnormalised. A branch map includes the weight of its
   outcome. Root and both children can have different tests. -/
namespace Boundary
variable {S A : Type}

inductive Probe (A : Type) where
  | read (accept : Bool)
  | step (a : A) (yes no : Probe A)

def value (mass : S → ℝ) (push : A → Bool → S → S) : Probe A → S → ℝ
  | .read yes, s => if yes then mass s else 0
  | .step a l r, s => value mass push l (push a true s) +
                      value mass push r (push a false s)

-- Any event in the terminal transcript is coded by leaf labels.
theorem adaptive_equal (view : S → S) (readout : S → ℝ)
    (push : A → Bool → S → S)
    (terminal : ∀ s, readout (view s) = readout s)
    (closed : ∀ a b s, view (push a b (view s)) = view (push a b s))
    (t : Probe A) (s u : S) (h : view s = view u) :
    value readout push t s = value readout push t u := by
  induction t generalizing s u with
  | read accept =>
    simp only [value]
    rw [← terminal s, ← terminal u, h]
  | step a l r il ir =>
    simp only [value]
    have eq : ∀ b, view (push a b s) = view (push a b u) := by
      intro b
      rw [← closed a b s, ← closed a b u, h]
    rw [il _ _ (eq true), ir _ _ (eq false)]

-- Exactly which quantities are determined by the complete visible state?
theorem identifiable_iff {Y : Type} (view : S → S)
    (idem : ∀ x, view (view x) = view x) (f : S → Y) :
    (∃ g : S → Y, ∀ x, f x = g (view x)) ↔
      (∀ x y, view x = view y → f x = f y) := by
  constructor
  · rintro ⟨g, hg⟩ x y h
    rw [hg x, hg y, h]
  · intro h
    exact ⟨f, fun x => h x (view x) (idem x).symm⟩

-- Two indistinguishable endpoints imply a sharp pointwise error floor.
theorem radius_lower {x width err : ℝ} (left : |x| ≤ err)
    (right : |x - width| ≤ err) : width ≤ 2 * err := by
  have a := (abs_le.mp left).2
  have b := (abs_le.mp right).1
  linarith

theorem radius_upper {loss width : ℝ} (hl : 0 ≤ loss)
    (hu : loss ≤ width) : |width / 2 - loss| ≤ width / 2 := by
  rw [abs_le]
  constructor <;> linarith

#print axioms adaptive_equal
#print axioms identifiable_iff
#print axioms radius_lower
#print axioms radius_upper
end Boundary
