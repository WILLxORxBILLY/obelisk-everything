# Obelisk as a scientific research program

This proposal sets out what Obelisk should investigate, how findings should earn their status, and how the repository should support that work. It is a fresh design, not a repair of the inherited folder scheme. No existing source material has been moved or deleted.

**Priority correction, 2026-11-04:** the author rejected this proposal's emphasis on drawing-rule comparisons as a distraction from the model's fundamentals. The inspection trail and evidence distinctions remain useful, but its scientific prioritization is not the current recommendation. A deeper primary-source reconstruction is in progress in [Obelisk fundamentals](obelisk-fundamentals-deep-pass.md).

## Recommendation

**Organize around research questions and evidence-bearing studies, not around exports, agents, historical phases, or an expanding collection of theory documents.** The repository should let someone follow a claim back to its assumptions, instrument, observations, analysis, and independent check.

There is more here than a visualization project: a defined geometric framework, conditional mathematics, executable calculations, competing constructions, measurement experiments, and illustrative applications. Those are different scientific products. Their coexistence is useful; treating progress in one as validation of another is not.

The proposed mission is provisional, not a new statement of the author's theory:

> Determine when, and with what additional assumptions, Obelisk's reference-relative representation yields reproducible, informative accounts of system configuration and change—and where it fails or offers no advantage over simpler alternatives.

This leaves room for mathematical discovery, measurement research, and eventually explanatory or predictive models. It does not assume that the cone is empirically privileged, that a useful instrument must validate a universal theory, or that all domains require the same dynamics.

## What I inspected—and what it supports

The inspection covered representative material across the three collection roots, the three preserved Git bundles, the later public theory/software edition, the frozen system-cycle packet, and older research/formalization/experiment exports. During the review, source material was externally consolidated under `obelisk/`; I did not perform that relocation. Links below use current locations or frozen inspection copies. This was not a lifetime inventory, privacy audit, or full reproduction campaign. Historical instructions inside these records were treated as attributed evidence, not current instructions.

The following sources establish the basis and limits of this proposal. Bundle snapshots are local inspection copies, not newly selected authoritative editions.

| Inspected material | Relevant observation | Evidence boundary |
| --- | --- | --- |
| [Public framework](../runs/20261104-program-inspection/public-snapshot/theory/THEORY.md), especially §§1, 4–9 | A is fixed per invocation; coordinates, drawing, activation and dynamics require distinct commitments. Several choices remain open. | A defined framework is not an empirically validated mapping. |
| [Public research-state account](../runs/20261104-program-inspection/public-snapshot/docs/RESEARCH.md) | Reports competing drawings, synthetic identifiability work, adverse real-text results and a failed second-reader known-answer gate. | This is an editorial synthesis. I did not recover and rerun the underlying later experiments; their numerical findings are not independently verified here. |
| [System-cycle packet](../runs/20261104-program-inspection/3d-snapshot/research/README.md) and [final review](../runs/20261104-program-inspection/3d-snapshot/research/FINAL-REVIEW.md) | Explicitly distinguishes coordinate/domain checks, paired story agreement, constructed cases and illustrative mapping choices from historical calibration. | Structured mappings and reviewer agreement do not establish the truth or uniqueness of their coordinates. |
| [Geometry implementation](../runs/20261104-program-inspection/public-snapshot/package/src/obelisk/geometry.py) and [drawing tests](../runs/20261104-program-inspection/public-snapshot/package/tests/test_drawing.py) | There are inspectable formulas, domain checks, invariance checks and numerical comparison tests. | Test source was inspected; the package suite was not executed in this review. Software correctness has a narrower scope than scientific validity. |
| [Earlier hypotheses](../../obelisk/archives/canonicle-eval-backup/exports/obelisk-research-20261011/HYPOTHESES.md) | Candidate claims include asymptotic approach, work/gap relations, persistence, cycles and nesting, with added assumptions and possible counterobservations. | Earlier content/expression-era hypotheses need explicit translation before use with the later cell model. They are not automatically current empirical laws. |
| [Experiment lessons](../../obelisk/experiments/obelisk-experiments-20261012/LESSONS.md), especially measurement and exposure sections | Records reference drift, hindsight, outcome-exposed design, measurement dimensionality and reader-instrument problems. | A valuable source of design checks, not independent verification of each historical account. |
| [Fed run B saved analysis](../../obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/ANALYSIS-B.json), G0 and G1 | The saved qualification gates are false; some pooled finite fits coexist with nonfinite family fits. | Directly inspected saved output, not a rerun or an audit of every fit. It supports preserving instrument failures, not rejecting all possible mappings. |
| [Private-record bundle guide](../runs/20261104-program-inspection/Obelisk_real-README.md) | Separates raw preservation from interpretation and adoption; says payload packs are separate from Git catalogs. | The local bundle alone does not make every catalogued original available. Remote payloads were not downloaded. |

