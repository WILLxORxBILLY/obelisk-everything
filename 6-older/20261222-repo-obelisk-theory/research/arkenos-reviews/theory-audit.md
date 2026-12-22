# Obelisk theory: evidence-boundary audit

This review gives Optimus scientific separation and acceptance gates for a fresh research program; it does not treat the inherited organization or approval process as a design constraint.

**Bottom line:** Obelisk has useful conditional geometry and a carefully delimited reading calculus. The inspected evidence does not establish a general law of system dynamics, a validated observation-to-coordinate instrument, or a normalization-independent scalar of progress. Several current texts already say this explicitly. The main danger is losing those qualifications when proofs, simulations, and application scores are reused.

## Scope and provenance

Read-only, representative review on 2026-11-04. No Lean build, dependency installation, external search, source edit, or empirical replication was performed. This is a standard-depth source audit, not a theorem-by-theorem proof certification. I concentrated on the definition–proof–measurement–dynamics chain, with a stopping rule of covering its distinct failure mechanisms and the important cell-era revisions.

The requested `mini-dump/mac-dump-20261101/Developer/obelisk/theory/` directories were empty in the copied working tree. Its local Git objects retained the files. I extracted `theory/` from **a4e0f13144c5ec34bdf0353f4c38e483ac8770d4** into the [audit snapshot](../runs/iss2-theory-audit-20261104/theory/). These are evidence copies, not a restored source tree. The successor README names **f76ab3482cea0d3ac1419cf6d18f64fcbe52a43b** as its reference-only legacy pin; these two commits are not interchangeable. A separate October formalization supplies directly inspectable Lean source, but predates the cell-era update. Later modules in the claim map were **not** independently inspected or compiled here.

During final verification the historical formalization was no longer at its initial `this-mac/obelisk-desktop/obelisk-exp/` locator and was found under `obelisk/theory/obelisk-formalization-20261011/`. I preserved the five cited files and reopened their load-bearing passages; links below target those stable audit copies. Their [SHA-256 manifest](../runs/iss2-theory-audit-20261104/historical-formalization-sha256.txt) records the preserved bytes. No pre-move hash was captured, so byte identity across the move is not asserted. All 107 Git-recovered theory blobs matched the recorded commit in a separate [verification](../runs/iss2-theory-audit-20261104/snapshot-verified.txt).

Primary locators used below:

- **CP:** [CURRENT-POSITION.md](../runs/iss2-theory-audit-20261104/theory/CURRENT-POSITION.md), especially lines 21–65, 75–144, 160–243, 251–279.
- **CM:** [proofs/CLAIM-MAP.md](../runs/iss2-theory-audit-20261104/theory/proofs/CLAIM-MAP.md), sections named below. This is a project-authored register, not independent replication.
- **PF:** [PROOFS.md](../runs/iss2-theory-audit-20261104/theory/PROOFS.md), lines 5–58; [formalization/STATUS.md](../runs/iss2-theory-audit-20261104/theory/formalization/STATUS.md), lines 12–20; [proof provenance](../runs/iss2-theory-audit-20261104/theory/proofs/PROVENANCE.md).
- **RC:** [RECONCILIATION-20261020.md](../runs/iss2-theory-audit-20261104/theory/RECONCILIATION-20261020.md), sections 1–3 and its opening correction: the finite sandwich was subsequently delivered.
- **SL:** [historical StateLaw.lean](../runs/iss2-theory-audit-20261104/historical-formalization/lean/Obelisk/StateLaw.lean), lines 18–45, 59–145, 298 onward.
- **GE:** [historical Geometry.lean](../runs/iss2-theory-audit-20261104/historical-formalization/lean/Obelisk/Geometry.lean), lines 27–43, 65–93; **RV:** [Residual.lean](../runs/iss2-theory-audit-20261104/historical-formalization/lean/Obelisk/Residual.lean), lines 21–51; **IN:** [Interior.lean](../runs/iss2-theory-audit-20261104/historical-formalization/lean/Obelisk/Interior.lean), lines 49–109; **MO:** [Model.lean](../runs/iss2-theory-audit-20261104/historical-formalization/lean/Obelisk/Model.lean), lines 17–103.
- Additional inspected context: [successor README](../../mini-dump/mac-dump-20261101/Developer/obelisk/README.md), [BASELINE.json](../../mini-dump/mac-dump-20261101/Developer/obelisk/BASELINE.json), [THEORY.md](../runs/iss2-theory-audit-20261104/theory/THEORY.md), [GAPS.md](../runs/iss2-theory-audit-20261104/theory/formalization/GAPS.md), and [TC-030](../runs/iss2-theory-audit-20261104/theory/changes/TC-030-oldest-proofs-into-the-cell-era.md). Large documents were inspected selectively; this list does not imply exhaustive reading.

