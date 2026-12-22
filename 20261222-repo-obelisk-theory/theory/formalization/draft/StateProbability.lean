import Mathlib
import Obelisk.StateLaw

/-!
# Draft: a bounded probability / state bridge

Status: **draft**, outside the preserved Lean project and imported by nothing. Elaborated from
`theory/proofs/lean/` with
`lake env lean ../../formalization/draft/StateProbability.lean`.

## What this module does

It states, with real probability objects, the bridge that the relational scaffold
(`StateKernel.lean`) only sketches:

* `MeasurableView` — an abstract measurable state type with measurable configuration and trace
  projections. The state is not enumerated; the pair of projections is named, not exhaustive.
* a genuine probability kernel `κ : Kernel St St` with `[IsMarkovKernel κ]`.
* `MarkovProperty κ P` — the process-level condition, stated for every `n` over the whole
  history: the conditional law of the next state given the past is `κ` applied to the present
  state. This is a **hypothesis about a process measure `P`**, not a consequence of having
  declared a kernel.
* `process_law_kernel_mismatch` — an explicit counterexample showing that `IsMarkovKernel κ` does
  not give `MarkovProperty κ P` for an arbitrary law `P`. It is a mismatch between a specified law
  and a specified kernel; the same path law is Markov with the identity kernel.
* `SufficientProcess` — the bundle an application must supply: state type, kernel, process law, and
  the Markov property as a field. The initial law is the time-`0` marginal of the process law,
  derived rather than carried as a second field.
* the measurement component connected to the **existing State Law**: `L3` is read through
  `WindowData.L3`, not through a second, weaker reading function.
* finite process examples with **specified initial laws**: full-state Markov behaviour for the
  Dirac law of an iterated path; preservation under a lumpable configuration projection, where the
  observed process is Markov with the induced kernel; and loss, where two observed histories of the
  same length, both ending at configuration `0` and both of probability `1/4`, have different
  conditional next laws (probability `1` versus `0` of configuration `1`).

## Scope

Discrete time `ℕ`, one time-homogeneous kernel used at every step, finite state spaces in the
examples. That is this draft's specialization. It is not a consequence of predictive sufficiency
in the general theory, and no continuous-time or time-inhomogeneous statement is claimed.

## What this module does not do

It does not select trace contents, a target mechanism, charge, a drawing rule, a normalization
formula, or any empirical application. It proves nothing about whether any real system's law is
Markov at the state level; that is C-035's empirical question.
-/

namespace Obelisk.Bridge

open MeasureTheory ProbabilityTheory

open scoped ENNReal

/-! ### Measurable state and projections -/

/-- A measurable view of a predictive state: an abstract state type with a measurable
configuration projection and a measurable trace projection. Neither projection is claimed to be
exhaustive, and no further internal structure is asserted. -/
structure MeasurableView (St Trace C : Type*) [MeasurableSpace St] [MeasurableSpace Trace]
    [MeasurableSpace C] where
  /-- The configuration projection. `C` is the configuration type an application uses (in the
  record, a set of expressions). -/
  config : St → C
  config_measurable : Measurable config
  /-- The trace projection. Its contents and mechanism are not selected. -/
  trace : St → Trace
  trace_measurable : Measurable trace

/-- A configuration projection does not determine the state when two states differ in trace. -/
theorem config_not_determining {St Trace C : Type*} [MeasurableSpace St] [MeasurableSpace Trace]
    [MeasurableSpace C] (v : MeasurableView St Trace C) {s t : St}
    (ht : v.trace s ≠ v.trace t) : s ≠ t := by
  intro h
  exact ht (congrArg v.trace h)

/-! ### The process-level condition

The history up to `n` is an element of `Fin (n + 1) → St`. The condition says that the joint law
of the history and the next state is obtained by applying `κ` to the present state alone. It is
the standard one-step Markov condition, quantified over every `n`, and it is a statement about
the law `P` — not about `κ`. -/

/-- The next state depends on the past only through the present state. -/
def MarkovProperty {St : Type*} [MeasurableSpace St] (κ : Kernel St St)
    (P : Measure (ℕ → St)) : Prop :=
  ∀ n : ℕ,
    P.map (fun x : ℕ → St => ((fun i : Fin (n + 1) => x i), x (n + 1))) =
      (P.map (fun x : ℕ → St => fun i : Fin (n + 1) => x i)).bind
        (fun f => (κ (f ⟨n, Nat.lt_succ_self n⟩)).map (fun t => (f, t)))

