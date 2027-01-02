import Std

namespace ObeliskRepair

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

/-! ## Diagnosed history: faithful reproduction of the failed interface -/

namespace FailedOriginal

structure BeliefSurfaceMechanism (Belief : Type v) (Point : Type u) where
  update : Belief → Region Point → Region Point
  active : Belief → Prop
  inactive_fixed : ∀ b W, ¬ active b → update b W = W
  active_removes_residual : ∀ b W, active b →
    ProperSubset (residual (update b W)) (residual W)

/-- This is the original active consequence. It is logically valid but its
premise is impossible for every inhabitant of the original interface. -/
theorem active_strictly_decreases_measured_gap
    (M : BeliefSurfaceMechanism Belief Point) (μ : StrictMeasure Point)
    {b : Belief} {W : Region Point} (hactive : M.active b) :
    μ.value (residual (M.update b W)) < μ.value (residual W) :=
  μ.strict (M.active_removes_residual b W hactive)

end FailedOriginal

/-- The universal quantifier over `W` can be instantiated by the universally
worked region. Its residual is empty, which has no proper subset. -/
theorem original_active_impossible
    (M : FailedOriginal.BeliefSurfaceMechanism Belief Point) (b : Belief) :
    ¬ M.active b := by
  intro hb
  have h := M.active_removes_residual b (fun _ => True) hb
  rcases h.2 with ⟨x, hx, _⟩
  exact hx trivial

/-- Consequently every update in every original mechanism is the identity. -/
theorem original_update_is_always_fixed
    (M : FailedOriginal.BeliefSurfaceMechanism Belief Point)
    (b : Belief) (W : Region Point) : M.update b W = W :=
  M.inactive_fixed b W (original_active_impossible M b)

/-- Thus the original advertised active/inactive dichotomy collapses to its
inactive equality branch for every belief and every state. -/
theorem original_dichotomy_collapses
    (M : FailedOriginal.BeliefSurfaceMechanism Belief Point)
    (μ : Region Point → Nat) (b : Belief) (W : Region Point) :
    μ (residual (M.update b W)) = μ (residual W) := by
  rw [original_update_is_always_fixed M b W]

/-- The original strict-decrease theorem is vacuous: its active premise yields
`False` before the measure or state is used. -/
theorem original_active_result_is_vacuous
    (M : FailedOriginal.BeliefSurfaceMechanism Belief Point)
    (b : Belief) (P : Prop) : M.active b → P := by
  intro hb
  exact False.elim (original_active_impossible M b hb)

/-- The failed interface itself is consistent, but only with inert updates. -/
def originalInertMechanism (Belief Point) :
    FailedOriginal.BeliefSurfaceMechanism Belief Point where
  update := fun _ W => W
  active := fun _ => False
  inactive_fixed := by intros; rfl
  active_removes_residual := by intros b W h; contradiction

/-! ## Corrected signed residual-region interface

`residualOf s` is primitive: it is the open intervening region adjacent to a
fixed ideal, not the complement of an alleged set of processed cells.
`Admissible` says the ideal boundary is unoccupied and the gap is nonempty.
-/

def Admissible (ideal : Region Point) (residualOf : State → Region Point)
    (s : State) : Prop :=
  (∀ x, ideal x → ¬ residualOf s x) ∧ ∃ x, residualOf s x

inductive Effect where
  | inward | outward | inactive
  deriving DecidableEq, Repr

structure SignedResidualMechanism
    (Belief : Type v) (State : Type w) (Point : Type u)
    (ideal : Region Point) (residualOf : State → Region Point) where
  update : Belief → State → State
  effect : Belief → State → Effect
  all_states_admissible : ∀ s, Admissible ideal residualOf s
  inactive_fixed : ∀ b s, effect b s = .inactive → update b s = s
  inward_contracts : ∀ b s, effect b s = .inward →
    ProperSubset (residualOf (update b s)) (residualOf s)
  outward_expands : ∀ b s, effect b s = .outward →
    ProperSubset (residualOf s) (residualOf (update b s))

/-- Definition consequence: an update cannot occupy the fixed ideal. -/
theorem update_excludes_ideal
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (b : Belief) (s : State) :
    ∀ x, ideal x → ¬ residualOf (M.update b s) x :=
  (M.all_states_admissible (M.update b s)).1

/-- Definition consequence: every updated residual remains nonempty. -/
theorem update_positive
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (b : Belief) (s : State) : ∃ x, residualOf (M.update b s) x :=
  (M.all_states_admissible (M.update b s)).2

