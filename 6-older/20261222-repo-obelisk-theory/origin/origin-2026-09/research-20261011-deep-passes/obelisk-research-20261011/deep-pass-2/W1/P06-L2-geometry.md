# P06 — L2 meets the geometry without being computed (PASS 2, wave 1)

**Status: PROPOSED. None of this is Obelisk's theory.** Every assumption no ruling supplies is marked **ADDED**. Lean: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/P06L2Geometry.lean` (namespace `Obelisk.Deep2.P06`; the check status is in section 4).

**Lens.** L2 is received and never computed (S44/G14). Agents are where an application may break L2 down (S48). Wherever L2 is known, L1 = 1 exactly when L2 > 0 (S28, G01, T7). The task: find what the rulings let the geometry (states, expressions, IRV, gap, events) say about L2, and what they forbid it to say.

**The finding behind all three candidates.** S24 already links L2 to the geometry: "L2 represents the expression of the state of the content filling the space. The content, if not expressed, is stateless." At a moment when *no* content is expressed, the configuration is empty. The encoded theory still treats that empty configuration as a state with a gap. The newly ruled interior gives it IRV = 0. Pass 1's own non-vacuity models (`model_strict_shrink`, `model_strict_growth` in `Breakthrough.lean`) use exactly this empty configuration as an end or start state. Section a shows this produces wrong signs, which a rule would remove. Section b shows that once the rule is in place, the geometry can see one bit of L2 (zero or positive) and nothing more. Section c shows that the agents carrying L2 also set a lower bound on the residuals.

Words: "unexpressed moment" means a moment whose configuration is empty. "Rest" means an agent's pattern sits at its reference. I avoid "silent" because pass-1 C07 used it for something else, and I avoid "activation" because S34 item 5 reserves it for L2's magnitude.

---

## P06-L2-geometry-a — The empty-configuration rule: an unexpressed moment is stateless, not a zero gap

**Kind:** rule (with theorems). **Self-score: 6.5/10.**

### Plain statement
If nothing at all is expressed at a moment, there is no state at that moment. A record then shows no gap, rather than a gap of zero. Without this rule, the theory as now encoded makes three mistakes:
1. Under the ruled interior, it cannot tell "nothing is expressed" apart from "everything sits exactly on the surface". Both give IRV = 0, and under the hull or shadow candidate both give gap = 0.
2. If every expression ceases, the window reads **L3 > 0**, a gap that shrank toward A, under every normalization. With L2 > 0 that gives V > 0. When expression starts again, the window reads L3 < 0. The State Law would record the disappearance of everything L2 measures as progress toward A.
3. H1, encoded as "the gap is never zero at any moment", silently requires that something is expressed at every moment. Add the natural bridge "inoperative ⇒ nothing expressed in A's space" and H1 then forces A to be operative at every moment. It would exclude every Inoperative stretch.

The rule removes all three. Windows that start or end at an unexpressed moment become Unsigned or Inoperative, and are never readings. IRV = 0 then means "the surface reached" and nothing else. H1 is read over expressed moments only. The rule also answers the lens's example. A window whose L2 is known to be 0 has no state at any of its moments: its geometry is "no state", not "zero gap".

