/-
  Lemmas 1 and 2 of RESULTS.md, for every closed family of meanings. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  V is a vector space over the field with two elements, written as an abelian group in which every element is its own opposite.
  w is the comparison: additive in each argument, symmetric, and zero on the diagonal.
-/
import Mathlib

set_option linter.unusedSectionVars false

open Finset

namespace Obelisk

variable {V : Type*} [AddCommGroup V] [DecidableEq V]

/-- a comparison on V -/
structure Comparison (V : Type*) [AddCommGroup V] where
  form : V → V → ZMod 2
  add_left : ∀ a b c, form (a + b) c = form a c + form b c
  symm : ∀ a b, form a b = form b a
  self : ∀ a, form a a = 0
  two : ∀ a : V, a + a = 0

variable (C : Comparison V)

/-- two meanings are other when the comparison is one -/
def Comparison.other (a b : V) : Prop := C.form a b = 1

instance (a b : V) : Decidable (C.other a b) := inferInstanceAs (Decidable (C.form a b = 1))

theorem Comparison.add_right (a b c : V) : C.form a (b + c) = C.form a b + C.form a c := by
  rw [C.symm, C.add_left, C.symm b, C.symm c]

/-- a family is closed when it holds the sum of any two of its members that are other -/
def Closed (M : Finset V) : Prop := ∀ a ∈ M, ∀ b ∈ M, C.other a b → a + b ∈ M

/-- the number of ordered pairs of present things that make the meaning w, when x counts the things by meaning -/
def Q (M : Finset V) (x : V → ℝ) (w : V) : ℝ := ∑ u ∈ M.filter (fun u => C.other u w), x u * x (u + w)

/-- the members of M that are other to both v and w -/
def both (M : Finset V) (v w : V) : Finset V := M.filter (fun u => C.other u v ∧ C.other u w)

variable {C} {M : Finset V}

theorem z2 (a : ZMod 2) : a = 0 ∨ a = 1 := by fin_cases a <;> simp

theorem Comparison.add_add_self (C : Comparison V) (u w : V) : u + w + w = u := by rw [add_assoc, C.two, add_zero]

/-- the pairing of Lemma 1: each pair {u, u + w} has exactly one member that is other to v -/
theorem Q_eq (hM : Closed C M) {w v : V} (hw : w ∈ M) (h : C.other w v) (x : V → ℝ) :
    Q C M x w = 2 * ∑ u ∈ both C M w v, x u * x (u + w) := by
  classical
  have split := Finset.sum_filter_add_sum_filter_not (M.filter (fun u => C.other u w)) (fun u => C.other u v) (fun u => x u * x (u + w))
  have e1 : (M.filter (fun u => C.other u w)).filter (fun u => C.other u v) = both C M w v := by
    ext u; simp [both, and_assoc]
  have e2 : ∑ u ∈ (M.filter (fun u => C.other u w)).filter (fun u => ¬ C.other u v), x u * x (u + w) = ∑ u ∈ both C M w v, x u * x (u + w) := by
    apply Finset.sum_nbij' (fun u => u + w) (fun u => u + w)
    · intro u hu
      simp only [mem_filter] at hu
      obtain ⟨⟨hu, h1⟩, h2⟩ := hu
      simp only [both, mem_filter]
      refine ⟨hM u hu w hw h1, ?_, ?_⟩
      · simp [Comparison.other, C.add_left, C.self] at *; exact h1
      · rcases z2 (C.form u v) with h0 | h0
        · simp [Comparison.other, C.add_left, h0] at *; exact h
        · exact absurd h0 h2
    · intro u hu
      simp only [both, mem_filter] at hu
      obtain ⟨hu, h1, h2⟩ := hu
      simp only [mem_filter]
      refine ⟨⟨hM u hu w hw h1, ?_⟩, ?_⟩
      · simp [Comparison.other, C.add_left, C.self] at *; exact h1
      · intro h3
        simp only [Comparison.other, C.add_left] at *
        rw [h2, h] at h3
        exact absurd h3 (by decide)
    · intro u _; exact C.add_add_self u w
    · intro u _; exact C.add_add_self u w
    · intro u _
      rw [C.add_add_self u w, mul_comm]
  unfold Q
  rw [← split, e1, e2, two_mul]

theorem both_comm (v w : V) : both C M v w = both C M w v := by
  ext u; simp [both, and_comm]

theorem other_symm {a b : V} (h : C.other a b) : C.other b a := by
  unfold Comparison.other at *; rw [C.symm]; exact h

/-- if u is other to both v and w, and v and w are other, then u + v and u + w are other -/
theorem other_shift {u v w : V} (h : C.other v w) (h1 : C.other u v) (h2 : C.other u w) : C.other (u + v) (u + w) := by
  unfold Comparison.other at *
  rw [C.add_left, C.add_right, C.add_right, C.self, h2, C.symm v u, h1, h]
  decide

/-- x never exceeds c times x at a meaning that is other -/
def Within (C : Comparison V) (M : Finset V) (c : ℝ) (x : V → ℝ) : Prop := ∀ a ∈ M, ∀ b ∈ M, C.other a b → x a ≤ c * x b

