/-
  Theorem 5 of RESULTS.md in full: from every finite start that generates a mixing family, and for all nonzero meanings of a space of rank four or more.
  Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Equal

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

variable {V : Type*} [Fintype V] [AddCommGroup V] [DecidableEq V] {C : Comparison V} {M : Finset V}

/-- the number of things of each meaning after t complete rounds, from a start that holds b v things of meaning v -/
def count (C : Comparison V) (M : Finset V) (b : V → ℕ) : ℕ → V → ℕ
  | 0 => b
  | t + 1 => fun w => b w + ∑ u ∈ M.filter (fun u => C.other u w), count C M b t u * count C M b t (u + w)

/-- the start generates M: no smaller closed family holds all its meanings -/
def Generates (C : Comparison V) (M : Finset V) (b : V → ℕ) : Prop := ∀ T ⊆ M, (∀ v ∈ M, b v ≠ 0 → v ∈ T) → Closed C T → T = M

theorem count_mono (b : V → ℕ) : ∀ t v, count C M b t v ≤ count C M b (t + 1) v := by
  intro t
  induction t with
  | zero => intro v; show b v ≤ b v + _; exact Nat.le_add_right _ _
  | succ t ih =>
    intro v
    show b v + _ ≤ b v + _
    apply Nat.add_le_add_left
    exact Finset.sum_le_sum (fun u _ => Nat.mul_le_mul (ih u) (ih (u + v)))

/-- after finitely many rounds every meaning is present -/
theorem all_present (hM : Closed C M) {b : V → ℕ} (hg : Generates C M b) : ∃ t, ∀ v ∈ M, 1 ≤ count C M b t v := by
  classical
  let T : ℕ → Finset V := fun t => M.filter (fun v => 1 ≤ count C M b t v)
  have mono : ∀ t, T t ⊆ T (t + 1) := by
    intro t v hv
    obtain ⟨h1, h2⟩ := mem_filter.1 hv
    exact mem_filter.2 ⟨h1, h2.trans (count_mono b t v)⟩
  -- the sets cannot grow for ever
  have stop : ∃ t, T (t + 1) = T t := by
    by_contra h
    push_neg at h
    have grow : ∀ t, t ≤ (T t).card := by
      intro t
      induction t with
      | zero => exact Nat.zero_le _
      | succ t ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (Finset.card_lt_card (lt_of_le_of_ne (mono t) (Ne.symm (h t)))))
    have h1 := grow (M.card + 1)
    have h2 : (T (M.card + 1)).card ≤ M.card := Finset.card_le_card (Finset.filter_subset _ _)
    omega
  obtain ⟨t, ht⟩ := stop
  have full : T t = M := by
    apply hg (T t) (Finset.filter_subset _ _)
    · intro v hv hb
      refine mem_filter.2 ⟨hv, ?_⟩
      have : ∀ s, b v ≤ count C M b s v := by
        intro s
        induction s with
        | zero => exact le_refl _
        | succ s ih => exact ih.trans (count_mono b s v)
      exact (Nat.one_le_iff_ne_zero.2 hb).trans (this t)
    · intro u hu v hv h
      obtain ⟨u1, u2⟩ := mem_filter.1 hu
      obtain ⟨v1, v2⟩ := mem_filter.1 hv
      rw [← ht]
      have m := hM u u1 v v1 h
      refine mem_filter.2 ⟨m, ?_⟩
      have h3 : C.other u (u + v) := by
        unfold Comparison.other at *
        rw [C.add_right, C.self, h]; decide
      have e : u + (u + v) = v := by rw [← add_assoc, C.two, zero_add]
      have : count C M b t u * count C M b t (u + (u + v)) ≤ ∑ a ∈ M.filter (fun a => C.other a (u + v)), count C M b t a * count C M b t (a + (u + v)) :=
        Finset.single_le_sum (f := fun a => count C M b t a * count C M b t (a + (u + v))) (fun _ _ => Nat.zero_le _) (mem_filter.2 ⟨u1, h3⟩)
      rw [e] at this
      have p : 1 ≤ count C M b t u * count C M b t v := Nat.mul_pos u2 v2
      show 1 ≤ b (u + v) + _
      omega
  refine ⟨t, fun v hv => ?_⟩
  rw [← full] at hv
  exact (mem_filter.1 hv).2

