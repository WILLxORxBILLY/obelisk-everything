# Ninety-day research programme: 5 November 2026 – 3 February 2027

> Historical proposal; not current operating instructions. Preserved as an unadopted 2026-11-05 design input. Its dates, stage order and blanket architecture-approval gate are not current assignments. See [CURRENT](../CURRENT.md), the [current requirements](system-spec.md) and the [later session correction](../.arkenos/runs/20261106-platform-programme-lineage-seal/SEAL.md). Original body follows unchanged.
Ninety days from 5 November end on 3 February, so the quarter is November–January with the final integration week in the first days of February.

Status: **proposal for the owner's decision, 2026-11-05.** Nothing here is authorized until the owner answers §8 of [architecture.md](architecture.md); the standing direction is to settle repository authority and semantic architecture before further substantive research.

Premise: the architecture decision is taken by **2026-11-12**, and only gates G1–G3 (all additive) run before then. If the decision slips, only the freeze and the ledger pilot proceed; the science waits rather than running in a structure that cannot record it.

## 1. What counts as a result

Three forms only:

1. **A theorem note** — numbered statements, explicit hypotheses, exact proofs, a preserved/lost table, symbolic fixtures and a refutation list. A green fixture is not a result.
2. **A pre-registered rejection** — a frozen margin and rule, a paired comparison, and a named rival that survives. An inconclusive run is reported as inconclusive, never as a null.
3. **A documented representation failure** — a specified mode of composition for which no non-circular condition can be stated, or an interface mapping the sources do not support, recorded with the exact obstruction.

Anything else — another inventory, a passing fixture, a library installed, a longer thread — is work, not a result.

## 2. Shape of the quarter

Two mathematical tracks and one bounded empirical track, sequenced so the empirical work never gates the mathematics. Geometry runs first because it has no external dependency and its finite diagnostics already pass (`research/threads/geometry.md:38,44`). Composition starts with the literature check, because its forward half is the known acyclic-database theorem and the content is the converse (`research/threads/composition.md:46`).

| Workstream | Weeks | Dates | Owner | Deliverable |
| --- | --- | --- | --- | --- |
| Architecture | 1 | 5–11 Nov | Optimus | accepted structure; estimated 40-row ledger; checker green |
| Geometry | 2–6 | 12 Nov–16 Dec | Alpha Trion | G1–G4 decided |
| Geometry note and review | 7 | 17–23 Dec | Alpha Trion; Megatron | complete note, novelty pending Onyx; review memo |
| Composition literature | 2–3 | 12–25 Nov | Prowl; Onyx | acyclicity memo |
| Composition | 6–10 | 10 Dec–13 Jan | Alpha Trion | C1–C4; theorem or obstruction note |
| Empirical preflight | 2–5 | 12 Nov–9 Dec | Quintus; Ratchet | go/no-go memo on the M2 design |
| Diagnostic | 8–10 | 24 Dec–13 Jan | Quintus | readout or input-blocked null |
| Integration | 11–13 | 14 Jan–3 Feb | Optimus | two notes, programme report, go/no-go |

## 3. Missions

### M1 — Geometry correspondence (weeks 2–7)

**Goal.** Settle the exact statement: for q strictly inside the forward cone with s=1−h_q>0 and ‖x‖<s, and each cell p=(a,b) with b>0 and ‖a‖>b, the sign of E(q,p)=x·a+sb equals the sign of the Lorentz pairing β(H(z),n(p)), including zero; and the induced readout is IRV=area_E(D\K)/3, ι=area_E(D\K)/π (`research/threads/geometry.md:13-26`).

**Proof obligations, in order.** G1 exact domains (strict interior, null boundary, apex) → G2 sign identity → G3 the J bijection **with slab feasibility proved, not assumed** → G4 the change of variables and measure identity → G5 an independent symbolic fixture → G6 the preserved/lost table, with rescaling invariance as formal statements.

**Crux.** G4. The algebra for the sign identity is two lines; the measure identity carries the only quantitative claim, and it is the stated refutation condition (`research/threads/geometry.md:32`).

**Known weak joint.** (ii) as phrased — "choose scale to meet the height slab" — asserts feasibility that can fail. Prove it or shrink the domain; do not leave it as a remark.

**Deliverable.** A theorem note with numbered statements, exact proofs, symbolic fixtures for strict, null, apex and rescaled cases, an explicit refutation list, and a table of what is preserved and lost under the correspondence. If formalized later, the prose and formal statements must be checked separately for compilation and for statement identity (`research/threads/geometry.md:30`; `.arkenos/research/obelisk-method-integration.md:83-95`).