### Formal statement (theory terms, plain gloss per line)
| Line | Gloss |
|---|---|
| `Unexpr s :⟺ config s = ∅` | At moment s, no content has an expression (every content is stateless, S24). |
| **EC (ADDED):** `Unexpr s → ¬ HasStateAt s`; a record at s shows a gap only if `config s ≠ ∅` (`gapRec Dr P S := if S.Nonempty then some (gapOf Dr (placesOf P S)) else none`) | An unexpressed moment has no state, so a record there carries no gap. S24 is lifted from one content to the whole configuration. |
| a1 `irv(∅) = irv(S) = 0` and `gap_hull(∅) = gap_hull(S) = 0` whenever every departure in S is 0 | Without EC, nothing-expressed and all-on-the-surface are the same point on both residuals. |
| a2 `S₀` finite with a departing expression, `S₁ = ∅`, records showing hull gaps ⇒ `∃ y, L3 n W = some y ∧ 0 < y`, for every admissible n | Without EC, ceasing to express everything reads as the gap shrinking toward A. |
| a3 `S₀ = ∅`, `S₁` departing ⇒ `L3 < 0` | Without EC, the onset of expression reads as the gap growing. |
| a4 EC and (`S₀ = ∅` or `S₁ = ∅`) ⇒ `¬ L3Readable W` | Under EC, a window with an unexpressed end record is never a reading. |
| a5 EC, `DomResp Dr`, `0 < L3` ⇒ `S₀ ≠ ∅ ∧ S₁ ≠ ∅ ∧ ShrinkEvent` | Under EC, a positive reading needs expressed records at both ends, and then some content ceased *while other content is still expressed*, or some content moved in. No reading credits total cessation. |
| a6 (hull) `(∀ s, 0 < gap_hull(config s)) → ∀ s, config s ≠ ∅`; with **bridge (ADDED hypothesis)** `L1 a s = 0 → config s = ∅`: `→ ∀ s, L1 a s = 1` | H1 read over every moment forbids unexpressed moments, and with the bridge it forbids inoperation. |
| a7 There is a history with an unexpressed, inoperative moment that satisfies the bridge and satisfies `H1_E : ∀ s, config s ≠ ∅ → 0 < gap(config s)` | H1 read over expressed moments is consistent with Inoperative stretches. |
| **L2 pairing (ADDED; detailed in b):** known `L2(W) = 0 ⇒ ∀ s ∈ W, Unexpr s` | A known zero L2 means nothing was expressed during the window. Under EC, the window then has no state and no gap at any of its moments. |
| Corollary: if `L1(t′) = 0` and L1 = 1 on W = (t′, t], then W is not a reading | No reading spans an onset. The first window of an operative stretch whose start record falls in inoperation is Unsigned, so L3 never compares a gap across inoperation. |

### What it adds
- A missing rule at the point where L2's meaning (S24) meets the geometry. It extends §3's "Known zero and missing evidence are not interchangeable" from L2 to the gap: **a zero gap and no gap are not interchangeable.**
- It removes a sign error in L3 and V (a2, a3) that the current encoding plus the hull and shadow candidates would produce.
- It gives the ruled interior result a precise meaning. "IRV = 0 ⇔ every departure is 0" holds trivially for the empty configuration. Under EC, IRV = 0 means the surface was reached and something is expressed.
- It gives a precise fix to H1's encoding (`H1_SurfaceAsymptoticLimit gap := ∀ s, 0 < gap s` in Core.lean): quantify over expressed moments only.
- It flags a repair for pass 1's ruled models. `model_strict_shrink` is a cessation to the empty configuration, so under EC it is not a reading. A two-content model (one content ceases, one stays expressed) restores the non-vacuity of the shrink branch.

### Requires
The ruled interior (3b): `irv`, `irv_eq_zero_iff`. The hull and shadow candidates for a1–a3 and a6 (P3, "zero sets agree"). Any dominance-respecting candidate rule for a5. The State Law's `WindowData`, `L3`, `L3Readable`, `two_routes_window`. Nothing else.

### ADDED assumptions
1. **EC**: an empty configuration is not a state, and records at that moment show no gap. Sources: S24, plus S47 ("a state is the set of expressions present") and S26 (an instance is an observation *of state*). The ADDED step is applying "stateless" to the whole configuration, not just to one content.
2. **Bridge (hypothesis only, a6)**: L1 = 0 at s ⇒ nothing is expressed in A's space at s. Basis: §1 ("If it is not operative, the model turns it off") and S47 ("how content manifests *relative to A*"). It is used only as a hypothesis of a6.
3. **L2 pairing, zero direction**: known L2(W) = 0 ⇒ every moment of W is unexpressed. Basis: S24 plus the explanation under G14 ("L2 is essentially the degree of possible expression"), which is explanation, not ruling.
4. For a1–a3 and a6: the hull (or shadow) candidate drawing rule, which stays a candidate. a4, a5 and a7 need no particular rule.