/-- **Lemma 1.** One round does not enlarge the largest ratio of two meanings that are other. -/
theorem lemma_one (hM : Closed C M) {c : ℝ} {x : V → ℝ} (h0 : ∀ a ∈ M, 0 ≤ x a) (h : Within C M c x) : Within C M c (Q C M x) := by
  intro w hw v hv hwv
  have key : ∑ u ∈ both C M w v, x u * x (u + w) ≤ c * ∑ u ∈ both C M w v, x u * x (u + v) := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro u hu
    simp only [both, mem_filter] at hu
    obtain ⟨hu, h1, h2⟩ := hu
    have := h (u + w) (hM u hu w hw h1) (u + v) (hM u hu v hv h2) (other_shift hwv h1 h2)
    nlinarith [h0 u hu, mul_le_mul_of_nonneg_left this (h0 u hu)]
  rw [Q_eq hM hw hwv, Q_eq hM hv (other_symm hwv), both_comm v w]
  linarith

/-- equality at one pair spreads to every pair below it -/
theorem spread (hM : Closed C M) {c : ℝ} {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) (h : Within C M c x) {w v : V} (hw : w ∈ M) (hv : v ∈ M) (hwv : C.other w v)
    (e : Q C M x w = c * Q C M x v) : ∀ u ∈ both C M w v, x (u + w) = c * x (u + v) := by
  rw [Q_eq hM hw hwv, Q_eq hM hv (other_symm hwv), both_comm v w] at e
  have e' : ∑ u ∈ both C M w v, x u * x (u + w) = ∑ u ∈ both C M w v, c * (x u * x (u + v)) := by
    rw [← Finset.mul_sum]; linarith
  have le : ∀ u ∈ both C M w v, x u * x (u + w) ≤ c * (x u * x (u + v)) := by
    intro u hu
    simp only [both, mem_filter] at hu
    obtain ⟨hu, h1, h2⟩ := hu
    have := h (u + w) (hM u hu w hw h1) (u + v) (hM u hu v hv h2) (other_shift hwv h1 h2)
    nlinarith [h0 u hu, mul_le_mul_of_nonneg_left this (h0 u hu).le]
  have eq := (Finset.sum_eq_sum_iff_of_le le).1 e'
  intro u hu
  have hu' : u ∈ M := (mem_filter.1 hu).1
  have := eq u hu
  have p := h0 u hu'
  have : x u * (x (u + w) - c * x (u + v)) = 0 := by linarith
  rcases mul_eq_zero.1 this with h3 | h3
  · exact absurd h3 p.ne'
  · linarith

/-- a family is mixing when every two members that are other lie in four members that are pairwise other -/
def Mixing (C : Comparison V) (M : Finset V) : Prop :=
  ∀ z ∈ M, ∀ v ∈ M, C.other z v → ∃ e ∈ M, ∃ f ∈ M, C.other e z ∧ C.other e v ∧ C.other f z ∧ C.other f v ∧ C.other e f

/-- **Lemma 2.** In a mixing family the largest ratio can stay the same over two rounds only if it is one. -/
theorem lemma_two (hM : Closed C M) (hmix : Mixing C M) {c : ℝ} {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) (hc : 0 < c) (h : Within C M c x)
    (hQ : ∀ a ∈ M, 0 < Q C M x a) {z v : V} (hz : z ∈ M) (hv : v ∈ M) (hzv : C.other z v) (e : Q C M (Q C M x) z = c * Q C M (Q C M x) v) : c = 1 := by
  have h1 : Within C M c (Q C M x) := lemma_one hM (fun a ha => (h0 a ha).le) h
  obtain ⟨p, hp, f, hf, pz, pv, fz, fv, pf⟩ := hmix z hz v hv hzv
  have vz := other_symm hzv
  have step := spread hM hQ h1 hz hv hzv e
  have s1 : z + v + z = v := by rw [add_comm z v]; exact C.add_add_self v z
  have s2 : z + v + v = z := C.add_add_self z v
  -- at a = z + v the ratio of the first round is turned round
  have d : z + v ∈ both C M z v := by
    refine mem_filter.2 ⟨hM z hz v hv hzv, ?_, ?_⟩
    · show C.form _ _ = 1; rw [C.add_left, C.self, vz]; decide
    · show C.form _ _ = 1; rw [C.add_left, C.self, hzv]; decide
  have e1 := step _ d
  rw [s1, s2] at e1
  have g1 := spread hM h0 h hv hz vz e1 p (mem_filter.2 ⟨hp, pv, pz⟩)
  -- and at a = f it is not
  have e2 := step f (mem_filter.2 ⟨hf, fz, fv⟩)
  have q : p + f ∈ both C M (f + z) (f + v) := by
    refine mem_filter.2 ⟨hM p hp f hf pf, ?_, ?_⟩
    · show C.form _ _ = 1; rw [C.add_left, C.add_right, C.add_right, C.self, pf, pz, fz]; decide
    · show C.form _ _ = 1; rw [C.add_left, C.add_right, C.add_right, C.self, pf, pv, fv]; decide
  have g2 := spread hM h0 h (hM f hf z hz fz) (hM f hf v hv fv) (other_shift hzv fz fv) e2 (p + f) q
  have r : ∀ w, p + f + (f + w) = p + w := fun w => by
    have := C.two f
    calc p + f + (f + w) = p + (f + f) + w := by abel
      _ = p + w := by rw [this, add_zero]
  rw [r, r] at g2
  rw [g2] at g1
  have pos := h0 _ (hM p hp v hv pv)
  have sq : c * c = 1 := by
    have : x (p + v) * (c * c - 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with h3 | h3
    · exact absurd h3 pos.ne'
    · linarith
  nlinarith

end Obelisk

#print axioms Obelisk.lemma_one
#print axioms Obelisk.lemma_two