/-- **Theorem 5.** Let a finite start generate a mixing family. In complete rounds the share of each meaning tends to one over the number of meanings. -/
theorem rounds_become_equal (hM : Closed C M) (hmix : Mixing C M) (hcon : Connected C M) (h2 : 2 ≤ M.card) {b : V → ℕ} (hg : Generates C M b) {v : V} (hv : v ∈ M) :
    Tendsto (fun t => (count C M b t v : ℝ) / ∑ w ∈ M, (count C M b t w : ℝ)) atTop (𝓝 (1 / M.card)) := by
  have ht : Touched C M := by
    intro w hw
    obtain ⟨a, ha, haw⟩ := Finset.exists_mem_ne (lt_of_lt_of_le one_lt_two h2) w
    rcases Relation.ReflTransGen.cases_tail (hcon a ha w hw) with h | ⟨c, _, h⟩
    · exact absurd h.symm haw
    · exact ⟨c, h.1, h.2.2⟩
  have hne : (pairs C M).Nonempty := by
    obtain ⟨u, hu, h⟩ := ht v hv
    exact ⟨(u, v), mem_pairs.2 ⟨hu, hv, h⟩⟩
  obtain ⟨t0, h0⟩ := all_present hM hg
  have hr : IsRounds C M (fun v => (b v : ℝ)) (fun t v => (count C M b (t + t0) v : ℝ)) := by
    intro t w _
    show ((count C M b (t + 1 + t0) w : ℕ) : ℝ) = _
    rw [show t + 1 + t0 = (t + t0) + 1 by omega]
    show ((b w + ∑ u ∈ M.filter (fun u => C.other u w), count C M b (t + t0) u * count C M b (t + t0) (u + w) : ℕ) : ℝ) = _
    unfold Q
    push_cast
    rfl
  have h1 : ∀ w ∈ M, (1 : ℝ) ≤ (count C M b (0 + t0) w : ℝ) := by
    intro w hw; rw [zero_add]; exact_mod_cast h0 w hw
  have := shares_equal hM hmix hcon ht hne (fun w _ => Nat.cast_nonneg (b w)) hr h1 hv
  exact (tendsto_add_atTop_iff_nat (f := fun t => (count C M b t v : ℝ) / ∑ w ∈ M, (count C M b t w : ℝ)) t0).1 this

/-! ### All nonzero meanings -/

/-- the comparison is nondegenerate: nothing but zero is silent to everything -/
def Nondegenerate (C : Comparison V) : Prop := ∀ a : V, a ≠ 0 → ∃ b, C.other a b

theorem other_zero (a : V) : ¬ C.other a 0 := by
  intro h
  have z : C.form a 0 = 0 := by simpa using C.add_right a 0 0
  unfold Comparison.other at h
  rw [z] at h
  exact absurd h (by decide)

theorem ne_zero_of_other {a b : V} (h : C.other a b) : a ≠ 0 ∧ b ≠ 0 :=
  ⟨fun e => other_zero b (other_symm (e ▸ h)), fun e => other_zero a (e ▸ h)⟩

theorem nonzero_closed : Closed C (univ.erase (0 : V)) := by
  intro a _ b _ h
  refine mem_erase.2 ⟨fun e => ?_, mem_univ _⟩
  have : a = b := by
    have := congrArg (· + b) e
    simpa [C.add_add_self] using this
  rw [this] at h
  unfold Comparison.other at h
  rw [C.self] at h
  exact absurd h (by decide)

theorem nonzero_connected (nd : Nondegenerate C) : Connected C (univ.erase (0 : V)) := by
  intro a ha b hb
  have ha0 := (mem_erase.1 ha).1
  have hb0 := (mem_erase.1 hb).1
  have mem : ∀ {c d : V}, C.other c d → c ∈ univ.erase (0 : V) ∧ d ∈ univ.erase (0 : V) ∧ C.other c d :=
    fun h => ⟨mem_erase.2 ⟨(ne_zero_of_other h).1, mem_univ _⟩, mem_erase.2 ⟨(ne_zero_of_other h).2, mem_univ _⟩, h⟩
  -- a meaning that is other to both
  have : ∃ c, C.other a c ∧ C.other c b := by
    obtain ⟨p, hp⟩ := nd a ha0
    obtain ⟨q, hq⟩ := nd b hb0
    by_cases h1 : C.other p b
    · exact ⟨p, hp, h1⟩
    by_cases h2 : C.other a q
    · exact ⟨q, h2, other_symm hq⟩
    refine ⟨p + q, ?_, ?_⟩
    · unfold Comparison.other at *
      rw [C.add_right, hp, (z2 (C.form a q)).resolve_right h2]; decide
    · unfold Comparison.other at *
      rw [C.add_left, (z2 (C.form p b)).resolve_right h1, C.symm q b, hq]; decide
  obtain ⟨c, h1, h2⟩ := this
  exact (Relation.ReflTransGen.single (r := fun u v => u ∈ univ.erase (0 : V) ∧ v ∈ univ.erase (0 : V) ∧ C.other u v) (mem h1)).tail (mem h2)

