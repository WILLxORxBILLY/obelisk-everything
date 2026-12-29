import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Basic

/-! A single bit selecting between two individually admissible readouts.
    The tester can branch on any label of the ticks, independent of whether
    that label itself factors through the less informative raw record. -/
set_option autoImplicit false
namespace ObeliskObserver
open Finset
variable {T Z W : Type} [Fintype T]
variable (q : W → T → ℕ) (base : W)

theorem bit (z : T) (L : T → Z) (P : W)
    (improve : q base z < q P z) (safe : ∀ t, L t = L z → q base t ≤ q P t) :
    ∃ f : Z → W, (∀ a, f a = base ∨ f a = P) ∧
      ∑ t, q base t < ∑ t, q (f (L t)) t := by
  classical
  refine ⟨fun a => if a = L z then P else base, ?_, ?_⟩
  · intro a
    dsimp
    split <;> simp
  · apply sum_lt_sum
    · intro t _
      dsimp
      split
      · exact safe t ‹_›
      · exact le_rfl
    · exact ⟨z,mem_univ z,by simpa using improve⟩

/-- A different signal at a signed word allows exchanging the excluded
    atom. Otherwise a different signal occurs only on flats. -/
theorem constant_iff (e : T) (L : T → Z) (signed : T → Prop)
    (fixed : ∀ w, ∑ t, q w t = ∑ t, q base t)
    (atoms : ∀ s, signed s → s ≠ e →
      ∃ w, q base e < q w e ∧ ∀ t, t ≠ s → q base t ≤ q w t)
    (flat : ∀ s, ¬signed s →
      ∃ w, q base s < q w s ∧ ∀ t, ¬signed t → q base t ≤ q w t) :
    (∀ t, L t = L e) ↔
    (∀ w (f : Z → W), (∀ a, f a = base ∨ f a = w) →
      ∑ t, q (f (L t)) t ≤ ∑ t, q base t) := by
  constructor
  · intro h w f _
    simp only [h]
    exact (fixed (f (L e))).le
  · intro no
    by_cases ok : ∀ t, signed t → L t = L e
    · intro s
      by_contra h
      obtain ⟨w,better,safe⟩ := flat s (fun hs => h (ok s hs))
      obtain ⟨f,use,win⟩ := bit q base s L w better
        (fun t eq => safe t (fun ht => h (eq.symm.trans (ok t ht))))
      exact (not_lt_of_ge (no w f use)) win
    · exfalso
      push Not at ok
      obtain ⟨s,hs,h⟩ := ok
      obtain ⟨w,better,safe⟩ := atoms s hs (fun he => h (congrArg L he))
      obtain ⟨f,use,win⟩ := bit q base e L w better
        (fun t eq => safe t (fun ht => h ((congrArg L ht).symm.trans eq)))
      exact (not_lt_of_ge (no w f use)) win

#print axioms bit
#print axioms constant_iff
end ObeliskObserver