### Rulings touched or conflicted
- **S24, S47, S26:** applied, with no conflict. EC is S24 read at the level of the whole configuration.
- **S50/G25 (H1):** H1's wording is untouched. Its *encoding* ("the gap is never zero", over all moments) changes to range over expressed moments. This needs Will's yes. I do not answer the pending H1-encoding question (never zero / liminf 0 / limit 0); EC is orthogonal to it.
- **3b (ruled interior):** no conflict. The theorems still hold. EC removes the trivial case and changes which windows count as readings in two pass-1 models.
- **S42/S44 (State Law), G16:** unchanged as a calculation. EC changes only which records exist. A window with an unexpressed end becomes Unsigned (or Inoperative). T1 (exactly one verdict) is untouched.
- **§1 C02 (no operativity detector):** respected. EC detects nothing; it only removes a record.
- **A5/A6:** unaffected. Where there is no state there is no state space to which they could apply.

### Open items served
The interior and its residual (the zero of IRV gets one meaning). Measurement (what a record at an unexpressed moment carries). H1's encoding (the domain of its quantifier). Governing dynamics (L3 no longer credits cessation). Stigmergy (see the falsifier: a medium that keeps a shape when nothing is expressed is exactly where EC could fail).

### Theorem it enables (Lean, proved; see section 4)
`positive_needs_survivor`: for every closure-type drawing rule `Dr` with `DomResp Dr`, every placement P, configurations S₀, S₁ with finite drawn volume at S₁, window data W with `gapStart = gapRec Dr P S₀` and `gapStop = gapRec Dr P S₁`, and every admissible n: `L3 n W = some y → 0 < y → S₀.Nonempty ∧ S₁.Nonempty ∧ ((∃ c, Ceased P S₀ S₁ c) ∨ (∃ c, Persists P S₀ S₁ c ∧ Inward P S₀ S₁ c))`.
Its necessity is `extinction_reads_positive` (a2): without EC, the conclusion fails.

### Falsifier (observation and kind of system)
EC says a moment with nothing expressed carries no residual. **Stigmergic and constructional media** could refute it: deposition and erosion networks, channel formation in sediment beds, lattice deposition models, pheromone-trail lattices. In these systems the medium keeps its shape after every source stops, and the shape alone fixes where later expressions land. The observation that would refute EC: during an interval with nothing expressed, a declared state space (from the persistent medium) gives a gap that is reproducible, differs from the cone's, and composes with the neighbouring records so that later readings need it. Then the empty configuration carries a residual through the medium, and EC is wrong for that class. A softer test, for the artifact rather than the rule: in systems driven repeatedly through total quench and re-onset (a laser pumped across threshold, a chemical oscillator switched off and on), check whether the departures just after re-onset are systematically smaller than those just before the quench. That is what "cessation is approach" (no EC) would require. EC predicts no such relation.

### Nearest prior work
- Structural zeros versus sampling zeros (zero-inflated count models, Lambert 1992); absence versus non-detection in occupancy models (MacKenzie et al. 2002).
- SQL NULL versus 0 (Codd); partial functions and free logic (undefined is not zero).
- The vacuous dual: the dual of the empty set is the whole space.

What differs here: these sources separate "unknown" from "zero" for a *datum*. EC separates them for a *geometric volume* defined by a closure around a fixed cone. It shows that without the separation the theory's own signed change gets the wrong sign at onset and at cessation, and that its hypothesis H1 picks up an operativity assumption.

