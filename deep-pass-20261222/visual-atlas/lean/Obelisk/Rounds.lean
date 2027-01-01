/-
  Theorem 5 of RESULTS.md: in rounds the shares become equal. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Ratio

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

variable {V : Type*} [AddCommGroup V] [DecidableEq V] {C : Comparison V} {M : Finset V}

/-- the ordered pairs of members that are other -/
def pairs (C : Comparison V) (M : Finset V) : Finset (V × V) := (M ×ˢ M).filter (fun p => C.other p.1 p.2)

theorem mem_pairs {p : V × V} : p ∈ pairs C M ↔ p.1 ∈ M ∧ p.2 ∈ M ∧ C.other p.1 p.2 := by
  simp [pairs, and_assoc]

/-- the largest ratio of two meanings that are other -/
noncomputable def K (hne : (pairs C M).Nonempty) (x : V → ℝ) : ℝ := (pairs C M).sup' hne (fun p => x p.1 / x p.2)

variable {hne : (pairs C M).Nonempty}

theorem within_K {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) : Within C M (K hne x) x := by
  intro a ha b hb h
  have := Finset.le_sup' (fun p : V × V => x p.1 / x p.2) (mem_pairs.2 ⟨ha, hb, h⟩ : (a, b) ∈ pairs C M)
  have hb' := h0 b hb
  calc x a = x a / x b * x b := by field_simp
    _ ≤ K hne x * x b := mul_le_mul_of_nonneg_right this hb'.le

theorem K_le {x : V → ℝ} {c : ℝ} (h0 : ∀ a ∈ M, 0 < x a) (h : Within C M c x) : K hne x ≤ c := by
  apply Finset.sup'_le
  intro p hp
  obtain ⟨h1, h2, h3⟩ := mem_pairs.1 hp
  rw [div_le_iff₀ (h0 _ h2)]
  exact h _ h1 _ h2 h3

theorem one_le_K {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) : 1 ≤ K hne x := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨h1, h2, h3⟩ := mem_pairs.1 hp
  have a := within_K (hne := ⟨p, hp⟩) h0 _ h1 _ h2 h3
  have b := within_K (hne := ⟨p, hp⟩) h0 _ h2 _ h1 (other_symm h3)
  have p1 := h0 _ h1
  have p2 := h0 _ h2
  by_contra hlt
  push_neg at hlt
  nlinarith

theorem K_attained {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) : ∃ z ∈ M, ∃ v ∈ M, C.other z v ∧ x z = K hne x * x v := by
  obtain ⟨p, hp, e⟩ := Finset.exists_mem_eq_sup' hne (fun p : V × V => x p.1 / x p.2)
  obtain ⟨h1, h2, h3⟩ := mem_pairs.1 hp
  refine ⟨_, h1, _, h2, h3, ?_⟩
  have := h0 _ h2
  unfold K
  rw [e]
  field_simp

theorem K_smul {x : V → ℝ} {r : ℝ} (hr : 0 < r) : K hne (fun v => r * x v) = K hne x := by
  unfold K
  congr 1
  funext p
  exact mul_div_mul_left _ _ hr.ne'

theorem Q_smul (x : V → ℝ) (r : ℝ) (w : V) : Q C M (fun v => r * x v) w = r ^ 2 * Q C M x w := by
  unfold Q
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun u _ => by ring)

/-- every member has a member that is other to it -/
def Touched (C : Comparison V) (M : Finset V) : Prop := ∀ w ∈ M, ∃ u ∈ M, C.other u w

