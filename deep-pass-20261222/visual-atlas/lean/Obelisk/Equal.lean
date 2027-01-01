/-
  Theorem 5 of RESULTS.md, third part: the shares become equal. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Limit

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

variable {V : Type*} [Fintype V] [AddCommGroup V] [DecidableEq V] {C : Comparison V} {M : Finset V} {hne : (pairs C M).Nonempty}
variable {b : V → ℝ} {x : ℕ → V → ℝ}

theorem K_tendsto {y : ℕ → V → ℝ} {p : V → ℝ} (h : ∀ a ∈ M, Tendsto (fun n => y n a) atTop (𝓝 (p a))) (h0 : ∀ a ∈ M, 0 < p a) :
    Tendsto (fun n => K hne (y n)) atTop (𝓝 (K hne p)) := by
  unfold K
  apply Filter.Tendsto.finset_sup'_nhds_apply hne
  intro q hq
  obtain ⟨h1, h2, _⟩ := mem_pairs.1 hq
  exact (h _ h1).div (h _ h2) (h0 _ h2).ne'

theorem Q_tendsto (hM : Closed C M) {y : ℕ → V → ℝ} {p : V → ℝ} (h : ∀ a ∈ M, Tendsto (fun n => y n a) atTop (𝓝 (p a))) :
    ∀ a ∈ M, Tendsto (fun n => Q C M (y n) a) atTop (𝓝 (Q C M p a)) := by
  intro a ha
  unfold Q
  apply tendsto_finset_sum
  intro u hu
  obtain ⟨h1, h2⟩ := mem_filter.1 hu
  exact (h u h1).mul (h _ (hM u h1 a ha h2))

