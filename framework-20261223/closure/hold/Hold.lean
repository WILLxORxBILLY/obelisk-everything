import Mathlib
/-! # The past holds the world together. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 103.
Bodies hold copies of facts. h f: the bodies that hold a copy of f. Two bodies are tied if they hold a copy of the same fact, and who agrees with one who agrees with me agrees with me (run 94). Only who is tied can meet (run 102). When A and B meet, a new fact is made for both, or a fact of A is passed on to B. -/
open Finset
set_option linter.unusedSectionVars false
namespace Hold
section ties
variable {F X : Type*}
/-- tied: a copy of the same fact -/
def Tied (h : F → Set X) (a b : X) : Prop := ∃ f, a ∈ h f ∧ b ∈ h f
/-- joined: by a chain of ties -/
def Joined (h : F → Set X) : X → X → Prop := Relation.ReflTransGen (Tied h)
/-- **1. What fell apart stays apart.** Every fact is held only inside I, or only outside. A and B are tied. Then the new fact that they make is again inside or outside, and so is a fact g of A when it is passed on to B. So two islands never join again. -/
theorem what_fell_apart_stays_apart (h : F → Set X) (I : Set X) (parted : ∀ f, h f ⊆ I ∨ h f ⊆ Iᶜ) (a b : X) (t : Tied h a b) : (({a, b} : Set X) ⊆ I ∨ ({a, b} : Set X) ⊆ Iᶜ) ∧ ∀ g, a ∈ h g → h g ∪ {b} ⊆ I ∨ h g ∪ {b} ⊆ Iᶜ := by
  obtain ⟨f, fa, fb⟩ := t
  have side : (a ∈ I ∧ b ∈ I) ∨ (a ∈ Iᶜ ∧ b ∈ Iᶜ) := (parted f).imp (fun s => ⟨s fa, s fb⟩) fun s => ⟨s fa, s fb⟩
  constructor
  · rcases side with ⟨x, y⟩ | ⟨x, y⟩
    · left; rintro z (rfl | rfl) <;> assumption
    · right; rintro z (rfl | rfl) <;> assumption
  · intro g ga
    rcases parted g with s | s <;> rcases side with ⟨x, y⟩ | ⟨x, y⟩
    · left; rintro z (k | rfl); exacts [s k, y]
    · exact absurd (s ga) x
    · exact absurd x (s ga)
    · right; rintro z (k | rfl); exacts [s k, y]
/-- **2. If nothing is undone, what is joined stays joined.** h: who holds what now. h': later. Nobody has lost a copy. Then every two that were joined are joined still. So a world that is whole stays whole, whatever is added. -/
theorem joined_stays_joined (h h' : F → Set X) (kept : ∀ f, h f ⊆ h' f) (a b : X) (j : Joined h a b) : Joined h' a b :=
  j.mono fun _ _ ⟨f, x, y⟩ => ⟨f, kept f x, kept f y⟩
end ties
section shares
/-- **3. A share has no drift.** A has s facts in common with others, w of them with B. Who meets A is drawn by these facts, and the meeting makes one more. On the mean the share of B stays just what it was. -/
theorem no_drift (w s : ℝ) (hs : 0 < s) : w / s * ((w + 1) / (s + 1)) + (1 - w / s) * (w / (s + 1)) = w / s := by
  have : s + 1 ≠ 0 := by positivity
  field_simp; ring
/-- **4. And each step is smaller.** One more fact moves the share of B by at most 1 / (s + 1). So in a world that keeps its facts the shares come to rest: near ones stay near. In a world that holds at most m facts for each body s never gets larger than m, and the steps never get small. -/
theorem smaller_and_smaller (w s : ℝ) (h0 : 0 ≤ w) (hw : w ≤ s) (hs : 0 < s) : |(w + 1) / (s + 1) - w / s| ≤ 1 / (s + 1) ∧ |w / (s + 1) - w / s| ≤ 1 / (s + 1) := by
  have p : 0 < s + 1 := by positivity
  have e1 : (w + 1) / (s + 1) - w / s = (1 - w / s) / (s + 1) := by field_simp; ring
  have e2 : w / (s + 1) - w / s = -(w / s / (s + 1)) := by field_simp; ring
  have r0 : 0 ≤ w / s := by positivity
  have r1 : w / s ≤ 1 := (div_le_one hs).2 hw
  constructor
  · rw [e1, abs_of_nonneg (div_nonneg (by linarith) p.le)]; exact div_le_div_of_nonneg_right (by linarith) p.le
  · rw [e2, abs_neg, abs_of_nonneg (div_nonneg r0 p.le)]; exact div_le_div_of_nonneg_right r1 p.le
/-- all steps together from s facts on, as squares: at most 1 / s. So what can still change gets less and less. -/
theorem what_can_still_change (s n : ℕ) (hs : 0 < s) : ∑ k ∈ range n, (1 / ((s : ℝ) + k + 1)) ^ 2 ≤ 1 / (s : ℝ) - 1 / ((s : ℝ) + n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    have a : (0 : ℝ) < s + n := by positivity
    have b : (0 : ℝ) < s + n + 1 := by positivity
    have k : (1 / ((s : ℝ) + n + 1)) ^ 2 ≤ 1 / ((s : ℝ) + n) - 1 / ((s : ℝ) + n + 1) := by
      rw [div_sub_div _ _ a.ne' b.ne', div_pow, one_pow, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
    have c : ((n + 1 : ℕ) : ℝ) = n + 1 := by push_cast; ring
    rw [c, ← add_assoc]; linarith
end shares
section room
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [FiniteDimensional (ZMod 2) V]
/-- **5. A finite world must forget.** What is sure together is silent to each other. In a world of n cells, with 2 n independent ways, at most n independent facts can be sure at once. So who wants to keep each fact needs a new cell for each one: to keep the past, the world must grow. -/
theorem a_finite_world_must_forget (B : LinearMap.BilinForm (ZMod 2) V) (nd : B.Nondegenerate) (sym : B.IsRefl) (S : Submodule (ZMod 2) V) (sil : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (n : ℕ) (size : Module.finrank (ZMod 2) V = 2 * n) : Module.finrank (ZMod 2) S ≤ n := by
  have le : S ≤ B.orthogonal S := fun v hv u hu => sil u hu v hv
  have a := Submodule.finrank_mono le
  have b := LinearMap.BilinForm.finrank_orthogonal nd sym S
  have c := Submodule.finrank_le S
  omega
end room
end Hold
#print axioms Hold.what_fell_apart_stays_apart
#print axioms Hold.joined_stays_joined
#print axioms Hold.no_drift
#print axioms Hold.smaller_and_smaller
#print axioms Hold.what_can_still_change
#print axioms Hold.a_finite_world_must_forget
