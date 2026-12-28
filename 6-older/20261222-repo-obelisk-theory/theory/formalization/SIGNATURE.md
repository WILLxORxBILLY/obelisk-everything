# Obelisk — formal signature (draft 1, updated with Will's answers of 2026-10-11)

**Status: every item in this file is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a row here restates a RULES.md item, that item's status is RULES.md's. Items marked **ADDED** stay added: no ruling supplies them. This file restates the approved text and adds precision, not theory. The current model is stated in plain words in [theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md). Passages of earlier pictures once in this file are kept word for word in [the history file](../history/FORMAL-PAGES-history-20261114.md), section "SIGNATURE.md" ([TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233).

Current clarification: TC-016 and S54 distinguish full predictive state, configuration, retained trace, reference/target and observation. Sufficiency does not impose minimality. A target can be outside a chosen trace component while remaining in the full state. History-dependent response does not establish target change. The target and A remain distinct; no target-update law or trace-sensitive geometry is selected. These clarification meanings are approved at that scope; detailed encodings and historical source attributions retain their stated status.

**How to read the Basis column:**
- **R**: the meaning is fixed by a ruling or by the approved text (cited). The encoding is PROPOSED here; RULES.md carries the approved encoding (S52).
- **O**: the older record edition. It agrees with sources 1–2 but is not ruled.
- **ADDED**: no ruling supplies this. The reason it is needed is given.
- **Gn**: a choice is pending. See GAPS.md.

**What a signature is, in plain words:** the list of kinds of thing the theory talks about (*sorts*), the fixed named objects (*constants*), the ways of getting from one thing to another (*functions*), and the yes/no properties (*predicates*). Rules about them come later, in RULES.

## 0. Logical setting

| ID | Choice | Basis |
|---|---|---|
| Σ-0.1 | Many-sorted higher-order classical logic, as embedded in Lean 4 type theory with Mathlib. | ADDED. Needed to state the theory in Lean, and volume needs measure theory. |
| Σ-0.2 | "Known or missing" is encoded as `Option α`: either `some x` (known value x) or `none` (no value). A missing value is never a default 0. | R: "Known zero and missing evidence are not interchangeable" (§3); "absence has no number" (S28 item 2). |
| Σ-0.3 | Every identifier extends to any system. No identifier names people, participants, receptors, beliefs, text or corpus. | R: S28 item 5; S32; §7. |

## 1. Sorts (kinds of thing)

| ID | Sort | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-S1 | `Moment` | The medium in which states occur and records are taken. | S28 item 2 ("A reading requires time"); S42 (W = (t′, t]) | R: a linear order of moments, nothing more (G04, Will 2026-10-11: "independent of 'time' itself. it should be moments"). |
| Σ-S2 | `Axiom` | A local axiom A. | S10, S11, S23, S41; Will 10-10 ("A is a local axiom") | R |
| Σ-S3 | `LocalSpace` | The space an axiom defines. | S10, S23, S41 ("It represents a local space defined with respect to an operative axiom") | R |
| Σ-S4 | `Point := ℝ³` | A position in a local space, in that space's own frame. | S13 ("coordinates across three axes"); §2 (right cone); S26 (volume) | **ADDED:** Euclidean 3-space as the carrier. |
| Σ-S5 | `Region := MeasurableSet Point` | A region of a local space. | S26 ("region", "volume") | **ADDED:** measurability, so that volume is defined. |
| Σ-S6 | `Axis := {materialConstitutive, localGlobal, inputOutput}` | The three primitive axes. | S13, S15, S16, S17; §2 | R. Exactly three: "not … additional axes" (§2). |
| Σ-S7 | `Pole := {material, constitutive, local, global, input, output}` | The six poles. | S15–S17, S40 | R |
| Σ-S8 | `Content` | **History.** Formerly: what fills the space. Superseded as a unit on 2026-10-22 (TC-020, W-018: "content goes too"); since W-105 there is no content: "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression." Nothing fills a cell (W-090). | S24; S36 (its reason: "Content" already has a theory meaning); W-105 | history (W-018, W-105) |
| Σ-S8a | `Agent` | Whatever drives what is expressed across cells toward a target pattern and back to it when disturbed; not itself a cell, not one cell and not a cluster of cells. Its reference configuration is an attractor: the target pattern toward which what it drives tends and returns when disturbed, distinct from the present configuration and A. History-dependent response does not establish target change; target dynamics require an explicit application model. Agents may contain smaller agents; what that means for agents that are not sets of cells is not yet said. | W-054; W-105 (TC-044); S48; S54; W-008 (history) | R; no universal dynamics or agent detector is selected. |
| Σ-S9 | `Expression` | What sits at a cell (W-093); expression and content are no longer units (W-018). Will: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (W-093). Not a unit. **The unit is `Cell`:** one fixed spot of space, the same as a pixel or voxel (W-093), located at a point on or outside the cone's surface below A's level (height < 1, W-020), the same point at every moment at which it is present (W-018, W-090; Will, W-101: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear."). "Expression" in the rows below is what sits at a cell, and `place e` is the point of the cell at which it sits. Lean: `Cells` (Obelisk/Cells.lean) gives a `Place` per label and moment, which admits a place that changes; that encoding is older than W-090 and is listed as a gap in [LEAN.md](LEAN.md) §8. | S13, S14; §2; G07 (Will, 2026-10-11); W-018, W-090, W-093, W-101 | R (cell, expression as what sits at it) |
| Σ-S10 | `State` | The predictively sufficient state at a moment, not necessarily minimal; configuration and trace are named parts, not an exhaustive internal form. | S28 item 2 | R for the meaning. **ADDED:** its internal form (§3 below). |
| Σ-S11 | `Record` (an instance, also called a snapshot) | A point-in-time observation of state, distinct from that state and from an estimate. Latent components may be indirectly estimated under declared measurement assumptions; a forecast is not an observed endpoint. | S25, S26, S28 item 2 | R |
| Σ-S12 | `Invocation` | One use of the model on one local space over a stretch of time. It names the A that defines that space, or none. | S42; S39 (usage); G06 (Will, 2026-10-11) | R |
| Σ-S13 | `Window` | W = (t′, t], inside one invocation. | S42 | R |
| Σ-S14 | `Outcome := reading v | absent | inoperative | unsigned` | What the State Law returns for a window. Only `reading` carries a number. | S42; S28 item 2 | R. **G01, G02:** completeness. |
| Σ-S15 | `Normalization := {n : ℝ → ℝ // n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1}` | A rule that turns raw signed change into a number in [−1, 1]. No change gives 0, and a bigger shrink gives a bigger value. | S20, S26, S27; §4; G11 (Will, 2026-10-11) | R. No formula is selected (S45). There is no cylinder: Will, "No cylinder. No need for it" (W-092), so no normalization built on a cylinder is a candidate. Its Lean construction, `cylinderNorm`, stays in Lean as mathematics. |
| Σ-S16 | `Dynamics` | The governing dynamics: the law that drives the change in residual volume. | S27; §4 | R for "a separate object". **ADDED:** modelled as an abstract relation on state histories, with no axioms. |
| Σ-S17 | `Application` | Something that declares how quantities are measured. | §3, §8; S28 item 3; S35 | R for the role. **ADDED:** a parameter structure outside the core axioms. |
| Σ-S18 | `Capacity`, `Work`, `Energy` (separate unit types) | The section 5 quantities, kept apart by type. | S30; §5 | R for distinctness. **ADDED:** separate types as the way to enforce it. |

## 2. Constants (fixed named objects)

All geometry is in a local space's own frame. Every local space carries the same reference shape.

| ID | Constant | Definition | Source | Basis |
|---|---|---|---|---|
| Σ-C1 | `cone : Region` | {p : 0 ≤ height p ≤ 1, axisDist p ≤ 1 − height p}: a solid right circular cone with base radius 1 at height 0, apex at height 1, and 45° sides; the same for every A. Height and horizontal distance are measured in one unit; the meaning of the 45° angles remains open. There is no outer wall and no cylinder (W-092: "No cylinder. No need for it"). | §2 ("right-cone reference", C05); G10 (Will, 2026-10-11); older M5 messages | R |
| Σ-C2 | `apexPt : Point := (0, 0, 1)` | The apex. | S39 ("The apex is A") | R |
| Σ-C3 | `baseDisk : Region := cone ∩ {z = 0}` | The base. | S40 ("material at the base") | R |
| Σ-C4 | `refSurface : Region` | The lateral surface {x² + y² = (1 − z)², 0 ≤ z ≤ 1}. | §2 ("reference surface"); S26 ("geometric boundaries") | R. Settled by G08: residual = state space minus the whole cone, so the base needs no separate treatment. |
| Σ-C5 | `exterior : Region := Point \ interior(cone)` | The space outside the theoretical cone: "the exterior is the expressionspace with its own dynamics." (W-105); no law of it is chosen. | §2; W-105 | R |
| Σ-C6 | `posPole, negPole : Axis → Pole` | materialConstitutive ↦ (constitutive, material); localGlobal ↦ (global, local); inputOutput ↦ (output, input). Horizontal poles sit at directions global 0°, output 90°, local 180°, input 270°. | S15–S17; S40; G29 | R. Which pole sits at 0° is labelling only. |

## 3. Function symbols

Σ-F26 (`cluster`) and Σ-F28 (`ray`) encoded content, its ray and an agent's associated content; there is no content (W-105), and both are kept word for word in the history file with their two TC-030 lines. Σ-F27 and Σ-P14 are stated in the tables below.

| ID | Symbol : type | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-F1 | `space : Axiom → LocalSpace` | The space A defines. | S10, S11, S23, S41 | R |
| Σ-F2 | `axiomOf : LocalSpace → Axiom` | The axiom that defines a space. | S41 | R |
| Σ-F3 | `heightOf : Point → ℝ`; `direction : Point → Angle`; `axisDist : Point → ℝ≥0`; `departure p := axisDist p − (1 − heightOf p)` | Each point's height, its direction around the central axis, and its distance from that axis. Direction gives the local/global and input/output mix. Departure is how far it sits off the reference surface. | S13; G09 (Will, 2026-10-11: Q15 "1 is correct"); older M24 | R. Departure and direction are true scales; the poles sit at global 0°, output 90°, local 180°, input 270° (G29, Will 2026-10-11). Which pole is at 0° is labelling only. No claim of statistical independence (S40 limits). |
| Σ-F4 | `height : Point → [0,1] := heightOf` | Height: a true scale from 0 (material end, base) to 1 (A, the constitutive end, apex). Equal steps are equal amounts of constitutiveness. Where an expression lands on it is the application's mapping. | S15, S39, S40; G18 (Will, 2026-10-11: "the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale"; Q17a "yes") | R |
| Σ-F5 | `L1 : Axiom → Moment → Bool` | Whether A is operative with respect to its space at a time. | §1; S10–S11; C02; brief ("L1 ∈ {0,1}") | R. L1 is typed so that it **cannot be asked** without an A. |
| Σ-F6 | `stateAt : LocalSpace → Moment → State` | The full state of a space at a moment; its configuration is obtained with `config`. | S28 item 2; TC-016; S54 | R for the clarified meaning. **ADDED:** exactly one specified state per space per moment; no particular kernel or exhaustive internal form is selected. |
| Σ-F7 | `config : State → Set Expression` | The configuration projection: the expressions present at that moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). The enclosing geometric state space, residual space and residual volume are fixed by this set; this is not the carrier of all predictive states. Agents, L1 and L2 are not part of a configuration. Trace can change later configurations without directly changing geometry at a fixed configuration. | S28 ("configuration"); §2; G21 (Will, 2026-10-11) | R |
| Σ-F8 | `exprMoment : Expression → Moment` (Lean: `Configurations.moment`) | The moment at which an expression is present. | G07 (Will, 2026-10-11) | R |
| Σ-F9 | `place : Expression → Point` | Where an expression sits: the point of its cell, on or beyond the reference surface, never at the apex (reserved for A), below A's level, with coordinates on the three axes (W-020, W-093). | S13; S39; §2; G07 (Will, 2026-10-11); review item 3 (Will, 2026-10-11) | R |
| Σ-F10 | `stateSpace : State → Region` | The enclosing region determined from the configuration. It surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet" (W-029). | S24, S26; S40; G08 (Will, 2026-10-11); S50; S54 | R. Its drawing rule stays open (approved §2, §12); containment not settled. |
| Σ-F11 | `residual : State → Region := stateSpace σ \ cone` | The residual space: the state space minus the cone. | S26; G08 (Will, 2026-10-11: "the difference in volume between the state space and the axiomatic domain space"; Q14 "yes") | R |
| Σ-F12 | `residualVolume : State → ℝ≥0 := vol(stateSpace σ) − vol(cone)` | The residual volume. | S26; G08 | R |
| Σ-F13 | `recMoment : Record → Moment`, `recSpace : Record → LocalSpace` | When a record was taken, and of which space. | S26, S28 | R |
| Σ-F14 | `recRV : Record → Option ℝ≥0` | The residual volume readable from a record, if any. | S42 condition 4 ("readable from records") | R. The theory uses what the record shows; accuracy is the application's (G13, Will 2026-10-11). |
| Σ-F15 | `invAxiom : Invocation → Option Axiom` | The A fixed in an invocation, or none. | S42 (Absent: "no A fixed"); G06 (Will, 2026-10-11) | R |
| Σ-F16 | `invSpan : Invocation → Set Moment` | The times an invocation covers, an interval. | S42; G06 (Will, 2026-10-11) | R: a stretch of time. |
| Σ-F17 | `inv : Window → Invocation`; `start, stop : Window → Moment` | The window's invocation and its ends t′ and t. | S42 | R |
| Σ-F18 | `L2 : Window → Option (Set.Icc 0 1)` | L2 over a window: a known value, or no value. Activation is what L2 is measuring (W-019) and L2 is a degree (W-027); activation is its magnitude. **Note 2026-11-09 (TC-031, W-082):** what i quite literally mean is how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors withing the same system. like for example a terrorist in america recognizes the ideal of liberty as something important and a driver of system dynamics, even if the terrorist vehemently opposes "liberty" and disavows it. still terrorist have extremely high activation with respect to the A  in other words it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement, (sloppy wording but u get it)  yes. whatever reason u didnt already know this, now u do and make damn sure it is never forgotten again in this project. stupid for me to hav to repeat myself on something that was an original insight **Note 2026-11-09 (TC-031, W-083):** remember we're not necessarily talking about social systems here. nothing in the theory requires human domain | S19, S24, S28 item 3, S34; S42 ("L2(W) is known"); TC-020 | R. Known values in [0, 1]; operative ⇒ (0, 1] (G03). Received per window and never computed by the theory (G14, Will 2026-10-11: "Yeah, receive."); given from outside: Will, "Keep it given from outside" (W-055); never computed by the theory, from cells, agents or anything else; no measurement method, actor unit, aggregation or formula is approved. |
| Σ-F19 | `rawChange : Window → Option ℝ` | Residual volume at t′ from the record, minus residual volume at t from the record, when both are readable. A shrinking gap is positive. | §4 ("Raw signed change supplies the measurement"); S42 condition 4; G12 (Will, 2026-10-11: "if the space has shrunk, that would imply a positive reading of L3") | R. Read from exactly the two end records (G16, Will 2026-10-11). |
| Σ-F20 | `L3 : Normalization → Window → Option [−1,1] := n ∘ rawChange` | The normalized signed change in residual volume. | S20, S25, S26, S27; §4 | R |
| Σ-F21 | `V : ℝ → ℝ → ℝ := (·×·)` | V = L2 × L3. | §4; S42 | R |
| Σ-F22 | `outcome : Normalization → {W : Window // WellFormed W} → Outcome` | The State Law's verdict for a window whose data do not contradict each other. | S42; G02 (Will, 2026-10-11, option 1) | R. Defined in RULES. |
| Σ-P13 | `WellFormed W` | `¬ Incompatible W`. *The window's observations do not contradict each other.* | G02 (Will, 2026-10-11) | R |
| Σ-F23 | `availableCapacity : Window → Option Capacity`; `suppliedWork, requiredWork : Window → Option Work` | The section 5 quantities. | S30; §5 | R for distinctness. No laws are given. **ADDED:** their window indexing. |
| Σ-F24 | `density : State → Point → Option Energy-per-volume` | The energy required to reduce a unit of residual space, where it is defined. | S30 ("Density describes the energy required to reduce a unit of residual space") | R for the meaning. **ADDED:** as a pointwise field. No unit or aggregation rule is selected (S30). |
| Σ-F25 | `drives : Dynamics → (Moment → State) → Prop` | Whether a state history obeys a given driving law. | S27 | R that the object is separate. **ADDED:** form only. No law is selected. |
| Σ-F27 | `subAgent : Agent → Agent → Prop` (Lean: the field `nestedIn` of `Agents`, Obelisk/Core.lean) | One agent lies within another: "Agents may contain smaller agents." Since an agent is not a set of cells, "what it does mean is not yet said." | S48; W-054 | R; its meaning open |

## 4. Predicates (yes/no properties)

Most are **defined** from the symbols above, so they add no new assumptions. "Primitive" means a predicate that is not defined from others.

| ID | Predicate | Definition, with a plain gloss | Source | Basis |
|---|---|---|---|---|
| Σ-P1 | `Operative a s` | `L1 a s = true`. *A is operative at time s.* | §1 | R |
| Σ-P2 | `AFixed W` | `invAxiom (inv W) ≠ none`. *The window's invocation has an A.* | S42 condition 1 | R |
| Σ-P3 | `OpThroughout W` | `∃ a, invAxiom (inv W) = some a ∧ ∀ s ∈ (start W, stop W], L1 a s`. *A is fixed and operative at every time in W.* | S42 condition 2; G05 (Will, 2026-10-11) | R: t′ excluded, t included. |
| Σ-P4 | `OffSomewhere W` | `∃ a, invAxiom (inv W) = some a ∧ ∃ s ∈ (start W, stop W], ¬ L1 a s`. *A is fixed but not operative at some time in W.* | S42 (Inoperative) | R |
| Σ-P5 | `CutOK W` | L1 takes one value at every time in (start W, stop W]. *Windows are cut at every change of L1.* | S42 | R |
| Σ-P6 | `L2Pos W` | `∃ x, L2 W = some x ∧ 0 < x`. *L2 is known and positive.* | S42 condition 3 | R |
| Σ-P7 | `L3Readable W` | `rawChange W ≠ none`. *The record at t′ and the record at t both give a residual volume.* | S42 condition 4; G16 (Will, 2026-10-11) | R |
| Σ-P8 | `ReadingDefined W` | `AFixed W ∧ OpThroughout W ∧ L2Pos W ∧ L3Readable W`. | S42 | R |
| Σ-P9 | `Incompatible W` | `OpThroughout W ∧ L2 W = some 0`. *L1 = 1 with a known L2 = 0.* Second disjunct: `∨ (OffSomewhere W ∧ L2Pos W)`. | S28 item 3; S42; G01 (Will, 2026-10-11: "If L2 is known and positive, then there must exist a corresponding A such that L1 = 1"; Q1a "yes") | R (both disjuncts). |
| Σ-P10 | `HasState c s` | `∃ e ∈ config (stateAt _ s), expresses e = c`. *History: content has a state at s only if some expression of it is present.* There is no content (W-018, W-105), so this predicate has no referent; kept as the encoding of the old unit. | S24 ("The content, if not expressed, is stateless") | history (W-105). **ADDED:** the definition form. |
| Σ-P11 | `Applicable` (placeable in A's space at all); `compat : Expression → (0,1]` | Compatibility. Departure measures compatibility: zero departure is full, and greater departure is lower; no formula is selected. A cell is compatible with A when it can be placed in A's space at all. The geometry supplies no entailment. | S31; S51; G24 (Will, 2026-10-11: Q20b, Q20c "yes") | R. |
| Σ-P12 | `Stigmergy`, `InternalMotion`, `H1_SurfaceAsymptoticLimit` | Named propositions, **declared but not asserted**. H1 is Will's hypothesis: "the surface is an asymptotic limit". | S34, S37, S41; G25 (Will, 2026-10-11) | R: they stay open. Each is used only as a stated assumption. |
| Σ-P14 | `GoalDirected : Agent → Prop` | The agent drives what is expressed across cells toward its reference configuration, an attractor ("the target pattern toward which what it drives tends and returns when disturbed"). It is primitive; no detector is supplied. The docstring of the Lean `GoalDirected` (Obelisk/Core.lean) still words the reading put to Will on 2026-10-29, which TC-044 reworded under W-105; the Lean is older than the approved wording and is not edited here. | S48; W-054; W-105 (TC-044) | R; no universal dynamics or agent detector is selected |

## 5. What the signature deliberately leaves out

- **No function returns an `Axiom` from a state, expression, record, reading, quantity or application.** The only symbols with codomain `Axiom` are `axiomOf` (the inverse of `space`) and `invAxiom` (given with the invocation). This encodes "The model does not select the axiom" (S41) and "there is no 'setting' of A in the theory" (Will, 10-10).
- **No normalization formula, sign convention, time window, unit, calibration, driving law, measurement method or population** (S20, S26, S27, S28 item 3, S30, §8).
- **No falsifiability.** It is an application (S39).
- **No receptors, Tenet, participants, beliefs, corpus or scaffold** (S24, S28 item 3, S33, S34).
- **No residual-form taxonomy.** Blister, boyle, bruise and bomb are hypotheses, not primitives (S30).
- **The inside of the cone has no symbol here.** The approved text says what it is in Will's words, the interior field of notional factspace with its own dynamics and a quasi boundary, and chooses no law of it (W-105); nothing of it is encoded here.

## 6. Measured from A: a quantity only

Σ-F29 stays as a quantity only. On the measures along lines from A Will said: "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (ledger `dec-20261110-measures-from-a-kept-no-meaning`); no meaning and no constraint is attached to it here.

| ID | Symbol : type | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-F29 | `fromA : Place → Plane × ℝ` | A place measured from A: horizontal position, and depth below A (1 − height), in one unit. | G33 (common unit, formerly ADDED; G10) | R; archived 2026-11-10 (TC-036) as theory; kept as a quantity only |

Σ-F30 to Σ-F33 and Σ-P15 encoded the angle test from A, which W-091 ended (Will: "the angle test from A has no meaning. it does not belong in the theory."); Σ-F34 encoded the drawing rules, which W-086 ended; Σ-P16 encoded events of content. All are kept word for word in the history file, and their Lean names stay as mathematics. For one point W-103 sets W-091 aside: among the proved results, the cone, continued without end below A, is its own dual under the pairing that weights depth by one, exactly at 45°; "no meaning is given here to the pairing". No symbol computes A (§5).


## 7. In the approved text, not encoded here (2026-11-14, TC-045)

These stand in the approved text and have no symbol in this signature. Nothing here adds one.

- **The two fields and the boundary** (W-105): the interior field of notional factspace and the expressionspace, each with its own dynamics, and a boundary that forms naturally. No law of either field or of the boundary is chosen.
- **The surface conjecture** (W-095, W-105): Will's energy sentence is his intended meaning of absorption, not a stipulated law; the balance at the boundary is to be derived.
- **The cast** (W-100): "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." Asked whether the surface adds what arrives by the two arms, Will answered "Yes, it adds them" (the label of a reply button; typed or clicked not shown; W-097). The records' encoding carries the surface counted all the way round the centre line, stores that respond to arrivals per unit of surface and an even split between the two arms: choices from a plan another assistant wrote, kept by a session in its words, which Will accepted ("Ok I accept your objections", W-098). Lean encodings of the cast (`CastGeometry`, `Trunk`) are candidate records that adopt nothing ([LEAN.md](LEAN.md)).
- **The top point** (W-099, W-105): the boundary extends to A without an imposed cutoff; whether the incident flux or any field vanishes at A remains to be derived; the State Law's L1 is not used there.
- **Material/constitutive as modal reachability** (W-104), in his pasted words beside the lines on height.
- **Proved results under stated encodings** (W-103): six Lean theorems, none a law; items 1 to 3 are about one instrument, not two fields meeting at a boundary.

