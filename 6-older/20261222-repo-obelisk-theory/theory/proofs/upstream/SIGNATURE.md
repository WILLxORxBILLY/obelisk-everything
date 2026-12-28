# Obelisk — formal signature (draft 1, updated with Will's answers of 2026-10-11)

**Status: every item in this file is PROPOSED.** Only Will's words change a status. This draft adds precision, not theory.

**How to read the Basis column:**
- **R**: the content is fixed by a ruling or by the approved text (cited). The *encoding* is still proposed.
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
| Σ-S8 | `Content` | What fills the space. | S24; S36 (its reason: "Content" already has a theory meaning) | R for the term. Its meaning beyond S24 is not given. |
| Σ-S8a | `Agent` | An agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. ("Goal-directed" means the same thing.) Agents may contain smaller agents. No mind is implied. The theory names no smallest unit of content. | G27 (Will, 2026-10-11: "agent it is"; revised by Q10b "yes"; formal wording by Will, 2026-10-11) | R |
| Σ-S9 | `Expression` | How content manifests relative to A at a moment: the fundamental unit the model maps, located at a point outside the cone. | S13, S14, S24; §2; G07 (Will, 2026-10-11) | R |
| Σ-S10 | `State` | The configuration at a time. | S28 item 2 | R for the meaning. **ADDED:** its internal form (§3 below). |
| Σ-S11 | `Record` (an instance, also called a snapshot) | A point-in-time observation of state. | S25, S26, S28 item 2 | R |
| Σ-S12 | `Invocation` | One use of the model on one local space over a stretch of time. It names the A that defines that space, or none. | S42; S39 (usage); G06 (Will, 2026-10-11) | R |
| Σ-S13 | `Window` | W = (t′, t], inside one invocation. | S42 | R |
| Σ-S14 | `Outcome := reading v | absent | inoperative | unsigned` | What the State Law returns for a window. Only `reading` carries a number. | S42; S28 item 2 | R. **G01, G02:** completeness. |
| Σ-S15 | `Normalization := {n : ℝ → ℝ // n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1}` | A rule that turns raw signed change into a number in [−1, 1]. No change gives 0, and a bigger shrink gives a bigger value. | S20, S26, S27; §4; G11 (Will, 2026-10-11) | R. No formula is selected. Candidate: Will's fixed cylinder (GAPS G11), not theory. |
| Σ-S16 | `Dynamics` | The governing dynamics: the law that drives the change in residual volume. | S27; §4 | R for "a separate object". **ADDED:** modelled as an abstract relation on state histories, with no axioms. |
| Σ-S17 | `Application` | Something that declares how quantities are measured. | §3, §8; S28 item 3; S35 | R for the role. **ADDED:** a parameter structure outside the core axioms. |
| Σ-S18 | `Capacity`, `Work`, `Energy` (separate unit types) | The section 5 quantities, kept apart by type. | S30; §5 | R for distinctness. **ADDED:** separate types as the way to enforce it. |

## 2. Constants (fixed named objects)

All geometry is in a local space's own frame. Every local space carries the same reference shape.

| ID | Constant | Definition | Source | Basis |
|---|---|---|---|---|
| Σ-C1 | `cone : Region` | {p : 0 ≤ height p ≤ 1, axisDist p ≤ 1 − height p}: a solid right circular cone with base radius 1 at height 0, apex at height 1, and 45° sides; the same for every A. | §2 ("right-cone reference", C05); G10 (Will, 2026-10-11); older M5 messages | R |
| Σ-C2 | `apexPt : Point := (0, 0, 1)` | The apex. | S39 ("The apex is A") | R |
| Σ-C3 | `baseDisk : Region := cone ∩ {z = 0}` | The base. | S40 ("material at the base") | R |
| Σ-C4 | `refSurface : Region` | The lateral surface {x² + y² = (1 − z)², 0 ≤ z ≤ 1}. | §2 ("reference surface"); S26 ("geometric boundaries") | R. Settled by G08: residual = state space minus the whole cone, so the base needs no separate treatment. |
| Σ-C5 | `exterior : Region := Point \ interior(cone)` | The space outside the theoretical cone. | S13 ("being filled outside of the theoretical cone") | R |
| Σ-C6 | `posPole, negPole : Axis → Pole` | materialConstitutive ↦ (constitutive, material); localGlobal ↦ (global, local); inputOutput ↦ (output, input). Horizontal poles sit at directions global 0°, output 90°, local 180°, input 270°. | S15–S17; S40; G29 | R. Which pole sits at 0° is labelling only. |