/-- Conditional measurement consequence of the selected strict measure. -/
theorem inward_strictly_decreases_measure
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (μ : StrictMeasure Point) {b : Belief} {s : State}
    (h : M.effect b s = .inward) :
    μ.value (residualOf (M.update b s)) < μ.value (residualOf s) :=
  μ.strict (M.inward_contracts b s h)

/-- Conditional measurement consequence for an outward action. -/
theorem outward_strictly_increases_measure
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (μ : StrictMeasure Point) {b : Belief} {s : State}
    (h : M.effect b s = .outward) :
    μ.value (residualOf s) < μ.value (residualOf (M.update b s)) :=
  μ.strict (M.outward_expands b s h)

/-- Inactivity is genuine stasis, not the negation of an impossible predicate. -/
theorem inactive_preserves_measure
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (μ : Region Point → Nat) {b : Belief} {s : State}
    (h : M.effect b s = .inactive) :
    μ (residualOf (M.update b s)) = μ (residualOf s) := by
  rw [M.inactive_fixed b s h]

/-- Finite execution. -/
def run
    (M : SignedResidualMechanism Belief State Point ideal residualOf) :
    List Belief → State → State
  | [], s => s
  | b :: bs, s => run M bs (M.update b s)

/-- Universal finite-step positivity invariant. -/
theorem run_positive
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (actions : List Belief) (s : State) :
    ∃ x, residualOf (run M actions s) x :=
  (M.all_states_admissible (run M actions s)).2

/-- Universal finite-step non-attainment of the fixed ideal. -/
theorem run_excludes_ideal
    (M : SignedResidualMechanism Belief State Point ideal residualOf)
    (actions : List Belief) (s : State) :
    ∀ x, ideal x → ¬ residualOf (run M actions s) x :=
  (M.all_states_admissible (run M actions s)).1

/-! ## Explicit rational inhabitant and computed witness -/

structure PositiveRatGap where
  gap : Rat
  positive : 0 < gap

inductive RatAction where
  | inward | outward | pause
  deriving DecidableEq, Repr

def idealZero : Region Rat := fun x => x = 0

def rationalResidual (s : PositiveRatGap) : Region Rat :=
  fun x => 0 < x ∧ x ≤ s.gap

private theorem half_positive (x : Rat) (hx : 0 < x) : 0 < x * (1 / 2) := by
  apply Rat.mul_pos hx
  grind

private theorem half_lt_self (x : Rat) (hx : 0 < x) : x * (1 / 2) < x := by
  grind

private theorem add_one_positive (x : Rat) (hx : 0 < x) : 0 < x + 1 := by
  grind


def ratUpdate : RatAction → PositiveRatGap → PositiveRatGap
  | .inward, s => ⟨s.gap * (1 / 2), half_positive s.gap s.positive⟩
  | .outward, s => ⟨s.gap + 1, add_one_positive s.gap s.positive⟩
  | .pause, s => s

def ratEffect : RatAction → PositiveRatGap → Effect
  | .inward, _ => .inward
  | .outward, _ => .outward
  | .pause, _ => .inactive

/-- A constructed, not assumed, signed mechanism with all three actions. -/
def rationalSignedMechanism :
    SignedResidualMechanism RatAction PositiveRatGap Rat idealZero rationalResidual where
  update := ratUpdate
  effect := ratEffect
  all_states_admissible := by
    intro s
    constructor
    · intro x hx hres
      simp [idealZero] at hx
      subst x
      exact Rat.lt_irrefl hres.1
    · exact ⟨s.gap, s.positive, Rat.le_refl⟩
  inactive_fixed := by
    intro b s h
    cases b <;> simp [ratEffect, ratUpdate] at h ⊢
  inward_contracts := by
    intro b s h
    cases b with
    | inward =>
        constructor
        · intro x hx
          change 0 < x ∧ x ≤ s.gap * (1 / 2) at hx
          exact ⟨hx.1, Rat.le_trans hx.2 (Rat.le_of_lt (half_lt_self s.gap s.positive))⟩
        · refine ⟨s.gap, ⟨s.positive, Rat.le_refl⟩, ?_⟩
          intro hs
          change 0 < s.gap ∧ s.gap ≤ s.gap * (1 / 2) at hs
          have hlt := half_lt_self s.gap s.positive
          grind
    | outward => simp [ratEffect] at h
    | pause => simp [ratEffect] at h
  outward_expands := by
    intro b s h
    cases b with
    | inward => simp [ratEffect] at h
    | outward =>
        constructor
        · intro x hx
          change 0 < x ∧ x ≤ s.gap at hx
          change 0 < x ∧ x ≤ s.gap + 1
          exact ⟨hx.1, by grind⟩
        · refine ⟨s.gap + 1, ⟨add_one_positive s.gap s.positive, Rat.le_refl⟩, ?_⟩
          intro hs
          change 0 < s.gap + 1 ∧ s.gap + 1 ≤ s.gap at hs
          grind
    | pause => simp [ratEffect] at h