/-- two meanings that are other leave room for another such pair beside them, when there are more than three nonzero meanings -/
theorem beside (nd : Nondegenerate C) (big : 4 < Fintype.card V) {z v : V} (h : C.other z v) :
    ∃ e f, C.other e f ∧ C.form e z = 0 ∧ C.form e v = 0 ∧ C.form f z = 0 ∧ C.form f v = 0 := by
  obtain ⟨p, q, hpq, he⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun a : V => (C.form a z, C.form a v)) (by simpa using big)
  simp only [Prod.mk.injEq] at he
  have e0 : p + q ≠ 0 := by
    intro e
    apply hpq
    have := congrArg (· + q) e
    simpa [C.add_add_self] using this
  have self2 : ∀ a : ZMod 2, a + a = 0 := by decide
  have ez : C.form (p + q) z = 0 := by rw [C.add_left, he.1]; exact self2 _
  have ev : C.form (p + q) v = 0 := by rw [C.add_left, he.2]; exact self2 _
  obtain ⟨g, hg⟩ := nd _ e0
  have vz : C.form v z = 1 := other_symm h
  have zv : C.form z v = 1 := h
  have ze : C.form (p + q) g = 1 := hg
  rcases z2 (C.form g z) with h1 | h1 <;> rcases z2 (C.form g v) with h2 | h2
  · exact ⟨p + q, g, hg, ez, ev, h1, h2⟩
  · refine ⟨p + q, g + z, ?_, ez, ev, ?_, ?_⟩
    · show C.form _ _ = 1; rw [C.add_right, ze, ez]; decide
    · rw [C.add_left, h1, C.self]; decide
    · rw [C.add_left, h2, zv]; decide
  · refine ⟨p + q, g + v, ?_, ez, ev, ?_, ?_⟩
    · show C.form _ _ = 1; rw [C.add_right, ze, ev]; decide
    · rw [C.add_left, h1, vz]; decide
    · rw [C.add_left, h2, C.self]; decide
  · refine ⟨p + q, g + z + v, ?_, ez, ev, ?_, ?_⟩
    · show C.form _ _ = 1; rw [C.add_right, C.add_right, ze, ez, ev]; decide
    · rw [C.add_left, C.add_left, h1, C.self, vz]; decide
    · rw [C.add_left, C.add_left, h2, zv, C.self]; decide

theorem nonzero_mixing (nd : Nondegenerate C) (big : 4 < Fintype.card V) : Mixing C (univ.erase (0 : V)) := by
  intro z _ v _ h
  obtain ⟨e, f, hef, ez, ev, fz, fv⟩ := beside nd big h
  have vz : C.form v z = 1 := other_symm h
  have zv : C.form z v = 1 := h
  have ef : C.form e f = 1 := hef
  have mem : ∀ {u a : V}, C.form u a = 1 → u ∈ univ.erase (0 : V) := fun h1 => mem_erase.2 ⟨(ne_zero_of_other (C := C) h1).1, mem_univ _⟩
  have h1 : C.form (z + v + e) z = 1 := by rw [C.add_left, C.add_left, C.self, vz, ez]; decide
  have h2 : C.form (z + v + e) v = 1 := by rw [C.add_left, C.add_left, C.self, zv, ev]; decide
  have h3 : C.form (z + v + f) z = 1 := by rw [C.add_left, C.add_left, C.self, vz, fz]; decide
  have h4 : C.form (z + v + f) v = 1 := by rw [C.add_left, C.add_left, C.self, zv, fv]; decide
  refine ⟨z + v + e, mem h1, z + v + f, mem h3, h1, h2, h3, h4, ?_⟩
  show C.form _ _ = 1
  rw [C.add_right, C.add_right, h1, h2, C.add_left, C.add_left, C.symm z f, C.symm v f, fz, fv, ef]; decide

/-- **Theorem 5 for all nonzero meanings.** The comparison is nondegenerate on a space with more than four elements. From every finite start that
    generates all nonzero meanings the shares after t complete rounds tend to 1 / (|V| - 1). -/
theorem nonzero_become_equal (nd : Nondegenerate C) (big : 4 < Fintype.card V) {b : V → ℕ} (hg : Generates C (univ.erase (0 : V)) b) {v : V} (hv : v ≠ 0) :
    Tendsto (fun t => (count C (univ.erase (0 : V)) b t v : ℝ) / ∑ w ∈ univ.erase (0 : V), (count C (univ.erase (0 : V)) b t w : ℝ)) atTop
      (𝓝 (1 / ((Fintype.card V - 1 : ℕ) : ℝ))) := by
  have card : (univ.erase (0 : V)).card = Fintype.card V - 1 := by rw [card_erase_of_mem (mem_univ _), card_univ]
  have := rounds_become_equal nonzero_closed (nonzero_mixing nd big) (nonzero_connected nd) (by rw [card]; omega) hg (mem_erase.2 ⟨hv, mem_univ v⟩)
  rwa [card] at this

end Obelisk

#print axioms Obelisk.rounds_become_equal
#print axioms Obelisk.nonzero_mixing
#print axioms Obelisk.nonzero_become_equal