The scientific distinction already appears in parts of the material. The new organization should make it unavoidable across the program, rather than rely on readers finding scattered caveats.

I also commissioned distinct [empirical](empirical-audit.md) and [theory](theory-audit.md) audits. Quintus traced selected earlier measurement reports into saved results and reader artifacts; Megatron examined conditional proof boundaries and sensitivity risks. These audits broaden the evidence trail but are not independent replications of Obelisk experiments.

## The program: four connected lines of inquiry

These are proposed research lines, not declarations that particular answers have been adopted.

### 1. Foundations and representation

**Question:** What does the representation commit us to, what follows from it, and which commitments are optional?

Keep primitives, definitions, conventions, assumptions, conditional theorems and empirical hypotheses individually identifiable. State the domain of every theorem, including whether cells may change height and azimuth. Preserve counterexamples and results showing that an attractive claim does not follow.

Investigate the role of the cone and axes rather than protect them from comparison. A mathematical result can stand on its own merits; a claim that the representation captures observed systems requires a separate bridge. Philosophical interpretation, normative reference selection and empirical claims should remain distinguishable even when they motivate one another.

**Useful outputs:** minimal definitions; assumption-to-consequence maps; competing formulations; proofs and countermodels; exact correspondences to prior work, with differences. More connections to other disciplines are not themselves more supporting evidence.

### 2. Measurement and observation

**Question:** Can independent procedures turn observations into stable, appropriately precise records without building the desired conclusion into the procedure?

For one bounded application, declare A, evidence of operativity, cell inclusion and identity, coordinate assignment, units, activation if needed, missingness, and time windows. Identify which quantities are measured, inferred, stipulated or illustrative. Estimate uncertainty at the level needed by the eventual scientific comparison.

A known-answer anchor is a necessary sanity check, not a sufficient validity test. Reader agreement can coexist with shared error. Require independent anchors, blinded or held-out cases, perturbation tests, and checks against outcomes or reference measurements not defined by the same scoring rubric.

**Useful outputs:** versioned instruments, benchmark records, calibration and repeatability studies, failure cases and an explicit permissible-use statement. An unreliable instrument is a finding that changes the program, not an invitation to keep tuning on the confirmation set.

### 3. Geometry and aggregation

**Question:** Which conclusions depend on how individual positions become a system-level quantity, and what could distinguish rival choices?

Treat tent/shadow, sector and sweep as competing constructions; keep fin visibly unresolved rather than imply that three implementations exhaust four candidates. Compare invariances, continuity, containment, resolution dependence, numerical error, and sensitivity to identity or missing cells. Track which properties are definitions, proved consequences, numerical observations or empirical requirements.

First look for discriminating cases. Then ask whether an independently defensible observation could choose between constructions. If multiple choices remain observationally indistinguishable, report an equivalence class or non-identifiability result instead of manufacturing a winner.

**Useful outputs:** small counterexamples, property tables with proofs or tests, uncertainty-aware discriminators and justified restrictions on use. Choosing a convenient default is an engineering decision, not a scientific selection.

### 4. Dynamics, agents and scope

**Question:** After a representation and instrument are specified, what additional model predicts change, organization or recovery—and does it outperform alternatives?

Keep dynamics distinct from endpoint accounting. Keep an internal target distinct from the reference defining the system-space. Competing agent definitions, activation relations, work laws, memory and target adaptation belong here as candidates with observable differences, not consequences smuggled into definitions.

Compare against appropriately matched simpler models: for example raw observables, a scalar distance-to-reference measure, or a conventional state-space/target model. Pick comparators for the question, not to be easy to beat. A descriptive measurement contribution need not win a forecasting contest, but it must state and demonstrate its own intended benefit.

Synthetic recovery establishes what happens under a specified generator. It does not establish that nature uses that generator. Cross-domain work should test transfer of a specified result after a bounded first-domain result, not collect more fitted stories as a substitute for calibration.

**Useful outputs:** falsifiable candidate laws, simulations with declared assumptions, controlled or held-out empirical comparisons, null results, independent replications and domain boundaries.

## Priority and dependency structure

Do not launch four large departments. Keep a small live frontier with explicit dependencies.

