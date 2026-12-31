import Paths
import Cells

noncomputable section
namespace Process
open Finset Filter Topology Marked
set_option autoImplicit false

variable {V E L : Type*} {G : Graph V E} {x y : V}
variable (w : E → ℝ) (Y : E → Bit) (a : ℝ)

/-- Here w can already include the indicator of one receipt cell. -/
def reward (e : E) : ℝ := w e * (sign (Y e) - a)

def Walk.average (p : Walk G x y) : ℝ := p.cost (reward w Y 0) / p.cost w

theorem Walk.contrast (p : Walk G x y) :
    p.cost (reward w Y a) = p.cost (reward w Y 0) - p.cost w * a := by
  induction p with
  | nil => simp [cost]
  | cons e p ih =>
    simp only [cost, ih]
    simp only [reward]
    ring

theorem Walk.magnitude (p : Walk G x y) (hw : ∀ e, 0 ≤ w e) :
    |p.cost (reward w Y 0)| ≤ p.cost w := by
  induction p with
  | nil => simp [cost]
  | cons e p ih =>
    simp only [cost]
    refine (abs_add_le _ _).trans (add_le_add ?_ ih)
    unfold reward sign
    split <;> simp [abs_of_nonneg (hw e)]

theorem Walk.ratio_bound (p : Walk G x y) (hm : 0 < p.cost w)
    (K : ℝ) (hb : |p.cost (reward w Y a)| ≤ K) :
    |p.average w Y - a| ≤ K / p.cost w := by
  rw [average, div_sub' hm.ne', ← p.contrast w Y a, abs_div, abs_of_pos hm]
  exact div_le_div_of_nonneg_right hb hm.le

