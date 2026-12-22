# What was verified

**The Obeliskal Theory of Otherness · 12 December 2026**

The repeated test is the v6 recovery theorem in [Obelisk.Recovery](/Users/will/Developer/obelisk-v6/core/Obelisk/Recovery.lean#L7). The book uses the precise equivalence between existence of a decoder on the realized records and constancy of the target on each record class. [Otherness.lean](checks/fresh/Otherness.lean) imports the actual definition through Cohen and RepoBridge, gives a Boolean procedure and proves correctness and completeness on any covering enumeration. The new work is separate from the registered repository theorems.

## Checked proof layers

| Layer | Result | Read the evidence |
|---|---|---|
| Registered v6 | 10,990 expected names, 10,990 matching axiom reports, zero missing, differing or nonstandard reports. This is an audit of the built checkout. | [Source statements](sources/wall.tsv) · [Summary](checks/wall-summary.txt) · [Lean output](checks/wall.log) |
| Later Git snapshot | 14 additions, all earlier names, statements and axiom labels retained. Later total 11,004. | [Commits](checks/Bisector/commits.tsv) · [Statement changes](checks/Bisector/delta.tsv) · [Repository verdict](checks/Bisector/ci.json) |
| Historical source replay | 457 of 460 passed the first selection. With one coherent version choice, 458 original texts passed. Two local proof-script corrections complete the selected statements. | [Initial verdicts](checks/replay.tsv) · [Frozen imports and SHA-256](checks/plan.json) · [Version and repair audit](checks/extended/README.md) |
| Study dependencies | 10,672 constant records, including 6,992 theorem records in the first 457 modules. All checked, including private and automatically generated declarations. The second choice adds five theorem records in the unmodified draft, and the two corrected files add nine. | [Summary](checks/extended/summary.json) · [Constant ledger](checks/extended/constants.tsv) · [Differences](checks/extended/differences.tsv) |
| Recovery and applications | 95 theorem reports across seven files, including 44 finite support checks and their general table theorem. All passed with warnings treated as errors. | [Names, axioms and source digests](checks/fresh/reports.tsv) · [Log](checks/fresh/check.log) |
| Comparison geometry and carrier | 40 theorems in five files. The algebra representation is an explicit premise. | [Proof guide](checks/block/README.md) · [Replay](checks/block-run.log) |
| Sensor and loss | 48 theorem reports in five files, including eight earlier sensor statements. No organism is a premise of the formal theorem. | [Proof guide](checks/SensorProof/README.md) · [Replay](checks/SensorProof/replay.log) |
| General threshold | 36 statements with Lean Init only. Full arbitrary support, necessity, sufficiency, size formula and both minima. The proof checks 128 base tables in the kernel. | [Exact theorem](checks/General/Supports.lean) · [Proof guide](checks/General/README.md) · [Replay](checks/general-run.log) |
| Quantum loop | 18 theorems on positivity, rank and attainment plus seven on frame changes, factor assembly and arbitrary overlaps. | [Block proof](checks/Loop/README.md) · [Frames](checks/Coordinates/README.md) · [Kernel replay](checks/Coordinates/replay.log) |
| Phase orientation | Ten theorems on the scalar arc, minimax error and exact repair. | [Argument](checks/Orientation/README.md) · [Replay](checks/Orientation/replay.log) |
| Finite tests | 391 inputs and 264 distinct encoded record–target pairs across 44 studies. There are 18 recoveries on the supplied supports and 26 collisions. | [Tables](checks/Cases.md) · [Exact data](checks/cases.json) · [Review](notes/cases-review.md) |
| Cross-checks | All 64 bag encodings match in the atlas, in the decimal manifest and in Lean. Every membership bit and every one of the 48 frequencies was recomputed. | [Verification code](checks/edition.py) · [Log](checks/edition.log) |

A [separate rebuild and kernel replay](checks/paper.log) of all seventeen edition files submitted 459 declarations, including 369 theorem entries with generated helpers, above the external imports. The checker refused preloaded targets, unsafe or partial declarations and missing entries. It replayed every file in dependency order.

The 95, 40 and 48 reports give 183 checked statements in the first three edition packages. The general threshold proof adds 36, the complex matrix and frame proofs add 25, and the orientation argument adds ten. The [interactive proof reader](Theorems.html) opens each module at its declaration. The [statement index](checks/theorems.tsv) matches **254 named theorems in 27 Lean files** to their locations, source digests and individual axiom reports. [Reconciliation](checks/statement_audit.py) · [Result](checks/statement-audit.log). The number includes prior material, helper lemmas, private declarations and finite examples. It is not a count of discoveries. The survey catalogues 54,474 lexical declaration occurrences across versions and unregistered material. The scope of fresh verification is narrower. The source inventory, historical replay, registered set and edition packages overlap.

### Kernel replay

Across the core edition files, frame proof and orientation argument, the kernel replay accepted **547 declarations in 22 modules**, including 435 theorem records with generated helpers. The two local modules named Carrier were checked in separate directories. The five remaining modules form the arbitrary support threshold. They import only Init. Lean 4.36.0 replayed the [whole closure from the empty kernel](checks/threshold.log) with leanchecker --fresh Supports.

The [supplemental checkpoint](checks/diagnostic/README.md) covers 189 of the 463 objects under the Obelisk core root, including all 143 Obelisk submodules and 46 of 319 ObeliskV6 core submodules. These objects contain 15,157 theorem records. The [per-module count](checks/diagnostic/snapshot/coverage.tsv) discloses 164 unsafe or partial entries and four names already present. This is a replay over the project's external dependencies. It overlaps the larger runs.

The [repository CI job](https://github.com/WILLxORxBILLY/obelisk-v6/actions/runs/48925988927/job/150477543414) for commit b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 succeeded. I matched the checkout SHA in the job log, the root and core build steps, and the final kernel verdict. The default Lean kernel accepted the exported solution at 05:29:24 UTC on 12 December, 101 minutes and 33 seconds after kernel checking began. The log reports propositional extensionality, quotient soundness and classical choice. [Job summaries and exact lines](checks/ci.json). This is the repository check. It predates the edition.

The [later repository CI verdict](https://github.com/WILLxORxBILLY/obelisk-v6/actions/runs/48992484765/job/150692647750) records acceptance of the bccd86d3 export at 17:48:01 UTC on 12 December using the same three axioms. The [comparison script](checks/Bisector/delta.py) reads the two complete Git versions of WALL.md. The [companion](Companion.html#Coverage) explains when the later commit became available and which restrictions the geometric argument uses.

I built the two additional modules and their guard files in a temporary copy of the relevant build paths. The [compiler log](checks/Bisector/replay.log) records all fourteen reports. My initial one-line filter expected all three allowed axioms on every theorem. Some reports wrap onto several lines, and the theorem *reach* uses only propositional extensionality and quotient soundness. The [corrected comparison](checks/Bisector/comparison.log) checks each name and its exact dependency list against the later registry. The [separate kernel replay](checks/Bisector/kernel.log) passed for both modules, covering 21 declarations including the 14 theorem records. I ran compilation, comparison and replay in stages. The [reproduction script](checks/Bisector/run.sh) combines them.

I stopped two overlapping local repository replays after finding that completed CI record. The [project-only attempt](checks/local-status.txt) and [empty-kernel attempt](checks/kernel-status.txt) ran for 25 and 44 minutes respectively. Neither reached a verdict. The CI export and these commands have different scopes. The entire external library closure has no fresh local verdict here. The new edition packages all completed their separate local replay.

### Why three files initially failed

1. The working draft of Kernel contained a local definition of FourPoint.Rules. Mixing the published WordLaw with draft dependencies supplied the same name twice. The correct historical versions of Scalar, WordLaw and Discriminant make the **unchanged** draft pass, including kernel replay. A separate renamed copy is retained as a debugging control. It adds no independent result.
2. FiniteTorsion applied a term to two explicit arguments where Lean infers them. The [diff](checks/repairs/FiniteTorsion.diff) removes only those arguments.
3. Sixteen attempted a rewrite under a nonreduced function application. The [diff](checks/repairs/Sixteen.diff) uses congruence and removes two unused simplifier arguments. The theorem statements and warning policy are intact.

The coherent rerun rebuilt seven targets and replayed those declarations in the Lean kernel against resolved prerequisites. The 85-module dependency context is counted separately. All 1,154 theorem records passed the axiom check, including the 228 explicit source reports, with overlaps. Original failures remain visible in the initial ledger.

### What the axiom audit means

The allowed standard axioms are propositional extensionality, classical choice and quotient soundness. Some results need fewer. The extended audit read the stored axiom sets, traversed the study dependencies afresh for each root, and propagated the direct dependencies to a fixed point independently. For the first 457 objects, 18 compiler-export sets were smaller than the fresh closure, including two theorem entries. The fresh traversal and the fixed point agreed. None introduced a nonstandard axiom. Imported external dependency information still relies on their exported tables. Kernel replay uses the same Lean implementation. It supplies a different mode of checking and shares a trusted computing base.

## A claim-by-claim guide

The number is the book page. Study names refer to the frozen manifest. The matcher uses a source hash plus a filename, because two modules can share a name. A theorem in a linked module covers its formal statement, including every stated hypothesis. The extra interpretation in the last column requires its own evidence.

| Page | Retained record → requested answer | Formal anchor or counterexample | Limit |
|---|---|---|---|
| 3 | Three probes → the fourth answer | FourthProbe.scene, cube8_count | The displacement of dots is illustrative. |
| 4 | Record → target | Obeliskal.fibre, audit, audit_failure, improve | The list must cover the domain. |
| 5 | Agreement → formulas | Perp, Calculus, Limit, Asymptotic | The complexity application is written. Neither P nor NP is separated. |
| 6 | Open comparison → four charges | Profiles and charge bridge | XOR closure and reuse of a probe enter explicitly. |
| 7 | Surviving questions → original profiles | Dual, Split, RepoBridge | Irredundancy is essential. |
| 8 | Candidate bit → full old state | binary_repair, count_repairs, full_count | Successful repairs may be nonlinear. |
| 9 | Restriction → internal quotient and carrier | BlockDeletion, Carrier, Link | Sector representation is stipulated. |
| 10 | A column → consistency of old identities | Probe, Three and MinimalChange | Physical action has no fixed scale. |
| 11 | A family of cuts → required words | Saturation, Endpoints, OddLoop, Threshold | Private labels use another convention. |
| 12 | Pair tables → joins | Family, PairViews, occurrence and joint | The single-bit repair is restricted to the two collections. |
| 13 | Inputs → permitted output | ChargeGate, ChargeCircuit, Binary and Fan | Minimal private count uses a separate enumeration. |
| 14 | Response equality → anchor coincidence or shared probe | Axiom, One, Prime, Free | The sentence is a proposed law. The projective model is a written consistency argument. |
| 15 | Register output → previous inputs | Partner, Tower, Register, Diagonal and Residual | A port copier acts on labels. |
| 16 | Simultaneous next state → old state | Triple, Balanced, Record, FiniteNetwork | An all-rule guarantee differs from inversion of a particular rule. |
| 17 | History → all continuation answers | future_closed, future_minimal, Words | Exact deterministic update is checked. Conditioning requires positive probability. |
| 18 | Alternating components → pairing flips | Pairings, four finite cases, 105-matchings review | Fusion and braid results depend on the separate manuscripts. |
| 19 | Installed capacities → feasible state | Placement manuscript and placement collision | The finite trial checks reported values. The general converse is written. |
| 20 | Signed operations → order | Changes, Pauli, ChargeBridge | Two lifts can have different squares. |
| 21 | Balance law → normalized quadratic reading | Key, Count, Formal, Shift | Interpreting a share as a frequency requires an operational rule. |
| 22 | Calibrated ties → unique detector | Covariant, Control, detector, calibration | The counterexample rejects uniqueness under the weaker rules. |
| 23 | Four predicates or pooled probability → boundary | Locked, Pooled, Calibrated | A probability is a parameter of a distribution. |
| 24 | Entropies → direction | Inverse, Rigidity, LostSign, fiveLines and the spanning proof | The finite cube control alone cannot prove full-ball uniqueness. |
| 25 | Preserved products → generator | Tangent, Flow, Derivation | Differentiability and time are supplied. |
| 26 | Signed counts → indefinite form | Counts, localRate and scale | Metric and trajectory choice are extra. |
| 27 | Static score → motion | Selection, ReversalTest and Minimax | The geodesic and perturbation arguments require the stated local assumptions. |
| 28 | Tidal readings → curvature | Compass and written rank argument | Source coupling and duration are hypotheses. |
| 29 | Phase-indexed intensity → side | Turn plus measured observations in the linked papers | A causal cellular mechanism is open. |
| 30 | Front and back → minimax contrast and entropy interval | SensorProof, joint_theorem, cost_radius, entropy_still_blind | The identity concerns real two-level matrices and the chosen fold function. |
| 31 | Old record → simultaneous future answers | Capacity, auxiliary, bounded, simultaneous | Unrestricted coding and a finite uniform bound. |
| 32–33 | Evidence → verification status | Independent coverage review and this ledger | Locations and hashes cannot certify the truth of prose. |
| 34 | Three pair tables → optional support and its size | Joins.all64, realizes, everySize, lower and size_lower | The counting upper bounds use the six possible optional pairs. |
| 35 | General pair counts → freedom of all six bits | [Supports.lean](checks/General/Supports.lean#L120), [Threshold.lean](checks/General/Threshold.lean), 128 kernel-checked base tables and general padding | The shorter written construction also has ten independently checked orbit representatives. |
| 36 | Pair probabilities → a common Hilbert realization | [frames_iff and frames_min](checks/Coordinates/Frames.lean) · [det_minimax, collision and sign_suffices](checks/Orientation/Orientation.lean) | The scalar arc starts with the determinant expression. The eigenangles are a written specialization. [Interactive model](Loop.html) · [54,945 tests](checks/loop.log) |

## How to reproduce the checks

The pinned working installation is Lean 4.36.0 with the v6 checkout at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 and that project's already built dependencies. The smaller packages use temporary build directories. Run from the edition root. Standard Python 3 suffices for the arithmetic checks. Using a copy preserves the original logs.

    python3 checks/base_cases.py
    python3 checks/cases.py
    bash checks/fresh/run.sh > checks/fresh/check.log
    python3 checks/edition.py
    bash checks/block/check.sh "$HOME/Developer/obelisk-v6"
    bash checks/SensorProof/replay.sh "$HOME/Developer/obelisk-v6"
    python3 checks/wall.py
    bash checks/Bisector/run.sh
    bash checks/General/replay.sh
    bash checks/threshold.sh
    bash checks/paper.sh
    bash checks/Coordinates/run.sh
    bash checks/Orientation/run.sh
    python3 checks/statement_audit.py
    python3 checks/proofbook.py

Additional large replays use the following scripts.

    bash checks/local.sh
    bash checks/kernel.sh

The full historical study reproduction sequence is in [checks/extended/README.md](checks/extended/README.md). The dependency re-selection and the local corrections are separate steps. The first replay deliberately preserves the three failed builds. Run a clean replay in its own new cache directory. The logs are the original observation of the frozen test, even if a later machine produces another outcome.

The [archive audit](sources/BM/audit.json) used [audit.py](sources/BM/audit.py) on the ZIP path recorded in [the initial exclusion log](sources/gaps.tsv). It streamed every direct member of the earlier Boundary Memory handoff. Its checksums establish file identity. Its 19 [research reports](sources/BM/reports.tsv) retain their own proof status. See [the companion](Companion.html#Memory) for the quantifiers, numerical bounds, open problems and corrections. The initial size exclusion remains visible as a historical entry in the catalogue.

The source catalogue can rebuild from its embedded scrubbed text and the shipped tables. The companion builder uses Mistune 3 with KaTeX 0.16.22, producing offline MathML. The book uses Tectonic, with print figures supplied as vector PDFs. The collected edition uses pypdf. The browser checks use Playwright with installed Chrome.

    python3 build_sourcebook.py --base Sourcebook.html --output Sourcebook-rebuilt.html
    node checks/sourcebook.cjs
    python3 checks/companion.py
    node checks/plates.cjs
    node checks/check-bearing.cjs
    node checks/export.cjs
    python3 checks/loop.py
    node checks/loop.cjs
    python3 checks/verify_page.py
    tectonic --keep-logs --outdir output/pdf Otherness.tex
    python3 checks/bind.py
    python3 checks/report.py
    python3 checks/package.py
    bash checks/test-package.sh
    node checks/reader.cjs
    python3 checks/final-check.py

This material is for local use. Source links can require the original machine. No transcript archive, raw tool payload or authentication material is required for the reader.