### Why it could be a breakthrough
It is a structural correction at the exact point where three ruled objects meet: S24's L2, the ruled interior, and the State Law's L3. The argument is short, but the consequences cannot be predicted from any single ruling. One rule fixes a sign error in V, gives one meaning to the newly ruled zero of IRV, corrects H1's encoding, and shows that pass 1's strict-shrink model is not a reading. It is the first result that makes L2's *meaning* constrain the *geometry* without computing L2.

### Why it is not known mathematics relabelled
The mathematics is light: vacuous duals and a case split on non-emptiness. The result is a consistency theorem *about this rule set*. Three ruled or candidate pieces (S24, the dual interior, the hull/shadow gap) combine with the State Law's L3 to give a forced wrong sign (a2, a3) and a hidden assumption in H1 (a6). No prior source has this cone, this L3 or this H1. The known fact (the dual of ∅ is everything) is only the trigger. The content is what it breaks in the theory, and the smallest rule that repairs it.

---

## P06-L2-geometry-b — The S24 pairing as a flag: the geometry sees one bit of L2, never fills it, never detects operativity

**Kind:** rule plus theorems (a "witness triangle"). **Self-score: 5/10.**

### Plain statement
L2 is received; the geometry never supplies it. The geometry can still *disagree* with it. A window whose L2 is known to be zero but that has an expression at some moment contradicts S24. So does a window whose L2 is known positive but that has nothing expressed at any moment. Both can be flagged as contradictory data, the same way G02 flags an L1/L2 mismatch. Three theorems follow, and each turns an existing prose ruling into a proved property:
1. **Never fills, never detects.** If L2 is missing, no geometry can raise the flag. The geometry therefore never supplies a value for L2 and never reaches L1 on its own: §1 C02 and S44/G14 become theorems of the rule set.
2. **Witness triangle.** With A fixed and L2 known, the data pass every check exactly when three things agree: "L1 = 1 on W", "L2 > 0" and "something is expressed in W".
3. **One bit.** Changing L2 from one positive value to another changes nothing the geometry or the State Law can see: well-formedness, the flag, whether a reading is defined, and V's sign all stay the same. The geometry fixes V only up to the interval (0, L3] (or [L3, 0), or {0}), and every value in it is attained. So the geometry orders the V of two windows only by sign.

### Formal statement
| Line | Gloss |
|---|---|
| `Expressed W :⟺ ∃ s, W.Mem s ∧ config s ≠ ∅` | Some moment of the window has an expression. |
| **ExprFlag (ADDED)** `:= (L2Zero W ∧ Expressed W) ∨ (L2Pos W ∧ ¬ Expressed W)` | Known-zero L2 alongside an expression, or known-positive L2 with nothing expressed. |
| Extended check: `Incompatible W ∨ ExprFlag W` ⇒ flagged, no verdict; otherwise `outcome n W` unchanged | The check runs first, as G02 does. Verdicts on unflagged windows are untouched (a conservative extension). |
| b1 `L2 W = none → ¬ ExprFlag W` for every geometry | Missing L2: the geometry is never consulted, so nothing is filled and nothing is detected. |
| b2 `axiomA = some a`, `L2 = some x` ⇒ `(WellFormed ∧ ¬ExprFlag) ↔ ((OpThroughout ↔ 0 < x) ∧ (0 < x ↔ Expressed W))` | The three witnesses of operativity (L1, L2, geometry) must agree whenever L2 is known. The geometry reaches L1 only through L2. |
| b3 `0 < x, 0 < x'` ⇒ the windows with L2 = x and L2 = x' agree on WellFormed, ExprFlag, ReadingDefined and the sign of x·y | L2's size is invisible to every check and to V's sign. |
| b4 `0 < v ≤ y` ⇒ `∃ x ∈ (0,1], x·y = v` | Given the geometry, V ranges over the whole of (0, L3]. Its size is not identified. |

