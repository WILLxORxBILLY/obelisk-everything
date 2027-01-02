import R2
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
variable {F : Frame M} {K : Finset M} {x : M → ℝ} {κ : ℝ}
/-- the numbers after t rounds: the start, and one new thing for each ordered pair of others there were before -/
def run (F : Frame M) (s : M → ℕ) : ℕ → M → ℕ
  | 0 => s
  | t + 1 => fun m => s m + ∑ n, if F.B m n = 1 then run F s t n * run F s t (m + n) else 0
/-- K is what can be made from the start s: shut, with the start in it, and the least such -/
structure Made (F : Frame M) (s : M → ℕ) (K : Finset M) : Prop where
  shut : Shut F K
  start : ∀ m, s m ≠ 0 → m ∈ K
  least : ∀ P : Finset M, Shut F P → (∀ m, s m ≠ 0 → m ∈ P) → K ⊆ P
variable {s : M → ℕ}
/-- the numbers as reals -/
def X (F : Frame M) (s : M → ℕ) (t : ℕ) (m : M) : ℝ := (run F s t m : ℝ)
theorem X_succ (t : ℕ) (m : M) : X F s (t + 1) m = s m + Q F (X F s t) m := by
  unfold X Q; simp only [run]; push_cast; congr 1
theorem run_off (md : Made F s K) : ∀ t m, m ∉ K → run F s t m = 0
  | 0, m, h => by by_contra c; exact h (md.start m c)
  | t + 1, m, h => by
    show s m + _ = 0
    have e : s m = 0 := by by_contra c; exact h (md.start m c)
    rw [e, zero_add]
    refine sum_eq_zero fun n _ => ?_
    split_ifs with b
    · by_cases a : n ∈ K
      · by_cases c : m + n ∈ K
        · exact absurd (by have := md.shut _ c n a (by rw [B_add' F, F.self, add_zero]; exact b); rwa [back' F] at this) h
        · rw [run_off md t _ c, mul_zero]
      · rw [run_off md t n a, zero_mul]
    · rfl
theorem run_mono : ∀ t m, run F s t m ≤ run F s (t + 1) m
  | 0, m => Nat.le_add_right _ _
  | t + 1, m => by
    show s m + _ ≤ s m + _
    refine Nat.add_le_add_left (sum_le_sum fun n _ => ?_) _
    split_ifs
    · exact Nat.mul_le_mul (run_mono t n) (run_mono t _)
    · exact le_rfl
theorem run_mono' {t t' : ℕ} (h : t ≤ t') (m : M) : run F s t m ≤ run F s t' m := monotone_nat_of_le_succ (f := fun t => run F s t m) (fun t => run_mono t m) h
/-- all that can be made is there after finitely many rounds -/
theorem all_there (md : Made F s K) : ∃ T, ∀ m ∈ K, 0 < run F s T m := by
  classical
  have : K ⊆ univ.filter fun m => ∃ t, 0 < run F s t m := by
    refine md.least _ (fun a ha b hb h => ?_) fun m h => mem_filter.2 ⟨mem_univ _, 0, Nat.pos_of_ne_zero h⟩
    obtain ⟨t, ht⟩ := (mem_filter.1 ha).2; obtain ⟨u, hu⟩ := (mem_filter.1 hb).2
    refine mem_filter.2 ⟨mem_univ _, max t u + 1, ?_⟩
    show 0 < s (a + b) + _
    refine Nat.add_pos_right _ (sum_pos' (fun _ _ => Nat.zero_le _) ⟨a, mem_univ _, ?_⟩)
    rw [if_pos (by rw [B_add' F, F.self, zero_add, F.symm]; exact h), show a + b + a = b by rw [add_comm a b]; exact back' F b a]
    exact Nat.mul_pos (lt_of_lt_of_le ht (run_mono' (le_max_left _ _) _)) (lt_of_lt_of_le hu (run_mono' (le_max_right _ _) _))
  have f : ∀ m ∈ K, ∃ t, 0 < run F s t m := fun m h => (mem_filter.1 (this h)).2
  choose! g hg using f
  exact ⟨K.sup g, fun m h => lt_of_lt_of_le (hg m h) (run_mono' (le_sup h) m)⟩
/-- with a head start C -/
def Slack (F : Frame M) (K : Finset M) (C κ : ℝ) (x : M → ℝ) : Prop := ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → x m + C ≤ κ * x n
theorem Slack.within {C : ℝ} (c0 : 0 ≤ C) (h : Slack F K C κ x) : Within F K κ x := fun m hm n hn b => by have := h m hm n hn b; linarith
/-- A head start as large as the start itself is never lost. -/
theorem Slack.next (sh : Shut F K) (o : On F K x) (one : ∀ m ∈ K, 1 ≤ x m) {C : ℝ} (c0 : 0 ≤ C) (k0 : 0 ≤ κ) {s : M → ℝ} (s0 : ∀ m, 0 ≤ s m) (sC : ∀ m, s m ≤ C) (h : Slack F K C κ x) :
    Slack F K C κ fun m => s m + Q F x m := by
  intro a aK b bK ab
  have g := gap ab x κ
  have cK := sh a aK b bK ab
  have t := single_le_sum (f := fun n => if F.B a n = 1 ∧ F.B b n = 1 then x n * (κ * x (b + n) - x (a + n)) else 0) (fun n _ => part_nonneg sh o (h.within c0) k0 aK bK ab n) (mem_univ (a + b))
  have t : (if F.B a (a + b) = 1 ∧ F.B b (a + b) = 1 then x (a + b) * (κ * x (b + (a + b)) - x (a + (a + b))) else 0) ≤ _ := t
  rw [if_pos ⟨by rw [F.add, F.self, zero_add]; exact ab, by rw [F.add, F.self, add_zero, F.symm]; exact ab⟩, back F, show b + (a + b) = a by rw [add_comm a b]; exact back F b a] at t
  have u := h b bK a aK (by rw [F.symm]; exact ab)
  have v : C ≤ x (a + b) * (κ * x a - x b) := by nlinarith [one _ cK]
  have w := mul_nonneg k0 (s0 b)
  show s a + Q F x a + C ≤ κ * (s b + Q F x b)
  linarith [sC a]
theorem X_on (md : Made F s K) {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) {t : ℕ} (h : T ≤ t) : On F K (X F s t) :=
  ⟨fun m hm => Nat.cast_pos.2 (lt_of_lt_of_le (all m hm) (run_mono' h m)), fun m hm => by unfold X; rw [run_off md t m hm]; exact Nat.cast_zero⟩
theorem X_one {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) {t : ℕ} (h : T ≤ t) : ∀ m ∈ K, 1 ≤ X F s t m := fun m hm => by
  have := lt_of_lt_of_le (all m hm) (run_mono' h m); unfold X; exact_mod_cast this
/-- the numbers grow without end -/
theorem X_grow (md : Made F s K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) : ∀ j : ℕ, ∀ m ∈ K, (j : ℝ) + 1 ≤ X F s (T + j) m
  | 0, m, hm => by have := X_one (F := F) all (le_refl T) m hm; simpa using this
  | j + 1, m, hm => by
    obtain ⟨n, nK, h⟩ := link m hm
    have o := X_on md all (Nat.le_add_right T j)
    have a := X_grow md link all j n nK
    have b := X_grow md link all j _ (md.shut m hm n nK h)
    have t := single_le_sum (f := fun k => if F.B m k = 1 ∧ F.B n k = 0 then X F s (T + j) k * X F s (T + j) (m + k) else 0) (fun k _ => by dsimp only; split_ifs; exacts [mul_nonneg (o.nn _) (o.nn _), le_rfl]) (mem_univ n)
    have t : (if F.B m n = 1 ∧ F.B n n = 0 then X F s (T + j) n * X F s (T + j) (m + n) else 0) ≤ _ := t
    rw [if_pos ⟨h, F.self n⟩] at t
    rw [← add_assoc, X_succ, half (by rw [F.symm]; exact h : F.B n m = 1)]
    have s0 : (0 : ℝ) ≤ s m := Nat.cast_nonneg _
    have j0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    push_cast; nlinarith
theorem Q_scale (x : M → ℝ) (c : ℝ) (m : M) : Q F (fun m => x m / c) m = Q F x m / c ^ 2 := by
  unfold Q; rw [sum_div]; refine sum_congr rfl fun n _ => ?_
  split_ifs
  · rw [div_mul_div_comm, sq]
  · rw [zero_div]
theorem Q_cont : Continuous (Q F) := continuous_pi fun m => continuous_finset_sum _ fun n _ => by
  by_cases h : F.B m n = 1
  · simp only [if_pos h]; exact (continuous_apply n).mul (continuous_apply (m + n))
  · simp only [if_neg h]; exact continuous_const
/-- **The worst pair becomes as good as one likes.** -/
theorem as_near (md : Made F s K) (jo : Joined F K) (br : Breaks F K) (k1 : 1 < κ) : ∃ T, ∀ t, T ≤ t → Within F K κ (X F s t) := by
  have sh := md.shut
  have link := linked jo br
  obtain ⟨T, all⟩ := all_there md
  let C : ℝ := ∑ m, (s m : ℝ)
  have s0 : ∀ m, (0 : ℝ) ≤ s m := fun m => Nat.cast_nonneg _
  have c0 : 0 ≤ C := sum_nonneg fun m _ => s0 m
  have sC : ∀ m, (s m : ℝ) ≤ C := fun m => single_le_sum (f := fun m => (s m : ℝ)) (fun m _ => s0 m) (mem_univ m)
  have keep : ∀ κ, 0 ≤ κ → ∀ t, T ≤ t → Slack F K C κ (X F s t) → ∀ j, Slack F K C κ (X F s (t + j)) := by
    intro κ k0 t ht h j; induction j with
    | zero => exact h
    | succ j ih =>
      have := ih.next sh (X_on md all (by omega)) (X_one all (by omega)) c0 k0 s0 sC
      have e : X F s (t + (j + 1)) = fun m => s m + Q F (X F s (t + j)) m := by funext m; rw [← add_assoc, X_succ]
      rw [e]; exact this
  obtain ⟨m0, m0K, br'⟩ : ∃ m0 ∈ K, True := let ⟨a, h, _⟩ := br; ⟨a, h, trivial⟩
  obtain ⟨n0, n0K, e0⟩ := link m0 m0K
  let A : Set ℝ := {κ | 0 ≤ κ ∧ ∃ t, T ≤ t ∧ Slack F K C κ (X F s t)}
  have low : ∀ κ ∈ A, 1 ≤ κ := by
    rintro κ ⟨_, t, ht, h⟩
    have a := h m0 m0K n0 n0K e0; have b := h n0 n0K m0 m0K (by rw [F.symm]; exact e0)
    have p := X_one (F := F) all ht m0 m0K; have q := X_one (F := F) all ht n0 n0K
    by_contra c; push_neg at c; nlinarith
  -- some bound holds from T on
  let κ0 : ℝ := ∑ m, X F s T m + C
  have oT := X_on md all (le_refl T)
  have k00 : 0 ≤ κ0 := add_nonneg (sum_nonneg fun m _ => oT.nn m) c0
  have h0 : Slack F K C κ0 (X F s T) := fun m _ n nK _ => by
    have a := single_le_sum (f := fun m => X F s T m) (fun m _ => oT.nn m) (mem_univ m)
    have a : X F s T m ≤ ∑ m, X F s T m := a
    have b := X_one (F := F) all (le_refl T) n nK
    have : κ0 * 1 ≤ κ0 * X F s T n := mul_le_mul_of_nonneg_left b k00
    show X F s T m + C ≤ _; have e : κ0 = ∑ m, X F s T m + C := rfl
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
    exact this.trans (mul_le_mul_of_nonneg_right lt.le ((X_on md all (ht.trans hu)).nn n))
  by_contra L
  have L1 : 1 < sInf A := lt_of_le_of_ne L1 (Ne.symm L)
  set l := sInf A with hl
  -- numbers measured against m0 stay in a box
  have box : ∀ a b, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b → ∃ D : ℝ, 0 < D ∧ ∀ j, X F s (T + j) a ≤ D * X F s (T + j) b := by
    intro a b p; induction p with
    | refl => exact ⟨1, one_pos, fun j => by rw [one_mul]⟩
    | @tail u w _ e ih =>
      obtain ⟨D, D0, h⟩ := ih
      refine ⟨D * (κ0 + 1), mul_pos D0 (by linarith), fun j => (h j).trans ?_⟩
      have a := (keep κ0 k00 T le_rfl h0 j).within c0 u e.1 w e.2.1 e.2.2
      have b := (X_on md all (Nat.le_add_right T j)).nn w
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (by linarith) D0.le
  have up : ∀ m, ∃ D : ℝ, 0 < D ∧ ∀ j, X F s (T + j) m ≤ D * X F s (T + j) m0 := fun m => by
    by_cases h : m ∈ K
    · exact box m m0 (jo m h m0 m0K)
    · exact ⟨1, one_pos, fun j => by rw [(X_on md all (Nat.le_add_right T j)).off m h, one_mul]; exact (X_on md all (Nat.le_add_right T j)).nn m0⟩
  choose D D0 hD using up
  let lam : ℕ → ℝ := fun j => X F s (T + j) m0
  have lam1 : ∀ j : ℕ, (j : ℝ) + 1 ≤ lam j := fun j => X_grow md link all j m0 m0K
  have lam0 : ∀ j, 0 < lam j := fun j => lt_of_lt_of_le (by positivity) (lam1 j)
  let y : ℕ → M → ℝ := fun j m => X F s (T + j) m / lam j
  have cp : IsCompact (Set.univ.pi fun m => Set.Icc (0 : ℝ) (D m)) := isCompact_univ_pi fun m => isCompact_Icc
  obtain ⟨z, _, φ, mono, lim⟩ := cp.tendsto_subseq (x := y) fun j => Set.mem_univ_pi.2 fun m =>
    ⟨div_nonneg ((X_on md all (Nat.le_add_right T j)).nn m) (lam0 j).le, (div_le_iff₀ (lam0 j)).2 (hD m j)⟩
  have limm : ∀ m, Tendsto (fun k => X F s (T + φ k) m / lam (φ k)) atTop (𝓝 (z m)) := fun m => (tendsto_pi_nhds.1 lim) m
  have oz : On F K z := by
    refine ⟨fun m hm => ?_, fun m hm => ?_⟩
    · obtain ⟨E, E0, hE⟩ := box m0 m (jo m0 m0K m hm)
      refine lt_of_lt_of_le (inv_pos.2 E0) (ge_of_tendsto' (limm m) fun k => ?_)
      rw [le_div_iff₀ (lam0 _), inv_mul_le_iff₀ E0]; exact hE _
    · refine tendsto_nhds_unique (limm m) ?_
      have : (fun k => X F s (T + φ k) m / lam (φ k)) = fun _ => 0 := by funext k; rw [(X_on md all (Nat.le_add_right T _)).off m hm, zero_div]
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
  have along : ∀ j, Tendsto (fun k => fun m => X F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) atTop (𝓝 ((Q F)^[j] z)) := by
    intro j; induction j with
    | zero => refine tendsto_pi_nhds.2 fun m => ?_; simpa using limm m
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      refine tendsto_pi_nhds.2 fun m => ?_
      have a := ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m).const_add 0
      have b := (small (s m) (j + 1)).add ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m)
      rw [zero_add] at b
      refine b.congr fun k => ?_
      show (s m : ℝ) / _ + Q F (fun m => X F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) m = X F s (T + φ k + (j + 1)) m / _
      rw [Q_scale, ← pow_mul, ← pow_succ, ← add_div, ← add_assoc, X_succ]
  have fin : ∀ᶠ k in atTop, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → X F s (T + φ k + 12) h + C ≤ κ' * X F s (T + φ k + 12) q := by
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
theorem rounds_even_out (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => X F s t m / X F s t n) atTop (𝓝 1) := by
  obtain ⟨T, all⟩ := all_there md
  have pos : ∀ m ∈ K, ∀ᶠ t in atTop, 0 < X F s t m := fun m hm => (eventually_ge_atTop T).mono fun t ht => (X_on md all ht).pos m hm
  have near : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ κ : ℝ, 1 < κ → ∀ᶠ t in atTop, X F s t m ≤ κ * X F s t n := fun m hm n hn b κ k => by
    obtain ⟨U, h⟩ := as_near md jo br k; exact (eventually_ge_atTop U).mono fun t ht => h t ht m hm n hn b
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → Tendsto (fun t => X F s t m / X F s t n) atTop (𝓝 1) := by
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
theorem shares (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, Tendsto (fun t => X F s t m / ∑ n ∈ K, X F s t n) atTop (𝓝 (1 / K.card)) := by
  intro m hm
  have a := tendsto_finset_sum K fun n hn => rounds_even_out md jo br n hn m hm
  rw [sum_const, nsmul_eq_mul, mul_one] at a
  have c : (K.card : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (card_ne_zero_of_mem hm)
  refine (a.inv₀ c).congr (fun t => ?_) |>.trans (by rw [one_div])
  rw [← sum_div, inv_div]
end Rounds
