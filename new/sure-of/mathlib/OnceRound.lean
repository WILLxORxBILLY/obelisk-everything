import EveryRound
/-! # Each two compared once, in step: the shares go to even as well

Agent-written, Jan 1, 2027 (Lincoln session, round 54). Lean 4.15.0, Mathlib v4.15.0. No `sorry`. On step 162 (`EveryRound.lean`, the Maldacena session's).
Step 162 is for both orders, [u, v] and [v, u], and starts in whole numbers. If each two are compared once, a round makes half as many: new = start + Q / 2. Half of these numbers run as in step 162, from half the start. So the proof has to hold for starts that are not whole.
1. `as_near_from`, `even_out_from`, `shares_from`: step 162 for any start that is not below 0, if at some time there is at least 1 of each kind. (Needed: from a small start the numbers may come to rest.) The text of these proofs is step 162's, with the start real.
2. `once_even_out`, `once_shares`: each two once, from any start in whole numbers: in every frame that hangs together and is not one pair with copies, the ratio of any two kinds goes to 1, and each share to 1 / (number of kinds). -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}
/-- rounds from a real start -/
def R (F : Frame M) (s : M → ℝ) : ℕ → M → ℝ
  | 0 => s
  | t + 1 => fun m => s m + Q F (R F s t) m
theorem R_succ {s : M → ℝ} (t : ℕ) (m : M) : R F s (t + 1) m = s m + Q F (R F s t) m := rfl
/-- a start on K, not below 0, and after T rounds there is at least 1 of each kind -/
structure From (F : Frame M) (s : M → ℝ) (K : Finset M) (T : ℕ) : Prop where
  shut : Shut F K
  s0 : ∀ m, 0 ≤ s m
  off : ∀ m, m ∉ K → s m = 0
  all : ∀ m ∈ K, 1 ≤ R F s T m
theorem Q_nn {x : M → ℝ} (h : ∀ m, 0 ≤ x m) (m : M) : 0 ≤ Q F x m := sum_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (h _) (h _), le_rfl]
theorem Q_le {x y : M → ℝ} (h : ∀ m, 0 ≤ x m) (le : ∀ m, x m ≤ y m) (m : M) : Q F x m ≤ Q F y m := sum_le_sum fun n _ => by
  split_ifs; exacts [mul_le_mul (le _) (le _) (h _) ((h _).trans (le _)), le_rfl]