/-- **A process/kernel mismatch.** The law of the constant-`true` path and the flipping kernel
disagree: the process never moves while the kernel always moves, so this law is not Markov *with
this kernel*. The same path law is Markov with the identity kernel, which is why the theorem is a
mismatch between a specified law and a specified kernel, not a claim that the law is intrinsically
non-Markov. Declaring a kernel therefore establishes nothing about any particular law. -/
theorem process_law_kernel_mismatch :
    ∃ (κ : Kernel Bool Bool) (_ : IsMarkovKernel κ) (P : Measure (ℕ → Bool)),
      ¬ MarkovProperty κ P := by
  let κ : Kernel Bool Bool :=
    Kernel.deterministic (fun b : Bool => !b) (measurable_of_finite (fun b : Bool => !b))
  refine ⟨κ, inferInstance, Measure.dirac (fun _ : ℕ => true), ?_⟩
  intro h
  have h0 := h 0
  -- The bound function is the Dirac map of the pair `(history, flipped present)`.
  have hF : Measurable (fun f : Fin (0 + 1) → Bool =>
      (κ (f ⟨0, Nat.lt_succ_self 0⟩)).map (fun t => (f, t))) := by
    have hpair : Measurable (fun f : Fin (0 + 1) → Bool =>
        ((f, !f ⟨0, Nat.lt_succ_self 0⟩) : (Fin (0 + 1) → Bool) × Bool)) :=
      measurable_of_finite _
    have heq : (fun f : Fin (0 + 1) → Bool =>
        (κ (f ⟨0, Nat.lt_succ_self 0⟩)).map (fun t => (f, t)))
        = fun f => Measure.dirac ((f, !f ⟨0, Nat.lt_succ_self 0⟩)) := by
      funext f
      simp only [κ, Kernel.deterministic_apply]
      rw [Measure.map_dirac]
    rw [heq]
    exact Measure.measurable_dirac.comp hpair
  rw [Measure.map_dirac, Measure.map_dirac, Measure.dirac_bind hF] at h0
  simp only [κ, Kernel.deterministic_apply, Measure.map_dirac] at h0
  -- The constant path's step law and the flipping kernel's step law disagree on one pair.
  have key := congrArg (fun m : Measure ((Fin (0 + 1) → Bool) × Bool) =>
    m ({(fun _ : Fin (0 + 1) => true)} ×ˢ ({true} : Set Bool))) h0
  simp at key

/-! ### What an application must supply -/

/-- The bundle an application supplies when it claims predictive sufficiency. The Markov
property is a **field**: nothing here can be obtained by declaring a kernel. -/
structure SufficientProcess (St : Type*) [MeasurableSpace St] where
  κ : Kernel St St
  markov : IsMarkovKernel κ
  P : Measure (ℕ → St)
  P_prob : IsProbabilityMeasure P
  sufficient : MarkovProperty κ P

/-- The initial law is the time-`0` marginal of the process law. It is derived, not carried as a
separate field, so the bundle cannot supply an initial law that disagrees with the law it claims. -/
noncomputable def SufficientProcess.initialLaw {St : Type*} [MeasurableSpace St]
    (sp : SufficientProcess St) : Measure St :=
  sp.P.map (fun x : ℕ → St => x 0)

/-- Sufficiency is a field of the bundle, not a consequence of the kernel's existence. -/
theorem sufficiency_is_supplied {St : Type*} [MeasurableSpace St] (sp : SufficientProcess St) :
    MarkovProperty sp.κ sp.P :=
  sp.sufficient

/-! ### Connection to the existing State Law

`L3` is not redefined here. The window's signed change is `WindowData.rawChange`, which is
earlier gap minus later gap, and `WindowData.L3` applies the project's `Normalization`. -/

/-- A configuration gap, as a function of configuration only. -/
def gap {St Trace C : Type*} [MeasurableSpace St] [MeasurableSpace Trace] [MeasurableSpace C]
    (v : MeasurableView St Trace C) (g : C → ℝ) (s : St) : ℝ :=
  g (v.config s)

/-- The State Law's `L3` for a window whose two records show the gaps at these two states,
written through the project's own `L3` and `rawChange`. This is the draft's reading, and it is
the State Law's, not a second definition. -/
theorem state_law_L3_eq {St Trace C : Type*} [MeasurableSpace St] [MeasurableSpace Trace]
    [MeasurableSpace C] (v : MeasurableView St Trace C) {M Ax : Type*} [LinearOrder M]
    (D : WindowData M Ax) (n : Normalization) (g : C → ℝ) {s t : St}
    (h₀ : D.gapStart = some (gap v g s)) (h₁ : D.gapStop = some (gap v g t)) :
    D.L3 n = some (n.toFun (gap v g s - gap v g t)) := by
  simp [WindowData.L3, WindowData.rawChange, h₀, h₁]