## What kind of claim is each object?

The table separates what an object means from whether an application meets it.

| Object or claim | Scientific status | What follows—and what does not |
| --- | --- | --- |
| Fixed local A, cone, outside placement, pairing, residual | Definitions/modeling premises | GE defines the cone radius as `1 − h`; IN defines the Euclidean pairing and dual. Real systems need a justified coordinate mapping; geometry alone supplies none. |
| State is predictively sufficient | Definition of intended full state; empirical adequacy condition for a chosen representation | CP 31 requires that earlier history add nothing given state. RC §3 says the process bundle **requires** its Markov condition. A selected configuration-plus-trace representation has not thereby been shown sufficient. |
| L2 activation, supplied scalar in [0,1] | Semantic definition plus application measurement obligation | CP 108–122 explicitly leaves measurement, aggregation and calibration to applications and never computes L2. This is not a derived estimator. |
| L3 = normalized endpoint gap reduction; V = L2 × L3 | Definitions/calculation | Positivity, bounds and zero equivalence follow under the specified normalization and well-formedness conditions. They are not independent predictive successes. |
| Exactly one verdict | Formal derivation within an encoded domain | SL defines `WellFormed` as non-incompatibility and restricts `verdict` accordingly. Contradictory windows are outside its verdict domain, not evidence that real observations cannot contradict the model. |
| Interior duality, singleton share, finite-set bounds | Conditional mathematics | Useful geometry; interior share is explicitly **not** L3, V or a State Law reading (CP 102). Later formulas are documented proof claims here, not freshly verified builds. |
| H1/asymptotic approach, stigmergy, endogenous cycles | Hypothesis/open bridge | CM `h1` says no theorem asserts H1; its encoded never-zero property does not encode approach. CP 257–275 leaves mechanisms and motion unresolved. |
| Gap-gradient motion and “two cells never push apart” | Static theorem plus optional dynamical hypothesis | CM `attraction` proves pair-volume monotonicity with angular separation for three candidate drawings. A pull requires the separately declared synthetic gradient law and differentiability; motion in time is outside the theorem. |
| Physics, energy, consciousness, cross-domain applicability | Proposed correspondence or empirical proposition | CP 191–243 explicitly denies automatic transfer of laws or a common measurement instrument. Approval/adoption establishes intended meaning, not truth about nature. |

## Findings ranked by impact

### 1. Highest: an endogenous objective can validate itself without explaining observed behavior

**Evidence.** CP 275: “The theory itself does not say how cells move.” CM `attraction` conditions a pull interpretation on a declared synthetic law, velocity equal to minus a nonnegative speed times the gap gradient. Its limitations exclude the gradient/differentiability proof, three-or-more-cell behavior, the package's numerical gradient and motion over time. CP 239–243 separately warns that geometric construction does not validate coordinate assignment.

**Inference/risk.** Generating trajectories by descent on a chosen gap and then measuring gap reduction is an implementation or stability check, not an independent test that the world minimizes that gap. Selecting coordinates or drawings after observing outcomes can produce apparent fit even when the proposed mechanism is false. A year's apparent progress could consist of increasingly elaborate consequences of an assumed motion law.

**Change/gate.** Separate geometry, measurement and dynamics into independently versioned objects. A dynamics claim needs a frozen mapping and driving law, predictions before endpoints are observed, and held-out comparisons against persistence, simple non-geometric models and plausible competing laws. A causal explanation additionally needs a discriminating intervention or justified causal identification strategy; predictive fit alone is insufficient.

**Sound.** The source already distinguishes this hypothesis from the general theory. The criticism concerns evidential promotion, not a discovered contradiction in the static pair theorem. No experiment logs were evaluated here.

### 2. High: the product's magnitude and even cross-window ranking depend on unselected normalization

