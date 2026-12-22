import Mathlib
import Obelisk.StateLaw

/-!
# Draft: a controller as a factorization of the transition law

Status: **draft**, outside the preserved Lean project and imported by nothing. Elaborated from
`theory/proofs/lean/` with
`lake env lean ../../formalization/draft/Controller.lean`.

The control-theory vocabulary — plant, set point, sensor, effector, controller — is not a new
primitive. In the record it is a *factorization* of the transition law:

* the **plant** is the state type `Σ`, whose transition law is a kernel;
* the **set point** is a reference value in a configuration type `C`, and the **deviation** is a
  distance from a state's configuration to that reference;
* the **sensor** is a measurable map `sense : Σ → O`; it is the only access the controller has;
* the **controller** is a measurable map `act : O → Θ` from observation to a control parameter;
* the **effector** is a family of kernels `effector : Θ → Kernel Σ Σ`, parameterized by that
  parameter;
* the closed loop is `controlled s = effector (act (sense s)) s`.

Three consequences are proved below and they are the point of writing it this way:

* `action_depends_only_on_observation` — the control parameter is a function of the observation
  alone; two plant states the sensor cannot tell apart receive the same parameter, whatever their
  histories are.
* `same_law_of_state_independent_effector` — when the effector acts open-loop, those two states also
  get the same next-state law.
* `needs_richer_observation` — under the explicit state-independent-effector hypothesis,
  different next-state measures require different sensed observations. This does not
  establish a general separation theorem for integral or adaptive controllers.

`Kernel` alone is not a normalized probability kernel. This structure supplies neither
`IsMarkovKernel` instances nor a probability path law/MarkovProperty bridge. The
arbitrary `distance` is not identified with the exterior volume measurement.

What this module does not do: it selects no control law, no distance, no set-point dynamics and no
claim that any real system is regulated. `Regulating` is a hypothesis about a chosen closed loop.
-/

namespace Obelisk.Control

open MeasureTheory ProbabilityTheory

open scoped ENNReal

/-- A controller acting on a plant through one observation and one effector family. -/
structure Controller (Plant Obs Param Cfg : Type*) [MeasurableSpace Plant] [MeasurableSpace Obs]
    [MeasurableSpace Param] [MeasurableSpace Cfg] where
  /-- The sensor: the controller's only access to the plant. -/
  sense : Plant → Obs
  sense_measurable : Measurable sense
  /-- The controller proper: observation to control parameter. -/
  act : Obs → Param
  act_measurable : Measurable act
  /-- The effector family, parameterized by the controller's output. -/
  effector : Param → Kernel Plant Plant
  /-- The plant's configuration projection, used to state deviation. -/
  config : Plant → Cfg
  config_measurable : Measurable config
  /-- The set point. -/
  reference : Cfg
  /-- The deviation functional. -/
  distance : Cfg → Cfg → ℝ≥0∞
  /-- The closed loop. -/
  controlled : Kernel Plant Plant
  /-- The closed loop is exactly the effector evaluated on the sensed observation. -/
  factorizes : ∀ s, controlled s = effector (act (sense s)) s

variable {Plant Obs Param Cfg : Type*} [MeasurableSpace Plant] [MeasurableSpace Obs]
  [MeasurableSpace Param] [MeasurableSpace Cfg]

/-- **The controller's action is a function of the observation alone.** Two plant states that the
sensor cannot tell apart receive the same control parameter, whatever their histories are. This is
the information bound the sensor imposes, and it is structural: it holds for every controller of
this shape. -/
theorem action_depends_only_on_observation (c : Controller Plant Obs Param Cfg) {s t : Plant}
    (h : c.sense s = c.sense t) : c.act (c.sense s) = c.act (c.sense t) := by
  rw [h]

/-- If the effector acts open-loop — its output does not depend on the plant state, only on the
control parameter — then two states with the same observation also have the same next-state law. -/
theorem same_law_of_state_independent_effector (c : Controller Plant Obs Param Cfg)
    (hstate : ∀ (θ : Param) (s t : Plant), c.effector θ s = c.effector θ t) {s t : Plant}
    (h : c.sense s = c.sense t) : c.controlled s = c.controlled t := by
  rw [c.factorizes s, c.factorizes t, h]
  exact hstate _ _ _

/-- With a state-independent effector, different next-state measures require different
observations. The `hstate` hypothesis is essential; this is not a general theorem about
all memoryless, integral or adaptive control architectures. -/
theorem needs_richer_observation (c : Controller Plant Obs Param Cfg)
    (hstate : ∀ (θ : Param) (s t : Plant), c.effector θ s = c.effector θ t) {s t : Plant}
    (h : c.controlled s ≠ c.controlled t) : c.sense s ≠ c.sense t :=
  fun hh => h (same_law_of_state_independent_effector c hstate hh)

/-- Regulation: the expected deviation after one step does not exceed the present deviation. This is
a one-step Lyapunov condition on the chosen closed loop, not a claim about any real system. -/
def Regulating (c : Controller Plant Obs Param Cfg) : Prop :=
  ∀ s, ∫⁻ s', c.distance (c.config s') c.reference ∂(c.controlled s)
      ≤ c.distance (c.config s) c.reference

/-! ### A toy closed loop that regulates

Two configurations: `0` at the set point, `1` away from it. A memoryless controller returns the
plant to `0` in one step, so the expected deviation is `0` at every state. -/

section Toy

/-- The plant state is its configuration: at `0` or away from it at `1`. -/
abbrev Cfg2 := Fin 2

/-- Deviation is `0` at the set point and `1` away from it. -/
def toyDistance : Cfg2 → Cfg2 → ℝ≥0∞ := fun a r => if a = r then 0 else 1

/-- The effector: return to configuration `0` with probability one, whatever the parameter. -/
noncomputable def toyEffector : Unit → Kernel Cfg2 Cfg2 :=
  fun _ => Kernel.deterministic (fun _ => 0) (measurable_of_finite _)

/-- A memoryless controller for the toy plant. -/
noncomputable def toyController : Controller Cfg2 Unit Unit Cfg2 where
  sense := fun _ => ()
  sense_measurable := measurable_of_finite _
  act := fun _ => ()
  act_measurable := measurable_of_finite _
  effector := toyEffector
  config := id
  config_measurable := measurable_id
  reference := 0
  distance := toyDistance
  controlled := Kernel.deterministic (fun _ => 0) (measurable_of_finite _)
  factorizes := by
    intro s
    simp [toyEffector]

/-- The toy closed loop regulates: expected deviation after one step is `0`. -/
theorem toy_regulating : Regulating toyController := by
  intro s
  simp [toyController, toyDistance]

/-- The toy controller's effector ignores the plant state, and its observation carries no
information, so the closed loop gives the same law at both plant states. -/
theorem toy_blind {s t : Cfg2} : toyController.controlled s = toyController.controlled t :=
  same_law_of_state_independent_effector toyController (fun _ _ _ => rfl) rfl

end Toy

end Obelisk.Control