### What it adds
- A check that brings geometric evidence into the State Law's flagging step. This is the first use of the geometry by the State Law beyond the two gap records.
- Proofs that the received-not-computed status of L2 and C02's "no operativity detector" are *preserved*. They become properties of the rule set rather than prose constraints.
- An exact account of what the geometry can say about L2: its zero class, and nothing else (b3, b4). Any future proposal that bounds L2's size by a geometric quantity is shown to need an added law, which the RULES list excludes as a theory axiom (no law linking L2 with L3, departure or work).

### Requires
`WindowData`, `WellFormed`, `L2Zero`, `L2Pos`, `wellFormed_iff_agree` (T7), `reading_props_wf` (T3/T4). Candidate a (EC) is not needed for b1–b4, but the two fit together. With both, a reading's two end records are expressed, and so are the window's own moments.

### ADDED assumptions
1. **ExprFlag, zero direction** (known L2 = 0 with an expression is contradictory). Basis: S24 and the explanation under G14.
2. **ExprFlag, support direction** (known L2 > 0 with nothing expressed in W is contradictory). Basis: S24 ("L2 represents the expression of the state…"). This direction is the more exposed one; see the falsifier. It can be dropped while keeping b1, b3 and b4, and the zero half of b2.
3. The flag is a *check*, never a source of values (flag, never fill).

### Rulings touched or conflicted
- **S44/G14** (received, never computed): preserved, by b1 and b3.
- **§1 C02** (no automatic operativity detector): preserved, by b1. The geometry acts on L1 only through a known L2.
- **G02** (contradictory data flagged first): extended with one more kind of contradiction. Will must approve the extension.
- **S28 item 3** (the definition names no measured population): untouched. The flag uses the configuration, not a population.
- **S47** ("Agents, L1 and L2 are not inside a single state"): respected. The flag uses the window's moments, never one state.
- **§4/S29** ("A relation between L2 and L3 needs its stated assumptions"): b4 shows the geometry imposes no relation beyond the sign.
- Overlap with pass-1 **C11** ("L2 is the only datum that does not glue"; the L2-betweenness flag): different. C11 compares L2 across sub-windows. b compares L2 with the geometry and needs no betweenness.

### Open items served
Measurement (what geometric evidence can check about a declared L2 measurement). Receptor scope (b is stated with no population). The State Law's flagging step.

### Theorem it enables (Lean, proved; section 4)
`triangle`: `∀ (D : WindowData M Ax) a, D.axiomA = some a → ∀ x, D.L2 = some x → ∀ Expressed, (D.WellFormed ∧ ¬ ExprFlag D Expressed) ↔ ((D.OpThroughout ↔ 0 < (x:ℝ)) ∧ (0 < (x:ℝ) ↔ ∃ s, D.W.Mem s ∧ Expressed s))`. Also `exprFlag_none`, `one_bit`, `V_fiber`.

### Falsifier (observation and kind of system)
**Burst-type expression systems:** transcriptional bursting in gene regulation, intermittent firing in a driven excitable cell, photon emission by a single pumped emitter. A component can be "on" (A operative; a declared L2 such as promoter occupancy or pump level is known and positive) and yet produce no expression during a window shorter than the typical gap between events. If a well-instrumented system of this kind repeatedly gives windows with known L2 > 0, L1 = 1 and an empty configuration at every moment, and nothing in the records is in error, the **support direction** is false at those window lengths. It would then hold only above a length set by the system. Either outcome is informative: the S24 pairing would turn out to depend on the application's window length. The zero direction is refuted by any verified expression relative to A during a window whose L2 is known to be zero.

### Nearest prior work
- Partial identification (Manski): an identified set of V rather than a point.
- Triple modular redundancy and majority voting in fault-tolerant sensing: three witnesses that are flagged on disagreement.
- Stevens' scale types: the geometry identifies L2 only on a nominal (zero/nonzero) scale.
- Pass-1 C11 (gluing; L2 betweenness).