**Evidence.** CP 126–140 selects no normalization and explicitly rejects additivity of readings. SL 22–26 requires zero at zero, strict monotonicity and bounds; MO supplies a witness, not an adopted instrument.

**Counterexample checked here.** Both `n_k(x) = kx/(1 + |kx|)`, for positive k, satisfy those normalization requirements. Hold measurements fixed: window A has L2 = 1/5 and raw reduction 1; B has L2 = 1 and raw reduction 1/10. At k = 1/10, V(A) = 1/55 > V(B) = 1/101. At k = 10, V(A) = 2/11 < V(B) = 1/2. Exact-arithmetic [test](../runs/iss2-theory-audit-20261104/check_normalization.py) and [result](../runs/iss2-theory-audit-20261104/normalization-result.json) passed. This is a mathematical sensitivity result, not observed system data.

**Change/gate.** Do not present V rankings, effect sizes, sums or cross-domain comparisons as normalization-free. Fix units, normalization, L2 calibration, drawing and window policy prospectively for an application; publish raw components and sensitivity to admissible alternatives. Justify any aggregation separately.

**Sound.** Sign and zero of L3 survive every allowed normalization; with positive L2 so do sign and zero of V. A fixed common normalization also preserves the ordering of raw changes in L3. The counterexample changes the product ranking when L2 differs; it does not invalidate those surviving facts.

### 3. High: predictive sufficiency and admissibility can become circular exclusion rules

**Evidence.** CP 31 calls state sufficient but leaves its remainder unknown. RC §3 correctly says that declaring a kernel does not prove a Markov condition. SL 118–145 defines incompatible L1/L2 pairings and withholds a verdict; CM `state-law-domain` notes that the total `outcome` function can still return a reading on an incompatible input.

**Inference/risk.** A failure can be absorbed by adding latent state, re-identifying A, cutting windows or excluding contradictions. The calculus can remain correct while the scientific proposition is never exposed to failure. Conditioning analyses only on readable, well-formed windows can also select away difficult cases.

**Change/gate.** Specify a finite operational state representation, allowable inputs and measurement error before testing. Compare configuration-only, configuration-plus-trace and fuller-history forecasts on held-out sequences. Keep all attempted windows in the denominator; report contradictions, unreadability, missingness and exclusions separately. Record invocation/reference changes before outcome review. Failed sufficiency is evidence against that representation, not a proof of “memory” specifically.

**Sound.** The separation of missing evidence, inoperation and numerical zero is valuable. Requiring well-formed inputs is a legitimate formal domain restriction; the error would be treating that restriction as an empirical finding.

### 4. High: historical proof success does not establish current cell-model applicability

**Evidence.** Historical GE 65–71 places expressions of one content on a fixed ray. CP 95–100 and CM `cells` explicitly withdraw that restriction for cells and give counterexamples to the old event-route claims. CM 7 says later live statements introduce `Placement.OlderEncodingFixedRay` where needed. RV's `StateSpace` assumes measurability, containment of the cone, slab and finite volume, but does not require containment of observed cells; CM `state-space-expressions` leaves that issue open.

**Change/gate.** Bind every headline claim to the exact current theorem statement, hypotheses, imports, toolchain and empirical-domain witness. Before accepting a model revision, diff theorem statements and assumptions, not only names and build status; preserve negative witnesses and test applicability to cell motion. A fixed-ray theorem must not be reported as an unrestricted cell result. Check drawing-specific claims only against selected or explicitly candidate drawings.

**Sound.** The register itself catches this failure mechanism and retains counterexamples; this is strong methodological evidence in its favor. I did not verify the updated Lean source or rerun its build. PF's 2026-10-14 receipt explicitly does not cover subsequent extensions. The older directly read source is not a substitute for a current build.

### 5. Medium: many documents repeat one evidence lineage

**Evidence.** PF, CM, approval/change records and RC describe the same evolving project; provenance distinguishes original imports, additions and October 29 updates. MO's concrete windows demonstrate non-vacuity, not an independently observed population. The successor README says scaffold/index checks do not test Lean or validate science.

**Change/gate.** Keep separate statuses for intended meaning/adoption, theorem proof, software conformance, measurement validity, prediction and causal support. A claim register, approval, simulation and successful consistency checker cannot count as four independent confirmations. Replication should use a separately implemented measurement/analysis path or independent data, with failed attempts retained.