1. **Open now:** one foundations study specifying a representation-level challenge and consequential aggregation discriminators; one measurement study in a bounded setting with independently checkable observations. These can proceed in parallel, but neither presumes the cone must win.
2. **Before empirical freeze:** declare the intended benefit and compare Obelisk with raw observables and a simpler reference-relative representation using comparable input information and fitting freedom. For description, independently assess fidelity, information retained, robustness and annotation cost; for prediction, use matched held-out performance. Include meaningful axis/geometry/aggregation ablations. No added benefit, observational equivalence and unjustified complexity are acceptable findings. Mathematical results remain valuable without winning an empirical contest.
3. **Next:** test whether measurement precision is sufficient to resolve the proposed discriminator. If not, improve the instrument on development data, change the discriminator, or record the comparison as presently unanswerable. Drawing selection cannot by itself establish that the resulting quantity has a useful empirical role.
4. **Then:** one narrow empirical comparison; add a dynamical test only with its additional assumptions frozen and appropriate rival laws. Replication and a deliberately chosen transfer case follow a result worth testing again. Theoretical exploration can continue throughout without being mislabeled empirical validation.

The first-domain choice remains open. A tractable controlled setting with direct observations and independently imposed targets is a stronger starting recommendation than another broad historical narrative. A synthetic environment is useful for recovery checks but cannot stand in for that empirical setting.

## The core records—not a bureaucracy

Start with linked Markdown records and stable identifiers, not a database project. The objects below are distinct even if a small study initially keeps several in the same file. Add schemas or automation when a real retrieval or consistency problem justifies them.

- **Question:** uncertainty, why it matters, alternatives, owner, next discriminating observation.
- **Claim:** exact statement, type, scope, assumptions, supporting and opposing evidence, evidential status and review.
- **Model/instrument version:** definitions or observation rules, intended domain, calibration, change history and validity limits.
- **Study:** question, hypotheses, design, exclusions, metrics, baselines, uncertainty analysis, stopping rules and protocol amendments.
- **Dataset/source:** origin, acquisition or selection procedure, units, timestamps, licenses/access, hashes and transformations.
- **Run:** exact code and theory/instrument/data versions, environment, configuration, random seeds where relevant, events, raw outputs and completion state.
- **Result:** estimate or observation with uncertainty and limitations, including failures and nulls; linked runs and review.
- **Decision:** what changed in our beliefs or next allocation of effort, why, and which alternatives remain live.

A claim needs **separate status axes**: authorial adoption, mathematical/implementation verification, and empirical support. A definition can be adopted but untested as a representation; a theorem can be proved under assumptions without those assumptions being observed; an empirical result can count against an adopted candidate law. The author decides intended meanings and normative choices. Neither authorial approval nor agent consensus decides what observations establish.

The minimum trace is: **question → candidate claim and assumptions → instrument/model → protocol → observations → run → result → reviewed claim update**. Allow evidence to oppose claims, results to reopen questions, and mathematical branches that do not require observational data.

## Evidence lifecycle and gates

The lifecycle branches by contribution. Formal work uses theorem and proof review; descriptive work tests its declared fidelity or utility; observational and dynamical claims require qualified measurement and appropriate empirical tests. Each transition below applies where relevant and needs a check appropriate to the claim, not one universal green badge.

| Stage | Required before advancing |
| --- | --- |
| Explore | Mark exploratory exposure; preserve alternatives and anomalies. No retroactive confirmation language. |
| Specify | State the precise claim, domain, assumptions and what would count against it. Distinguish definitions from empirical propositions. |
| Qualify the instrument | Pass declared sanity, calibration, reliability and resolution checks on separate material. Log failures; do not silently proceed. |
| Freeze a study | Pin code, theory, instrument, input selection, primary analysis, comparators, thresholds, resource limits and stopping rules before confirmation data. |
| Execute | Record provenance and events as they occur. Separate scientific failure, transport failure, cancellation and incomplete computation. Never reconstruct a missing run log afterward. |
| Analyze | Retain all attempted windows in the accounting, with contradictions, unreadability, missingness and exclusions explicit; quantify uncertainty, dependence and sensitivity; separate primary tests from exploration. |
| Review and reproduce | Have someone other than the author check the claim against artifacts; reproduce the result at the scope claimed. Distinguish same-data reproduction from new-data replication. |
| Update the frontier | Support, narrow, reject or leave unresolved a claim; publish the next decisive question internally. Nulls and stopped studies remain searchable. |

Formal work follows its own relevant gate: an exact theorem statement, explicit hypotheses and definitions, checked proof and proof-dependency review. It does not need a fake empirical protocol. Conversely, a passing proof build is not an instrument qualification gate.

Publish raw components as well as composite readings. Fix units, drawing, activation calibration, normalization and window policy for a comparison; test sensitivity to admissible alternatives. Do not assume a composite ranking is normalization-independent or that endpoint changes can be added across windows without justification. A causal claim also needs an intervention or defensible identification strategy, not merely predictive agreement.

## Proposed repository shape

This is a target design, **not an instruction to move the existing collection now**. Scientific objects determine placement; the archive does not determine the active program.