What differs here: those are generic tools. This is a proof that *this* theory's received scalar is identified by its own geometry only up to its zero class, that the identification is one-way (flag, never fill), and that the theory's ban on operativity detection survives the extension.

### Why it could be a breakthrough
It turns three prose constraints (G14 "never computes", C02 "no detector", §3 "known zero vs missing") into proved properties of one checkable rule. It also gives a sharp boundary that later proposals cannot cross without a new axiom: geometry ↔ L2 is exactly one bit.

### Why it is not known mathematics relabelled
The proofs are elementary, so the novelty is not in the mathematics. It is the *independence result for this rule set*: S24 can be given geometric content without crossing S44/G14 or C02, and the content is exactly the zero class. Identification theory supplies the vocabulary, not the result.

---

## P06-L2-geometry-c — Agents at their reference pin the residuals from below (the reference floor)

**Kind:** theorem plus measure. **Self-score: 4/10.**

### Plain statement
S48 makes agents the place where L2 may be broken down. An agent's pattern tends toward a reference state and returns to it when disturbed. A state is a set of expressions (S47), so the reference is a configuration of places on the agent's own rays (A10). Whenever an agent rests at its reference, every expression of the reference is present. Because the ruled interior only shrinks when expressions are added, the system's interior residual is then at least the reference's own. Three consequences follow:
1. If the reference has any departing expression, ι > 0 at every rest moment. H1, in its interior form, holds at those moments.
2. If the agent keeps returning to its reference, ι cannot tend to zero. The "limit 0" reading of H1, one of the encodings pending for Will, fails for every system with such an agent.
3. The surface can be reached only if every agent whose reference departs is moved off its reference against its attractor, or ceases.
Under b's pairing, each rest moment is expressed, so a known L2 there is positive. The agents that carry L2 thus bound the residual from below, while L2's size stays unconstrained (b3).

### Formal statement
| Line | Gloss |
|---|---|
| **ADDED** `ref : Agent → Set Expression`, with `∀ e ∈ ref g, expresses e ∈ cluster g` | The agent's reference state is a configuration of expressions of its own content (S47 + S48 + A10). |
| `Rest g s :⟺ ref g ⊆ config s` | At moment s the agent's pattern holds its reference (every reference expression is present). |
| c1 `R ⊆ X ⇒ irv R ≤ irv X` (so `Rest g s ⇒ ι(σ_s) ≥ ι(ref g)`) | Resting agents set a floor on the interior residual. |
| c1′ (any DomResp rule) `Rest g s ⇒ gap(σ_s) ≥ gap(ref g)` | The same floor holds for the gap, by monotonicity of the drawing rule. |
| c2 `(∃ e ∈ ref g, 0 < departure e) ∧ Rest g s ⇒ 0 < irv(σ_s)` | A departing reference keeps the interior residual positive at rest. |
| c3 `(∀ N, ∃ s ≥ N, Rest g s)` and a departing reference ⇒ `¬ (irv(σ_s) → 0)` | An agent that keeps returning to a departing reference rules out "the interior residual tends to 0". |
| c4 `irv(σ_s) = 0 ⇒ ∀ g present at s, ¬ Rest g s ∨ ∀ e ∈ ref g, departure e = 0` | At the surface, every agent present is either off its reference or has a reference lying on the surface. |

### What it adds
A link between S48 (the agents that carry L2), the ruled interior and H1's pending encodings. It computes nothing from agents (S48) and gives no law. It also gives a measure for each agent, ι(ref g), the interior residual of its reference. It is a candidate companion quantity, never a reading.

### Requires
The ruled interior (`irv`, `exprInterior_anti`, `irv_pos_iff`). For c1′, the C06 closure-type drawing rule class.

### ADDED assumptions
1. The reference state is a configuration of expressions on the agent's own rays (S47 "a state is the set of expressions", S48 "reference state", A10).
2. "Rest" means the reference expressions are all present: they are a subset of the configuration, and other content may be present too.
3. For c3, "returns" means it rests at arbitrarily late moments. This is a reading of S48's "returns to it when disturbed" that selects no dynamics.