/-! ### One-step tables

These are the transition tables the process examples below use. Strong lumpability of a
deterministic chain is the one-step condition "equal projections, equal projections of the next
state". It is **sufficient** for the projected process to be Markov for every initial law, and its
failure is **not** sufficient for loss: whether a specified initial law makes the observed process
non-Markov is decided at the level of the induced path law, not by the table. The process-level
examples below are the load-bearing ones; these tables only record which case each example is in.
-/

namespace Tables

/-- A non-lumpable table: `π` merges `0` and `1`, whose next projections differ. -/
def stepLoss : Fin 3 → Fin 3 := ![1, 2, 2]

/-- The merging projection for `stepLoss`. -/
def projLoss : Fin 3 → Fin 2 := ![0, 0, 1]

/-- The one-step mismatch, checked by computation. -/
theorem loss_table :
    projLoss 0 = projLoss 1 ∧ projLoss (stepLoss 0) ≠ projLoss (stepLoss 1) := by
  decide

/-- A lumpable table: `0` and `1` swap, `2` is fixed, `π` merges `0` and `1`, and the next
projections agree. -/
def stepLump : Fin 3 → Fin 3 := ![1, 0, 2]

/-- The merging projection for `stepLump`. -/
def projLump : Fin 3 → Fin 2 := ![0, 0, 1]

/-- Strong lumpability of the table, checked by computation. -/
theorem lumpable :
    ∀ s t : Fin 3, projLump s = projLump t → projLump (stepLump s) = projLump (stepLump t) := by
  decide

end Tables

/-! ### Process examples with specified initial laws

The examples below are **discrete-time, time-homogeneous** and finite: one kernel used at every
`n ∈ ℕ`. That is this draft's specialization, not a consequence of predictive sufficiency in the
general theory.

The first block is general: for a deterministic step on a finite state space, the Dirac law of the
iterated path is Markov with the deterministic kernel, and under a lumpable projection the
projected process is Markov with the projected kernel. -/

/-- The path obtained by iterating `step` from `s`. -/
def pathFrom {St : Type*} (step : St → St) (s : St) : ℕ → St := fun n => step^[n] s

@[simp] theorem pathFrom_zero {St : Type*} (step : St → St) (s : St) : pathFrom step s 0 = s := rfl

theorem pathFrom_succ {St : Type*} (step : St → St) (s : St) (n : ℕ) :
    pathFrom step s (n + 1) = step (pathFrom step s n) :=
  Function.iterate_succ_apply' step n s

/-- **Full-state Markov behaviour.** The Dirac law of the iterated path is Markov with the
deterministic kernel given by `step`. -/
theorem markovProperty_dirac_of_deterministic {St : Type*} [MeasurableSpace St] [Finite St]
    [MeasurableSingletonClass St] (step : St → St) (s : St) :
    MarkovProperty (Kernel.deterministic step (measurable_of_finite step))
      (Measure.dirac (pathFrom step s)) := by
  intro n
  have hF : Measurable (fun f : Fin (n + 1) → St =>
      ((Kernel.deterministic step (measurable_of_finite step)) (f ⟨n, Nat.lt_succ_self n⟩)).map
        (fun t => (f, t))) := by
    have hpair : Measurable (fun f : Fin (n + 1) → St =>
        ((f, step (f ⟨n, Nat.lt_succ_self n⟩)) : (Fin (n + 1) → St) × St)) :=
      measurable_of_finite _
    have heq : (fun f : Fin (n + 1) → St =>
        ((Kernel.deterministic step (measurable_of_finite step)) (f ⟨n, Nat.lt_succ_self n⟩)).map
          (fun t => (f, t)))
        = fun f => Measure.dirac ((f, step (f ⟨n, Nat.lt_succ_self n⟩))) := by
      funext f
      simp only [Kernel.deterministic_apply]
      rw [Measure.map_dirac]
    rw [heq]
    exact Measure.measurable_dirac.comp hpair
  rw [Measure.map_dirac, Measure.map_dirac, Measure.dirac_bind hF]
  simp only [Kernel.deterministic_apply, Measure.map_dirac]
  congr 1
  exact Prod.ext rfl (pathFrom_succ step s n)

