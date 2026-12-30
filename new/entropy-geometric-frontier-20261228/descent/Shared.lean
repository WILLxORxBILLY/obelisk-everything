import Grid

set_option autoImplicit false
namespace Shared
open Finset
variable {I A : Type*} (p : A → I → ℝ)
def likelihood : List A → I → ℝ
  | [] => 1
  | a :: w => p a * likelihood w

/-- A closed single-step test closes under all independent repeats. -/
theorem stable (S : Submodule ℝ (I → ℝ)) (one : (1 : I → ℝ) ∈ S)
    (step : ∀ a f, f ∈ S → p a * f ∈ S) (w : List A) :
    likelihood p w ∈ S := by
  induction w with
  | nil => exact one
  | cons a w ih => exact step a _ ih

/-- A plateau for the product span gives the invariant-subspace test. -/
def space (n : ℕ) := Submodule.span ℝ {f | ∃ w : List A, w.length ≤ n ∧ likelihood p w = f}

theorem stepUp (n : ℕ) (a : A) (f : I → ℝ) (hf : f ∈ space p n) :
    p a * f ∈ space p (n+1) := by
  induction hf using Submodule.span_induction with
  | mem g h =>
    obtain ⟨w, hw, rfl⟩ := h
    apply Submodule.subset_span
    exact ⟨a::w, by simp [hw], rfl⟩
  | zero => rw [mul_zero]; exact Submodule.zero_mem _
  | add f g _ _ u v => rw [mul_add]; exact Submodule.add_mem _ u v
  | smul r f _ u => rw [mul_smul_comm]; exact Submodule.smul_mem _ r u

theorem plateau (n : ℕ) (e : space p n = space p (n+1)) (w : List A) :
    likelihood p w ∈ space p n := by
  apply stable
  · apply Submodule.subset_span
    exact ⟨[], Nat.zero_le n, rfl⟩
  · intro a f h
    rw [e]
    exact stepUp p n a f h

/-- One extra degree per competitor gives the exact point test. -/
theorem isolate [DecidableEq I] (x : I) (a : I → A)
    (sep : ∀ y, y ≠ x → p (a y) x ≠ p (a y) y)
    (D : Finset I) (absent : x ∉ D) :
    ∃ f ∈ space p D.card, f x ≠ 0 ∧ ∀ y ∈ D, f y = 0 := by
  induction D using Finset.induction_on with
  | empty =>
    refine ⟨1, ?_, by simp, by simp⟩
    apply Submodule.subset_span
    exact ⟨[], Nat.zero_le _, rfl⟩
  | @insert y s hy ih =>
    have z : y ≠ x := by intro eq; exact absent (by simp [eq])
    obtain ⟨f,hf,hx,hs⟩ := ih (by simp_all)
    refine ⟨p (a y) * f - p (a y) y • f, ?_, ?_, ?_⟩
    · rw [card_insert_of_notMem hy]
      apply Submodule.sub_mem _ (stepUp p _ _ _ hf)
      apply Submodule.smul_mem
      apply Submodule.span_mono (s := {g | ∃ w : List A, w.length ≤ s.card ∧ likelihood p w = g}) _ hf
      rintro _ ⟨w,hw,rfl⟩
      exact ⟨w, Nat.le_succ_of_le hw, rfl⟩
    · change p (a y) x * f x - p (a y) y * f x ≠ 0
      rw [← sub_mul]
      exact mul_ne_zero (sub_ne_zero.mpr (sep y z)) hx
    · intro i hi
      change p (a y) i * f i - p (a y) y * f i = 0
      rcases mem_insert.mp hi with rfl|g
      · simp
      · rw [hs _ g]; ring

#print axioms stable
#print axioms stepUp
#print axioms plateau
#print axioms isolate
end Shared