theorem Walk.lap_average (p : Walk G x x) {n : ℕ} (hn : 0 < n) :
    (p.laps n).average w Y = p.average w Y := by
  rw [average, cost_laps, cost_laps, mul_div_mul_left _ _ (by exact_mod_cast hn.ne')]
  rfl

variable (G)

/-- Endpoints can vary. The exposure of this particular cell must diverge. -/
def Universal (f : ℝ → ℝ) (b : ℝ) : Prop :=
  ∀ (x y : ℕ → V) (p : ∀ n, Walk G (x n) (y n)),
    Tendsto (fun n => (p n).cost w) atTop atTop →
    Tendsto (fun n => f ((p n).average w Y)) atTop (𝓝 b)

theorem bounded_limit (hb : UniformBound G (reward w Y a))
    (f : ℝ → ℝ) (hf : ContinuousAt f a) :
    Universal G w Y f (f a) := by
  obtain ⟨K, hk⟩ := hb
  intro x y p ht
  apply hf.tendsto.comp (f := fun n => (p n).average w Y)
  rw [← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_abs_tendsto_zero]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (ht.const_div_atTop K) (.of_forall (fun _ => abs_nonneg _)) ?_
  filter_upwards [ht.eventually (eventually_gt_atTop 0)] with n hn
  exact (p n).ratio_bound w Y a hn K (hk _ _ _)

theorem loop_value (f : ℝ → ℝ) (b : ℝ) (h : Universal G w Y f b)
    (p : Walk G x x) (hp : 0 < p.cost w) : f (p.average w Y) = b := by
  have ht : Tendsto (fun n => (p.laps n).cost w) atTop atTop := by
    simp only [Walk.cost_laps]
    exact tendsto_natCast_atTop_atTop.atTop_mul_const hp
  have hl := h (fun _ => x) (fun _ => x) (fun n => p.laps n) ht
  refine tendsto_nhds_unique ?_ hl
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  rw [Walk.lap_average _ _ _ hn]

theorem limit_iff [Fintype V] [Nonempty V] (sc : Strong G) (hw : ∀ e, 0 ≤ w e)
    (f : ℝ → ℝ) (hf : ContinuousAt f a) (uniq : ∀ t, f t = f a → t = a) :
    Universal G w Y f (f a) ↔ ∃ P, Potential G (reward w Y a) P := by
  rw [← closed_iff _ _ sc]
  refine ⟨?_, fun h => bounded_limit G w Y a ((bounded_iff _ _ sc).mpr h) f hf⟩
  intro h x p
  have hm := p.magnitude w Y hw
  rw [p.contrast]
  rcases (le_trans (abs_nonneg _) hm).eq_or_lt with hz | hp
  · rw [← hz] at hm ⊢
    rw [abs_nonpos_iff.mp hm, zero_mul, sub_zero]
  · have eq := uniq _ (loop_value G w Y f _ h p hp)
    rw [Walk.average, div_eq_iff hp.ne'] at eq
    rw [eq, mul_comm, sub_self]

theorem mean_limit_iff [Fintype V] [Nonempty V] (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    Universal G w Y id a ↔ ∃ P, Potential G (reward w Y a) P :=
  limit_iff G w Y a sc hw id continuousAt_id (fun _ h => h)

theorem entropy_limit_iff [Fintype V] [Nonempty V] (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    Universal G w Y H (Real.log 2) ↔ ∃ P, Potential G (reward w Y 0) P := by
  have hc : Continuous H := Real.binEntropy_continuous.comp
    ((continuous_const.add continuous_id).div_const 2)
  have e := (H_eq 0).mpr rfl
  rw [← e]
  exact limit_iff G w Y 0 sc hw H hc.continuousAt
    (fun t ht => (H_eq t).mp (ht.trans e))

section Labels
variable [DecidableEq L] (R : E → L)

/-- The signed excess on each receipt cell has its own vertex potential. -/
def Balanced : Prop := ∀ l, ∃ P, Potential G (reward (cell w R l) Y 0) P

theorem receipt_limit_iff [Fintype V] [Nonempty V] (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    (∀ l, Universal G (cell w R l) Y H (Real.log 2)) ↔ Balanced G w Y R :=
  forall_congr' (fun l => entropy_limit_iff G _ Y sc (cell_nonneg w R hw l))

variable [Fintype E]

theorem excess (μ : E → ℝ) (l : L) :
    mean (cell (fun e => μ e * w e) R l) Y =
    ∑ e, μ e * reward (cell w R l) Y 0 e := by
  apply sum_congr rfl
  intro e _
  unfold reward cell
  split <;> ring

theorem stationary_maximum [Nonempty V] [Fintype L] (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    (∀ μ, Stationary G μ →
      entropyMass (fun e => μ e * w e) R Y = (∑ e, μ e * w e) * Real.log 2)
    ↔ Balanced G w Y R := by
  constructor
  · intro h l
    rw [← closed_iff _ _ sc, ← stationary_iff _ _ sc]
    intro μ hm
    rw [← excess]
    exact (maximum_iff _ _ _ (fun e => mul_nonneg (hm.1 e) (hw e))).mp (h μ hm) l
  · intro h μ hm
    apply (maximum_iff _ _ _ (fun e => mul_nonneg (hm.1 e) (hw e))).mpr
    intro l
    rw [excess]
    exact (stationary_iff _ _ sc).mpr ((closed_iff _ _ sc).mpr (h l)) μ hm

theorem loop_maximum [Nonempty V] [DecidableEq E] [Fintype L]
    (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    (∀ x (p : Walk G x x),
      entropyMass (fun e => p.count e * w e) R Y = (∑ e, p.count e * w e) * Real.log 2)
    ↔ Balanced G w Y R := by
  constructor
  · intro h l
    rw [← closed_iff _ _ sc]
    intro x p
    rw [← p.empirical, ← excess]
    exact (maximum_iff _ _ _ (fun e => mul_nonneg (p.count_nonneg e) (hw e))).mp (h x p) l
  · intro h x p
    apply (maximum_iff _ _ _ (fun e => mul_nonneg (p.count_nonneg e) (hw e))).mpr
    intro l
    rw [excess, p.empirical]
    exact (closed_iff _ _ sc).mpr (h l) x p

end Labels

/-- Concavity along the chord from a balanced sign to a pure sign. -/
theorem chord (t : ℝ) (ht : |t| ≤ 1) :
    (1 - |t|) * Real.log 2 ≤ H t := by
  have h := Real.strictConcave_binEntropy.concaveOn.2
    (show (2⁻¹ : ℝ) ∈ Set.Icc 0 1 by constructor <;> norm_num)
    (show (1 : ℝ) ∈ Set.Icc 0 1 by constructor <;> norm_num)
    (sub_nonneg.mpr ht) (abs_nonneg t) (by ring)
  simp only [smul_eq_mul, Real.binEntropy_two_inv, Real.binEntropy_one, mul_zero,
    add_zero, mul_one] at h
  have eq : (1 - |t|) * 2⁻¹ + |t| = (1 + |t|) / 2 := by ring
  rw [eq] at h
  rcases le_total 0 t with hp | hn
  · rw [abs_of_nonneg hp] at h ⊢; exact h
  · have he : (1 + |t|) / 2 = 1 - (1 + t) / 2 := by rw [abs_of_nonpos hn]; ring
    rw [he, Real.binEntropy_one_sub] at h
    exact h

theorem cell_gap (m d : ℝ) (h : |d| ≤ m) :
    0 ≤ m * (Real.log 2 - H (d / m)) ∧ m * (Real.log 2 - H (d / m)) ≤ |d| * Real.log 2 := by
  have hm := (abs_nonneg _).trans h
  refine ⟨mul_nonneg hm (sub_nonneg.mpr Real.binEntropy_le_log_two), ?_⟩
  rcases hm.eq_or_lt with he | hp
  · rw [← he, zero_mul]
    exact mul_nonneg (abs_nonneg _) (Real.log_nonneg (by norm_num))
  have hv : |d / m| ≤ 1 := by
    rw [abs_div, abs_of_pos hp, div_le_iff₀ hp, one_mul]
    exact h
  have hc := chord _ hv
  rw [abs_div, abs_of_pos hp] at hc
  calc
    _ ≤ m * ((|d| / m) * Real.log 2) := by
      apply mul_le_mul_of_nonneg_left _ hm
      linarith
    _ = _ := by rw [← mul_assoc, mul_div_cancel₀ _ hp.ne']

section Aggregate
variable [DecidableEq L] [Fintype L] (R : E → L) {G}

/-- Missing conditional entropy in nats times the total exposure of the walk. -/
def Walk.gap (p : Walk G x y) : ℝ :=
  ∑ l, p.cost (cell w R l) * (Real.log 2 - H (p.average (cell w R l) Y))

theorem Walk.gap_laps (p : Walk G x x) {n : ℕ} (hn : 0 < n) :
    (p.laps n).gap w Y R = n * p.gap w Y R := by
  simp only [gap, cost_laps, lap_average _ _ _ hn, mul_sum, mul_assoc]

theorem Walk.gap_estimate (hw : ∀ e, 0 ≤ w e) (p : Walk G x y) :
    0 ≤ p.gap w Y R ∧ p.gap w Y R ≤
      ∑ l, |p.cost (reward (cell w R l) Y 0)| * Real.log 2 := by
  have hc (l : L) := cell_gap _ _ (p.magnitude _ Y (cell_nonneg w R hw l))
  exact ⟨sum_nonneg (fun l _ => (hc l).1), sum_le_sum (fun l _ => (hc l).2)⟩

theorem Walk.gap_eq [Fintype E] [DecidableEq E] (p : Walk G x y) :
    p.gap w Y R = p.cost w * Real.log 2 - entropyMass (fun e => p.count e * w e) R Y := by
  have mass (l : L) :
      (∑ e, cell (fun e => p.count e * w e) R l e) = p.cost (cell w R l) := by
    rw [← p.empirical]
    simp [cell]
  have all : ∑ l, p.cost (cell w R l) = p.cost w := by
    simp only [← mass]
    rw [total, p.empirical]
  simp only [gap, entropyMass, normalized_mean, excess, p.empirical, mass, average,
    mul_sub, sum_sub_distrib, ← sum_mul, all]

variable (G)

theorem gap_bounded [Fintype V] [Nonempty V] (sc : Strong G) (hw : ∀ e, 0 ≤ w e)
    (h : Balanced G w Y R) :
    ∃ K : ℝ, ∀ x y (p : Walk G x y), 0 ≤ p.gap w Y R ∧ p.gap w Y R ≤ K := by
  have bounds (l : L) : UniformBound G (reward (cell w R l) Y 0) :=
    (bounded_iff _ _ sc).mpr ((closed_iff _ _ sc).mpr (h l))
  unfold UniformBound at bounds
  choose K hK using bounds
  refine ⟨∑ l, K l * Real.log 2, ?_⟩
  intro x y p
  have hp := p.gap_estimate w Y R hw
  refine ⟨hp.1, hp.2.trans (sum_le_sum ?_)⟩
  intro l _
  exact mul_le_mul_of_nonneg_right (hK l _ _ p) (Real.log_nonneg (by norm_num))

/-- A diverging total exposure suffices for aggregate entropy. No lower bound on the
relative frequency of any particular cell is needed. -/
def AggregateLimit : Prop :=
  ∀ (x y : ℕ → V) (p : ∀ n, Walk G (x n) (y n)),
    Tendsto (fun n => (p n).cost w) atTop atTop →
    Tendsto (fun n => (p n).gap w Y R / (p n).cost w) atTop (𝓝 0)

theorem aggregate_iff [Fintype V] [Nonempty V] [Fintype E]
    (sc : Strong G) (hw : ∀ e, 0 ≤ w e) :
    AggregateLimit G w Y R ↔ Balanced G w Y R := by
  classical
  constructor
  · intro h
    rw [← loop_maximum _ _ _ _ sc hw]
    intro x p
    rw [p.empirical, eq_comm, ← sub_eq_zero, ← p.gap_eq]
    rcases ((abs_nonneg _).trans (p.magnitude w Y hw)).eq_or_lt with he | hp
    · have empty : ∀ e, p.count e * w e = 0 := by
        rw [← p.empirical] at he
        simpa only [mem_univ, forall_const] using
          (sum_eq_zero_iff_of_nonneg (s := univ)
            (fun e _ => mul_nonneg (p.count_nonneg e) (hw e))).mp he.symm
      rw [p.gap_eq, ← he]
      simp [entropyMass, cell, empty]
    · have ht : Tendsto (fun n => (p.laps n).cost w) atTop atTop := by
        simp only [Walk.cost_laps]
        exact tendsto_natCast_atTop_atTop.atTop_mul_const hp
      have hl := h (fun _ => x) (fun _ => x) (fun n => p.laps n) ht
      have hc : p.gap w Y R / p.cost w = 0 := by
        refine tendsto_nhds_unique ?_ hl
        apply tendsto_const_nhds.congr'
        filter_upwards [eventually_gt_atTop 0] with n hn
        rw [p.gap_laps _ _ _ hn, p.cost_laps, mul_div_mul_left _ _ (by exact_mod_cast hn.ne')]
      exact (div_eq_zero_iff.mp hc).resolve_right hp.ne'
  · intro h x y p ht
    obtain ⟨K, hk⟩ := gap_bounded G w Y R sc hw h
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      (ht.const_div_atTop K) ?_ ?_
    · filter_upwards [ht.eventually (eventually_gt_atTop 0)] with n hn
      exact div_nonneg (hk _ _ _).1 hn.le
    · filter_upwards [ht.eventually (eventually_gt_atTop 0)] with n hn
      exact div_le_div_of_nonneg_right (hk _ _ _).2 hn.le
end Aggregate

#print axioms Walk.contrast
#print axioms Walk.magnitude
#print axioms Walk.ratio_bound
#print axioms Walk.lap_average
#print axioms bounded_limit
#print axioms loop_value
#print axioms limit_iff
#print axioms mean_limit_iff
#print axioms entropy_limit_iff
#print axioms receipt_limit_iff
#print axioms excess
#print axioms stationary_maximum
#print axioms loop_maximum
#print axioms chord
#print axioms cell_gap
#print axioms Walk.gap_laps
#print axioms Walk.gap_estimate
#print axioms Walk.gap_eq
#print axioms gap_bounded
#print axioms aggregate_iff
end Process