/-- **Preservation under a configuration projection.** If `π` is lumpable for `step` with
projected step `stepBar`, the observed process is Markov with the projected kernel. -/
theorem markovProperty_projected {St C : Type*} [MeasurableSpace St] [MeasurableSpace C]
    [Finite St] [Finite C] [MeasurableSingletonClass St] [MeasurableSingletonClass C]
    (step : St → St) (π : St → C) (stepBar : C → C)
    (h : ∀ s, π (step s) = stepBar (π s)) (s : St) :
    MarkovProperty (Kernel.deterministic stepBar (measurable_of_finite stepBar))
      ((Measure.dirac (pathFrom step s)).map (fun x : ℕ → St => fun n => π (x n))) := by
  have hpath : (fun n => π (pathFrom step s n)) = pathFrom stepBar (π s) := by
    funext n
    induction n with
    | zero => rfl
    | succ k ih =>
        rw [pathFrom_succ, h, ih, pathFrom_succ]
  have hmap : (Measure.dirac (pathFrom step s)).map (fun x : ℕ → St => fun n => π (x n))
      = Measure.dirac (fun n => π (pathFrom step s n)) := Measure.map_dirac (pathFrom step s)
  rw [hmap, hpath]
  exact markovProperty_dirac_of_deterministic stepBar (π s)

/-! ### Example 1 — preservation, with a specified initial law

`0` and `1` swap, `2` is fixed, and the projection merges `0` and `1`. The initial law is the Dirac
law at `0`; the same statements hold at `1` and `2` by the general lemma. -/

section Preservation

/-- The hidden step: `0 ↦ 1`, `1 ↦ 0`, `2 ↦ 2`. -/
def stepLump3 : Fin 3 → Fin 3 := ![1, 0, 2]

/-- The configuration projection merging `0` and `1`. -/
def projLump3 : Fin 3 → Fin 2 := ![0, 0, 1]

/-- The induced configuration step. -/
def stepBarLump3 : Fin 2 → Fin 2 := ![0, 1]

/-- Lumpability, checked by computation. -/
theorem stepBarLump3_spec :
    ∀ s : Fin 3, projLump3 (stepLump3 s) = stepBarLump3 (projLump3 s) := by
  decide

/-- The **full-state** process is Markov with its own kernel. -/
theorem full_state_markov (s : Fin 3) :
    MarkovProperty (Kernel.deterministic stepLump3 (measurable_of_finite stepLump3))
      (Measure.dirac (pathFrom stepLump3 s)) :=
  markovProperty_dirac_of_deterministic stepLump3 s

/-- The **observed** configuration process is Markov with the induced kernel. Preservation is a
theorem about the two process laws, not about a one-step table. -/
theorem projected_markov (s : Fin 3) :
    MarkovProperty (Kernel.deterministic stepBarLump3 (measurable_of_finite stepBarLump3))
      ((Measure.dirac (pathFrom stepLump3 s)).map
        (fun x : ℕ → Fin 3 => fun n => projLump3 (x n))) :=
  markovProperty_projected stepLump3 projLump3 stepBarLump3 stepBarLump3_spec s

end Preservation

/-! ### Example 2 — loss, with a specified initial law and observed histories

Four hidden states cycle `0 ↦ 1 ↦ 2 ↦ 3 ↦ 0`; the projection merges `{0,1}` and `{2,3}`; the
initial law is uniform. The observed law of the configuration process is the uniform mixture of
the four observed paths.

At time `1` the two observed histories `(0,0)` and `(1,0)` both have present configuration `0`,
each has probability `1/4`, and their conditional next laws differ: the first puts probability
`1` on configuration `1`, the second probability `0`. -/

section Loss

/-- The four-state cycle. -/
def step4 : Fin 4 → Fin 4 := ![1, 2, 3, 0]

/-- The configuration projection merging `{0,1}` and `{2,3}`. -/
def proj4 : Fin 4 → Fin 2 := ![0, 0, 1, 1]

/-- The uniform initial law, written as a sum of Dirac laws. -/
noncomputable def uniformInitial : Measure (Fin 4) :=
  (4 : ℝ≥0∞)⁻¹ • ∑ s : Fin 4, Measure.dirac s

/-- The hidden path law induced by the uniform initial law: the uniform mixture of the four
iterated paths. -/
noncomputable def hiddenPathLaw : Measure (ℕ → Fin 4) :=
  (4 : ℝ≥0∞)⁻¹ • ∑ s : Fin 4, Measure.dirac (pathFrom step4 s)

/-- The observed configuration process law: the uniform mixture of the four observed paths. It is
the pushforward of `hiddenPathLaw` under `proj4`, written in the same mixture form so that its
probabilities are computable. -/
noncomputable def observedPathLaw : Measure (ℕ → Fin 2) :=
  (4 : ℝ≥0∞)⁻¹ • ∑ s : Fin 4, Measure.dirac (fun n => proj4 (pathFrom step4 s n))