### Rulings touched or conflicted
- **S48:** used and not changed. L2 is never computed from agents.
- **S47** ("whether agents persist across moments is empirical"): respected. c3 is conditional on the agent returning, which is an empirical premise.
- **Q1 (pending: may a reference be a repeating cycle?):** not answered. If Will says yes, c1 holds at every phase of the cycle, with the floor equal to the smallest ι over the phases.
- **H1 encodings (pending):** c3 discriminates among them and decides none.
- **3b:** ι stays a non-reading. c never enters it into L3, V or the State Law.

### Open items served
Internal motion and agents (what an attractor does to the residuals). H1's encoding (c3 separates the "never zero" reading from the "limit 0" reading). The interior (a floor on IRV).

### Theorem it enables (Lean, proved; section 4)
`returning_agent_blocks_limit_zero`: for a placement P, a reference R with a departing expression, and a history S : ℕ → Set Ex with `∀ N, ∃ s ≥ N, R ⊆ S s`, `¬ Tendsto (fun s => irv (placesOf P (S s))) atTop (nhds 0)`. Also `reference_floor` and `rest_keeps_interior_residual`.

### Falsifier
Take **a homeostatic system with a set point that is not on the surface**: a limit-cycle chemical oscillator, a thermostatted body whose set point is mapped off the surface, a self-repairing lattice defect. If the agent is observed returning to the same reference again and again while a declared mapping shows ι tending to 0, the ADDED reading is refuted. That reading says the reference state is a fixed configuration of places in A's space. The observation would mean that the reference's departure drifts along its rays (A10 fixes only the rays), so the reference is not a fixed configuration.

### Nearest prior work
- Omega-limit sets and recurrence (Birkhoff; Poincaré recurrence): a trajectory that returns infinitely often keeps a functional bounded below.
- Duals reverse inclusion.
- Set-point theory in physiology.

What differs here: the functional is the ruled interior residual, and the result settles which H1 encodings are compatible with S48 agents.

### Why it could be a breakthrough
It is the first statement linking S48's attractor to the geometry. It gives H1's pending encodings an observable criterion: "does some agent keep returning to a departing reference?"

### Why it is not known mathematics relabelled
Mathematically it is monotonicity plus recurrence, which is known; I score it 4 for that reason. The new part is the bridge it adds: an agent's reference state, read as a configuration, bounds the newly ruled interior from below, and this separates H1 readings. That is a statement about the theory, not about cones.

---

## 4. Lean status

File: `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep2/P06L2Geometry.lean` (imports `Obelisk.Deep.Breakthrough`; edits no existing file).
Theorems: `empty_collides_surface` (a1), `extinction_reads_positive` (a2), `activation_reads_negative` (a3; the name predates the word choice above, and it is the onset artifact), `gapRec`, `empty_end_unreadable` (a4), `positive_needs_survivor` (a5), `H1_all_moments_forces_expression`, `H1_all_moments_forces_operative` (a6), `H1_expressed_consistent` (a7), `ExprFlag`, `exprFlag_none` (b1), `triangle` (b2), `withL2`, `one_bit` (b3), `V_fiber` (b4), `reference_floor` (c1), `rest_keeps_interior_residual` (c2), `returning_agent_blocks_limit_zero` (c3). c1′ and c4 are stated but not formalized.
Check result: see the line below, added after the leancheck run.

**leancheck 2026-10-12: EXIT_STATUS=0, no errors, no `sorry`.** Every listed theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. Only linter warnings remain (unused simp arguments). `gapRec` uses classical decidability of non-emptiness. Not formalized: c1′ (the gap floor under a DomResp rule, a one-line consequence of `drawn_mono`), c4, the corollary "no reading spans an onset", and the two-content model that would replace pass 1's `model_strict_shrink` as a reading under EC. All four are routine.