**Proposed destination:** a new, private active-research repository, provisionally `obelisk/repos/obelisk-research/`; this is a recommendation, not a created repository or an authorized cutover. It would own the working frontier, studies and canonical result/run artifacts. `Obelisk_real` remains the preservation repository for originals; the public edition is a reviewed publication derived from selected research outputs, not the default working area. The author's choice of destination and any history transfer remain open.

Default all input manifests, source locators and raw run outputs to restricted access: even paths and excerpts can disclose private material. Keep a separate reviewed shareable manifest when releasing a result; check its data, reachable history, rights and identifiers. Public reproductions must have explicitly shareable inputs or state which restricted inputs prevent full reproduction. An `archive/` directory in the active repo is an intake index, not a copy of the private corpus. No push, publication or relocation is authorized by this proposal.

```text
README.md                    # mission, present frontier, how to inspect one result
program/
  charter.md                 # scope and intended contributions
  frontier.md                # known / uncertain / next discriminating tests
  questions.md               # live questions, dependencies and owners
  claims.md                  # typed claims; evidence and separate status axes
  decisions.md
  literature/                # exact correspondences and critical reading notes

theory/
  definitions/               # versioned core and explicit alternatives
  models/                    # added candidate assumptions and dynamics
  formal/                    # Lean statements, proofs, dependency checks

instruments/<instrument>/    # observation rules, schemas, calibration, limits
studies/<study>/
  question.md
  protocol.md
  amendments.md
  analysis/                  # executable study-specific analysis
  inputs.json                # immutable input locators and hashes
  runs.json                  # links to recorded executions
  results.md                 # findings, uncertainty, failures and review

data/                        # manifests and permitted small fixtures;
                             # large/private raw data in controlled storage
src/obelisk/                 # reusable scientific implementations
tests/                      # software, numerical, schema and regression tests
reports/                     # reviewed syntheses; link back to claims and studies
interfaces/                  # viewer and explanatory examples, not evidence by default
archive/                     # intake index, original locators, hashes, access limits
.arkenos/                    # board, team operations, artifacts and recorded runs
```

Record executions in `.arkenos/runs/<run>/` and refer to them from studies, rather than maintain two competing run stores. Runs should be self-describing and portable rather than dependent on chat memory. A result must have one authoritative artifact; reports and interfaces link to it rather than create slightly different copies.

Do not create all the empty directories. Instantiate this structure around the first real question and study, and add machinery only when a demonstrated workflow needs it. Reusable numerical code belongs in the library; one-off analyses stay with their study. Shared infrastructure is a means to scientific throughput, not a parallel mission that can consume the whole program.

## Safe transition from the collected material

1. **Preserve intake without granting it scientific authority.** Inventory source editions and record hashes, locations, coverage gaps and access restrictions. Reconcile identities before deduplicating. A Git catalog with unavailable payloads stays explicitly incomplete. Do not infer permission to publish private or third-party records.
2. **Select working research objects, not a winner among old folder schemes.** Seed the frontier and typed claims from inspected artifacts. Bind each to its source edition. Keep content/expression-era and cell-era assumptions distinct; translate deliberately rather than merge by name.
3. **Make one vertical slice inspectable.** Pick one question, locate its best evidence and counterevidence, record its instrument/model and reproduce its analysis if runnable. If the underlying evidence is unavailable, label that result reported-only and choose another reproducible slice or request the missing payload.
4. **Start the two priority studies above.** Establish a discriminator and an instrument capable of resolving it. Avoid another broad application sprint before these gates are met.
5. **Migrate only on demonstrated need.** Copy or deliberately relocate a source once its identity, dependencies, provenance and privacy boundary are established. Verify checksums and dependent analyses. Do not delete originals or cut over authority as part of this proposal.

The migration is successful when a new researcher can answer: What is the question? What would change our mind? Which assumptions were added? What data were actually observed? Can I reproduce this result? What remains unknown? Finding a tidy folder or seeing a polished cone is not the acceptance test.

## Confidence and unresolved choices

**High confidence in the organizational recommendation:** separate epistemic roles, question-centered studies, immutable execution evidence and independent review directly address the distinctions and failure modes visible in the inspected material.

**Provisional scientific prioritization:** representation/aggregation and measurement appear to be the most useful immediate bottlenecks, but the first empirical domain and intended primary contribution need the author's choice. Formal discovery, useful measurement and explanatory theory are all legitimate paths; they should not borrow one another's evidence.

**Not established here:** completeness of the collection; latest authorial adoption across every preserved source; correctness of every proof or implementation; reproducibility of historical study numbers; validity of any general empirical Obelisk law. This review proposes a program, not a verdict that Obelisk is confirmed or refuted.