/-- Observed histories of length two: the values at times `0` and `1`. -/
def event2 (a b : Fin 2) : Set (ℕ → Fin 2) := {x | x 0 = a ∧ x 1 = b}

/-- Observed histories of length three. -/
def event3 (a b c : Fin 2) : Set (ℕ → Fin 2) := {x | x 0 = a ∧ x 1 = b ∧ x 2 = c}

/-- Probabilities under the observed law, as a finite sum of indicators. -/
theorem observedPathLaw_apply (E : Set (ℕ → Fin 2)) :
    observedPathLaw E
      = (4 : ℝ≥0∞)⁻¹ *
        ∑ s : Fin 4,
          E.indicator (1 : (ℕ → Fin 2) → ℝ≥0∞) (fun n => proj4 (pathFrom step4 s n)) := by
  unfold observedPathLaw
  rw [Measure.smul_apply, Measure.coe_finsetSum]
  simp [Measure.dirac_apply]

/-- The observed history `(0,0)` has probability `1/4`. -/
theorem prob_hist_00 : observedPathLaw (event2 0 0) = (4 : ℝ≥0∞)⁻¹ := by
  rw [observedPathLaw_apply]
  simp [event2, step4, proj4, pathFrom, Fin.sum_univ_four]

/-- The observed history `(1,0)` has probability `1/4`, the same as `(0,0)`. -/
theorem prob_hist_10 : observedPathLaw (event2 1 0) = (4 : ℝ≥0∞)⁻¹ := by
  rw [observedPathLaw_apply]
  simp [event2, step4, proj4, pathFrom, Fin.sum_univ_four]

/-- After the history `(0,0)`, the next configuration is `1` with probability `1`. -/
theorem prob_001 : observedPathLaw (event3 0 0 1) = (4 : ℝ≥0∞)⁻¹ := by
  rw [observedPathLaw_apply]
  simp [event3, step4, proj4, pathFrom, Fin.sum_univ_four]

/-- After the history `(1,0)`, the next configuration `1` has probability `0`. -/
theorem prob_101 : observedPathLaw (event3 1 0 1) = 0 := by
  rw [observedPathLaw_apply]
  simp [event3, step4, proj4, pathFrom, Fin.sum_univ_four]

/-- After the history `(1,0)`, the next configuration is `0` with probability `1`. -/
theorem prob_100 : observedPathLaw (event3 1 0 0) = (4 : ℝ≥0∞)⁻¹ := by
  rw [observedPathLaw_apply]
  simp [event3, step4, proj4, pathFrom, Fin.sum_univ_four]

/-- Both histories end at the same present configuration `0`. -/
theorem loss_same_present :
    (∀ x ∈ event2 0 0, x 1 = (0 : Fin 2)) ∧ (∀ x ∈ event2 1 0, x 1 = (0 : Fin 2)) :=
  ⟨fun _ hx => hx.2, fun _ hx => hx.2⟩

/-- **Loss.** Two observed histories of the same length, both ending at configuration `0`, both of
probability `1/4`, whose conditional laws for the next configuration differ: the first puts
probability `1` on `1`, the second probability `0`. Equal present configuration does not determine
the next law, so the observed configuration process is not Markov. -/
theorem loss_observed_histories :
    observedPathLaw (event2 0 0) ≠ 0 ∧ observedPathLaw (event2 1 0) ≠ 0 ∧
      observedPathLaw (event2 0 0) = observedPathLaw (event2 1 0) ∧
      observedPathLaw (event3 0 0 1) = observedPathLaw (event2 0 0) ∧
      observedPathLaw (event3 1 0 1) = 0 :=
  ⟨by rw [prob_hist_00]; simp,
   by rw [prob_hist_10]; simp,
   by rw [prob_hist_00, prob_hist_10],
   by rw [prob_001, prob_hist_00],
   prob_101⟩

end Loss

/-! ### Measure algebra for finite mixtures

The examples below are finite mixtures of Dirac laws, so pushforward and bind distribute over
them. These lemmas are the only measure algebra the four-state example needs. -/

theorem join_add {β : Type*} [MeasurableSpace β] (μ ν : Measure (Measure β)) :
    (μ + ν).join = μ.join + ν.join := by
  ext s hs
  rw [Measure.join_apply hs, Measure.add_apply, Measure.join_apply hs, Measure.join_apply hs]
  exact lintegral_add_measure _ _ _

theorem bind_add {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] (μ ν : Measure α)
    (f : α → Measure β) (hf : Measurable f) : (μ + ν).bind f = μ.bind f + ν.bind f := by
  simp only [Measure.bind]
  rw [Measure.map_add _ _ hf]
  ext s hs
  rw [Measure.join_apply hs, Measure.add_apply, Measure.join_apply hs, Measure.join_apply hs]
  exact lintegral_add_measure _ _ _