/-- at least two ordered pairs make each meaning -/
theorem Q_lower (hM : Closed C M) (ht : Touched C M) {x : V → ℝ} {m : ℝ} (hm : 0 ≤ m) (h : ∀ a ∈ M, m ≤ x a) {w : V} (hw : w ∈ M) :
    2 * m ^ 2 ≤ Q C M x w := by
  obtain ⟨u, hu, huw⟩ := ht w hw
  have huw' : u + w ∈ M := hM u hu w hw huw
  have h2 : C.other (u + w) w := by
    unfold Comparison.other at *
    rw [C.add_left, C.self, huw]; decide
  have hne : u ≠ u + w := by
    intro e
    have : w = 0 := by simpa using e.symm
    have z : C.form u 0 = 0 := by
      have := C.add_right u 0 0
      simpa using this
    unfold Comparison.other at huw
    rw [this, z] at huw
    exact absurd huw (by decide)
  have sub : ({u, u + w} : Finset V) ⊆ M.filter (fun u => C.other u w) := by
    intro a ha
    simp only [mem_insert, mem_singleton] at ha
    rcases ha with rfl | rfl
    · exact mem_filter.2 ⟨hu, huw⟩
    · exact mem_filter.2 ⟨huw', h2⟩
  have pos : ∀ a ∈ M, 0 ≤ x a := fun a ha => hm.trans (h a ha)
  have : ∑ a ∈ ({u, u + w} : Finset V), x a * x (a + w) ≤ Q C M x w := by
    apply Finset.sum_le_sum_of_subset_of_nonneg sub
    intro a ha _
    obtain ⟨h3, h4⟩ := mem_filter.1 ha
    exact mul_nonneg (pos a h3) (pos _ (hM a h3 w hw h4))
  rw [Finset.sum_pair hne, C.add_add_self] at this
  have := mul_le_mul (h u hu) (h _ huw') hm (pos u hu)
  nlinarith

theorem Q_pos (hM : Closed C M) (ht : Touched C M) {x : V → ℝ} (h0 : ∀ a ∈ M, 0 < x a) {w : V} (hw : w ∈ M) : 0 < Q C M x w := by
  have hMn : M.Nonempty := ⟨w, hw⟩
  obtain ⟨a, ha, h⟩ := M.exists_min_image x hMn
  have := Q_lower hM ht (h0 a ha).le h hw
  have p := h0 a ha
  nlinarith [pow_pos p 2]

theorem Q_mono (hM : Closed C M) {x y : V → ℝ} (h0 : ∀ a ∈ M, 0 ≤ x a) (h : ∀ a ∈ M, x a ≤ y a) {w : V} (hw : w ∈ M) : Q C M x w ≤ Q C M y w := by
  apply Finset.sum_le_sum
  intro u hu
  obtain ⟨h1, h2⟩ := mem_filter.1 hu
  have h3 := hM u h1 w hw h2
  exact mul_le_mul (h _ h1) (h _ h3) (h0 _ h3) ((h0 _ h1).trans (h _ h1))

/-- one can walk from each member to each other member along pairs that are other -/
def Connected (C : Comparison V) (M : Finset V) : Prop :=
  ∀ a ∈ M, ∀ b ∈ M, Relation.ReflTransGen (fun u v => u ∈ M ∧ v ∈ M ∧ C.other u v) a b

theorem chain {a b : V} (h : Relation.ReflTransGen (fun u v => u ∈ M ∧ v ∈ M ∧ C.other u v) a b) :
    ∃ n : ℕ, ∀ c : ℝ, 1 ≤ c → ∀ x : V → ℝ, (∀ v ∈ M, 0 ≤ x v) → Within C M c x → x a ≤ c ^ n * x b := by
  induction h with
  | refl => exact ⟨0, fun c _ x _ _ => by simp⟩
  | tail _ hbc ih =>
    obtain ⟨n, hn⟩ := ih
    refine ⟨n + 1, fun c hc x hx hW => ?_⟩
    have h1 := hn c hc x hx hW
    have h2 := hW _ hbc.1 _ hbc.2.1 hbc.2.2
    have h3 : (0 : ℝ) ≤ c ^ n := by positivity
    calc _ ≤ c ^ n * _ := h1
      _ ≤ c ^ n * (c * _) := mul_le_mul_of_nonneg_left h2 h3
      _ = _ := by ring

/-- one exponent serves for all pairs of members -/
theorem chain_all (hc : Connected C M) :
    ∃ n : ℕ, ∀ a ∈ M, ∀ b ∈ M, ∀ c : ℝ, 1 ≤ c → ∀ x : V → ℝ, (∀ v ∈ M, 0 ≤ x v) → Within C M c x → x a ≤ c ^ n * x b := by
  classical
  have : ∀ p : V × V, ∃ n : ℕ, p.1 ∈ M → p.2 ∈ M → ∀ c : ℝ, 1 ≤ c → ∀ x : V → ℝ, (∀ v ∈ M, 0 ≤ x v) → Within C M c x → x p.1 ≤ c ^ n * x p.2 := by
    intro p
    by_cases h : p.1 ∈ M ∧ p.2 ∈ M
    · obtain ⟨n, hn⟩ := chain (hc _ h.1 _ h.2)
      exact ⟨n, fun _ _ => hn⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose f hf using this
  refine ⟨(M ×ˢ M).sup f, fun a ha b hb c hc1 x hx hW => ?_⟩
  have h1 := hf (a, b) ha hb c hc1 x hx hW
  have h2 : f (a, b) ≤ (M ×ˢ M).sup f := Finset.le_sup (mem_product.2 ⟨ha, hb⟩)
  exact h1.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hc1 h2) (hx b hb))

end Obelisk
