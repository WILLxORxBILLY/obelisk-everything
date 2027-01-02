import Mathlib
/-! A place is complete exactly when it has an i. `b` is "same or other", `q` is the charge (a made word squares to -1 when `q = 1`, step 61).
An i: a sum silent to everything, with charge 1. Its word commutes with every word and squares to -1. -/
namespace Unit
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2) (Made : V → Prop)

/-- Each question that can be told is carried by a made thing. -/
def Complete : Prop := ∀ v, (∃ t, b t v = 1) → ∃ u, Made u ∧ ∀ t, b t u = b t v
def HasI : Prop := ∃ r, (∀ t, b t r = 0) ∧ q r = 1

/-- **Complete, so it has an i.** All that acts make is charged (step 61). Take two made things, silent to each other, and something
that tells them apart. The thing that carries the difference, added to the difference, is the i. -/
theorem complete_has_i (se : ∀ u, b u u = 0) (hq : ∀ u v, q (u + v) = q u + q v + b u v)
    (charged : ∀ u, Made u → q u = 1) (hc : Complete b Made) (s t : V) (hs : Made s) (ht : Made t)
    (silent : b s t = 0) (told : ∃ x, b x (s + t) = 1) : HasI b q := by
  obtain ⟨u, hu, hsame⟩ := hc (s + t) told
  have two : ∀ z : ZMod 2, z + z = 0 := by decide
  refine ⟨u + (s + t), fun x => ?_, ?_⟩
  · rw [map_add, hsame, two]
  · have h1 : b u (s + t) = 0 := by
      have a := se (u + (s + t)); have c := hsame (s + t); have d := hsame u
      rw [se] at c; rw [se] at d; exact d.symm
    rw [hq, hq s t, charged u hu, charged s hs, charged t ht, silent, h1]; decide

/-- **It has an i, so it is complete,** if all charged things that can be told are made (so it is when the start branches, step 116). -/
theorem i_complete (hq : ∀ u v, q (u + v) = q u + q v + b u v)
    (all : ∀ u, q u = 1 → (∃ t, b t u = 1) → Made u) (h : HasI b q) : Complete b Made := by
  obtain ⟨r, hr, qr⟩ := h
  intro v hv
  have hz : q v = 0 ∨ q v = 1 := by generalize q v = z; revert z; decide
  rcases hz with h0 | h1
  · have same : ∀ t, b t (v + r) = b t v := fun t => by rw [map_add, hr, add_zero]
    refine ⟨v + r, all _ ?_ ?_, same⟩
    · rw [hq, h0, qr, hr]; decide
    · obtain ⟨t, ht⟩ := hv; exact ⟨t, by rw [same, ht]⟩
  · exact ⟨v, all v h1 hv, fun _ => rfl⟩

/-- **Beside a kept thing J** (Ellis's lead, step 62): what is silent to J, and told by something silent to J, is carried by a made thing
silent to J. So J is the i there, and nothing silent to the whole world is needed. -/
theorem beside_kept (hq : ∀ u v, q (u + v) = q u + q v + b u v) (se : ∀ u, b u u = 0) (sy : ∀ u v, b u v = b v u)
    (all : ∀ u, q u = 1 → (∃ t, b t u = 1) → Made u) (J : V) (hJ : q J = 1) (v : V) (hv : b J v = 0)
    (told : ∃ t, b J t = 0 ∧ b t v = 1) : ∃ u, Made u ∧ b J u = 0 ∧ ∀ t, b J t = 0 → b t u = b t v := by
  obtain ⟨t, ht, htv⟩ := told
  have hz : q v = 0 ∨ q v = 1 := by generalize q v = z; revert z; decide
  rcases hz with h0 | h1
  · refine ⟨v + J, all _ ?_ ⟨t, ?_⟩, ?_, fun x hx => ?_⟩
    · rw [hq, h0, hJ, sy v J, hv]; decide
    · rw [map_add, htv, sy t J, ht, add_zero]
    · rw [map_add, hv, se, add_zero]
    · rw [map_add, sy x J, hx, add_zero]
  · exact ⟨v, all v h1 ⟨t, htv⟩, hv, fun _ _ => rfl⟩

/-- In words: times i, a word that squares to 1 (a question that no act makes) becomes one that squares to -1 (a thing that acts). -/
theorem times_i {R : Type*} [Ring R] (i w : R) (hi : i * i = -1) (c : i * w = w * i) (hw : w * w = 1) : (i * w) * (i * w) = -1 := by
  calc (i * w) * (i * w) = i * (w * i) * w := by noncomm_ring
    _ = (i * i) * (w * w) := by rw [← c]; noncomm_ring
    _ = -1 := by rw [hi, hw, mul_one]

/-- **Five bring their own i, seven do not.** The charge of all `m` together, each two other and each of charge 1, is m (m + 1) / 2. -/
theorem all_together (hq : ∀ u v, q (u + v) = q u + q v + b u v) (q0 : q 0 = 0) (e : ℕ → V) (h1 : ∀ i, q (e i) = 1)
    (o : ∀ i j, i ≠ j → b (e i) (e j) = 1) (m : ℕ) : q (∑ i ∈ Finset.range m, e i) = ((m * (m + 1) / 2 : ℕ) : ZMod 2) := by
  have hb : ∀ n, b (∑ i ∈ Finset.range n, e i) (e n) = n := by
    intro n; rw [map_sum, LinearMap.sum_apply, Finset.sum_congr rfl (g := fun _ => (1 : ZMod 2))]
    · simp
    · intro i hi; exact o i n (by have := Finset.mem_range.1 hi; omega)
  induction m with
  | zero => simpa using q0
  | succ n ih =>
    rw [Finset.sum_range_succ, hq, ih, h1, hb]
    have : (n + 1) * (n + 1 + 1) / 2 = n * (n + 1) / 2 + 1 + n := by
      have : (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (1 + n) := by ring
      rw [this, Nat.add_mul_div_left _ _ (by norm_num)]; ring
    rw [this]; push_cast; ring
end Unit
#print axioms Unit.complete_has_i
#print axioms Unit.i_complete
#print axioms Unit.times_i
#print axioms Unit.all_together
#print axioms Unit.beside_kept
