import Std

namespace Obelisk

abbrev Region (α : Type u) := α → Prop

def Subset (A B : Region α) : Prop := ∀ x, A x → B x

def ProperSubset (A B : Region α) : Prop :=
  Subset A B ∧ ∃ x, B x ∧ ¬ A x

def residual (worked : Region α) : Region α := fun x => ¬ worked x

structure MonotoneMeasure (α : Type u) where
  value : Region α → Nat
  monotone : ∀ {A B}, Subset A B → value A ≤ value B

structure StrictMeasure (α : Type u) extends MonotoneMeasure α where
  strict : ∀ {A B}, ProperSubset A B → value A < value B

/-- A useful failure witness: ordinary monotonicity permits a constant measure. -/
def zeroMeasure (α : Type u) : MonotoneMeasure α where
  value := fun _ => 0
  monotone := by intros; exact Nat.le_refl 0

/-- More worked points leave a smaller residual region. -/
theorem residual_antitone {W W' : Region α} (h : Subset W W') :
    Subset (residual W') (residual W) := by
  intro x hx hWx
  exact hx (h x hWx)

/-- A monotone measure turns residual inclusion into a weak gap decrease. -/
theorem inclusion_implies_nondecreasing_work_gap_nonincrease
    (μ : MonotoneMeasure α) {W W' : Region α} (h : Subset W W') :
    μ.value (residual W') ≤ μ.value (residual W) :=
  μ.monotone (residual_antitone h)

/-- Removing at least one residual point gives a strict gap decrease for a
strictly inclusion-monotone measure. -/
theorem proper_residual_reduction_strictly_decreases_gap
    (μ : StrictMeasure α) {W W' : Region α}
    (h : ProperSubset (residual W') (residual W)) :
    μ.value (residual W') < μ.value (residual W) :=
  μ.strict h

/-- Strict monotonicity is consequential, not cosmetic: there is a proper
residual reduction that the monotone zero measure cannot detect. -/
theorem monotonicity_alone_does_not_force_strict_drop :
    ∃ (μ : MonotoneMeasure Bool) (W W' : Region Bool),
      ProperSubset (residual W') (residual W) ∧
      μ.value (residual W') = μ.value (residual W) := by
  refine ⟨zeroMeasure Bool, (fun _ => False), (fun _ => True), ?_, rfl⟩
  constructor
  · intro x hx
    simp [residual] at hx ⊢
  · exact ⟨false, by simp [residual]⟩

structure BeliefSurfaceMechanism (Belief : Type v) (Point : Type u) where
  update : Belief → Region Point → Region Point
  active : Belief → Prop
  inactive_fixed : ∀ b W, ¬ active b → update b W = W
  active_removes_residual : ∀ b W, active b →
    ProperSubset (residual (update b W)) (residual W)

/-- An inactive belief update leaves every residual membership fact unchanged. -/
theorem inactive_preserves_residual
    (M : BeliefSurfaceMechanism Belief Point) {b : Belief} {W : Region Point}
    (hinactive : ¬ M.active b) :
    residual (M.update b W) = residual W := by
  rw [M.inactive_fixed b W hinactive]

/-- Therefore every residual measure is unchanged by an inactive update. -/
theorem inactive_preserves_measured_gap
    (M : BeliefSurfaceMechanism Belief Point) (μ : Region Point → Nat)
    {b : Belief} {W : Region Point} (hinactive : ¬ M.active b) :
    μ (residual (M.update b W)) = μ (residual W) := by
  rw [inactive_preserves_residual M hinactive]

/-- An active update strictly decreases every declared strict residual measure. -/
theorem active_strictly_decreases_measured_gap
    (M : BeliefSurfaceMechanism Belief Point) (μ : StrictMeasure Point)
    {b : Belief} {W : Region Point} (hactive : M.active b) :
    μ.value (residual (M.update b W)) < μ.value (residual W) :=
  μ.strict (M.active_removes_residual b W hactive)

/-- The update law gives an exact inactive/active effect dichotomy without
claiming that mere belief presence forces motion. -/
theorem update_effect_dichotomy
    (M : BeliefSurfaceMechanism Belief Point) (μ : StrictMeasure Point)
    (b : Belief) (W : Region Point) [Decidable (M.active b)] :
    μ.value (residual (M.update b W)) = μ.value (residual W) ∨
    μ.value (residual (M.update b W)) < μ.value (residual W) := by
  by_cases h : M.active b
  · exact Or.inr (active_strictly_decreases_measured_gap M μ h)
  · exact Or.inl (inactive_preserves_measured_gap M μ.value h)

/-- A threshold policy on a finite list of beliefs. -/
def thresholdSelect (score : Belief → Nat) (threshold : Nat)
    (beliefs : List Belief) : List Belief :=
  beliefs.filter (fun b => threshold ≤ score b)

theorem thresholdSelect_spec [DecidableEq Belief]
    (score : Belief → Nat) (threshold : Nat) (beliefs : List Belief) (b : Belief) :
    b ∈ thresholdSelect score threshold beliefs ↔
      b ∈ beliefs ∧ threshold ≤ score b := by
  simp [thresholdSelect]

/-- Raising the threshold can only remove selected beliefs. -/
theorem thresholdSelect_antitone [DecidableEq Belief]
    (score : Belief → Nat) {low high : Nat} (h : low ≤ high)
    (beliefs : List Belief) :
    ∀ b, b ∈ thresholdSelect score high beliefs →
      b ∈ thresholdSelect score low beliefs := by
  intro b hb
  have hs := (thresholdSelect_spec score high beliefs b).mp hb
  exact (thresholdSelect_spec score low beliefs b).mpr
    ⟨hs.1, Nat.le_trans h hs.2⟩

/-- A supported allocation gives zero effort to every unselected belief. -/
def SupportedAllocation (selected : List Belief) (effort : Belief → Nat) : Prop :=
  ∀ b, b ∉ selected → effort b = 0

theorem below_threshold_gets_zero
    [DecidableEq Belief] (score : Belief → Nat) (threshold : Nat)
    (beliefs : List Belief) (effort : Belief → Nat)
    (hsupport : SupportedAllocation (thresholdSelect score threshold beliefs) effort)
    {b : Belief} (hbelow : score b < threshold) : effort b = 0 := by
  apply hsupport b
  intro hmem
  have hs := (thresholdSelect_spec score threshold beliefs b).mp hmem
  exact Nat.not_le_of_lt hbelow hs.2

/-- Exact rational multiplicative gap update. -/
def contractGap (rate gap : Rat) : Rat := gap * (1 - rate)

theorem rational_gap_contraction
    (gap rate : Rat) (hgap : 0 < gap) (hrate0 : 0 < rate) (hrate1 : rate < 1) :
    0 < contractGap rate gap ∧ contractGap rate gap < gap := by
  constructor
  · apply Rat.mul_pos hgap
    grind
  · have hproduct : 0 < gap * rate := Rat.mul_pos hgap hrate0
    dsimp [contractGap]
    grind

/-- At rate one the nonzero-gap invariant fails immediately. -/
theorem unit_rate_reaches_zero (gap : Rat) : contractGap 1 gap = 0 := by
  grind [contractGap]

/-- At rate zero strict progress fails. -/
theorem zero_rate_is_inactive (gap : Rat) : contractGap 0 gap = gap := by
  grind [contractGap]

/-- Iterating a fixed rational contraction never reaches the ideal in finitely
many steps when the initial gap and rate assumptions are strict. -/
def gapTrajectory (rate initial : Rat) : Nat → Rat
  | 0 => initial
  | n + 1 => contractGap rate (gapTrajectory rate initial n)

theorem rational_gap_trajectory_positive
    (initial rate : Rat) (hinitial : 0 < initial)
    (hrate0 : 0 < rate) (hrate1 : rate < 1) :
    ∀ n, 0 < gapTrajectory rate initial n := by
  intro n
  induction n with
  | zero => exact hinitial
  | succ n ih =>
      exact (rational_gap_contraction (gapTrajectory rate initial n) rate ih hrate0 hrate1).1

/-- Every finite step is strict progress while still preserving nonzero gap. -/
theorem rational_gap_trajectory_strictly_decreases
    (initial rate : Rat) (hinitial : 0 < initial)
    (hrate0 : 0 < rate) (hrate1 : rate < 1) :
    ∀ n, gapTrajectory rate initial (n + 1) < gapTrajectory rate initial n := by
  intro n
  exact (rational_gap_contraction (gapTrajectory rate initial n) rate
    (rational_gap_trajectory_positive initial rate hinitial hrate0 hrate1 n)
    hrate0 hrate1).2

-- Nontrivial executable witness: gap 3/2 at rate 1/3 evaluates to 1.
#eval contractGap (1 / 3 : Rat) (3 / 2 : Rat)

/-- Finite threshold witness. -/
theorem threshold_witness :
    thresholdSelect (fun n : Nat => n) 3 [1, 3, 5, 2] = [3, 5] := by decide

#eval thresholdSelect (fun n : Nat => n) 3 [1, 3, 5, 2]

#print axioms residual_antitone
#print axioms inclusion_implies_nondecreasing_work_gap_nonincrease
#print axioms proper_residual_reduction_strictly_decreases_gap
#print axioms monotonicity_alone_does_not_force_strict_drop
#print axioms inactive_preserves_residual
#print axioms inactive_preserves_measured_gap
#print axioms active_strictly_decreases_measured_gap
#print axioms update_effect_dichotomy
#print axioms thresholdSelect_spec
#print axioms thresholdSelect_antitone
#print axioms below_threshold_gets_zero
#print axioms threshold_witness
#print axioms rational_gap_contraction
#print axioms unit_rate_reaches_zero
#print axioms zero_rate_is_inactive
#print axioms rational_gap_trajectory_positive
#print axioms rational_gap_trajectory_strictly_decreases

end Obelisk