**Sound.** The supplied boundary prose is unusually explicit. This audit found a risk of misuse rather than evidence that those documents falsely claim independence.

## Mathematical artifacts worth retaining

These are useful under their assumptions even if no broad application succeeds. “Strongest” here means most reusable and least dependent on unresolved empirical interpretation, not a novelty ranking against external literature.

1. **Cone duality and interior construction.** IN's directly read `dual_roundCone` and self-dual slope-1 special case give a clear conditional geometric core. The pairing and units are premises; the meaning of 45° in an application is not proved.
2. **Singleton circle-segment reduction and sharp Lipschitz bound.** CM `circle-segment`, `lipschitz`, `rel-departure` state an exact share formula and sensitivity in relative departure below height 1. These offer analytic oracles for numerical code and uncertainty propagation in that quantity. They do not identify empirical height or direction, and the inverse recovery is singleton-only (RC §2).
3. **Finite-set sandwich and diminishing-returns structure.** CM `finite-sandwich` bounds joint share between every singleton share and the capped singleton sum, including the empty-set case. Useful correctness bounds, not a theorem that empirically estimated cells are independent. The upper bound is not generally an equality.
4. **Cell-era counterexamples and tilt-dominance certificates.** CM `cells` provides negative witnesses showing why old inward/outward bookkeeping fails and what ordering survives. Preserve these as semantic regression cases, not just historical prose.
5. **Typed reading calculus and model witnesses.** SL and MO demonstrate bounded arithmetic, missingness distinctions and realizable verdict cases. Useful software specification; low evidential weight for a scientific mechanism.

The newer items above remain **registered proof claims** in this review, pending exact-source/build verification. No claim of mathematical originality or independent proof replication is made.

## Scientific separation and release gates

The program should separate these objects regardless of folder layout. A result may advance in one lane without promoting another.

| Lane | Required gate before a stronger claim |
| --- | --- |
| Mathematical core | Exact statement/hypothesis inventory; current pinned build and axiom report; statement-diff review and counterexample regressions. An application must separately witness the hypotheses. |
| Measurement instrument | Declared A, cells/identity, coordinates, L2, drawing, units, normalization, windows and missingness; repeatability/reliability and external calibration appropriate to the construct; frozen extraction independent of test outcomes. Reliability alone is not construct validity. |
| Predictive state | Prespecified observable/estimated state and trace; held-out comparison with configuration-only and fuller history; quantify uncertainty, missingness and regime shifts. Do not infer sufficiency from a type definition. |
| Dynamics/mechanism | Explicit law and assumptions; predictions that differ from alternatives; numerical convergence and differentiation checks for simulation; out-of-sample natural data for descriptive claims and interventions/identification for causal ones. Synthetic descent alone passes only a simulation gate. |
| Application/generalization | One bounded domain first; preregister meaningful effect/decision criteria against baselines; report all attempts and failures; new-domain calibration and independent validation before universal claims. |

No numeric acceptance thresholds are proposed without a target domain, noise model and cost of error. Those belong in the next application protocol, not in the general theory.

Independent check: Starscream reviewed the report and targeted source passages, independently confirmed the normalization counterexample, and found no blocking mathematical errors or material overclaims. The citation check caught moving historical source paths; preservation copies and corrected links resolve that access issue without asserting unverified pre-/post-move byte identity. This review does not substitute for a current Lean build or empirical validation.

## Residual uncertainty and pre-mortem

Untested: current live Lean source/build coverage; actual numerical gradients and simulation convergence; whether empirical datasets already satisfy the mappings; measurement reliability; external novelty; domain validity and causal mechanisms. The dated snapshot cannot establish that later work does not resolve a gap. “Open in inspected evidence” is not “impossible” or “never done.”

If a broad claim fails a year from now, the most likely failure chain is: outcome-informed coordinate/drawing choice → descent simulation guarantees apparent progress → selectively readable windows → project-generated proof/check reports mistaken for independent validation. The first corrective gate is a frozen instrument and a prospective comparison where competing explanations can win.

**Strongest defensible claim:** the inspected project contains a useful conditional geometric program and a typed calculation of readings, with explicit limits and substantive counterexamples. Its relevance to measured systems is a separate, testable research program—not a consequence of the geometry, approval record or successful synthetic computation.