**Kill / redirect.**
- Any admissible (q,p) with opposite signs → the incidence claim is dead.
- Symbolic integration of one cell ≠ area/3 → drop the readout transport and keep the sign result.
- Some valid negative-time normal admits no scale inside the slab → shrink the domain and name it.
- A null cell with strict opposed interior → the domain is overbroad.
- Literature shows the correspondence and the measure identity are standard → restate as expository and withdraw any novelty claim.

### M2 — Composition and project-directed organization (weeks 2–10)

**Goal.** State a non-circular condition under which separately specified interface relations compose to a whole-project relation, and either prove the extension theorem or exhibit the obstruction for a specified mode of joint realization.

**Sequence.** C0 literature (weeks 2–3): which acyclicity notion — α, β, γ or δ — is equivalent to "pairwise agreement implies global extension", in the Beeri–Maier–Yannakakis line. No novelty claim before this is read (`research/threads/composition.md:46`). C1 separate the two hypotheses (composition condition vs identification of the whole with the join) → C2 forward join-tree theorem (days of work, and known) → C3 countermodel for cyclic scopes, beyond the single 3-cycle instance → C4 the characterization, post-literature → C5 the semantic bridge, which is not a proof obligation.

**What is already established.** A three-scope countermodel: relations on {x,y}, {y,z}, {x,z} that agree pairwise on every overlap yet have empty global relation (`research/threads/composition.md:27-32`). It refutes pairwise sufficiency for this rule, not project-directedness in general.

**Circularity to avoid.** Identifying the whole-project relation with the join defines the whole as the conjunction; the thread already blocks that mapping pending author input (`research/threads/composition.md:23,48`). Keep the mathematical lemma scoped and say explicitly that the semantic identification is open.

**Deliverable.** A short note: the join-tree theorem with its running-intersection hypothesis, the cyclic countermodel, and — if the literature supports it — the exact acyclicity characterization. Or a representation-failure memo that names the obstruction and the mapping the sources will not support.

**Kill / redirect.**
- A join-tree instance with edge agreement and empty R → the forward proof is broken.
- A counterexample to the characterization → weaken to the notion the example supports.
- No source-supported interface mapping → stop the semantic half; keep the scoped lemma.

### M3 — Empirical identifiability preflight (weeks 2–5)

**Goal.** Decide whether the M2 routing test can discriminate the relational model **R** from aggregate sufficiency **G** at all, before anyone builds or runs a service.

**Method.** Exact enumeration of the two-worker, two-queue assignment problem, plus a stdlib discrete-event model of the two routings on identical sealed batches, with a no-overhead reference and a queue-specific load shock (`research/threads/mechanisms.md:63-77`). The question is not whether the model produces numbers; it is whether there exists a parameter setting where R and G predict differently on held-out batches. If not, the design is uninterpretable and no real service should be built.

**Validity limits, stated in the memo.** A simulator supplies software truth only. It cannot test activation, since responsiveness is not activation (`research/threads/mechanisms.md:63,87`), and it licenses no geometry, transport or feedback claim.

**Deliverable.** A go/no-go memo with the enumeration, the parameter grid, the divergence witness (or its absence), and a ratified margin. The margin and unit must be signed off by Soundwave and the service owner before collection (`research/threads/mechanisms.md:79`). If no service owner exists by T5, the memo reports a simulation-only margin and M2 stops at the enumeration verdict.

**Kill.** No nonempty matched-state pair; routing that changes the operative state rather than access; or identical observable predictions from both models. Any of these parks the design rather than scaling it.

### M4 — Diagnostic measurement (weeks 8–10, bounded)

**Goal.** If an independently anchored corpus bundle can be assembled from held sources, run the Q1 diagnostic as **labelled falsification only** — never a qualification pass.

**Minimum defensible bundle.** One independently supported bundle per diagnostic pattern across two contexts; keys must come from an independent channel, not from the same prose (`research/threads/measurement.md:37,50,64`). W-056 bars scoring the pairing windows against the theory (`research/threads/measurement.md:19`).

**Deliverable.** A readout naming which rival survives — salience, endorsement, work-effect or textual cue — or an input-blocked null that says the corpus cannot supply the anchors. Both are results.

**Kill.** N_keyed = 0 is an input-blocked null, not a failure; failed anchors or leakage block the claim regardless of accuracy (`research/threads/measurement.md:86,88`). Stop if a keyword baseline solves the bank (`research/threads/measurement.md:105`).