theorem Q_off (sh : Shut F K) {x : M → ℝ} (off : ∀ m, m ∉ K → x m = 0) {m : M} (h : m ∉ K) : Q F x m = 0 := sum_eq_zero fun n _ => by
  split_ifs with b
  · by_cases a : n ∈ K
    · by_cases c : m + n ∈ K
      · exact absurd (by have := sh _ c n a (by rw [B_add' F, F.self, add_zero]; exact b); rwa [back' F] at this) h
      · rw [off _ c, mul_zero]
    · rw [off n a, zero_mul]
  · rfl
variable {s : M → ℝ} {T : ℕ}
theorem R_nn (s0 : ∀ m, 0 ≤ s m) : ∀ t m, 0 ≤ R F s t m
  | 0, m => s0 m
  | t + 1, m => add_nonneg (s0 m) (Q_nn (R_nn s0 t) m)
theorem R_mono (s0 : ∀ m, 0 ≤ s m) : ∀ t m, R F s t m ≤ R F s (t + 1) m
  | 0, m => le_add_of_nonneg_right (Q_nn s0 m)
  | t + 1, m => add_le_add_left (Q_le (R_nn s0 t) (R_mono s0 t) m) _
theorem R_mono' (s0 : ∀ m, 0 ≤ s m) {t t' : ℕ} (h : t ≤ t') (m : M) : R F s t m ≤ R F s t' m := monotone_nat_of_le_succ (f := fun t => R F s t m) (fun t => R_mono s0 t m) h
theorem R_off (fr : From F s K T) : ∀ t m, m ∉ K → R F s t m = 0
  | 0, m, h => fr.off m h
  | t + 1, m, h => by rw [R_succ, fr.off m h, zero_add]; exact Q_off fr.shut (R_off fr t) h
theorem R_one (fr : From F s K T) {t : ℕ} (h : T ≤ t) : ∀ m ∈ K, 1 ≤ R F s t m := fun m hm => (fr.all m hm).trans (R_mono' fr.s0 h m)
theorem R_on (fr : From F s K T) {t : ℕ} (h : T ≤ t) : On F K (R F s t) := ⟨fun m hm => lt_of_lt_of_le one_pos (R_one fr h m hm), R_off fr t⟩
/-- the numbers grow without end -/
theorem R_grow (fr : From F s K T) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) : ∀ j : ℕ, ∀ m ∈ K, (j : ℝ) + 1 ≤ R F s (T + j) m
  | 0, m, hm => by have := R_one fr (le_refl T) m hm; simpa using this
  | j + 1, m, hm => by
    obtain ⟨n, nK, h⟩ := link m hm
    have o := R_on fr (Nat.le_add_right T j)
    have a := R_grow fr link j n nK
    have b := R_grow fr link j _ (fr.shut m hm n nK h)
    have t := single_le_sum (f := fun k => if F.B m k = 1 ∧ F.B n k = 0 then R F s (T + j) k * R F s (T + j) (m + k) else 0) (fun k _ => by dsimp only; split_ifs; exacts [mul_nonneg (o.nn _) (o.nn _), le_rfl]) (mem_univ n)
    have t : (if F.B m n = 1 ∧ F.B n n = 0 then R F s (T + j) n * R F s (T + j) (m + n) else 0) ≤ _ := t
    rw [if_pos ⟨h, F.self n⟩] at t
    rw [← add_assoc, R_succ, half (by rw [F.symm]; exact h : F.B n m = 1)]
    have s0 : (0 : ℝ) ≤ s m := fr.s0 m
    have j0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    push_cast; nlinarith
/-- **The worst pair becomes as good as one likes.** -/
theorem as_near_from (fr : From F s K T) (jo : Joined F K) (br : Breaks F K) (k1 : 1 < κ) : ∃ U, ∀ t, U ≤ t → Within F K κ (R F s t) := by
  have sh := fr.shut
  have link := linked jo br
  let C : ℝ := ∑ m, (s m : ℝ)
  have s0 : ∀ m, (0 : ℝ) ≤ s m := fun m => fr.s0 m
  have c0 : 0 ≤ C := sum_nonneg fun m _ => s0 m
  have sC : ∀ m, (s m : ℝ) ≤ C := fun m => single_le_sum (f := fun m => (s m : ℝ)) (fun m _ => s0 m) (mem_univ m)
  have keep : ∀ κ, 0 ≤ κ → ∀ t, T ≤ t → Slack F K C κ (R F s t) → ∀ j, Slack F K C κ (R F s (t + j)) := by
    intro κ k0 t ht h j; induction j with
    | zero => exact h
    | succ j ih =>
      have := ih.next sh (R_on fr (by omega)) (R_one fr (by omega)) c0 k0 s0 sC
      have e : R F s (t + (j + 1)) = fun m => s m + Q F (R F s (t + j)) m := by funext m; rw [← add_assoc, R_succ]
      rw [e]; exact this
  obtain ⟨m0, m0K, br'⟩ : ∃ m0 ∈ K, True := let ⟨a, h, _⟩ := br; ⟨a, h, trivial⟩
  obtain ⟨n0, n0K, e0⟩ := link m0 m0K
  let A : Set ℝ := {κ | 0 ≤ κ ∧ ∃ t, T ≤ t ∧ Slack F K C κ (R F s t)}
  have low : ∀ κ ∈ A, 1 ≤ κ := by
    rintro κ ⟨_, t, ht, h⟩
    have a := h m0 m0K n0 n0K e0; have b := h n0 n0K m0 m0K (by rw [F.symm]; exact e0)
    have p := R_one fr ht m0 m0K; have q := R_one fr ht n0 n0K
    by_contra c; push_neg at c; nlinarith
  -- some bound holds from T on
  let κ0 : ℝ := ∑ m, R F s T m + C
  have oT := R_on fr (le_refl T)
  have k00 : 0 ≤ κ0 := add_nonneg (sum_nonneg fun m _ => oT.nn m) c0
  have h0 : Slack F K C κ0 (R F s T) := fun m _ n nK _ => by
    have a := single_le_sum (f := fun m => R F s T m) (fun m _ => oT.nn m) (mem_univ m)
    have a : R F s T m ≤ ∑ m, R F s T m := a
    have b := R_one fr (le_refl T) n nK
    have : κ0 * 1 ≤ κ0 * R F s T n := mul_le_mul_of_nonneg_left b k00
    show R F s T m + C ≤ _; have e : κ0 = ∑ m, R F s T m + C := rfl
    linarith
  have ne : A.Nonempty := ⟨κ0, k00, T, le_rfl, h0⟩
  have bd : BddBelow A := ⟨1, low⟩
  have L1 : 1 ≤ sInf A := le_csInf ne low
  -- it is enough that the best bound is 1
  suffices sInf A = 1 by
    obtain ⟨κ', ⟨k0, t, ht, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (by rw [this]; exact k1)
    refine ⟨t, fun u hu m hm n hn b => ?_⟩
    have := (keep κ' k0 t ht h (u - t)).within c0 m hm n hn b
    rw [Nat.add_sub_cancel' hu] at this
    exact this.trans (mul_le_mul_of_nonneg_right lt.le ((R_on fr (ht.trans hu)).nn n))
  by_contra L
  have L1 : 1 < sInf A := lt_of_le_of_ne L1 (Ne.symm L)
  set l := sInf A with hl
  -- numbers measured against m0 stay in a box
  have box : ∀ a b, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b → ∃ D : ℝ, 0 < D ∧ ∀ j, R F s (T + j) a ≤ D * R F s (T + j) b := by
    intro a b p; induction p with
    | refl => exact ⟨1, one_pos, fun j => by rw [one_mul]⟩
    | @tail u w _ e ih =>
      obtain ⟨D, D0, h⟩ := ih
      refine ⟨D * (κ0 + 1), mul_pos D0 (by linarith), fun j => (h j).trans ?_⟩
      have a := (keep κ0 k00 T le_rfl h0 j).within c0 u e.1 w e.2.1 e.2.2
      have b := (R_on fr (Nat.le_add_right T j)).nn w
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (by linarith) D0.le
  have up : ∀ m, ∃ D : ℝ, 0 < D ∧ ∀ j, R F s (T + j) m ≤ D * R F s (T + j) m0 := fun m => by
    by_cases h : m ∈ K
    · exact box m m0 (jo m h m0 m0K)
    · exact ⟨1, one_pos, fun j => by rw [(R_on fr (Nat.le_add_right T j)).off m h, one_mul]; exact (R_on fr (Nat.le_add_right T j)).nn m0⟩
  choose D D0 hD using up
  let lam : ℕ → ℝ := fun j => R F s (T + j) m0
  have lam1 : ∀ j : ℕ, (j : ℝ) + 1 ≤ lam j := fun j => R_grow fr link j m0 m0K
  have lam0 : ∀ j, 0 < lam j := fun j => lt_of_lt_of_le (by positivity) (lam1 j)
  let y : ℕ → M → ℝ := fun j m => R F s (T + j) m / lam j
  have cp : IsCompact (Set.univ.pi fun m => Set.Icc (0 : ℝ) (D m)) := isCompact_univ_pi fun m => isCompact_Icc
  obtain ⟨z, _, φ, mono, lim⟩ := cp.tendsto_subseq (x := y) fun j => Set.mem_univ_pi.2 fun m =>
    ⟨div_nonneg ((R_on fr (Nat.le_add_right T j)).nn m) (lam0 j).le, (div_le_iff₀ (lam0 j)).2 (hD m j)⟩
  have limm : ∀ m, Tendsto (fun k => R F s (T + φ k) m / lam (φ k)) atTop (𝓝 (z m)) := fun m => (tendsto_pi_nhds.1 lim) m
  have oz : On F K z := by
    refine ⟨fun m hm => ?_, fun m hm => ?_⟩
    · obtain ⟨E, E0, hE⟩ := box m0 m (jo m0 m0K m hm)
      refine lt_of_lt_of_le (inv_pos.2 E0) (ge_of_tendsto' (limm m) fun k => ?_)
      rw [le_div_iff₀ (lam0 _), inv_mul_le_iff₀ E0]; exact hE _
    · refine tendsto_nhds_unique (limm m) ?_
      have : (fun k => R F s (T + φ k) m / lam (φ k)) = fun _ => 0 := by funext k; rw [(R_on fr (Nat.le_add_right T _)).off m hm, zero_div]
      rw [this]; exact tendsto_const_nhds
  have wz : Within F K l z := by
    intro m hm n hn b
    refine le_of_forall_pos_le_add fun ε e => ?_
    have zn := oz.pos n hn
    obtain ⟨κ', ⟨k0, t, ht, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (show sInf A < l + ε / z n by rw [← hl]; linarith [div_pos e zn])
    have : z m ≤ κ' * z n := by
      refine le_of_tendsto_of_tendsto (limm m) ((limm n).const_mul κ') ?_
      filter_upwards [eventually_ge_atTop t] with k hk
      have a : t ≤ T + φ k := by have := mono.id_le k; simp only [id] at this; omega
      have := (keep κ' k0 t ht h (T + φ k - t)).within c0 m hm n hn b
      rw [Nat.add_sub_cancel' a] at this
      rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right this (lam0 _).le
    have q : κ' * z n ≤ (l + ε / z n) * z n := mul_le_mul_of_nonneg_right lt.le zn.le
    have : (l + ε / z n) * z n = l * z n + ε := by field_simp
    linarith
  -- after twelve more rounds the limit is strictly better than l
  have better := twelve_rounds sh jo br oz L1 wz
  have ev : ∀ᶠ κ' in 𝓝[<] l, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → (Q F)^[12] z h < κ' * (Q F)^[12] z q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have : Tendsto (fun κ' => κ' * (Q F)^[12] z q) (𝓝[<] l) (𝓝 (l * (Q F)^[12] z q)) := (tendsto_id.mul_const _).mono_left nhdsWithin_le_nhds
      exact (this.eventually (lt_mem_nhds (better h hK q qK b))).mono fun _ x _ => x
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨κ', hκ, lt, k0⟩ := (ev.and ((eventually_mem_nhdsWithin : ∀ᶠ a in 𝓝[<] l, a ∈ Set.Iio l).and ((lt_mem_nhds (by linarith : (0 : ℝ) < l)).filter_mono nhdsWithin_le_nhds : ∀ᶠ a in 𝓝[<] l, 0 < a))).exists
  have lamk : ∀ k : ℕ, (k : ℝ) ≤ lam (φ k) := fun k => by
    have a := lam1 (φ k); have b := mono.id_le k; simp only [id] at b
    have : (k : ℝ) ≤ φ k := by exact_mod_cast b
    linarith
  have lamT : Tendsto (fun k => lam (φ k)) atTop atTop := tendsto_atTop_mono lamk tendsto_natCast_atTop_atTop
  have small : ∀ (c : ℝ) (j : ℕ), Tendsto (fun k => c / lam (φ k) ^ 2 ^ j) atTop (𝓝 0) := fun c j => tendsto_const_nhds.div_atTop ((tendsto_pow_atTop (by positivity)).comp lamT)
  have along : ∀ j, Tendsto (fun k => fun m => R F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) atTop (𝓝 ((Q F)^[j] z)) := by
    intro j; induction j with
    | zero => refine tendsto_pi_nhds.2 fun m => ?_; simpa using limm m
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      refine tendsto_pi_nhds.2 fun m => ?_
      have a := ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m).const_add 0
      have b := (small (s m) (j + 1)).add ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m)
      rw [zero_add] at b
      refine b.congr fun k => ?_
      show (s m : ℝ) / _ + Q F (fun m => R F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) m = R F s (T + φ k + (j + 1)) m / _
      rw [Q_scale, ← pow_mul, ← pow_succ, ← add_div, ← add_assoc, R_succ]
  have fin : ∀ᶠ k in atTop, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → R F s (T + φ k + 12) h + C ≤ κ' * R F s (T + φ k + 12) q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have a := ((tendsto_pi_nhds.1 (along 12)) h).add (small C 12)
      have c := ((tendsto_pi_nhds.1 (along 12)) q).const_mul κ'
      rw [add_zero] at a
      refine (a.eventually_lt c (hκ h hK q qK b)).mono fun k hk _ => ?_
      rw [← add_div, ← mul_div_assoc] at hk
      exact ((div_lt_div_iff_of_pos_right (pow_pos (lam0 _) _)).1 hk).le
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨k, hk⟩ := fin.exists
  have : κ' ∈ A := ⟨k0.le, _, by omega, hk⟩
  exact absurd (csInf_le bd this) (not_le.2 lt)
/-- **In rounds every frame evens out, from every start, unless it is one pair with copies.** -/
theorem even_out_from (fr : From F s K T) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => R F s t m / R F s t n) atTop (𝓝 1) := by
  have pos : ∀ m ∈ K, ∀ᶠ t in atTop, 0 < R F s t m := fun m hm => (eventually_ge_atTop T).mono fun t ht => (R_on fr ht).pos m hm
  have near : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ κ : ℝ, 1 < κ → ∀ᶠ t in atTop, R F s t m ≤ κ * R F s t n := fun m hm n hn b κ k => by
    obtain ⟨U, h⟩ := as_near_from fr jo br k; exact (eventually_ge_atTop U).mono fun t ht => h t ht m hm n hn b
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → Tendsto (fun t => R F s t m / R F s t n) atTop (𝓝 1) := by
    intro m hm n hn b
    refine tendsto_order.2 ⟨fun a ha => ?_, fun c hc => ?_⟩
    · rcases le_or_lt a 0 with h | h
      · filter_upwards [pos m hm, pos n hn] with t p q; exact lt_of_le_of_lt h (div_pos p q)
      · filter_upwards [pos m hm, pos n hn, near n hn m hm (by rw [F.symm]; exact b) (2 / (1 + a)) (by rw [lt_div_iff₀ (by linarith)]; linarith)] with t p q r
        rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)] at r
        rw [lt_div_iff₀ q]; nlinarith
    · filter_upwards [pos n hn, near m hm n hn b ((1 + c) / 2) (by linarith)] with t q r
      rw [div_lt_iff₀ q]; nlinarith
  intro m hm n hn
  have p := jo m hm n hn
  induction p with
  | refl => exact tendsto_const_nhds.congr' ((pos m hm).mono fun t p => (div_self p.ne').symm)
  | @tail u w _ e ih =>
    have := (ih e.1).mul (one u e.1 w e.2.1 e.2.2)
    rw [one_mul] at this
    exact this.congr' ((pos u e.1).mono fun t p => div_mul_div_cancel₀ p.ne')
