import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! Shared products with free linear combinations in a finite-dimensional space. -/
namespace Obelisk.Closure
open Module Submodule
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
variable (op : V → V → V)

/-- The program is read left to right, retaining the entire current span. -/
inductive Steps : ℕ → Submodule K V → Submodule K V → Prop
  | done (A) : Steps 0 A A
  | gate {A B : Submodule K V} {n : ℕ} {x y : V}
    (hx : x ∈ A) (hy : y ∈ A)
    (rest : Steps n (A ⊔ K ∙ (op x y)) B) : Steps (n+1) A B

def Stable (C X : Submodule K V) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, op x y ∈ C → op x y ∈ X

def Reaches (A W C : Submodule K V) : Prop :=
  ∀ X, A ≤ X → X ≤ C → Stable op C X → W ≤ X

variable {op} {A W C X B : Submodule K V} {n : ℕ}

theorem increasing (s : Steps op n A B) : A ≤ B := by
  induction s with
  | done => exact le_rfl
  | gate _ _ _ ih => exact le_sup_left.trans ih

theorem inside (s : Steps op n A B) (hb : B ≤ C)
    (ha : A ≤ X) (hs : Stable op C X) : B ≤ X := by
  induction s with
  | done => exact ha
  | @gate A B n x y hx hy tail ih =>
    apply ih hb
    apply sup_le ha
    rw [span_singleton_le_iff_mem]
    apply hs x (ha hx) y (ha hy)
    exact (le_sup_right.trans ((increasing tail).trans hb)) (mem_span_singleton_self _)

variable [FiniteDimensional K V]

theorem budget (s : Steps op n A B) : finrank K B ≤ finrank K A + n := by
  induction s with
  | done => simp
  | @gate A B n x y _ _ _ ih =>
    by_cases h : op x y = 0
    · rw [h, Submodule.span_zero_singleton, sup_bot_eq] at ih
      omega
    have e := A.finrank_sup_add_finrank_inf_eq (K ∙ op x y)
    rw [finrank_span_singleton h] at e
    omega

theorem produce (ha : A ≤ C) (hr : Reaches op A W C)
    (size : finrank K C ≤ finrank K A + n) :
    ∃ m ≤ n, ∃ B, Steps op m A B ∧ W ≤ B ∧ B ≤ C := by
  induction n generalizing A with
  | zero =>
    have eq := Submodule.eq_of_le_of_finrank_le ha (by simpa using size)
    refine ⟨0, le_rfl, A, .done A, hr A le_rfl ha ?_, ha⟩
    subst C
    exact fun _ _ _ _ h => h
  | succ n ih =>
    by_cases h : Stable op C A
    · exact ⟨0, Nat.zero_le _, A, .done A, hr A le_rfl ha h, ha⟩
    unfold Stable at h
    push Not at h
    obtain ⟨x, hx, y, hy, hc, ho⟩ := h
    let D := A ⊔ K ∙ op x y
    have ad : A < D := lt_of_le_not_ge le_sup_left fun le =>
      ho ((show K ∙ op x y ≤ D from le_sup_right).trans le (mem_span_singleton_self _))
    have dc : D ≤ C := sup_le ha (by rw [span_singleton_le_iff_mem]; exact hc)
    have inc := Submodule.finrank_lt_finrank_of_lt ad
    obtain ⟨m, hm, B, tail, hw, hb⟩ := ih dc
      (fun X dx => hr X (ad.le.trans dx)) (by omega)
    exact ⟨m+1, by omega, B, .gate hx hy tail, hw, hb⟩

theorem exact_test :
    (∃ m ≤ n, ∃ B, Steps op m A B ∧ W ≤ B) ↔
    ∃ C, A ≤ C ∧ W ≤ C ∧ finrank K C ≤ finrank K A + n ∧ Reaches op A W C := by
  constructor
  · rintro ⟨m, hm, B, s, hw⟩
    refine ⟨B, increasing s, hw, (budget s).trans (Nat.add_le_add_left hm _), ?_⟩
    exact fun _ ha _ hs => hw.trans (inside s le_rfl ha hs)
  · rintro ⟨C, ha, _, size, hr⟩
    obtain ⟨m, hm, B, s, hw, _⟩ := produce ha hr size
    exact ⟨m, hm, B, s, hw⟩

#print axioms increasing
#print axioms inside
#print axioms budget
#print axioms produce
#print axioms exact_test
end Obelisk.Closure