def initialGap : PositiveRatGap := ⟨4, by decide⟩

/-- Concrete measurement theorem: the explicit inward action reduces the
rational gap, with no assumed `StrictMeasure`. -/
theorem rational_inward_gap_decreases (s : PositiveRatGap) :
    (ratUpdate .inward s).gap < s.gap :=
  half_lt_self s.gap s.positive

/-- Concrete measurement theorem for outward motion. -/
theorem rational_outward_gap_increases (s : PositiveRatGap) :
    s.gap < (ratUpdate .outward s).gap := by
  change s.gap < s.gap + 1
  grind

/-- Concrete measurement theorem for inactivity. -/
theorem rational_pause_gap_fixed (s : PositiveRatGap) :
    (ratUpdate .pause s).gap = s.gap := rfl

/-- Concrete finite-step positivity: the explicit mechanism cannot produce a
zero or negative rational gap after any finite action list. -/
theorem rational_run_gap_positive (actions : List RatAction) (s : PositiveRatGap) :
    0 < (run rationalSignedMechanism actions s).gap :=
  (run rationalSignedMechanism actions s).positive

/-- Executable trace includes the initial gap and every subsequent gap. -/
def traceValues
    (M : SignedResidualMechanism RatAction PositiveRatGap Rat idealZero rationalResidual) :
    List RatAction → PositiveRatGap → List Rat
  | [], s => [s.gap]
  | b :: bs, s => s.gap :: traceValues M bs (M.update b s)

/-- Computed witness exercising inward (4→2), outward (2→3), and inactive
(3→3), while every represented state has a strictly positive gap. -/
theorem computed_three_effect_trace :
    traceValues rationalSignedMechanism
      [.inward, .outward, .pause] initialGap = [4, 2, 3, 3] := by
  simp [traceValues, rationalSignedMechanism, ratUpdate, initialGap]
  grind

theorem witness_effects_all_three :
    rationalSignedMechanism.effect .inward initialGap = .inward ∧
    rationalSignedMechanism.effect .outward initialGap = .outward ∧
    rationalSignedMechanism.effect .pause initialGap = .inactive := by
  decide

/-! ## Valid independent rational and threshold results retained -/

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

theorem rational_gap_trajectory_strictly_decreases
    (initial rate : Rat) (hinitial : 0 < initial)
    (hrate0 : 0 < rate) (hrate1 : rate < 1) :
    ∀ n, gapTrajectory rate initial (n + 1) < gapTrajectory rate initial n := by
  intro n
  exact (rational_gap_contraction (gapTrajectory rate initial n) rate
    (rational_gap_trajectory_positive initial rate hinitial hrate0 hrate1 n)
    hrate0 hrate1).2

def thresholdSelect (score : Belief → Nat) (threshold : Nat)
    (beliefs : List Belief) : List Belief :=
  beliefs.filter (fun b => threshold ≤ score b)

theorem thresholdSelect_spec [DecidableEq Belief]
    (score : Belief → Nat) (threshold : Nat) (beliefs : List Belief) (b : Belief) :
    b ∈ thresholdSelect score threshold beliefs ↔
      b ∈ beliefs ∧ threshold ≤ score b := by
  simp [thresholdSelect]

theorem threshold_witness :
    thresholdSelect (fun n : Nat => n) 3 [1, 3, 5, 2] = [3, 5] := by decide

#eval traceValues rationalSignedMechanism [.inward, .outward, .pause] initialGap

#print axioms original_active_impossible
#print axioms FailedOriginal.active_strictly_decreases_measured_gap
#print axioms original_update_is_always_fixed
#print axioms original_dichotomy_collapses
#print axioms original_active_result_is_vacuous
#print axioms update_excludes_ideal
#print axioms update_positive
#print axioms inward_strictly_decreases_measure
#print axioms outward_strictly_increases_measure
#print axioms inactive_preserves_measure
#print axioms run_positive
#print axioms run_excludes_ideal
#print axioms rationalSignedMechanism
#print axioms half_positive
#print axioms half_lt_self
#print axioms add_one_positive
#print axioms rational_inward_gap_decreases
#print axioms rational_outward_gap_increases
#print axioms rational_pause_gap_fixed
#print axioms rational_run_gap_positive
#print axioms computed_three_effect_trace
#print axioms witness_effects_all_three
#print axioms rational_gap_contraction
#print axioms rational_gap_trajectory_positive
#print axioms rational_gap_trajectory_strictly_decreases
#print axioms thresholdSelect_spec
#print axioms threshold_witness

end ObeliskRepair
