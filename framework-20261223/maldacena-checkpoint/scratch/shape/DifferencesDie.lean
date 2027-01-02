import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.FundThmCalculus
import Mathlib.Tactic
/-! # Differences die, in every frame

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 132, for any number of pairs. For large starts, with no comparison favoured,
the number x(m) of things of meaning m grows by x(m)' = the sum of x(n) x(m + n) over all n other to m (`Q`). Every frame.
1. `diff_law`, `sum_law`: take two kinds that are other, m and m + s, so that s is what they make. Their sum and their difference follow one and the
   same law, but for one term: 2 x(s) pushes the sum up and the difference down.
2. `only_balance`: so if growth keeps the proportions, any two kinds that are other, and whose sum is there, are equally common.
3. `differences_die`: from any start, the difference for its size falls at least as fast as exp(-4 I), where I is all that has been there of s so far.
4. `Together.fixed_ratio`: so kinds that hang together stay within a fixed ratio of each other. This uses only that such differences never grow.
5. `Together.even`: so they all end up even. However small ε is, once any one kind has grown large enough, any two kinds that are other differ by no
   more than ε for their size. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace DifferencesDie
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable (F : Frame M)
/-- the growth law: each meaning grows by what others make of it -/
def Q (x : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then x n * x (m + n) else 0
variable {F}
theorem bit : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
theorem back (F : Frame M) (m n : M) : m + (m + n) = n := by rw [← add_assoc, F.two, zero_add]
theorem back' (F : Frame M) (m n : M) : m + n + n = m := by rw [add_assoc, F.two, add_zero]
theorem B_add' (F : Frame M) (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
theorem flip (F : Frame M) (f : M → ℝ) (m : M) : ∑ n, f n = ∑ n, f (m + n) :=
  (Function.Involutive.bijective (f := fun n => m + n) (fun n => back F m n)).sum_comp f |>.symm
/-- the n that are other to m and silent to s -/
def c (F : Frame M) (s m n : M) : Prop := F.B m n = 1 ∧ F.B s n = 0
instance (s m n : M) : Decidable (c F s m n) := by unfold c; infer_instance
/-- of the two makers of m, one is silent to s and one is other to it -/
theorem half {s m : M} (h : F.B s m = 1) (x : M → ℝ) : Q F x m = 2 * ∑ n, if c F s m n then x n * x (m + n) else 0 := by
  have e : ∑ n, (if F.B m n = 1 ∧ F.B s n = 1 then x n * x (m + n) else 0) = ∑ n, if c F s m n then x n * x (m + n) else 0 := by
    rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_
    have a : (F.B m (m + n) = 1 ∧ F.B s (m + n) = 1) ↔ c F s m n := by
      unfold c; rw [F.add, F.self, zero_add, F.add, h]; rcases bit (F.B s n) with k | k <;> rw [k] <;> simp
    simp only [a, back F]; split_ifs <;> ring
  rw [two_mul]; nth_rewrite 1 [← e]; rw [← sum_add_distrib]; unfold Q; refine sum_congr rfl fun n _ => ?_
  by_cases b : F.B m n = 1
  · by_cases k : F.B s n = 1
    · have k' : ¬ F.B s n = 0 := by rw [k]; decide
      simp [c, b, k]
    · have k' : F.B s n = 0 := (bit _).resolve_right k
      simp [c, b, k']
  · simp [c, b]
theorem c_shift {s m n : M} : c F s (m + s) n ↔ c F s m n := by
  unfold c; rw [B_add' F]; constructor
  · rintro ⟨a, b⟩; rw [b, add_zero] at a; exact ⟨a, b⟩
  · rintro ⟨a, b⟩; exact ⟨by rw [b, add_zero]; exact a, b⟩
/-- the difference and the sum of m and m + s -/
def D (s : M) (x : M → ℝ) (m : M) : ℝ := x m - x (m + s)
def G (s : M) (x : M → ℝ) (m : M) : ℝ := x m + x (m + s)
/-- what does not involve s itself -/
def A (F : Frame M) (s : M) (x f : M → ℝ) (m : M) : ℝ := 2 * ∑ n, if c F s m n ∧ n ≠ s then x n * f (m + n) else 0
theorem take_s {s m : M} (h : F.B s m = 1) (x f : M → ℝ) : 2 * ∑ n, (if c F s m n then x n * f (m + n) else 0) = 2 * (x s * f (m + s)) + A F s x f m := by
  unfold A; rw [← mul_add]; congr 1
  have : ∑ n, (if c F s m n then x n * f (m + n) else 0) = ∑ n, ((if n = s then x s * f (m + s) else 0) + if c F s m n ∧ n ≠ s then x n * f (m + n) else 0) := by
    refine sum_congr rfl fun n _ => ?_
    by_cases e : n = s
    · subst e; have : c F n m n := ⟨by rw [F.symm]; exact h, F.self n⟩; simp [this]
    · simp [e]
  rw [this, sum_add_distrib, sum_ite_eq' univ s, if_pos (mem_univ s)]
/-- **The one difference between them:** the sum is pushed up by 2 x(s), the difference is pushed down by it. All else is the same. -/
theorem diff_law {s m : M} (h : F.B s m = 1) (x : M → ℝ) : Q F x m - Q F x (m + s) = - 2 * x s * D s x m + A F s x (D s x) m := by
  have h' : F.B s (m + s) = 1 := by rw [F.add, F.self, add_zero]; exact h
  have e : Q F x m - Q F x (m + s) = 2 * ∑ n, if c F s m n then x n * D s x (m + n) else 0 := by
    rw [half h, half h', ← mul_sub, ← sum_sub_distrib]; congr 1; refine sum_congr rfl fun n _ => ?_
    simp only [c_shift]; unfold D; rw [add_right_comm m s n]; split_ifs <;> ring
  rw [e, take_s h]; unfold D; rw [back' F]; ring
theorem sum_law {s m : M} (h : F.B s m = 1) (x : M → ℝ) : Q F x m + Q F x (m + s) = 2 * x s * G s x m + A F s x (G s x) m := by
  have h' : F.B s (m + s) = 1 := by rw [F.add, F.self, add_zero]; exact h
  have e : Q F x m + Q F x (m + s) = 2 * ∑ n, if c F s m n then x n * G s x (m + n) else 0 := by
    rw [half h, half h', ← mul_add, ← sum_add_distrib]; congr 1; refine sum_congr rfl fun n _ => ?_
    simp only [c_shift]; unfold G; rw [add_right_comm m s n]; split_ifs <;> ring
  rw [e, take_s h]; unfold G; rw [back' F]; ring
/-- **Only balance lasts.** Every frame. If growth keeps the proportions of x (every kind grows by the same factor l), then any two kinds that are other,
and whose sum is there, are equally common. -/
theorem only_balance {x : M → ℝ} (x0 : ∀ m, 0 ≤ x m) {l : ℝ} (keep : ∀ m, Q F x m = l * x m) {s m : M} (hs : 0 < x s) (h : F.B s m = 1) : x m = x (m + s) := by
  have G0 : ∀ m, 0 ≤ G s x m := fun m => add_nonneg (x0 _) (x0 _)
  have d : ∀ m, F.B s m = 1 → (l + 2 * x s) * |D s x m| ≤ A F s x (fun m => |D s x m|) m := by
    intro m h
    have e : (l + 2 * x s) * D s x m = A F s x (D s x) m := by have := diff_law h x; rw [keep, keep] at this; unfold D at *; linarith
    have b : |A F s x (D s x) m| ≤ A F s x (fun m => |D s x m|) m := by
      unfold A; rw [abs_mul, abs_two]; refine mul_le_mul_of_nonneg_left (le_trans (abs_sum_le_sum_abs _ _) (sum_le_sum fun n _ => ?_)) zero_le_two
      split_ifs; exacts [by rw [abs_mul, abs_of_nonneg (x0 n)], by rw [abs_zero]]
    calc _ ≤ |l + 2 * x s| * |D s x m| := mul_le_mul_of_nonneg_right (le_abs_self _) (abs_nonneg _)
      _ = |A F s x (D s x) m| := by rw [← abs_mul, e]
      _ ≤ _ := b
  have g : ∀ m, F.B s m = 1 → A F s x (G s x) m = (l - 2 * x s) * G s x m := by
    intro m h; have := sum_law h x; rw [keep, keep] at this; unfold G at *; linarith
  -- the table A is the same from both sides
  have sym : ∑ m, (if F.B s m = 1 then G s x m * A F s x (fun m => |D s x m|) m else 0) = ∑ m, if F.B s m = 1 then A F s x (G s x) m * |D s x m| else 0 := by
    have l1 : ∀ f k : M → ℝ, ∑ m, (if F.B s m = 1 then f m * A F s x k m else 0) = ∑ n, ∑ m, if F.B s m = 1 ∧ c F s m n ∧ n ≠ s then 2 * x n * (f m * k (m + n)) else 0 := by
      intro f k; rw [sum_comm]; refine sum_congr rfl fun m _ => ?_
      split_ifs with h
      · unfold A; rw [mul_sum, mul_sum]; refine sum_congr rfl fun n _ => ?_; simp only [h, true_and]; split_ifs <;> ring
      · simp [h]
    have l2 : ∑ m, (if F.B s m = 1 then A F s x (G s x) m * |D s x m| else 0) = ∑ m, if F.B s m = 1 then |D s x m| * A F s x (G s x) m else 0 := sum_congr rfl fun m _ => by rw [mul_comm]
    rw [l2, l1, l1]; refine sum_congr rfl fun n _ => ?_
    rw [flip F _ n]; refine sum_congr rfl fun m _ => ?_
    have a : (F.B s (n + m) = 1 ∧ c F s (n + m) n ∧ n ≠ s) ↔ (F.B s m = 1 ∧ c F s m n ∧ n ≠ s) := by
      unfold c; rw [F.add, B_add' F, F.self, zero_add]
      constructor
      · rintro ⟨h1, ⟨h2, h3⟩, h4⟩; rw [h3, zero_add] at h1; exact ⟨h1, ⟨h2, h3⟩, h4⟩
      · rintro ⟨h1, ⟨h2, h3⟩, h4⟩; exact ⟨by rw [h3, zero_add]; exact h1, ⟨h2, h3⟩, h4⟩
    simp only [a]; rw [show n + m + n = m by rw [add_comm n m]; exact back' F m n, add_comm n m]; split_ifs <;> ring
  have le : (l + 2 * x s) * ∑ m, (if F.B s m = 1 then G s x m * |D s x m| else 0) ≤ (l - 2 * x s) * ∑ m, (if F.B s m = 1 then G s x m * |D s x m| else 0) := by
    calc _ = ∑ m, (if F.B s m = 1 then G s x m * ((l + 2 * x s) * |D s x m|) else 0) := by rw [mul_sum]; exact sum_congr rfl fun m _ => by split_ifs <;> ring
      _ ≤ ∑ m, (if F.B s m = 1 then G s x m * A F s x (fun m => |D s x m|) m else 0) := sum_le_sum fun m _ => by split_ifs with h; exacts [mul_le_mul_of_nonneg_left (d m h) (G0 m), le_rfl]
      _ = _ := sym
      _ = _ := by rw [mul_sum]; exact sum_congr rfl fun m _ => by split_ifs with h; exacts [by rw [g m h]; ring, by ring]
  have nn : ∀ m, 0 ≤ if F.B s m = 1 then G s x m * |D s x m| else 0 := fun m => by split_ifs; exacts [mul_nonneg (G0 m) (abs_nonneg _), le_rfl]
  have z : ∑ m, (if F.B s m = 1 then G s x m * |D s x m| else 0) = 0 := le_antisymm (by nlinarith) (sum_nonneg fun m _ => nn m)
  have := (sum_eq_zero_iff_of_nonneg fun m _ => nn m).1 z m (mem_univ m); rw [if_pos h] at this
  have a1 := x0 m; have a2 := x0 (m + s)
  rcases mul_eq_zero.1 this with k | k
  · unfold G at k; linarith
  · have := abs_eq_zero.1 k; unfold D at this; linarith

/-! ## Differences die -/
/-- numbers that start at nothing or more, and grow only by amounts of each other, stay there -/
theorem stay {ι : Type*} [Fintype ι] {g : ι → ℝ → ℝ} {N : ι → ι → ℝ → ℝ} {b C : ℝ} (cg : ∀ i, ContinuousOn (g i) (Set.Icc 0 b))
    (dg : ∀ i, ∀ t ∈ Set.Ico 0 b, HasDerivWithinAt (g i) (∑ j, N i j t * g j t) (Set.Ici t) t) (N0 : ∀ i j, ∀ t ∈ Set.Icc 0 b, 0 ≤ N i j t) (NC : ∀ i j, ∀ t ∈ Set.Icc 0 b, N i j t ≤ C)
    (g0 : ∀ i, 0 ≤ g i 0) : ∀ t ∈ Set.Icc 0 b, ∀ i, 0 ≤ g i t := by
  let L : ℝ := Fintype.card ι * C + 1
  have main : ∀ ε > 0, ∀ t ∈ Set.Icc 0 b, ∀ i, ε ≤ g i t + ε * Real.exp (L * t) := by
    intro ε hε
    let h : ι → ℝ → ℝ := fun i t => g i t + ε * Real.exp (L * t)
    have ce : Continuous fun t : ℝ => ε * Real.exp (L * t) := continuous_const.mul (Real.continuous_exp.comp (continuous_const.mul continuous_id))
    have ch : ∀ i, ContinuousOn (h i) (Set.Icc 0 b) := fun i => (cg i).add ce.continuousOn
    have dh : ∀ i, ∀ t ∈ Set.Ico 0 b, HasDerivWithinAt (h i) (∑ j, N i j t * g j t + ε * (Real.exp (L * t) * L)) (Set.Ici t) t := fun i t ht => by
      have e : HasDerivAt (fun t : ℝ => ε * Real.exp (L * t)) (ε * (Real.exp (L * t) * L)) t := by
        have := (((hasDerivAt_id t).const_mul L).exp).const_mul ε; simpa using this
      exact (dg i t ht).add e.hasDerivWithinAt
    have sub : Set.Icc 0 b ⊆ {t | ∀ i, ε ≤ h i t} := by
      refine IsClosed.Icc_subset_of_forall_mem_nhdsWithin ?_ ?_ ?_
      · have : {t | ∀ i, ε ≤ h i t} ∩ Set.Icc 0 b = (⋂ i, {t | t ∈ Set.Icc 0 b ∧ ε ≤ h i t}) ∩ Set.Icc 0 b := by
          ext t; simp only [Set.mem_inter_iff, Set.mem_setOf_eq, Set.mem_iInter]; constructor
          · rintro ⟨h1, h2⟩; exact ⟨fun i => ⟨h2, h1 i⟩, h2⟩
          · rintro ⟨h1, h2⟩; exact ⟨fun i => (h1 i).2, h2⟩
        rw [this]; refine (isClosed_iInter fun i => ?_).inter isClosed_Icc
        exact (ch i).preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
      · intro i; show ε ≤ g i 0 + ε * Real.exp (L * 0); rw [mul_zero, Real.exp_zero]; linarith [g0 i]
      · rintro t ⟨ht, t0, tb⟩
        -- a little further all are still above 0, so all still grow
        have near : ∀ᶠ u in 𝓝[Set.Icc 0 b] t, ∀ i, 0 < h i u := by
          rw [Filter.eventually_all]; intro i
          exact (ch i t ⟨t0, tb.le⟩).eventually (lt_mem_nhds (lt_of_lt_of_le hε (ht i)))
        obtain ⟨δ, δ0, hδ⟩ := Metric.mem_nhdsWithin_iff.1 near
        have bd : 0 < min δ (b - t) := lt_min δ0 (by linarith)
        refine mem_of_superset (Ioo_mem_nhdsGT (by linarith : t < t + min δ (b - t))) fun u hu i => ?_
        have pos : ∀ v ∈ Set.Icc t u, ∀ j, 0 < h j v := fun v hv j => hδ ⟨by
          rw [Metric.mem_ball, Real.dist_eq, abs_of_nonneg (by linarith [hv.1])]; have := min_le_left δ (b - t); linarith [hv.2, hu.2], ⟨by linarith [hv.1], by have := min_le_right δ (b - t); linarith [hv.2, hu.2]⟩⟩ j
        have ub : u ≤ b := by have := min_le_right δ (b - t); linarith [hu.2]
        have grow := image_le_of_deriv_right_le_deriv_boundary (f := fun _ => h i t) (f' := fun _ => 0) (a := t) (b := u) continuousOn_const (fun _ _ => hasDerivWithinAt_const _ _ _)
          (B := h i) (B' := fun v => ∑ j, N i j v * g j v + ε * (Real.exp (L * v) * L)) le_rfl ((ch i).mono fun v hv => ⟨by linarith [hv.1], by linarith [hv.2]⟩)
          (fun v hv => dh i v ⟨by linarith [hv.1], by linarith [hv.2]⟩) (fun v hv => ?_)
        · exact le_trans (ht i) (grow ⟨hu.1.le, le_rfl⟩)
        · have hv' : v ∈ Set.Icc 0 b := ⟨by linarith [hv.1], by linarith [hv.2]⟩
          have E0 : 0 < ε * Real.exp (L * v) := mul_pos hε (Real.exp_pos _)
          have s1 : ∑ j, N i j v * g j v = ∑ j, N i j v * h j v - (∑ j, N i j v) * (ε * Real.exp (L * v)) := by
            rw [sum_mul, ← sum_sub_distrib]; exact sum_congr rfl fun j _ => by show _ = N i j v * (g j v + _) - _; ring
          have s2 : 0 ≤ ∑ j, N i j v * h j v := sum_nonneg fun j _ => mul_nonneg (N0 i j v hv') (pos v ⟨hv.1, hv.2.le⟩ j).le
          have s3 : ∑ j, N i j v ≤ Fintype.card ι * C := by
            refine le_trans (sum_le_card_nsmul _ _ C fun j _ => NC i j v hv') ?_; rw [nsmul_eq_mul]; rfl
          show 0 ≤ ∑ j, N i j v * g j v + ε * (Real.exp (L * v) * L); rw [s1]
          have : 0 ≤ (Fintype.card ι * C - ∑ j, N i j v) * (ε * Real.exp (L * v)) := mul_nonneg (by linarith) E0.le
          have e : ε * (Real.exp (L * v) * L) = (Fintype.card ι * C + 1) * (ε * Real.exp (L * v)) := by show _ * (_ * (_ + 1)) = _; ring
          rw [e]; nlinarith
    exact fun t ht i => sub ht i
  intro t ht i; by_contra neg; push_neg at neg
  have E0 := Real.exp_pos (L * t)
  have := main (-g i t / (2 * Real.exp (L * t))) (by have : 0 < -g i t := by linarith
                                                     positivity) t ht i
  have e : -g i t / (2 * Real.exp (L * t)) * Real.exp (L * t) = -g i t / 2 := by field_simp; ring
  have p : 0 < -g i t / (2 * Real.exp (L * t)) := by have : 0 < -g i t := by linarith
                                                     positivity
  rw [e] at this; linarith
theorem A_lin (s : M) (x f k : M → ℝ) (a b : ℝ) (m : M) : A F s x (fun n => a * f n - b * k n) m = a * A F s x f m - b * A F s x k m := by
  unfold A
  have e : ∑ n, (if c F s m n ∧ n ≠ s then x n * (a * f (m + n) - b * k (m + n)) else 0) = a * ∑ n, (if c F s m n ∧ n ≠ s then x n * f (m + n) else 0) - b * ∑ n, if c F s m n ∧ n ≠ s then x n * k (m + n) else 0 := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
  show 2 * _ = _; rw [e]; ring
/-- **Differences die.** Every frame, every start. Let x grow by the growth law. Take two kinds m and m + s that are other, so s is their sum, and let I(t)
be all that has been there of s up to t. Then the difference of the two, for their size, falls at least as fast as exp(- 4 I). -/
theorem differences_die {x : M → ℝ → ℝ} {I : ℝ → ℝ} {T ρ : ℝ} {s : M} (x0 : ∀ m, ∀ t ∈ Set.Ico 0 T, 0 ≤ x m t) (cx : ∀ m, ContinuousOn (x m) (Set.Ico 0 T))
    (dx : ∀ m, ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt (x m) (Q F (fun n => x n t) m) (Set.Ici t) t)
    (cI : ContinuousOn I (Set.Ico 0 T)) (I0 : I 0 = 0) (dI : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt I (x s t) (Set.Ici t) t)
    (start : ∀ m, F.B s m = 1 → |x m 0 - x (m + s) 0| ≤ ρ * (x m 0 + x (m + s) 0)) :
    ∀ t ∈ Set.Ico 0 T, ∀ m, F.B s m = 1 → |x m t - x (m + s) t| ≤ ρ * Real.exp (-(4 * I t)) * (x m t + x (m + s) t) := by
  have one : ∀ q : ℝ, |q| = 1 → ∀ t ∈ Set.Ico 0 T, ∀ m, F.B s m = 1 → 0 ≤ ρ * G s (fun n => x n t) m - q * Real.exp (4 * I t) * D s (fun n => x n t) m := by
    intro q hq b hb m hm
    let g : M → ℝ → ℝ := fun m t => if F.B s m = 1 then ρ * G s (fun n => x n t) m - q * Real.exp (4 * I t) * D s (fun n => x n t) m else 0
    let N : M → M → ℝ → ℝ := fun m j t => (if F.B s m = 1 ∧ j = m then 2 * x s t else 0) + if F.B s m = 1 ∧ c F s m (m + j) ∧ m + j ≠ s then 2 * x (m + j) t else 0
    have inT : ∀ t ∈ Set.Icc 0 b, t ∈ Set.Ico 0 T := fun t ht => ⟨ht.1, lt_of_le_of_lt ht.2 hb.2⟩
    have cE : ContinuousOn (fun t => Real.exp (4 * I t)) (Set.Ico 0 T) := Real.continuous_exp.comp_continuousOn (continuousOn_const.mul cI)
    have bound : ∀ m, ∃ C, ∀ t ∈ Set.Icc 0 b, ‖x m t‖ ≤ C := fun m => isCompact_Icc.exists_bound_of_continuousOn ((cx m).mono inT)
    choose C hC using bound
    have xC : ∀ m, ∀ t ∈ Set.Icc 0 b, x m t ≤ ∑ m, |C m| := fun m t ht =>
      le_trans (le_abs_self _) (le_trans (hC m t ht) (le_trans (le_abs_self _) (single_le_sum (f := fun m => |C m|) (fun _ _ => abs_nonneg _) (mem_univ m))))
    have CC : 0 ≤ ∑ m, |C m| := sum_nonneg fun _ _ => abs_nonneg _
    have res := stay (g := g) (N := N) (b := b) (C := 4 * ∑ m, |C m|) (fun m => ?_) (fun m t ht => ?_) (fun m j t ht => ?_) (fun m j t ht => ?_) (fun m => ?_) b ⟨hb.1, le_rfl⟩ m
    · have : g m b = _ := if_pos hm
      rwa [this] at res
    · by_cases h : F.B s m = 1
      · have : g m = fun t => ρ * (x m t + x (m + s) t) - q * Real.exp (4 * I t) * (x m t - x (m + s) t) := by funext t; exact if_pos h
        rw [this]
        exact ((continuousOn_const.mul ((cx m).add (cx _))).sub ((continuousOn_const.mul cE).mul ((cx m).sub (cx _)))).mono inT
      · have : g m = fun _ => 0 := by funext t; exact if_neg h
        rw [this]; exact continuousOn_const
    · have ht' := inT t ⟨ht.1, ht.2.le⟩
      by_cases h : F.B s m = 1
      · have e : g m = fun t => ρ * (x m t + x (m + s) t) - q * Real.exp (4 * I t) * (x m t - x (m + s) t) := by funext t; exact if_pos h
        have d := (((dx m t ht').add (dx (m + s) t ht')).const_mul ρ).sub ((((dI t ht').const_mul 4).exp.const_mul q).mul ((dx m t ht').sub (dx (m + s) t ht')))
        rw [e]; convert d using 1
        rw [sum_law h, diff_law h]
        have r1 : ∑ j, N m j t * g j t = 2 * x s t * g m t + A F s (fun n => x n t) (fun j => g j t) m := by
          show ∑ j, ((if F.B s m = 1 ∧ j = m then 2 * x s t else 0) + if F.B s m = 1 ∧ c F s m (m + j) ∧ m + j ≠ s then 2 * x (m + j) t else 0) * g j t = _
          simp only [h, true_and, add_mul, sum_add_distrib, ite_mul, zero_mul, sum_ite_eq', mem_univ, if_true]; congr 1
          unfold A; rw [mul_sum, flip F _ m]; refine sum_congr rfl fun n _ => ?_; simp only [back F]; split_ifs <;> ring
        have r2 : A F s (fun n => x n t) (fun j => g j t) m = A F s (fun n => x n t) (fun n => ρ * G s (fun n => x n t) n - q * Real.exp (4 * I t) * D s (fun n => x n t) n) m := by
          unfold A; congr 1; refine sum_congr rfl fun n _ => ?_
          split_ifs with k
          · have : F.B s (m + n) = 1 := by rw [F.add, h, k.1.2, add_zero]
            show _ * ite _ _ _ = _; rw [if_pos this]
          · rfl
        have r3 : g m t = ρ * G s (fun n => x n t) m - q * Real.exp (4 * I t) * D s (fun n => x n t) m := if_pos h
        rw [r1, r2, A_lin, r3]; unfold D G; ring
      · have e : g m = fun _ => 0 := by funext t; exact if_neg h
        have : ∑ j, N m j t * g j t = 0 := sum_eq_zero fun j _ => by show (ite _ _ _ + ite _ _ _) * _ = _; simp [h]
        rw [e, this]; exact hasDerivWithinAt_const _ _ _
    · have ht' := inT t ht; exact add_nonneg (by split_ifs; exacts [mul_nonneg zero_le_two (x0 _ t ht'), le_rfl]) (by split_ifs; exacts [mul_nonneg zero_le_two (x0 _ t ht'), le_rfl])
    · have a1 := xC s t ht; have a2 := xC (m + j) t ht
      have b1 : (if F.B s m = 1 ∧ j = m then 2 * x s t else 0) ≤ 2 * ∑ m, |C m| := by split_ifs <;> linarith
      have b2 : (if F.B s m = 1 ∧ c F s m (m + j) ∧ m + j ≠ s then 2 * x (m + j) t else 0) ≤ 2 * ∑ m, |C m| := by split_ifs <;> linarith
      show _ + _ ≤ _; linarith
    · show 0 ≤ ite _ _ _; split_ifs with h
      · have := start m h; rw [I0, mul_zero, Real.exp_zero, mul_one]; unfold D G
        have k : q * (x m 0 - x (m + s) 0) ≤ |x m 0 - x (m + s) 0| := le_trans (le_abs_self _) (by rw [abs_mul, hq, one_mul])
        linarith
      · exact le_rfl
  intro t ht m hm
  have p := one 1 (by norm_num) t ht m hm; have n := one (-1) (by norm_num) t ht m hm
  have E0 := Real.exp_pos (4 * I t)
  unfold D G at p n
  rw [Real.exp_neg, abs_le]
  have key : ρ * (Real.exp (4 * I t))⁻¹ * (x m t + x (m + s) t) = ρ * (x m t + x (m + s) t) / Real.exp (4 * I t) := by field_simp
  rw [key]; constructor
  · rw [neg_le, le_div_iff₀ E0]; linarith
  · rw [le_div_iff₀ E0]; linarith
/-! ## All kinds end up even -/
/-- K holds the kinds that are there. Two others in K make a third in K, any two in K are linked by others, and nothing outside K is ever there. -/
structure Together (F : Frame M) (K : Finset M) (x : M → ℝ → ℝ) (T : ℝ) : Prop where
  shut : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → m + n ∈ K
  link : ∀ m ∈ K, ∀ n ∈ K, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) m n
  off : ∀ m, m ∉ K → ∀ t ∈ Set.Ico 0 T, x m t = 0
  pos : ∀ m ∈ K, 0 < x m 0
  x0 : ∀ m, ∀ t ∈ Set.Ico 0 T, 0 ≤ x m t
  cx : ∀ m, ContinuousOn (x m) (Set.Ico 0 T)
  dx : ∀ m, ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt (x m) (Q F (fun n => x n t) m) (Set.Ici t) t
variable {K : Finset M} {x : M → ℝ → ℝ} {T : ℝ}
theorem Together.grows (w : Together F K x T) (m : M) {t : ℝ} (ht : t ∈ Set.Ico 0 T) : x m 0 ≤ x m t :=
  image_le_of_deriv_right_le_deriv_boundary (f := fun _ => x m 0) (f' := fun _ => 0) (a := 0) (b := t) continuousOn_const (fun _ _ => hasDerivWithinAt_const _ _ _) le_rfl
    ((w.cx m).mono fun _ hu => ⟨hu.1, lt_of_le_of_lt hu.2 ht.2⟩) (fun u hu => w.dx m u ⟨hu.1, lt_trans hu.2 ht.2⟩)
    (fun u hu => sum_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (w.x0 _ u ⟨hu.1, lt_trans hu.2 ht.2⟩) (w.x0 _ u ⟨hu.1, lt_trans hu.2 ht.2⟩), le_rfl]) ⟨ht.1, le_rfl⟩
/-- what has been there of s, up to a time b -/
theorem Together.sofar (w : Together F K x T) (s : M) {b : ℝ} (hb : b ∈ Set.Ico 0 T) : ∃ I : ℝ → ℝ, Continuous I ∧ I 0 = 0 ∧ ∀ t ∈ Set.Icc 0 b, HasDerivWithinAt I (x s t) (Set.Ici t) t := by
  let f : ℝ → ℝ := fun u => x s (max 0 (min u b))
  have cf : Continuous f := (w.cx s).comp_continuous (continuous_const.max (continuous_id.min continuous_const)) fun u => ⟨le_max_left _ _, max_lt (lt_of_le_of_lt hb.1 hb.2) (lt_of_le_of_lt (min_le_right _ _) hb.2)⟩
  have d : ∀ t, HasDerivAt (fun t => ∫ u in (0 : ℝ)..t, f u) (f t) t := fun t => (cf.integral_hasStrictDerivAt 0 t).hasDerivAt
  refine ⟨fun t => ∫ u in (0 : ℝ)..t, f u, continuous_iff_continuousAt.2 fun t => (d t).continuousAt, intervalIntegral.integral_same, fun t ht => ?_⟩
  have : f t = x s t := by show x s (max 0 (min t b)) = _; rw [min_eq_left ht.2, max_eq_right ht.1]
  rw [← this]; exact (d t).hasDerivWithinAt
/-- differences_die, with nothing asked about I -/
theorem Together.die (w : Together F K x T) {ρ : ℝ} {s : M} (start : ∀ m, F.B s m = 1 → |x m 0 - x (m + s) 0| ≤ ρ * (x m 0 + x (m + s) 0)) {t : ℝ} (ht : t ∈ Set.Ico 0 T) :
    ∃ I, 0 ≤ I ∧ (∀ d : ℝ, (∀ u ∈ Set.Ico 0 T, Q F (fun n => x n u) s ≤ d * x s u ^ 2) → s ∈ K → Real.log (x s t) - Real.log (x s 0) ≤ d * I) ∧
      ∀ m, F.B s m = 1 → |x m t - x (m + s) t| ≤ ρ * Real.exp (-(4 * I)) * (x m t + x (m + s) t) := by
  obtain ⟨b, h1, h2⟩ := exists_between ht.2
  have hb : b ∈ Set.Ico 0 T := ⟨by linarith [ht.1], h2⟩
  have sub : ∀ u ∈ Set.Ico 0 b, u ∈ Set.Ico 0 T := fun u hu => ⟨hu.1, lt_trans hu.2 h2⟩
  obtain ⟨I, cI, I0, dI⟩ := w.sofar s hb
  have subt : ∀ u ∈ Set.Ico 0 t, u ∈ Set.Ico 0 T := fun u hu => ⟨hu.1, lt_trans hu.2 ht.2⟩
  refine ⟨I t, ?_, fun d hd hs => ?_, differences_die (T := b) (fun m u hu => w.x0 m u (sub u hu)) (fun m => (w.cx m).mono sub) (fun m u hu => w.dx m u (sub u hu)) cI.continuousOn I0 (fun u hu => dI u ⟨hu.1, hu.2.le⟩) start t ⟨ht.1, h1⟩⟩
  · have := image_le_of_deriv_right_le_deriv_boundary (f := fun _ => (0 : ℝ)) (f' := fun _ => 0) (a := 0) (b := t) continuousOn_const (fun _ _ => hasDerivWithinAt_const _ _ _) (B := I) (B' := x s) I0.ge
      cI.continuousOn (fun u hu => dI u ⟨hu.1, by linarith [hu.2]⟩) (fun u hu => w.x0 s u (subt u hu)) ⟨ht.1, le_rfl⟩
    exact this
  · have p : ∀ u ∈ Set.Icc 0 t, 0 < x s u := fun u hu => lt_of_lt_of_le (w.pos s hs) (w.grows s ⟨hu.1, lt_of_le_of_lt hu.2 ht.2⟩)
    have : Real.log (x s t) ≤ Real.log (x s 0) + d * I t := image_le_of_deriv_right_le_deriv_boundary (f := fun u => Real.log (x s u)) (f' := fun u => Q F (fun n => x n u) s / x s u) (a := 0) (b := t)
      (((w.cx s).mono fun u hu => ⟨hu.1, lt_of_le_of_lt hu.2 ht.2⟩).log fun u hu => (p u hu).ne') (fun u hu => (w.dx s u (subt u hu)).log (p u ⟨hu.1, hu.2.le⟩).ne')
      (B := fun u => Real.log (x s 0) + d * I u) (B' := fun u => d * x s u) (by show Real.log (x s 0) ≤ Real.log (x s 0) + d * I 0; rw [I0]; simp) (continuousOn_const.add (continuousOn_const.mul cI.continuousOn))
      (fun u hu => ((dI u ⟨hu.1, by linarith [hu.2]⟩).const_mul d).const_add _) (fun u hu => by
        have q := p u ⟨hu.1, hu.2.le⟩; rw [div_le_iff₀ q]; have := hd u (subt u hu); show _ ≤ d * x s u * x s u; nlinarith) ⟨ht.1, le_rfl⟩
    linarith
/-- **The kinds stay within a fixed ratio of each other,** for all time. It uses only that differences never grow for their size, and no balance. -/
theorem Together.fixed_ratio (w : Together F K x T) : ∃ κ : ℝ, 1 ≤ κ ∧ ∀ m ∈ K, ∀ n ∈ K, ∀ t ∈ Set.Ico 0 T, x m t ≤ κ * x n t := by
  -- at the start
  obtain ⟨a, a1, ha⟩ : ∃ a : ℝ, 1 ≤ a ∧ ∀ m ∈ K, ∀ n ∈ K, x m 0 ≤ a * x n 0 := by
    refine ⟨1 + ∑ m ∈ K, ∑ n ∈ K, x m 0 / x n 0, le_add_of_nonneg_right (sum_nonneg fun m hm => sum_nonneg fun n hn => (div_pos (w.pos m hm) (w.pos n hn)).le), fun m hm n hn => ?_⟩
    have h1 := single_le_sum (f := fun n => x m 0 / x n 0) (fun n hn => (div_pos (w.pos m hm) (w.pos n hn)).le) hn
    have h2 := single_le_sum (f := fun m => ∑ n ∈ K, x m 0 / x n 0) (fun m hm => sum_nonneg fun n hn => (div_pos (w.pos m hm) (w.pos n hn)).le) hm
    have h3 : x m 0 / x n 0 ≤ 1 + ∑ m ∈ K, ∑ n ∈ K, x m 0 / x n 0 := by simp only at h1 h2; linarith
    exact (div_le_iff₀ (w.pos n hn)).1 h3
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ t ∈ Set.Ico 0 T, x m t ≤ a * x n t := by
    intro m hm n hn h t ht
    have hs := w.shut m hm n hn h
    have b1 : F.B (m + n) m = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact h
    have st : ∀ k, F.B (m + n) k = 1 → |x k 0 - x (k + (m + n)) 0| ≤ (a - 1) / (a + 1) * (x k 0 + x (k + (m + n)) 0) := by
      intro k hk
      by_cases kK : k ∈ K
      · have k2 : k + (m + n) ∈ K := w.shut k kK _ hs (by rw [F.symm]; exact hk)
        have p := ha k kK _ k2; have q := ha _ k2 k kK
        rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)]
        rcases abs_cases (x k 0 - x (k + (m + n)) 0) with ⟨e, _⟩ | ⟨e, _⟩ <;> rw [e] <;> nlinarith
      · have k2 : k + (m + n) ∉ K := fun h2 => kK (by have := w.shut _ h2 _ hs (by rw [B_add' F, F.self, add_zero, F.symm]; exact hk); rwa [back' F] at this)
        have T0 : (0 : ℝ) ∈ Set.Ico 0 T := ⟨le_rfl, lt_of_le_of_lt ht.1 ht.2⟩
        rw [w.off k kK 0 T0, w.off _ k2 0 T0]; simp
    obtain ⟨I, I0, _, die⟩ := w.die (ρ := (a - 1) / (a + 1)) (s := m + n) st ht
    have := die m b1; rw [back F] at this
    have e : Real.exp (-(4 * I)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have g : 0 ≤ x m t + x n t := add_nonneg (w.x0 _ t ht) (w.x0 _ t ht)
    have r0 : 0 ≤ (a - 1) / (a + 1) := div_nonneg (by linarith) (by linarith)
    have h2 : (a - 1) / (a + 1) * Real.exp (-(4 * I)) * (x m t + x n t) ≤ (a - 1) / (a + 1) * (x m t + x n t) := mul_le_mul_of_nonneg_right (mul_le_of_le_one_right r0 e) g
    have h3 : x m t - x n t ≤ (a - 1) / (a + 1) * (x m t + x n t) := le_trans (le_abs_self _) (le_trans this h2)
    rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)] at h3; nlinarith
  have pair : ∀ m ∈ K, ∀ n ∈ K, ∃ κ : ℝ, 1 ≤ κ ∧ ∀ t ∈ Set.Ico 0 T, x m t ≤ κ * x n t := by
    intro m hm n hn
    have r := w.link m hm n hn
    clear hn; induction r with
    | refl => exact ⟨1, le_rfl, fun t _ => by rw [one_mul]⟩
    | @tail c e _ l ih =>
      obtain ⟨κ, k1, h⟩ := ih
      refine ⟨κ * a, by nlinarith, fun t ht => ?_⟩
      have := one c l.1 e l.2.1 l.2.2 t ht; have := h t ht; nlinarith
  choose! κ k1 hκ using pair
  refine ⟨1 + ∑ m ∈ K, ∑ n ∈ K, κ m n, le_add_of_nonneg_right (sum_nonneg fun m hm => sum_nonneg fun n hn => by linarith [k1 m hm n hn]), fun m hm n hn t ht => ?_⟩
  have h1 := single_le_sum (f := fun n => κ m n) (fun n hn => by linarith [k1 m hm n hn]) hn
  have h2 := single_le_sum (f := fun m => ∑ n ∈ K, κ m n) (fun m hm => sum_nonneg fun n hn => by linarith [k1 m hm n hn]) hm
  simp only at h1 h2
  exact le_trans (hκ m hm n hn t ht) (mul_le_mul_of_nonneg_right (by linarith) (w.x0 n t ht))
/-- **All kinds end up even.** Every frame, every start whose kinds hang together. However small ε is, once any one kind has grown large enough, any two kinds
that are other differ by no more than ε for their size. -/
theorem Together.even (w : Together F K x T) {ε : ℝ} (hε : 0 < ε) : ∃ C : ℝ, ∀ t ∈ Set.Ico 0 T, (∃ k ∈ K, C ≤ x k t) →
    ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → |x m t - x n t| ≤ ε * (x m t + x n t) := by
  obtain ⟨κ, k1, hκ⟩ := w.fixed_ratio
  let d : ℝ := Fintype.card M * κ ^ 2 + 1
  have d0 : 0 < d := by positivity
  -- each kind grows at most like the square of itself
  have sq : ∀ s ∈ K, ∀ u ∈ Set.Ico 0 T, Q F (fun n => x n u) s ≤ d * x s u ^ 2 := by
    intro s hs u hu
    have each : ∀ n ∈ (univ : Finset M), (if F.B s n = 1 then x n u * x (s + n) u else 0) ≤ κ ^ 2 * x s u ^ 2 := by
      intro n _; have xs := w.x0 s u hu
      split_ifs with h
      · by_cases nK : n ∈ K
        · have a1 := hκ n nK s hs u hu; have a2 := hκ (s + n) (w.shut s hs n nK h) s hs u hu
          calc _ ≤ (κ * x s u) * (κ * x s u) := mul_le_mul a1 a2 (w.x0 _ u hu) (by positivity)
            _ = _ := by ring
        · rw [w.off n nK u hu, zero_mul]; positivity
      · positivity
    have := sum_le_card_nsmul univ _ _ each
    rw [nsmul_eq_mul] at this
    calc _ ≤ (Fintype.card M : ℝ) * (κ ^ 2 * x s u ^ 2) := this
      _ ≤ d * x s u ^ 2 := by show _ ≤ (Fintype.card M * κ ^ 2 + 1) * _; nlinarith [sq_nonneg (x s u)]
  let L : ℝ := Real.exp (d / 4 * Real.log (1 / ε))
  refine ⟨κ * (L * ∑ s ∈ K, x s 0), fun t ht ⟨k, hk, hC⟩ m hm n hn h => ?_⟩
  have hs := w.shut m hm n hn h
  have b1 : F.B (m + n) m = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact h
  -- the differences at the start are no more than the sums
  obtain ⟨I, I0, lg, die⟩ := w.die (ρ := 1) (s := m + n) (fun k _ => by
    have T0 : (0 : ℝ) ∈ Set.Ico 0 T := ⟨le_rfl, lt_of_le_of_lt ht.1 ht.2⟩
    rw [one_mul, abs_le]; constructor <;> linarith [w.x0 k 0 T0, w.x0 (k + (m + n)) 0 T0]) ht
  have := die m b1; rw [back F, one_mul] at this
  refine le_trans this (mul_le_mul_of_nonneg_right ?_ (add_nonneg (w.x0 _ t ht) (w.x0 _ t ht)))
  have p0 := w.pos _ hs
  have L0 : 0 < L := Real.exp_pos _
  have big : L * x (m + n) 0 ≤ x (m + n) t := by
    have a1 := hκ k hk _ hs t ht
    have a2 : x (m + n) 0 ≤ ∑ s ∈ K, x s 0 := single_le_sum (f := fun s => x s 0) (fun s hs => (w.pos s hs).le) hs
    have a3 : κ * (L * ∑ s ∈ K, x s 0) ≤ κ * x (m + n) t := le_trans hC a1
    have a4 := le_of_mul_le_mul_left a3 (by linarith)
    exact le_trans (mul_le_mul_of_nonneg_left a2 L0.le) a4
  have l1 := Real.log_le_log (mul_pos L0 p0) big
  rw [Real.log_mul L0.ne' p0.ne', Real.log_exp] at l1
  have l2 := lg d (sq _ hs) hs
  have l3 : Real.log (1 / ε) ≤ 4 * I := by
    have : d * (Real.log (1 / ε)) ≤ d * (4 * I) := by
      have h1 : d / 4 * Real.log (1 / ε) ≤ d * I := le_trans (le_sub_iff_add_le.2 l1) l2
      calc _ = 4 * (d / 4 * Real.log (1 / ε)) := by ring
        _ ≤ 4 * (d * I) := by linarith
        _ = _ := by ring
    exact le_of_mul_le_mul_left this d0
  rw [one_div, Real.log_inv] at l3
  calc Real.exp (-(4 * I)) ≤ Real.exp (Real.log ε) := Real.exp_le_exp.2 (by linarith)
    _ = ε := Real.exp_log hε
end DifferencesDie
#print axioms DifferencesDie.only_balance
#print axioms DifferencesDie.stay
#print axioms DifferencesDie.differences_die
#print axioms DifferencesDie.Together.fixed_ratio
#print axioms DifferencesDie.Together.even