/-- so each kind has the share 1/|K| in the end -/
theorem shares_from (fr : From F s K T) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, Tendsto (fun t => R F s t m / ∑ n ∈ K, R F s t n) atTop (𝓝 (1 / K.card)) := by
  intro m hm
  have a := tendsto_finset_sum K fun n hn => even_out_from fr jo br n hn m hm
  rw [sum_const, nsmul_eq_mul, mul_one] at a
  have c : (K.card : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (card_ne_zero_of_mem hm)
  refine (a.inv₀ c).congr (fun t => ?_) |>.trans (by rw [one_div])
  rw [← sum_div, inv_div]

/-! ## Each two once -/
/-- the numbers after t rounds: the start, and one new thing for each two others there were before, whoever goes first. Q counts each two twice. -/
noncomputable def O (F : Frame M) (s : M → ℕ) : ℕ → M → ℝ
  | 0 => fun m => s m
  | t + 1 => fun m => s m + Q F (O F s t) m / 2
theorem O_is (s : M → ℕ) : ∀ t m, O F s t m = 2 * R F (fun m => (s m : ℝ) / 2) t m
  | 0, m => by show (s m : ℝ) = 2 * (s m / 2); ring
  | t + 1, m => by
    have e : O F s t = fun m => 2 * R F (fun m => (s m : ℝ) / 2) t m := funext (O_is s t)
    have q : Q F (fun m => 2 * R F (fun m => (s m : ℝ) / 2) t m) m = 4 * Q F (R F (fun m => (s m : ℝ) / 2) t) m := by
      unfold Q; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
    show (s m : ℝ) + Q F (O F s t) m / 2 = 2 * (s m / 2 + Q F _ m); rw [e, q]; ring
theorem O_nn (s : M → ℕ) (t : ℕ) (m : M) : 0 ≤ O F s t m := by rw [O_is]; exact mul_nonneg (by norm_num) (R_nn (fun m => by positivity) t m)
theorem O_mono' (s : M → ℕ) {t t' : ℕ} (h : t ≤ t') (m : M) : O F s t m ≤ O F s t' m := by rw [O_is, O_is]; exact mul_le_mul_of_nonneg_left (R_mono' (fun m => by positivity) h m) (by norm_num)
/-- two others, at least 1 of each: at least 1 of what they make -/
theorem O_makes (s : M → ℕ) {t : ℕ} {a b : M} (ab : F.B a b = 1) (ha : 1 ≤ O F s t a) (hb : 1 ≤ O F s t b) : 1 ≤ O F s (t + 1) (a + b) := by
  have h := half (F := F) (s := b) (m := a + b) (by rw [F.add, F.self, add_zero, F.symm]; exact ab) (O F s t)
  have t1 := single_le_sum (f := fun n => if F.B (a + b) n = 1 ∧ F.B b n = 0 then O F s t n * O F s t (a + b + n) else 0) (fun n _ => by dsimp only; split_ifs; exacts [mul_nonneg (O_nn s t _) (O_nn s t _), le_rfl]) (mem_univ b)
  have t1 : (if F.B (a + b) b = 1 ∧ F.B b b = 0 then O F s t b * O F s t (a + b + b) else 0) ≤ _ := t1
  rw [if_pos ⟨by rw [B_add' F, F.self, add_zero]; exact ab, F.self b⟩, back' F] at t1
  show 1 ≤ (s (a + b) : ℝ) + Q F (O F s t) (a + b) / 2
  have s0 : (0 : ℝ) ≤ s (a + b) := Nat.cast_nonneg _
  rw [h]; nlinarith
theorem O_all {s : M → ℕ} (md : Made F s K) : ∃ T, ∀ m ∈ K, 1 ≤ O F s T m := by
  classical
  have : K ⊆ univ.filter fun m => ∃ t, 1 ≤ O F s t m := by
    refine md.least _ (fun a ha b hb h => ?_) fun m h => mem_filter.2 ⟨mem_univ _, 0, by show (1 : ℝ) ≤ s m; exact_mod_cast Nat.pos_of_ne_zero h⟩
    obtain ⟨t, ht⟩ := (mem_filter.1 ha).2; obtain ⟨u, hu⟩ := (mem_filter.1 hb).2
    exact mem_filter.2 ⟨mem_univ _, max t u + 1, O_makes s h (ht.trans (O_mono' s (le_max_left _ _) _)) (hu.trans (O_mono' s (le_max_right _ _) _))⟩
  have f : ∀ m ∈ K, ∃ t, 1 ≤ O F s t m := fun m h => (mem_filter.1 (this h)).2
  choose! g hg using f
  exact ⟨K.sup g, fun m h => (hg m h).trans (O_mono' s (le_sup h) m)⟩
/-- where silence breaks, each kind has four others at least, so after one more round there are two of each -/
theorem O_two {s : M → ℕ} (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∃ T, ∀ m ∈ K, 2 ≤ O F s T m := by
  obtain ⟨T, all⟩ := O_all md
  refine ⟨T + 1, fun m hm => ?_⟩
  obtain ⟨a, aK, b, bK, c, cK, am, bm, _, ab, bc, ac⟩ := breaks_everywhere md.shut jo br m hm
  have ma : F.B m a = 1 := by rw [F.symm]; exact am
  have mb : F.B m b = 1 := by rw [F.symm]; exact bm
  have ne : a ≠ b := fun e => by rw [e, bc] at ac; exact no1 rfl ac
  let g : M → ℝ := fun n => if F.B m n = 1 ∧ F.B a n = 0 then O F s T n * O F s T (m + n) else 0
  have g0 : ∀ n ∈ (univ : Finset M), 0 ≤ g n := fun n _ => by show 0 ≤ ite _ _ _; split_ifs; exacts [mul_nonneg (O_nn s T _) (O_nn s T _), le_rfl]
  have two := sum_le_sum_of_subset_of_nonneg (subset_univ ({a, b} : Finset M)) fun n h _ => g0 n h
  rw [sum_pair ne] at two
  have ga : 1 ≤ g a := by
    show 1 ≤ ite _ _ _; rw [if_pos ⟨ma, F.self a⟩]
    have p := all a aK; have q := all _ (md.shut m hm a aK ma); nlinarith
  have gb : 1 ≤ g b := by
    show 1 ≤ ite _ _ _; rw [if_pos ⟨mb, ab⟩]
    have p := all b bK; have q := all _ (md.shut m hm b bK mb); nlinarith
  show 2 ≤ (s m : ℝ) + Q F (O F s T) m / 2
  have s0 : (0 : ℝ) ≤ s m := Nat.cast_nonneg _
  rw [half am]; linarith
theorem once_from {s : M → ℕ} (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∃ T, From F (fun m => (s m : ℝ) / 2) K T := by
  obtain ⟨T, h⟩ := O_two md jo br
  exact ⟨T, md.shut, fun m => by positivity, fun m hm => by
    have : s m = 0 := by by_contra c; exact hm (md.start m c)
    simp [this], fun m hm => by have := h m hm; rw [O_is] at this; linarith⟩
/-- **Each two once: the kinds even out,** in every frame that hangs together and is not one pair with copies. -/
theorem once_even_out {s : M → ℕ} (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => O F s t m / O F s t n) atTop (𝓝 1) := by
  obtain ⟨T, fr⟩ := once_from md jo br
  intro m hm n hn
  refine (even_out_from fr jo br m hm n hn).congr fun t => ?_
  rw [O_is, O_is, mul_div_mul_left _ _ (by norm_num : (2 : ℝ) ≠ 0)]
/-- **and each share goes to 1 / (number of kinds).** -/
theorem once_shares {s : M → ℕ} (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, Tendsto (fun t => O F s t m / ∑ n ∈ K, O F s t n) atTop (𝓝 (1 / K.card)) := by
  obtain ⟨T, fr⟩ := once_from md jo br
  intro m hm
  refine (shares_from fr jo br m hm).congr fun t => ?_
  simp_rw [O_is]; rw [← mul_sum, mul_div_mul_left _ _ (by norm_num : (2 : ℝ) ≠ 0)]
end Rounds
#print axioms Rounds.even_out_from
#print axioms Rounds.shares_from
#print axioms Rounds.once_even_out
#print axioms Rounds.once_shares