/-- the limit of the largest ratio is one -/
theorem limit_is_one (hM : Closed C M) (hmix : Mixing C M) (hcon : Connected C M) (ht : Touched C M) (hb : ∀ w ∈ M, 0 ≤ b w)
    (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) : Tendsto (fun t => K hne (x t)) atTop (𝓝 1) := by
  obtain ⟨L, c, hL, hlim, hc⟩ := K_limit (hne := hne) hM ht hb hr h1
  suffices h : L = 1 by rw [← h]; exact hlim
  have pos : ∀ t, ∀ w ∈ M, 0 < x t w := fun t w hw => lt_of_lt_of_le (by positivity) (growth hM ht hb hr h1 t w hw)
  obtain ⟨q0, hq0⟩ := hne
  have hq := mem_pairs.1 hq0
  have hMne : M.Nonempty := ⟨_, hq.1⟩
  have hne : (pairs C M).Nonempty := ⟨q0, hq0⟩
  let s : ℕ → ℝ := fun t => ∑ w ∈ M, x t w
  have spos : ∀ t, 0 < s t := fun t => Finset.sum_pos (pos t) hMne
  let p : ℕ → V → ℝ := fun t v => if v ∈ M then x t v / s t else 0
  have pM : ∀ t, ∀ v ∈ M, p t v = (s t)⁻¹ * x t v := by
    intro t v hv; show (if v ∈ M then x t v / s t else 0) = _; rw [if_pos hv, div_eq_inv_mul]
  -- the shares stay away from zero
  obtain ⟨n, hn⟩ := chain_all hcon
  have hc1 : 1 ≤ c := (one_le_K (hne := hne) (pos 0)).trans (hc 0)
  have card : (0 : ℝ) < M.card := by exact_mod_cast Finset.card_pos.2 hMne
  have low : ∀ t, ∀ v ∈ M, (M.card * c ^ n)⁻¹ ≤ p t v := by
    intro t v hv
    have w : Within C M c (x t) := fun a ha d hd h => (within_K (hne := hne) (pos t) a ha d hd h).trans (mul_le_mul_of_nonneg_right (hc t) (pos t d hd).le)
    have h2 : s t ≤ M.card * c ^ n * x t v := by
      have : ∀ a ∈ M, x t a ≤ c ^ n * x t v := fun a ha => hn a ha v hv c hc1 (x t) (fun a ha => (pos t a ha).le) w
      calc s t ≤ ∑ _a ∈ M, c ^ n * x t v := Finset.sum_le_sum this
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]; ring
    rw [pM t v hv, inv_mul_eq_div, le_div_iff₀ (spos t), inv_mul_le_iff₀ (by positivity)]
    exact h2
  -- so a sequence of rounds has shares that converge to positive shares
  have cpt : IsCompact (Set.pi Set.univ (fun _ : V => Set.Icc (0 : ℝ) 1)) := isCompact_univ_pi (fun _ => isCompact_Icc)
  have inside : ∀ t, p t ∈ Set.pi Set.univ (fun _ : V => Set.Icc (0 : ℝ) 1) := by
    intro t v _
    show (if v ∈ M then x t v / s t else 0) ∈ Set.Icc (0 : ℝ) 1
    split_ifs with hv
    · exact ⟨(div_pos (pos t v hv) (spos t)).le, (div_le_one (spos t)).2 (Finset.single_le_sum (fun a ha => (pos t a ha).le) hv)⟩
    · exact ⟨le_refl _, zero_le_one⟩
  obtain ⟨g, _, φ, hφ, hg⟩ := cpt.tendsto_subseq inside
  have hgv : ∀ v, Tendsto (fun j => p (φ j) v) atTop (𝓝 (g v)) := fun v => (tendsto_pi_nhds.1 hg) v
  have gpos : ∀ v ∈ M, 0 < g v := by
    intro v hv
    have : (M.card * c ^ n)⁻¹ ≤ g v := ge_of_tendsto' (hgv v) (fun j => low (φ j) v hv)
    exact lt_of_lt_of_le (by positivity) this
  have hφt : Tendsto φ atTop atTop := hφ.tendsto_atTop
  -- the ratio of the limit is L
  have Kp : ∀ t, K hne (p t) = K hne (x t) := by
    intro t
    rw [K_congr (pM t)]
    exact K_smul (inv_pos.2 (spos t))
  have KL : K hne g = L := by
    have a := K_tendsto (hne := hne) (y := fun j => p (φ j)) (fun v _ => hgv v) gpos
    simp only [Kp] at a
    exact tendsto_nhds_unique a (hlim.comp hφt)
  -- and it is still L two rounds later
  have QQ : ∀ t, K hne (Q C M (Q C M (x t))) = K hne (Q C M (Q C M (p t))) := by
    intro t
    have e1 : ∀ a ∈ M, Q C M (p t) a = (s t)⁻¹ ^ 2 * Q C M (x t) a := by
      intro a ha
      rw [← Q_smul]; exact Q_congr hM (pM t) ha
    have e2 : ∀ a ∈ M, Q C M (Q C M (p t)) a = ((s t)⁻¹ ^ 2) ^ 2 * Q C M (Q C M (x t)) a := by
      intro a ha
      rw [← Q_smul]; exact Q_congr hM e1 ha
    rw [K_congr e2, K_smul (by have := inv_pos.2 (spos t); positivity)]
  have q1 : ∀ a ∈ M, 0 < Q C M g a := fun a ha => Q_pos hM ht gpos ha
  have q2 : ∀ a ∈ M, 0 < Q C M (Q C M g) a := fun a ha => Q_pos hM ht q1 ha
  have lim2 : Tendsto (fun j => K hne (Q C M (Q C M (p (φ j))))) atTop (𝓝 (K hne (Q C M (Q C M g)))) :=
    K_tendsto (Q_tendsto hM (Q_tendsto hM (fun v _ => hgv v))) q2
  have up : L ≤ K hne (Q C M (Q C M g)) := by
    have e := half_pow_tendsto (∑ v ∈ M, b v)
    have e1 : Tendsto (fun j => (1 + (∑ v ∈ M, b v) / 2 ^ (φ j + 1)) * (1 + (∑ v ∈ M, b v) / 2 ^ (φ j)) ^ 2 * K hne (Q C M (Q C M (p (φ j))))) atTop
        (𝓝 ((1 + 0) * (1 + 0) ^ 2 * K hne (Q C M (Q C M g)))) :=
      (((tendsto_const_nhds.add ((e.comp (tendsto_add_atTop_nat 1)).comp hφt)).mul ((tendsto_const_nhds.add (e.comp hφt)).pow 2)).mul lim2)
    have e2 : Tendsto (fun j => K hne (x (φ j + 2))) atTop (𝓝 L) := (hlim.comp (tendsto_add_atTop_nat 2)).comp hφt
    have := le_of_tendsto_of_tendsto' e2 e1 (fun j => by rw [← QQ]; exact K_two hM ht hb hr h1 (φ j))
    simpa using this
  have down : K hne (Q C M (Q C M g)) ≤ L := by
    have w0 := within_K (hne := hne) gpos
    have w1 := lemma_one hM (fun a ha => (gpos a ha).le) w0
    have w2 := lemma_one hM (fun a ha => (q1 a ha).le) w1
    rw [← KL]
    exact K_le q2 w2
  have e := le_antisymm down up
  obtain ⟨z, hz, v, hv, hzv, att⟩ := K_attained (hne := hne) q2
  rw [e] at att
  have w0 : Within C M L g := by rw [← KL]; exact within_K gpos
  exact lemma_two hM hmix gpos (by linarith) w0 q1 hz hv hzv att

