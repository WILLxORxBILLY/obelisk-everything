import R4
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
variable {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}
/-! ## 6. Any beat (step 168) -/
/-- if every bound above 1 holds in the end between others, all ratios go to 1 -/
theorem to_one {x : ℕ → M → ℝ} (ok : ∀ t, On F K (x t)) (jo : Joined F K) (nr : ∀ κ : ℝ, 1 < κ → ∃ T, ∀ t, T ≤ t → Within F K κ (x t)) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
  have near : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ κ : ℝ, 1 < κ → ∀ᶠ t in atTop, x t m ≤ κ * x t n := fun m hm n hn b κ k => by
    obtain ⟨U, h⟩ := nr κ k; exact (eventually_ge_atTop U).mono fun t ht => h t ht m hm n hn b
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
    intro m hm n hn b
    refine tendsto_order.2 ⟨fun a ha => ?_, fun c hc => ?_⟩
    · rcases le_or_lt a 0 with h | h
      · exact Eventually.of_forall fun t => lt_of_le_of_lt h (div_pos ((ok t).pos m hm) ((ok t).pos n hn))
      · filter_upwards [near n hn m hm (by rw [F.symm]; exact b) (2 / (1 + a)) (by rw [lt_div_iff₀ (by linarith)]; linarith)] with t r
        have q := (ok t).pos n hn
        rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)] at r
        rw [lt_div_iff₀ q]; nlinarith
    · filter_upwards [near m hm n hn b ((1 + c) / 2) (by linarith)] with t r
      have q := (ok t).pos n hn
      rw [div_lt_iff₀ q]; nlinarith
  intro m hm n hn
  have p := jo m hm n hn
  induction p with
  | refl => exact tendsto_const_nhds.congr fun t => (div_self ((ok t).pos m hm).ne').symm
  | @tail u w _ e ih =>
    have := (ih e.1).mul (one u e.1 w e.2.1 e.2.2)
    rw [one_mul] at this
    exact this.congr fun t => div_mul_div_cancel₀ ((ok t).pos u e.1).ne'
/-- A run of beats. In beat t the numbers become g t times what a round would make of them, up to a part δ t. The g may be any numbers above 0; the δ add up to a finite sum.
What is kept from before, the start, and luck all go into δ. -/
structure Beats (F : Frame M) (K : Finset M) (x : ℕ → M → ℝ) (g δ : ℕ → ℝ) : Prop where
  ok : ∀ t, On F K (x t)
  up : ∀ t, 0 < g t
  small : ∀ t, 0 ≤ δ t ∧ δ t ≤ 1 / 2
  near : ∀ t m, |x (t + 1) m - g t * Q F (x t) m| ≤ δ t * (g t * Q F (x t) m)
  sum : Summable δ
set_option maxHeartbeats 2000000 in
/-- **In any beat that treats all ready ones alike, every frame evens out, unless it is one pair with copies.** -/
theorem any_beat (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) {x : ℕ → M → ℝ} {g δ : ℕ → ℝ} (bt : Beats F K x g δ) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
  refine to_one bt.ok jo fun κ k1 => ?_
  have link := linked jo br
  let E : ℕ → ℝ := fun t => ∑' i, 4 * δ (i + t)
  have s4 : Summable fun i => 4 * δ i := bt.sum.mul_left 4
  have E0 : ∀ t, 0 ≤ E t := fun t => tsum_nonneg fun i => by linarith [(bt.small (i + t)).1]
  have Es : ∀ t, E t = 4 * δ t + E (t + 1) := fun t => by
    have a := tsum_eq_zero_add ((summable_nat_add_iff t).2 s4)
    show ∑' i, 4 * δ (i + t) = 4 * δ t + ∑' i, 4 * δ (i + (t + 1))
    rw [a, zero_add]; congr 1; exact tsum_congr fun i => by rw [add_right_comm, add_assoc]
  have El : Tendsto E atTop (𝓝 0) := tendsto_sum_nat_add fun i => 4 * δ i
  have ex1 : ∀ t, Real.exp (-E t) ≤ 1 := fun t => Real.exp_le_one_iff.2 (by linarith [E0 t])
  have step : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → Within F K (κ * Real.exp (-E (t + 1))) (x (t + 1)) := by
    intro κ k0 t w m hm n hn b
    have a := (w.round sh (bt.ok t) (mul_nonneg k0 (Real.exp_pos _).le)) m hm n hn b
    have p := abs_le.1 (bt.near t m); have q := abs_le.1 (bt.near t n)
    have g0 := bt.up t; obtain ⟨d0, d1⟩ := bt.small t
    have qn : 0 ≤ g t * Q F (x t) n := mul_nonneg g0.le (((bt.ok t).round sh link).nn n)
    have e : Real.exp (-E (t + 1)) = Real.exp (-E t) * Real.exp (4 * δ t) := by rw [← Real.exp_add, Es t]; congr 1; ring
    have f : 1 + δ t ≤ Real.exp (4 * δ t) * (1 - δ t) := by nlinarith [Real.add_one_le_exp (4 * δ t)]
    have c0 : 0 ≤ κ * Real.exp (-E t) := mul_nonneg k0 (Real.exp_pos _).le
    have h1 : x (t + 1) m ≤ (1 + δ t) * (g t * Q F (x t) m) := by linarith [p.2]
    have h2 : g t * Q F (x t) m ≤ κ * Real.exp (-E t) * (g t * Q F (x t) n) := by have := mul_le_mul_of_nonneg_left a g0.le; linarith
    have h3 : (1 - δ t) * (g t * Q F (x t) n) ≤ x (t + 1) n := by linarith [q.1]
    calc x (t + 1) m ≤ (1 + δ t) * (κ * Real.exp (-E t) * (g t * Q F (x t) n)) := h1.trans (mul_le_mul_of_nonneg_left h2 (by linarith))
      _ ≤ Real.exp (4 * δ t) * (1 - δ t) * (κ * Real.exp (-E t) * (g t * Q F (x t) n)) := mul_le_mul_of_nonneg_right f (mul_nonneg c0 qn)
      _ = κ * Real.exp (-E (t + 1)) * ((1 - δ t) * (g t * Q F (x t) n)) := by rw [e]; ring
      _ ≤ κ * Real.exp (-E (t + 1)) * x (t + 1) n := mul_le_mul_of_nonneg_left h3 (mul_nonneg k0 (Real.exp_pos _).le)
  have keep : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → ∀ j, Within F K (κ * Real.exp (-E (t + j))) (x (t + j)) := by
    intro κ k0 t w j; induction j with
    | zero => exact w
    | succ j ih => exact step κ k0 (t + j) ih
  have plain : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → Within F K κ (x t) := fun κ k0 t w m hm n hn b =>
    (w m hm n hn b).trans (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right k0 (ex1 t)) ((bt.ok t).nn n))
  obtain ⟨m0, m0K, br'⟩ : ∃ m0 ∈ K, True := let ⟨a, h, _⟩ := br; ⟨a, h, trivial⟩
  obtain ⟨n0, n0K, e0⟩ := link m0 m0K
  let A : Set ℝ := {κ | 0 ≤ κ ∧ ∃ t, Within F K (κ * Real.exp (-E t)) (x t)}
  have low : ∀ κ ∈ A, 1 ≤ κ := by
    rintro κ ⟨k0, t, w⟩
    have w := plain κ k0 t w
    have a := w m0 m0K n0 n0K e0; have b := w n0 n0K m0 m0K (by rw [F.symm]; exact e0)
    have p := (bt.ok t).pos m0 m0K; have q := (bt.ok t).pos n0 n0K
    by_contra c; push_neg at c; nlinarith
  let D : ℝ := ∑ p ∈ K ×ˢ K, x 0 p.1 / x 0 p.2
  have D0 : 0 ≤ D := sum_nonneg fun p _ => div_nonneg ((bt.ok 0).nn _) ((bt.ok 0).nn _)
  let κ0 : ℝ := D * Real.exp (E 0)
  have k00 : 0 ≤ κ0 := mul_nonneg D0 (Real.exp_pos _).le
  have h0 : Within F K (κ0 * Real.exp (-E 0)) (x 0) := fun m hm n hn _ => by
    have a := single_le_sum (f := fun p : M × M => x 0 p.1 / x 0 p.2) (fun p _ => div_nonneg ((bt.ok 0).nn _) ((bt.ok 0).nn _)) (mem_product.2 ⟨hm, hn⟩ : (m, n) ∈ K ×ˢ K)
    have a : x 0 m / x 0 n ≤ D := a
    rw [show κ0 * Real.exp (-E 0) = D by show D * Real.exp (E 0) * Real.exp (-E 0) = D; rw [mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]]
    exact (div_le_iff₀ ((bt.ok 0).pos n hn)).1 a
  have ne : A.Nonempty := ⟨κ0, k00, 0, h0⟩
  have bd : BddBelow A := ⟨1, low⟩
  have L1 : 1 ≤ sInf A := le_csInf ne low
  suffices sInf A = 1 by
    obtain ⟨κ', ⟨k0, t, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (by rw [this]; exact k1)
    refine ⟨t, fun u hu m hm n hn b => ?_⟩
    have := plain κ' k0 _ (keep κ' k0 t h (u - t)) m hm n hn b
    rw [Nat.add_sub_cancel' hu] at this
    exact this.trans (mul_le_mul_of_nonneg_right lt.le ((bt.ok u).nn n))
  by_contra L
  have L1 : 1 < sInf A := lt_of_le_of_ne L1 (Ne.symm L)
  set l := sInf A with hl
  have all : ∀ j, Within F K κ0 (x j) := fun j => by have := plain κ0 k00 _ (keep κ0 k00 0 h0 j); rwa [zero_add] at this
  have box : ∀ a b, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b → ∃ D : ℝ, 0 < D ∧ ∀ j, x j a ≤ D * x j b := by
    intro a b p; induction p with
    | refl => exact ⟨1, one_pos, fun j => by rw [one_mul]⟩
    | @tail u w _ e ih =>
      obtain ⟨D, D0, h⟩ := ih
      refine ⟨D * (κ0 + 1), mul_pos D0 (by linarith), fun j => (h j).trans ?_⟩
      have a := all j u e.1 w e.2.1 e.2.2
      have b := (bt.ok j).nn w
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (by linarith) D0.le
  have up : ∀ m, ∃ D : ℝ, 0 < D ∧ ∀ j, x j m ≤ D * x j m0 := fun m => by
    by_cases h : m ∈ K
    · exact box m m0 (jo m h m0 m0K)
    · exact ⟨1, one_pos, fun j => by rw [(bt.ok j).off m h, one_mul]; exact (bt.ok j).nn m0⟩
  choose C C0 hC using up
  have lam0 : ∀ j, 0 < x j m0 := fun j => (bt.ok j).pos m0 m0K
  have cp : IsCompact (Set.univ.pi fun m => Set.Icc (0 : ℝ) (C m)) := isCompact_univ_pi fun m => isCompact_Icc
  obtain ⟨z, _, φ, mono, lim⟩ := cp.tendsto_subseq (x := fun j m => x j m / x j m0) fun j => Set.mem_univ_pi.2 fun m =>
    ⟨div_nonneg ((bt.ok j).nn m) (lam0 j).le, (div_le_iff₀ (lam0 j)).2 (hC m j)⟩
  have limm : ∀ m, Tendsto (fun k => x (φ k) m / x (φ k) m0) atTop (𝓝 (z m)) := fun m => (tendsto_pi_nhds.1 lim) m
  have oz : On F K z := by
    refine ⟨fun m hm => ?_, fun m hm => ?_⟩
    · obtain ⟨E, E0, hE⟩ := box m0 m (jo m0 m0K m hm)
      refine lt_of_lt_of_le (inv_pos.2 E0) (ge_of_tendsto' (limm m) fun k => ?_)
      rw [le_div_iff₀ (lam0 _), inv_mul_le_iff₀ E0]; exact hE _
    · refine tendsto_nhds_unique (limm m) ?_
      have : (fun k => x (φ k) m / x (φ k) m0) = fun _ => 0 := by funext k; rw [(bt.ok _).off m hm, zero_div]
      rw [this]; exact tendsto_const_nhds
  have wz : Within F K l z := by
    intro m hm n hn b
    refine le_of_forall_pos_le_add fun ε e => ?_
    have zn := oz.pos n hn
    obtain ⟨κ', ⟨k0, t, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (show sInf A < l + ε / z n by rw [← hl]; linarith [div_pos e zn])
    have : z m ≤ κ' * z n := by
      refine le_of_tendsto_of_tendsto (limm m) ((limm n).const_mul κ') ?_
      filter_upwards [eventually_ge_atTop t] with k hk
      have a : t ≤ φ k := hk.trans (mono.id_le k)
      have := plain κ' k0 _ (keep κ' k0 t h (φ k - t)) m hm n hn b
      rw [Nat.add_sub_cancel' a] at this
      rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right this (lam0 _).le
    have q : κ' * z n ≤ (l + ε / z n) * z n := mul_le_mul_of_nonneg_right lt.le zn.le
    have : (l + ε / z n) * z n = l * z n + ε := by field_simp
    linarith
  have better := twelve_rounds sh jo br oz L1 wz
  have ev : ∀ᶠ κ' in 𝓝[<] l, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → (Q F)^[12] z h < κ' * (Q F)^[12] z q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have : Tendsto (fun κ' => κ' * (Q F)^[12] z q) (𝓝[<] l) (𝓝 (l * (Q F)^[12] z q)) := (tendsto_id.mul_const _).mono_left nhdsWithin_le_nhds
      exact (this.eventually (lt_mem_nhds (better h hK q qK b))).mono fun _ x _ => x
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨κ', hκ, lt, k0⟩ := (ev.and ((eventually_mem_nhdsWithin : ∀ᶠ a in 𝓝[<] l, a ∈ Set.Iio l).and ((lt_mem_nhds (by linarith : (0 : ℝ) < l)).filter_mono nhdsWithin_le_nhds : ∀ᶠ a in 𝓝[<] l, 0 < a))).exists
  -- the scale of the numbers j beats after φ k
  let σ : ℕ → ℕ → ℝ := fun k j => Nat.rec (x (φ k) m0) (fun j s => g (φ k + j) * s ^ 2) j
  have σs : ∀ k j, σ k (j + 1) = g (φ k + j) * σ k j ^ 2 := fun k j => rfl
  have σ0 : ∀ k j, 0 < σ k j := fun k j => by
    induction j with
    | zero => exact lam0 _
    | succ j ih => rw [σs]; exact mul_pos (bt.up _) (pow_pos ih 2)
  have late : ∀ j, Tendsto (fun k => φ k + j) atTop atTop := fun j => tendsto_atTop_mono (fun k => (mono.id_le k).trans (Nat.le_add_right (φ k) j)) tendsto_id
  have along : ∀ j, Tendsto (fun k => fun m => x (φ k + j) m / σ k j) atTop (𝓝 ((Q F)^[j] z)) := by
    intro j; induction j with
    | zero => exact tendsto_pi_nhds.2 fun m => limm m
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      refine tendsto_pi_nhds.2 fun m => ?_
      have a := (tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m
      have d := (bt.sum.tendsto_atTop_zero.comp (late j)).mul a
      rw [zero_mul] at d
      have gap0 : Tendsto (fun k => x (φ k + (j + 1)) m / σ k (j + 1) - Q F (fun m => x (φ k + j) m / σ k j) m) atTop (𝓝 0) := by
        refine squeeze_zero_norm (fun k => ?_) d
        have g0 := bt.up (φ k + j); have s0 := σ0 k j; have s1 : 0 < g (φ k + j) * σ k j ^ 2 := mul_pos g0 (pow_pos s0 2)
        show |x (φ k + (j + 1)) m / σ k (j + 1) - Q F (fun m => x (φ k + j) m / σ k j) m| ≤ δ (φ k + j) * Q F (fun m => x (φ k + j) m / σ k j) m
        have e : Q F (fun m => x (φ k + j) m / σ k j) m = g (φ k + j) * Q F (x (φ k + j)) m / (g (φ k + j) * σ k j ^ 2) := by
          rw [Q_scale, mul_div_mul_left _ _ g0.ne']
        rw [e, σs, ← sub_div, abs_div, abs_of_pos s1, ← mul_div_assoc]
        exact div_le_div_of_nonneg_right (bt.near (φ k + j) m) s1.le
      have := gap0.add a
      rw [zero_add] at this
      refine this.congr fun k => ?_
      show _ - _ + Q F (fun m => x (φ k + j) m / σ k j) m = _; ring
  have exl : Tendsto (fun k => Real.exp (-E (φ k + 12))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto _).comp ((El.comp (late 12)).neg)
    rwa [neg_zero, Real.exp_zero] at this
  have fin : ∀ᶠ k in atTop, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → x (φ k + 12) h ≤ κ' * Real.exp (-E (φ k + 12)) * x (φ k + 12) q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have a := (tendsto_pi_nhds.1 (along 12)) h
      have c := (exl.const_mul κ').mul ((tendsto_pi_nhds.1 (along 12)) q)
      rw [mul_one] at c
      refine (a.eventually_lt c (hκ h hK q qK b)).mono fun k hk _ => ?_
      rw [← mul_div_assoc] at hk
      exact ((div_lt_div_iff_of_pos_right (σ0 k 12)).1 hk).le
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨k, hk⟩ := fin.exists
  have : κ' ∈ A := ⟨k0.le, _, hk⟩
  exact absurd (csInf_le bd this) (not_le.2 lt)
end Rounds