## 3. Function symbols

(Σ-F28 `ray : Content → Height × Direction`: the content's height and direction relative to A. It is readable only through an expression. Rule: expresses e = c → height(place e) = (ray c).1 ∧ direction(place e) = (ray c).2. Source G24 Q20b, Will 2026-10-11; basis R.)

(Σ-F26 `cluster : Agent → Set Content`, nonempty: the content an agent is a cluster of. Σ-F27 `subAgent : Agent → Agent → Prop`: one agent lies within another. Σ-P14 `GoalDirected : Agent → Prop`: its expressions together form a pattern with a reference state as an attractor, which the pattern tends toward and returns to when disturbed ("goal-directed" means the same thing, per Will). It is primitive and has no criterion; no detector is supplied. Source G27, revised by Q10b; basis R. L2 is never computed from agents: G14.)

| ID | Symbol : type | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-F1 | `space : Axiom → LocalSpace` | The space A defines. | S10, S11, S23, S41 | R |
| Σ-F2 | `axiomOf : LocalSpace → Axiom` | The axiom that defines a space. | S41 | R |
| Σ-F3 | `heightOf : Point → ℝ`; `direction : Point → Angle`; `axisDist : Point → ℝ≥0`; `departure p := axisDist p − (1 − heightOf p)` | Each point's height, its direction around the central axis, and its distance from that axis. Direction gives the local/global and input/output mix. Departure is how far it sits off the reference surface. | S13; G09 (Will, 2026-10-11: Q15 "1 is correct"); older M24 | R. Departure and direction are true scales; the poles sit at global 0°, output 90°, local 180°, input 270° (G29, Will 2026-10-11). Which pole is at 0° is labelling only. No claim of statistical independence (S40 limits). |
| Σ-F4 | `height : Point → [0,1] := heightOf` | Height: a true scale from 0 (material end, base) to 1 (A, the constitutive end, apex). Equal steps are equal amounts of constitutiveness. Where an expression lands on it is the application's mapping. | S15, S39, S40; G18 (Will, 2026-10-11: "the scale needs to carry meaning and be a true scale. it is a separate matter of where the expressions end up mapping to that scale"; Q17a "yes") | R |
| Σ-F5 | `L1 : Axiom → Moment → Bool` | Whether A is operative with respect to its space at a time. | §1; S10–S11; C02; brief ("L1 ∈ {0,1}") | R. L1 is typed so that it **cannot be asked** without an A. |
| Σ-F6 | `stateAt : LocalSpace → Moment → State` | The configuration of a space at a time. | S28 item 2 | R for the meaning. **ADDED:** exactly one configuration per space per time. |
| Σ-F7 | `config : State → Set Expression` | The expressions present at that moment, each at its point. The state space, residual space and residual volume are fixed by this set. Agents, L1 and L2 are not part of a state. | S28 ("configuration"); §2; G21 (Will, 2026-10-11) | R |
| Σ-F8 | `expresses : Expression → Content`; `exprMoment : Expression → Moment` | The content an expression manifests, and the moment at which it does so. | S24; G07 (Will, 2026-10-11) | R |
| Σ-F9 | `place : Expression → Point` | Where an expression sits: a point on or beyond the reference surface, never at the apex (reserved for A), with coordinates on the three axes. | S13; S39; §2; G07 (Will, 2026-10-11); review item 3 (Will, 2026-10-11) | R |
| Σ-F10 | `stateSpace : State → Region` | The region the aggregate expression of a state encloses. It contains the cone and every expression point of the state, lies between base level and apex level, and has finite volume. | S24, S26; S40; G08 (Will, 2026-10-11) | R. The drawing rule is OPEN (§12). |
| Σ-F11 | `residual : State → Region := stateSpace σ \ cone` | The residual space: the state space minus the cone. | S26; G08 (Will, 2026-10-11: "the difference in volume between the state space and the axiomatic domain space"; Q14 "yes") | R |
| Σ-F12 | `residualVolume : State → ℝ≥0 := vol(stateSpace σ) − vol(cone)` | The residual volume. | S26; G08 | R |
| Σ-F13 | `recMoment : Record → Moment`, `recSpace : Record → LocalSpace` | When a record was taken, and of which space. | S26, S28 | R |
| Σ-F14 | `recRV : Record → Option ℝ≥0` | The residual volume readable from a record, if any. | S42 condition 4 ("readable from records") | R. The theory uses what the record shows; accuracy is the application's (G13, Will 2026-10-11). |
| Σ-F15 | `invAxiom : Invocation → Option Axiom` | The A fixed in an invocation, or none. | S42 (Absent: "no A fixed"); G06 (Will, 2026-10-11) | R |
| Σ-F16 | `invSpan : Invocation → Set Moment` | The times an invocation covers, an interval. | S42; G06 (Will, 2026-10-11) | R: a stretch of time. |
| Σ-F17 | `inv : Window → Invocation`; `start, stop : Window → Moment` | The window's invocation and its ends t′ and t. | S42 | R |
| Σ-F18 | `L2 : Window → Option (Set.Icc 0 1)` | L2 over a window: a known value, or no value. Activation is its magnitude. | S19, S24, S28 item 3, S34; S42 ("L2(W) is known") | R. Known values in [0, 1]; operative ⇒ (0, 1] (G03). Received per window and never computed by the theory (G14, Will 2026-10-11: "Yeah, receive."). |
| Σ-F19 | `rawChange : Window → Option ℝ` | Residual volume at t′ from the record, minus residual volume at t from the record, when both are readable. A shrinking gap is positive. | §4 ("Raw signed change supplies the measurement"); S42 condition 4; G12 (Will, 2026-10-11: "if the space has shrunk, that would imply a positive reading of L3") | R. Read from exactly the two end records (G16, Will 2026-10-11). |
| Σ-F20 | `L3 : Normalization → Window → Option [−1,1] := n ∘ rawChange` | The normalized signed change in residual volume. | S20, S25, S26, S27; §4 | R |
| Σ-F21 | `V : ℝ → ℝ → ℝ := (·×·)` | V = L2 × L3. | §4; S42 | R |
| Σ-F22 | `outcome : Normalization → {W : Window // WellFormed W} → Outcome` | The State Law's verdict for a window whose data do not contradict each other. | S42; G02 (Will, 2026-10-11, option 1) | R. Defined in RULES. |
| Σ-P13 | `WellFormed W` | `¬ Incompatible W`. *The window's observations do not contradict each other.* | G02 (Will, 2026-10-11) | R |
| Σ-F23 | `availableCapacity : Window → Option Capacity`; `suppliedWork, requiredWork : Window → Option Work` | The section 5 quantities. | S30; §5 | R for distinctness. No laws are given. **ADDED:** their window indexing. |
| Σ-F24 | `density : State → Point → Option Energy-per-volume` | The energy required to reduce a unit of residual space, where it is defined. | S30 ("Density describes the energy required to reduce a unit of residual space") | R for the meaning. **ADDED:** as a pointwise field. No unit or aggregation rule is selected (S30). |
| Σ-F25 | `drives : Dynamics → (Moment → State) → Prop` | Whether a state history obeys a given driving law. | S27 | R that the object is separate. **ADDED:** form only. No law is selected. |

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
| Σ-P10 | `HasState c s` | `∃ e ∈ config (stateAt _ s), expresses e = c`. *Content has a state at s only if some expression of it is present.* | S24 ("The content, if not expressed, is stateless") | R for the meaning. **ADDED:** the definition form. |
| Σ-P11 | `Applicable c` (content placeable on a trajectory in A's space); `compat : Expression → (0,1]` | Compatibility. An expression's compatibility strictly decreases with its departure, and is full (1) at zero departure. No formula is selected. Content is compatible with A iff Applicable. The geometry supplies no entailment. | S31; G24 (Will, 2026-10-11: Q20b, Q20c "yes") | R. Candidate cutoff: Will's cylinder (explanation, not theory). |
| Σ-P12 | `Stigmergy`, `InternalMotion`, `H1_SurfaceAsymptoticLimit` | Named propositions, **declared but not asserted**. H1 is Will's hypothesis: "the surface is an asymptotic limit". | S34, S37, S41; G25 (Will, 2026-10-11) | R: they stay open. Each is used only as a stated assumption. |

## 5. What the signature deliberately leaves out

- **No function returns an `Axiom` from a state, expression, record, reading, quantity or application.** The only symbols with codomain `Axiom` are `axiomOf` (the inverse of `space`) and `invAxiom` (given with the invocation). This encodes "The model does not select the axiom" (S41) and "there is no 'setting' of A in the theory" (Will, 10-10).
- **No normalization formula, sign convention, time window, unit, calibration, driving law, measurement method or population** (S20, S26, S27, S28 item 3, S30, §8).
- **No falsifiability.** It is an application (S39).
- **No receptors, Tenet, participants, beliefs, corpus or scaffold** (S24, S28 item 3, S33, S34).
- **No residual-form taxonomy.** Blister, boyle, bruise and bomb are hypotheses, not primitives (S30).
- **No interior quantity.** No modeled interior is required (§2).

## 6. The interior accounted from outside (G32, G33: RULED, not ratified)

| ID | Symbol : type | Plain reading | Source | Basis |
|---|---|---|---|---|
| Σ-F29 | `fromA : Place → Plane × ℝ` | A place measured from A: horizontal position, and depth below A (1 − height), in one unit. | G33 (common unit, formerly ADDED; G10) | R |
| Σ-F30 | `pair : (Plane × ℝ) → (Plane × ℝ) → ℝ`; ⟨⟨q,p⟩⟩ := pair (fromA q) (fromA p) | The dot product measured from A. | G33 (W1) | R |
| Σ-P15 | `Opp p q :⇔ ⟨⟨q,p⟩⟩ < 0` | p and q oppose: more than a right angle apart at A. | G33 (W2) | R |
| Σ-F31 | `exprInterior : Set Place → Set Point` (I(σ) for the places of σ) | The dual interior: the part of the cone no expression opposes. | G33 (W3) | R |
| Σ-F32 | `irv : Set Place → ℝ≥0∞` (IRV); `iotaE`, `iota` (ι ∈ [0,1]) | The interior residual and its share of the cone's volume. ι is never a reading and never compatibility. | G33 (W4; limits) | R |
| Σ-F33 | `Cdir : ClosureOperator (Set (Plane × ℝ))` | The directions at A spanned by the cone and the expression places. | G33 (W5) | R |
| Σ-F34 | `convexHull`, `shadowCl`, `reach` as drawing rules; `DomResp` | Candidate drawing rules and the dominance-respecting class. **Candidates, not selected** (§12; G08/S50). Used only as conditions of T27–T32. | G33 (W12–W17) | R as conditions; rules not selected |
| Σ-P16 | `Ceased`, `Appeared`, `Persists`, `Inward`, `Outward`, `ShrinkEvent`, `GrowthEvent`, `Outermost`, `OuterLE` | Bookkeeping for content events between two records. | deep pass | **ADDED** (names only) |

**Unchanged:**
- **A** is only the origin of the pairing; no symbol computes A (§5).
- **Codomain of `iota`:** it does not feed any argument of `L3`, `V` or `outcome`. This is enforced in the Lean module, which never refers to them.