/-- **Theorem 5**, for a sequence of rounds in which every meaning is present from the beginning -/
theorem shares_equal (hM : Closed C M) (hmix : Mixing C M) (hcon : Connected C M) (ht : Touched C M) (hne : (pairs C M).Nonempty) (hb : ∀ w ∈ M, 0 ≤ b w)
    (hr : IsRounds C M b x) (h1 : ∀ w ∈ M, 1 ≤ x 0 w) {v : V} (hv : v ∈ M) :
    Tendsto (fun t => x t v / ∑ w ∈ M, x t w) atTop (𝓝 (1 / M.card)) := by
  have pos : ∀ t, ∀ w ∈ M, 0 < x t w := fun t w hw => lt_of_lt_of_le (by positivity) (growth hM ht hb hr h1 t w hw)
  have card : (0 : ℝ) < M.card := by exact_mod_cast Finset.card_pos.2 ⟨v, hv⟩
  have spos : ∀ t, 0 < ∑ w ∈ M, x t w := fun t => Finset.sum_pos (pos t) ⟨v, hv⟩
  have lim := limit_is_one (hne := hne) hM hmix hcon ht hb hr h1
  obtain ⟨n, hn⟩ := chain_all hcon
  have k1 : ∀ t, 1 ≤ K hne (x t) := fun t => one_le_K (pos t)
  have hi : ∀ t, x t v / ∑ w ∈ M, x t w ≤ K hne (x t) ^ n / M.card := by
    intro t
    have : ∀ a ∈ M, x t v ≤ K hne (x t) ^ n * x t a := fun a ha => hn v hv a ha _ (k1 t) (x t) (fun a ha => (pos t a ha).le) (within_K (pos t))
    have h2 : M.card * x t v ≤ K hne (x t) ^ n * ∑ w ∈ M, x t w := by
      rw [Finset.mul_sum]
      calc (M.card : ℝ) * x t v = ∑ _a ∈ M, x t v := by rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ _ := Finset.sum_le_sum this
    rw [div_le_div_iff₀ (spos t) card]
    linarith
  have lo : ∀ t, 1 / (M.card * K hne (x t) ^ n) ≤ x t v / ∑ w ∈ M, x t w := by
    intro t
    have kp : 0 < K hne (x t) ^ n := pow_pos (by linarith [k1 t]) n
    have : ∀ a ∈ M, x t a ≤ K hne (x t) ^ n * x t v := fun a ha => hn a ha v hv _ (k1 t) (x t) (fun a ha => (pos t a ha).le) (within_K (pos t))
    have h2 : ∑ w ∈ M, x t w ≤ M.card * K hne (x t) ^ n * x t v := by
      calc ∑ w ∈ M, x t w ≤ ∑ _a ∈ M, K hne (x t) ^ n * x t v := Finset.sum_le_sum this
        _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]; ring
    rw [div_le_div_iff₀ (by positivity) (spos t)]
    linarith
  have p := lim.pow n
  rw [one_pow] at p
  have l1 : Tendsto (fun t => K hne (x t) ^ n / (M.card : ℝ)) atTop (𝓝 (1 / M.card)) := p.div_const _
  have l2 : Tendsto (fun t => 1 / ((M.card : ℝ) * K hne (x t) ^ n)) atTop (𝓝 (1 / M.card)) := by
    have h := (p.const_mul (M.card : ℝ)).inv₀ (by simpa using card.ne')
    rw [mul_one] at h
    simp only [one_div]
    exact h
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le l2 l1 lo hi

end Obelisk