**M1 (human collective task).** One week in January, design only: task prototypes, burden evidence, a sized design and a consent protocol, for an owner decision in the next quarter. **No recruitment, no payment, no contact** (`research/threads/measurement.md:103`).

## 4. Targets

| # | By | Target | Check |
| --- | --- | --- | --- |
| T1 | 12 Nov | Architecture accepted; ledger pilot (estimated 40 rows) | every row resolves to a source or thread line; `research.py check` exits 0 |
| T2 | 25 Nov | Geometry G1–G2 proved; acyclicity literature memo | proofs inspected by Megatron; memo names the notion and its source |
| T3 | 16 Dec | Geometry G3–G4 decided | sign identity proved; measure identity proved or refuted with a named witness |
| T4 | 23 Dec | Geometry note v1 (novelty pending) | independent review memo; every statement has explicit hypotheses; novelty status recorded |
| T5 | 9 Dec | Empirical preflight verdict | divergence witness or documented non-identifiability; margin ratified |
| T6 | 13 Jan | Composition note | theorem + countermodel; semantic bridge sourced or explicitly blocked; or C4's notion named with the reason no characterization holds |
| T7 | 20 Jan | Diagnostic readout or input-blocked null | named survivor or named missing anchor |
| T8 | 3 Feb | Two notes, programme report, next-quarter go/no-go | owner decision recorded |

A quarter that produces one complete theorem note with its novelty status recorded and one honest identifiability verdict is a success. Two notes and a diagnostic readout is a strong quarter.

## 5. What we are deliberately not doing

- No new instruments, libraries or formalization stacks until a question needs one.
- No migration beyond G1–G3; no deletions before the owner's G4 decision.
- No human subjects, recruitment or payment.
- No novelty claim before the literature check.
- No work on drawing-rule comparisons or tent/shadow variants; they are not on this quarter's critical path.
- No promotion of a fixture pass, a software check or a conditional proof into theory (`theory/current.md:33-34`).

## 6. Staffing and cadence

| Person | Role this quarter | Load |
| --- | --- | --- |
| Alpha Trion | geometry proofs; composition theorem and countermodel | ~60% |
| Quintus | preflight design, enumeration, diagnostic protocol | ~40% |
| Ratchet | stdlib enumeration and event model; no dependencies | ~25%, weeks 2–5 |
| Prowl | acyclicity literature; source-supported interface examples | ~20%, weeks 2–3 and 8–10 |
| Onyx | field standards; whether results are known or novel | ~10% |
| Soundwave | margin, unit and power ratification | ~10%, weeks 4–5 |
| Starscream | construct validity of the diagnostic readout | ~10%, weeks 8–10 |
| Megatron | adversarial review at T3, T4, T6 | ~10% |
| Optimus | integration, ledger, owner decisions, paper | ~20% |

Weekly 30-minute gate review with the track owners; a one-page gate memo at each target, linked from `research/investigations/<id>/status.json`. A target that slips by more than a week triggers a written re-plan, not silent extension.

## 7. Risks and early warning

1. **The architecture decision slips** and blocks the science by standing instruction. Mitigation: the decision package is ready now; ask for a yes/no on two questions only, not a design review.
2. **Geometry (ii) fails as phrased.** Early warning: the slab-feasibility proof does not close in week 3. Response: shrink the domain, state the restricted theorem, keep the sign result.
3. **The composition result is already known.** Early warning: the literature memo finds the exact characterization. Response: restate as an application/exposition; the countermodel and the semantic obstruction remain the contribution.
4. **The empirical design cannot separate R from G.** Early warning: the enumeration finds no divergence witness by week 4. Response: park M2 and report the non-identifiability — that is the honest result and it saves a service build.
5. **An uninterpretable fixture.** The most likely failure: a green readout every rival already predicts. Early warning: controls show a routing delta, or the corpus keys come from the same prose. Response: stop before collection; redesign under U.
6. **Scope creep back to tractable drawing rules.** Early warning: a thread grows citations to Methods 2–3 without a theorem. Response: cut it; those methods stay bounded by the source-reconstruction correction.

## 8. Decisions this needs from the owner

1. **2026-11-12** — accept the architecture contract and authorize G1–G3 (additive only).
2. **2026-12-12** (after T5) — the preflight verdict: if non-identifiable, park the routing study; if identifiable, decide whether a real service is worth building in the next quarter.
3. **2027-01-22** — continue, redirect or stop each track on the evidence of T4, T6 and T7.
4. **2027-02-03** — next-quarter programme, including whether to admit the composition semantic bridge and whether to run a human study.

Until decision 1, nothing in M1–M4 starts.