theorem map_finset_sum {α β ι : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (f : α → β) (hf : Measurable f) (s : Finset ι) (m : ι → Measure α) :
    Measure.map f (∑ i ∈ s, m i) = ∑ i ∈ s, Measure.map f (m i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, Measure.map_add _ _ hf, ih]

theorem bind_finset_sum {α β ι : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (f : α → Measure β) (hf : Measurable f) (s : Finset ι) (m : ι → Measure α) :
    (∑ i ∈ s, m i).bind f = ∑ i ∈ s, (m i).bind f := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [Measure.bind]
  | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, bind_add _ _ _ hf, ih]

/-! ### The four-state example: probability laws and the uniform marginal -/

theorem inv_four_mul_four : (4 : ℝ≥0∞)⁻¹ * 4 = 1 :=
  ENNReal.inv_mul_cancel (by norm_num) (by simp)

/-- `uniformInitial` is a probability law. -/
instance : IsProbabilityMeasure uniformInitial := ⟨by
  unfold uniformInitial
  rw [Measure.smul_apply, Measure.coe_finsetSum]
  simp [inv_four_mul_four]⟩

/-- `hiddenPathLaw` is a probability law. -/
instance : IsProbabilityMeasure hiddenPathLaw := ⟨by
  unfold hiddenPathLaw
  rw [Measure.smul_apply, Measure.coe_finsetSum]
  simp [inv_four_mul_four]⟩

/-- `observedPathLaw` is a probability law. -/
instance : IsProbabilityMeasure observedPathLaw := ⟨by
  unfold observedPathLaw
  rw [Measure.smul_apply, Measure.coe_finsetSum]
  simp [inv_four_mul_four]⟩

/-- The time-`0` marginal of the hidden path law is the stated uniform initial law. -/
theorem hiddenPathLaw_marginal :
    hiddenPathLaw.map (fun x : ℕ → Fin 4 => x 0) = uniformInitial := by
  have hf : Measurable (fun x : ℕ → Fin 4 => x 0) := measurable_pi_apply 0
  unfold hiddenPathLaw uniformInitial
  rw [Measure.map_smul _ hf.aemeasurable, map_finset_sum _ hf]
  congr 1
  exact Finset.sum_congr rfl (fun s _ => by rw [Measure.map_dirac, pathFrom_zero])

/-- **Full-state Markov behaviour for the four-cycle mixture.** The uniform mixture of the four
iterated path laws is Markov with the deterministic four-cycle kernel. -/
theorem hiddenPathLaw_markov :
    MarkovProperty (Kernel.deterministic step4 (measurable_of_finite step4)) hiddenPathLaw := by
  intro n
  have hh : Measurable (fun x : ℕ → Fin 4 => fun i : Fin (n + 1) => x i) :=
    measurable_pi_iff.mpr (fun i => measurable_pi_apply (i : ℕ))
  have hg : Measurable (fun x : ℕ → Fin 4 =>
      ((fun i : Fin (n + 1) => x i), x (n + 1))) :=
    Measurable.prod hh (measurable_pi_apply (n + 1))
  have hF : Measurable (fun f : Fin (n + 1) → Fin 4 =>
      ((Kernel.deterministic step4 (measurable_of_finite step4)) (f ⟨n, Nat.lt_succ_self n⟩)).map
        (fun t => (f, t))) := measurable_of_finite _
  unfold hiddenPathLaw
  rw [Measure.map_smul _ hg.aemeasurable, map_finset_sum _ hg,
    Measure.map_smul _ hh.aemeasurable, map_finset_sum _ hh,
    Measure.bind_smul _ _ hF.aemeasurable, bind_finset_sum _ hF]
  congr 1
  exact Finset.sum_congr rfl
    (fun s _ => markovProperty_dirac_of_deterministic step4 s n)

/-- **The observed law is the pushforward of the hidden law** under the configuration projection. -/
theorem observedPathLaw_eq_map :
    observedPathLaw
      = hiddenPathLaw.map (fun x : ℕ → Fin 4 => fun n => proj4 (x n)) := by
  have hf : Measurable (fun x : ℕ → Fin 4 => fun n => proj4 (x n)) :=
    measurable_pi_iff.mpr (fun n => (measurable_of_finite proj4).comp (measurable_pi_apply n))
  unfold observedPathLaw hiddenPathLaw
  rw [Measure.map_smul _ hf.aemeasurable, map_finset_sum _ hf]
  congr 1
  exact Finset.sum_congr rfl (fun s _ => by rw [Measure.map_dirac])

/-! ### The observed process is not Markov under any configuration kernel

Fix the observed law and suppose some configuration kernel is Markov for it. At time `1` the two
observed histories `(0,0)` and `(1,0)` both have present configuration `0`, so a Markov kernel must
give both the same conditional law for the next configuration. The probabilities computed above say
the first history continues to `1` with probability `1` and the second with probability `0`. The
contradiction is proved below, so no configuration-only kernel is Markov for this law. -/

/-- The observed path generated by hidden state `s`. -/
def obsPath (s : Fin 4) : ℕ → Fin 2 := fun n => proj4 (pathFrom step4 s n)

/-- A length-two observed history as a function on `Fin 2`. -/
def hist2 (a b : Fin 2) : Fin 2 → Fin 2 := fun i => if (i : ℕ) = 0 then a else b

/-- The set of (history, next value) pairs with history `h` and next value `t`. -/
def stepEvent (h : Fin 2 → Fin 2) (t : Fin 2) : Set ((Fin 2 → Fin 2) × Fin 2) :=
  {p | p.1 = h ∧ p.2 = t}

theorem stepEvent_measurable (h : Fin 2 → Fin 2) (t : Fin 2) :
    MeasurableSet (stepEvent h t) := by
  have h1 : MeasurableSet {p : (Fin 2 → Fin 2) × Fin 2 | p.1 = h} :=
    measurable_fst (measurableSet_singleton h)
  have h2 : MeasurableSet {p : (Fin 2 → Fin 2) × Fin 2 | p.2 = t} :=
    measurable_snd (measurableSet_singleton t)
  rw [show stepEvent h t = {p : (Fin 2 → Fin 2) × Fin 2 | p.1 = h} ∩ {p | p.2 = t} from by
    ext p
    simp [stepEvent]]
  exact h1.inter h2

/-- The conditional law of the next value after the history `g`, evaluated at `t`. -/
theorem F_apply_of_eq (κ : Kernel (Fin 2) (Fin 2)) (g : Fin 2 → Fin 2) (t : Fin 2) :
    ((κ (g 1)).map (fun u => (g, u))) (stepEvent g t) = κ (g 1) {t} := by
  rw [Measure.map_apply (measurable_of_finite _) (stepEvent_measurable g t)]
  congr 1
  ext u
  simp [stepEvent]

/-- The same evaluation for an arbitrary history in the event: either it matches or the event is
missed. -/
theorem F_apply_event (κ : Kernel (Fin 2) (Fin 2)) (g h : Fin 2 → Fin 2) (t : Fin 2) :
    ((κ (g 1)).map (fun u => (g, u))) (stepEvent h t) = if g = h then κ (h 1) {t} else 0 := by
  split_ifs with hg
  · subst hg
    exact F_apply_of_eq κ g t
  · rw [Measure.map_apply (measurable_of_finite _) (stepEvent_measurable h t)]
    have hempty : (fun u => (g, u)) ⁻¹' stepEvent h t = ∅ := by
      ext u
      simp [stepEvent, hg, eq_comm]
    rw [hempty]
    simp

/-- The right-hand side of the Markov identity at time `1`, evaluated on the event "history `h`,
next value `t`". -/
theorem rhs_apply (κ : Kernel (Fin 2) (Fin 2)) (h : Fin 2 → Fin 2) (t : Fin 2) :
    (((fun f : Fin 2 → Fin 2 => (κ (f ⟨1, Nat.lt_succ_self 1⟩)).map (fun u => (f, u)))
        ∘ₘ (observedPathLaw.map (fun x : ℕ → Fin 2 => fun i : Fin 2 => x i)))
      (stepEvent h t))
      = (4 : ℝ≥0∞)⁻¹ *
        ∑ s : Fin 4,
          (if (fun i : Fin 2 => obsPath s (i : ℕ)) = h then κ (h 1) {t} else 0) := by
  have hF : Measurable (fun f : Fin 2 → Fin 2 =>
      (κ (f ⟨1, Nat.lt_succ_self 1⟩)).map (fun u => (f, u))) := measurable_of_finite _
  have hhist : Measurable (fun x : ℕ → Fin 2 => fun i : Fin 2 => x i) :=
    measurable_pi_iff.mpr (fun i => measurable_pi_apply (i : ℕ))
  unfold observedPathLaw
  rw [Measure.map_smul _ hhist.aemeasurable, map_finset_sum _ hhist,
    Measure.bind_smul _ _ hF.aemeasurable, bind_finset_sum _ hF]
  rw [Measure.smul_apply]
  congr 1
  simp only [Measure.map_dirac, Measure.dirac_bind hF]
  simp only [Measure.coe_finsetSum, Finset.sum_apply]
  refine Finset.sum_congr rfl (fun s _ => ?_)
  exact F_apply_event κ (fun i : Fin 2 => obsPath s (i : ℕ)) h t

/-- The left-hand side of the Markov identity at time `1`, evaluated on the same event. -/
theorem lhs_apply (h : Fin 2 → Fin 2) (t : Fin 2) :
    (observedPathLaw.map (fun x : ℕ → Fin 2 => ((fun i : Fin 2 => x i), x (1 + 1))))
        (stepEvent h t)
      = observedPathLaw {x : ℕ → Fin 2 | x 0 = h 0 ∧ x 1 = h 1 ∧ x 2 = t} := by
  have hg : Measurable (fun x : ℕ → Fin 2 => ((fun i : Fin 2 => x i), x (1 + 1))) :=
    Measurable.prod (measurable_pi_iff.mpr (fun i => measurable_pi_apply (i : ℕ)))
      (measurable_pi_apply (1 + 1))
  rw [Measure.map_apply hg (stepEvent_measurable h t)]
  congr 1
  ext x
  simp [stepEvent, funext_iff, Fin.forall_fin_two, and_assoc]

/-- **No configuration-only Markov kernel.** For every configuration kernel, the observed path law
violates the Markov property. -/
theorem no_configuration_kernel_is_markov (κ : Kernel (Fin 2) (Fin 2))
    (_hκ : IsMarkovKernel κ) : ¬ MarkovProperty κ observedPathLaw := by
  intro hmark
  have h1 := hmark 1
  have hL0 : (observedPathLaw.map (fun x : ℕ → Fin 2 => ((fun i : Fin 2 => x i), x (1 + 1))))
      (stepEvent (hist2 0 0) 1) = (4 : ℝ≥0∞)⁻¹ := by
    rw [lhs_apply]
    have hset : {x : ℕ → Fin 2 | x 0 = hist2 0 0 0 ∧ x 1 = hist2 0 0 1 ∧ x 2 = (1 : Fin 2)}
        = event3 0 0 1 := by
      ext x
      simp [hist2, event3]
    rw [hset]
    exact prob_001
  have hL1 : (observedPathLaw.map (fun x : ℕ → Fin 2 => ((fun i : Fin 2 => x i), x (1 + 1))))
      (stepEvent (hist2 1 0) 1) = 0 := by
    rw [lhs_apply]
    have hset : {x : ℕ → Fin 2 | x 0 = hist2 1 0 0 ∧ x 1 = hist2 1 0 1 ∧ x 2 = (1 : Fin 2)}
        = event3 1 0 1 := by
      ext x
      simp [hist2, event3]
    rw [hset]
    exact prob_101
  have hR0 : (((fun f : Fin 2 → Fin 2 => (κ (f ⟨1, Nat.lt_succ_self 1⟩)).map (fun u => (f, u)))
      ∘ₘ (observedPathLaw.map (fun x : ℕ → Fin 2 => fun i : Fin 2 => x i)))
      (stepEvent (hist2 0 0) 1)) = (4 : ℝ≥0∞)⁻¹ * κ 0 {1} := by
    have h := rhs_apply κ (hist2 0 0) 1
    rw [Fin.sum_univ_four] at h
    simpa [obsPath, hist2, step4, proj4, pathFrom, funext_iff, Fin.forall_fin_two] using h
  have hR1 : (((fun f : Fin 2 → Fin 2 => (κ (f ⟨1, Nat.lt_succ_self 1⟩)).map (fun u => (f, u)))
      ∘ₘ (observedPathLaw.map (fun x : ℕ → Fin 2 => fun i : Fin 2 => x i)))
      (stepEvent (hist2 1 0) 1)) = (4 : ℝ≥0∞)⁻¹ * κ 0 {1} := by
    have h := rhs_apply κ (hist2 1 0) 1
    rw [Fin.sum_univ_four] at h
    simpa [obsPath, hist2, step4, proj4, pathFrom, funext_iff, Fin.forall_fin_two] using h
  have e0 := congrArg (fun m => m (stepEvent (hist2 0 0) 1)) h1
  have e1 := congrArg (fun m => m (stepEvent (hist2 1 0) 1)) h1
  rw [hL0, hR0] at e0
  rw [hL1, hR1] at e1
  have hne : (4 : ℝ≥0∞)⁻¹ ≠ 0 := by
    intro h0
    have h := inv_four_mul_four
    rw [h0, zero_mul] at h
    exact one_ne_zero h.symm
  rw [← e0] at e1
  exact hne e1.symm

end Obelisk.Bridge
