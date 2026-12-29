import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic
/-! # Differences die, in every frame

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 132, for any number of pairs. For large starts, with no comparison favoured,
the number x(m) of things of meaning m grows by x(m)' = the sum of x(n) x(m + n) over all n other to m (`Q`). Every frame.
1. `diff_law`, `sum_law`: take two kinds that are other, m and m + s, so that s is what they make. Their sum and their difference follow one and the
   same law, but for one term: 2 x(s) pushes the sum up and the difference down.
2. `only_balance`: so if growth keeps the proportions, any two kinds that are other, and whose sum is there, are equally common.
3. `differences_die`: from any start, the difference for its size falls at least as fast as exp(-4 I), where I is all that has been there of s so far.
On paper: when growth runs away, I goes to infinity for each s, so all kinds that hang together become equally common (CHAIN.md, step 132). -/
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
end DifferencesDie
#print axioms DifferencesDie.only_balance
#print axioms DifferencesDie.stay
#print axioms DifferencesDie.differences_die
