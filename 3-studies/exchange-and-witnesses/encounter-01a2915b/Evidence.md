# Verification record

[Main proof](Report.md) · [Phase and boundary proof](Boundary.md) · [Offline instrument](explorer.html)

Run `bash verify.sh` from this folder on the shared workspace. It requires Python with NumPy, Node, the two installed Obelisk packages and the existing Lean 4.36 cache. Run `python3 replay.py` separately for the prior requests. All study outputs are here. No build or edit of the frozen checkouts was performed.

## Starting evidence

The [previous four-cycle](../frontier-01a290db/Cycle.md) concerns conditional action on Bell labels. The concurrent [coherent study](../selection-01a2913b/Report.md) concerns unknown interventions and a single known advance. [Replay log](audit/replay.log) records 50 and 24 checked requests respectively. The new question replaces the external challenge by a second record and asks for one fixed operation on the pair. An access change is essential.

The controlling [canon index](/Users/will/Developer/obelisk-v7/CANON.md), [universal decoder](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), [primitive definitions](/Users/will/Developer/obelisk-v7/core/Obelisk/Primitives.lean) and [guarded four-state results](/Users/will/Developer/obelisk-v7/OPEN.md#L3145) were checked. The [canon and counterexample queries](audit) cover Ising, controlled actions, participation, four states, the quandle, toric data, the Yetter–Drinfeld representation and quartic terms. The [stochastic fusion counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3939) permits discarding the device after each step. Here reuse is defined by a single family of unitaries satisfying one identity on all boundary inputs. We do not infer memory from the fusion law. [Participation](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Participation.lean) distinguishes an intervention affecting a later read from its immediate projection. The open interference tests here follow the same operational distinction.

## What the checks establish

| Evidence | Scope |
|---|---|
| [Native launch adapter](native/launch.py) and [run log](audit/verify.log) | The checksum-verifying core launcher computes a result, then repeats with the returned digest specified as expected. The script compares both results. The local core_compile entry point separately checked the selected triple subproblem and the dimension query. |
| [Force calculation](native/force.py) and [results](native/force.log) | 4,096 candidate pairs of offset functions. The core finite operation supports 12 probes per request. All 16 subsets of four reserved probes were fixed in turn and all 12 others searched. Identical failure masks were consolidated. Every panel was independently checked through size three. The initial oversize input in audit is superseded. |
| [First minimum panel request](native/triples0.request.json) and [receipt](native/triples0.receipt.json) | This branch contains the panel used in Lean. The full minimum also compares the other 15 branches. |
| [Support search](native/compile.py) and [exact lifts](native/lifts.py) | Integer path generators from the previous study, ordered endpoint sets, four candidate final quartets, full search of the five phase powers. The two real/imaginary components use bounded integer matrix products. [Explicit words](native/lifts.log) and [reference phases](native/references.json). |
| [Phase calculation](native/phase.py) and [output](native/phase.log) | 2,048 coefficient tables up to common phase. Sign characters, local rephasing cancellation, phase correction and projected Born tests. The native minimum on the two phase records is a restricted decoder result. The arbitrary single-query lower bound is a separate written proof. |
| [Boundary solutions](native/boundary.py) and [all entries](native/frames.json) | Exact 16-column realizations, triple equality and local frame identity. [Modular solver](native/frame.py) constructs witnesses. The [loop checker](native/closure.py) independently tests orbit consistency through six records. The proof for every length is by composition. |
| [Second word implementation](native/independent.py) and [log](native/independent.log) | Rebuilds the bonds separately, applies unnormalized letters to integer real/imaginary arrays, checks all columns for 22 words. Full 16-dimensional complex native tests for every calibrated lift. [First four receipts](native/full0.receipt.json). |
| [Interference](native/measure.py) and [log](native/measure.log) | Both phase ratios on the exact two-branch subspaces, full real reference and eight real lifts. The open experiment assumes the stated coherent preparation and projection. |
| [Wiring](native/links.py) and [log](native/links.log) | Builds actual returning braid words for every graph through five strands. Native recovery minima at two, three and four strands. |
| [Lean probe](proof/Probe.lean) and [axiom report](proof/verify.log) | The finite three-test implication in the reversible offset parameterization, bit formulas against Bq, the degree action, a fibre collision, all local phase tables and cancellation of differences along composed paths. The tables are embedded by [certificate.py](native/certificate.py). No new axioms, placeholders or native decisions. |
| [Display checks](test.cjs) | All shared boundary inputs for all lifts and the reference, all four optimal panels and all graph choices against 32 surface assignments. The page is generated from saved results without network calls. |

The reduction to the reversible parameterization, endpoint completeness, minimum dimension for arbitrary unitary families, and all-n linking recovery bound are written deductions. The project files do not register new frozen theorems. The study makes no assertion of historical novelty.
