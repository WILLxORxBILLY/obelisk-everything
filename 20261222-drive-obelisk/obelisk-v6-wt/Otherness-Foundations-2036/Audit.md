# What was found and what was proved

**The Obeliskal Theory of Otherness · Foundations · 12 December 2026, Chicago**

[Read](Read.html) · [Print](output/pdf/Foundations.pdf) · [Guide](README.md) · [Session findings](sessions/synopsis.md) · [Through 21:00](Latest.md) · [Lean sources by hash](checks.tsv) · [Declaration ledger](declarations.tsv)

## A foundation that survives the new evidence

The starting terms are **otherness and charge**. The [record of the researcher's steering](../Obeliskal-Theory/notes/steering.md) preserves the instruction that “the dualities emerge”. Treating otherness as an inequality probe is one interpretation. The following criterion belongs to the mathematical synthesis. No axiom about physical equivalence is attributed to the researcher.

Choose possible histories X, the available record R and a demanded answer A. In the deterministic setting the exact obstruction is a pair

    R(x) = R(y),     A(x) ≠ A(y).

The [native v6 theorem](/Users/will/Developer/obelisk-v6/core/Obelisk/Recovery.lean) proves that a decoder on realized records exists exactly when there is no such pair. This distinguishes a recoverable answer from a recoverable history. For several required answers, take the tuple. For an irreversible action, compare histories over the allowed continuations. The choice of continuations is an input. For an error budget, compare the sets of records that can arrive after corruption. If two sets intersect, an exact reader must assign the same answer to their originals.

The quantum question is stronger. On each input the reader must implement a physical measurement on the encoded state that gives the requested distribution. Distinct density matrices can still give a reader no perfectly reliable way to tell them apart. The operator proof supplies the additional condition. A statistical decision with a prescribed risk requires a distributional calculation of its own.

### The most useful new deduction

Two tests now connect the founding comparison to a particular quantum memory cost. Fix the checked zero-activity partition, take two different triples in cycle order and read the comparison table between them. The nine entries repeat just three bits, p, q and p ⊕ q. A fully zero table gives four independent commuting generators. Every other table has six ones and a nonsingular pairing between the two planes. In the exact delayed experiment the first case needs 16 sectors of size one. The second needs one sector of size four.

For instance, compare {1,4,5} to {25,78,87}, or compare it to {37,129,164}. Reading the upper left cell gives zero on both inputs. Reading the next cell gives one in the first case and zero in the second. These are two admissible cases in the definition above. The ambiguity has a measurable consequence **within the specified memory model**. A general test with arbitrary preprocessing could store a single bit naming the case. The two-test minimum concerns reading individual cells when the table is unknown.

The [new formal recovery proof](input/Plane/Answer.lean) imports Obelisk.Recovery. It handles any domain realizing the four possible (p,q) values. The [independent enumeration](tower/recovery.py) confirms this hypothesis on all 7,140 ordered pairs with their least representatives. It checks every single cell and all 36 pairs. Exactly 27 pairs recover all nine entries. Each of the other nine can confuse zero with six. [Witnesses](tower/collisions.json) · [Try the same choices](Read.html#pairtest).

## Proof ledger

“Lean” means the stated formal result was compiled and replayed. “Exact enumeration” describes finite checks implemented separately. “Written” identifies arguments whose full steps have not been encoded in Lean.

| Result | Premises and verification |
|---|---|
| A third charge and the silent reading | Inequality alone allows any number of names. Requiring the difference of one distinct pair to be a full original reading forces three. A second proof assumes an output fixed by every renaming preserving the unordered pair. [Earlier endpoint theorem](../Otherness-Discoveries-2006/Endpoints.md) · [Lean, anonymous output](input/Plane/AnonymousThird.lean). |
| Every active pair carries the original three-charge action | With an alternating binary pairing, the update is a transvection. The diagonal fixes the state, while the sum of a reading with itself is zero. One axis moving every other nonzero vector forces one plane under nondegeneracy. [Lean, native v6 rows](input/Plane/NativePlane.lean) · [Plane](input/Plane/Plane.lean) · [Composed orders](input/Plane/SymmetryPeriod.lean). |
| Records on a graph | Relative signs lose one independent flip per component. A pair survives e arbitrary edge errors iff every separating cut exceeds 2e. One source fault before the comparisons can flip a whole cut while passing every cycle check. [Lean, components](input/Network/Relative.lean) · [Cuts](input/Network/Cut.lean) · [Source faults](input/Network/SourceNoise.lean). |
| Memory for any finite list of Pauli questions | With pairing rank 2r and nullity z on the generated span, exact storage with m classical flags and d coherent levels per flag requires and suffices that m floor(d/2ʳ) ≥ 2ᶻ. [Lean, residuals and commutation](input/Readout/Witness.lean). [Written block decomposition and packing](domains/WhatChargeRemembers.md). [Finite checks](domains/blocks.log) cover 33,867 graphs, 2,825 probe spaces and 27,489 packings. |
| Classical and coherent memory on the same graph | Local exchanges and selected relative signs give r = n−g and z = g for n sites and g components. Joining components halves the sector count and doubles the block size. Adding an edge inside a component leaves this algebra unchanged and can increase error tolerance. The tasks differ in their inputs. |
| Binary partitions | The fixed paired form permits exactly 0, 2, …, 84 active triples in a partition of 255 words. A common linear order-three generator with J²+J+I=0 permits 0, 32, 40, 48, 64. [Lean, unrestricted](input/Spread/Spectrum.lean) · [Linear bound](input/Plane/Spectrum.lean) · [Realizations](input/Plane/Realizations.lean) · [Proof across dimensions](spread/README.md). |
| Sampling 255 words uniformly, equal split within triples | Arbitrary triples need 85 settings. Restricting all triples to B=1 needs [90 with adjustable probabilities](spread/Weighted.md) or [170 equally likely distinct settings](spread/Uniform.md). The lower bound 90 is written and [independently reviewed](domains/weighted-review.md). The [Lean certificates](input/Spread/Designs.lean) prove both constructions and the exact uniform minimum. |
| The Petersen correspondence | Twelve minimum four-bit active covers occur in pairs over six compatible menus. The label changes for states and probes differ. Their paired responses agree, while simultaneous measurability can change. [Lean, selected incidence and calibration](input/Spread/Pencil.lean) · [Full enumeration](spread/Petersen.md). |
| A common refinement | [Lean, 17 classes of five triples](input/Spread/Tower.lean) and [oriented comparison with every original index](input/Spread/Crosswalk.lean). [Explicit coordinate transport](tower/README.md) connects the original exponent table to the paired bits. The use of a fixed pairing to identify a signal with a question is explicit. |
| How the groupings intersect | [Written argument](tower/Intersections.md) plus two exhaustive checks. There are 85 eligible classes and 120 partitions into 17 classes. Of the other 119 partitions, 51 share one class with a fixed partition and 68 share five. Every pair meets. [Orbit enumeration](tower/packings.py) · [Independent four-element calculation](tower/count_tower.py). |
| Two binary tests | [Lean, vanishing and self-adjointness](input/Plane/OrbitTests.lean) · [Zero or six and kernel size](input/Plane/OrbitCount.lean) · [Decoder](input/Plane/Answer.lean). [Written interpretation](input/Plane/OrbitNotes.md). Of 3,570 unordered pairs of distinct triples, 850 commute across the two triples and 2,720 pair nondegenerately. |
| Two maximal commuting classes | If the intersection has binary dimension k, the minimum block has 2⁴⁻ᵏ levels. It equals the reciprocal of any nonzero squared overlap of their eigenbases. Two different classes in one grouping already demand full four-qubit coherence. [Written proof](domains/Bridge.md) · [913,920 exact overlap checks](domains/bridge_check.log). |
| Weakest signal across 255 future questions | Each of two separated stations stores four qubits, the source is separable and no side record survives. Calibration is pointwise on all inputs. Sum of strengths ≤ 15, attained uniformly by the 17 classes. Strength 1/17 gives single-trial success 9/17. [Written Fourier proof](domains/Bridge.md). [Lean](input/Strength/Strength.lean) covers scalar steps of the broader study. |
| Physical and biological reach | Under independent regular removal along two distinct response directions and marginal dependence, the specified tensor cannot see a neutral exchange phase. A joint exchange reader can. [Formal algebra](input/Neutral/Marginals.lean) · [Countermodels and assumptions](domains/ResourceAudit.md). The phase-sensor example is a proposed transfer of the graph result. No new organism observations or field measurements enter the proof. |

### What the newer sessions changed

The [neutral record study](inputs/contact/README.md) separates *zero net charge*, *equal individual marginals* and *invisibility to a chosen observation*. The half-turn argument needs an isotropic background and rotated preparations. Equal energies alone allow two gains. The question of whether nature supplies the required contacts and composition laws stays open.

The [delay study](inputs/clock/README.md) makes a shared encoder setting a priced resource when retained. At the earlier entropy minimum with 128 levels per station, even a free shared setting needs 85 values. Charging all surviving records changes the optimized source cost by about 6.02937 × 10⁻¹² bits per row under the stated calibration. In the public schedule model a minimum strength was absent. An infrequently requested question could be barely readable.

The [later strength study](inputs/strength/README.md) adds that floor. Its 1/17 model above has no independent demand for a perfect answer. Under a separate demand for seven independent perfect answers, at the same four-qubit widths, a strictly positive floor on all remaining masks raises the minimum source Schmidt number from 8 to 16. The minimum entanglement of formation tends continuously to three bits as the floor goes to zero. [Written multiplicity argument](inputs/strength/Block.md) · [Strength review](domains/Strength.md) · [Replayed examples](records/results/Check.log). The two-station source, a single exact memory and a clock-assisted decision are different resources. No step converts a bit price into energy.

## Search boundary and reproducibility

The core session audit ends at **20:36:09 on 12 December 2026 in Chicago**, the start of this pass. Its new window starts at 20:06:38.001. The [session report](sessions/synopsis.md) resolves overlap with the second collection’s late answers. Of eight interactive final answers in the window, six were covered there. Two were new. The active compilation and its own descendants were excluded. One earlier segment had an unreadable header and was last modified on 4 December. Deleted, unavailable or never recorded material cannot be counted. The minimum-strength package was captured separately at 20:56, including its own subfield construction. It belongs to the later addendum through 21:00. No priority claim is made.

* [Independent rehash](records/session-replay.log) of the three disjoint inventories matched 194,007 event rows in 290 time slices across 252 local files and 247 distinct threads. All 4,655 indexed visible message hashes and 1,294 start locations matched. There were 923 distinct bare turn identifiers. The totals include repeated text and delegated records. A matching event digest certifies which material was included. It does not certify the mathematics in it.
* [File sweep](scan.py) covered the Obelisk developer directories, seven listed v6 worktrees, local research and December visualization directories, and top-level Obelisk files in Desktop, Downloads and Documents. It skips generated build trees, earlier editions, the compiling thread and symlinks. The window contained [297 file locations](records/files.tsv), 262 distinct hashes, eight distinct ZIPs and [336 archive members](records/members.tsv). Among 41 distinct Lean file contents, five lay outside the earlier manifests and archive dependency list. All five entered this build, namely Records, HalfTurn, Marginals, Lock and Critical. [Scan](records/scan.log) · [Independent reconciliation](records/coverage.log).
* [Seven local checkouts](records/worktrees.txt) include an operational worktree with untracked material. The reference checkout was behind the remote. [Remote heads](records/heads.tsv) matched all eight in the second snapshot. The [GitHub query](records/github.json) returned no new matching issue entries. This build uses the pinned local tree. The prior [original verification](../Obeliskal-Theory/Verification.md) and [second verification](../Otherness-Discoveries-2006/Audit.md) remain separate. All 1,216 and 775 manifest entries respectively were rehashed. The delay and strength packages passed 82 and 94 digest checks.
* The Obelisk verification used here is the native deterministic recovery criterion, the v6 charge rows and the actual three-cell boundary list. It has a defined scope. Independent finite calculations, operator arguments and experimental premises each have their own tests. There is no global certification of physical hypotheses by a decoder.

### Late addendum through 21:00

A separate interval from 20:36:09.001 to 21:00:00.000 adds [33 segments](sessions/addendum/segments.tsv), [162 visible messages](sessions/addendum/messages.tsv), [56 starts](sessions/addendum/turns.tsv) and 7,434 event rows. [All four windows](records/addendum/session-replay.log) together match **256 threads, 261 files, 201,441 events, 4,817 indexed messages, 1,350 starts and 970 distinct bare turn IDs**. Both interactive answers in the addendum received follow-ups. The other ten investigations had no interactive final in this interval. [Status by thread](sessions/addendum/synopsis.md).

The [late file sweep](records/addendum/scan.log) counted 182 locations, 179 digests, two ZIP archives and 109 members. Its reference set includes the [initial build](records/addendum/baseline.tsv). Of 39 distinct Lean contents, 22 were absent there and in the earlier holdings. All 21 containing proofs joined the formal plan. The remaining [scratch file](inputs/drafts/change-geometry/Test.lean) contains imports and symbol queries only. Seven queries fail in the pinned release, including repeated requests for a missing name. [Original diagnostics](records/addendum/check-queries.log) · [Corrected lookup](records/addendum/Queries.lean) · [Successful output](records/addendum/queries-fixed.log). The underlying [derivative proof](input/Geometry/Response.lean) passes unchanged.

The [charge removal package](inputs/outlet/README.md) passed its 13-source manifest and exact tests. [New deductions](Latest.md) link fixed versus input-dependent reversals, sign loss, a surviving qubit and the weaker physical assumptions for phase blindness. The quantum isometry argument, quantitative trace-distance bound and reduction to block storage are written proofs. [CommonFlip](input/Joint/CommonFlip.lean), [Packing](input/Joint/Packing.lean) and the [rotated release](input/Neutral/Directions.lean) specify the respective formal conclusions. [Finite tests](domains/survivors.log) cover all sign words through twelve and 1,728 storage configurations.

### Formal audit

Lean 4.36.0, v6 commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The [build plan](plan.json) isolates thirteen groups to avoid module name collisions. Eighty-seven module occurrences give 81 distinct source digests, 62 absent from the two earlier manifests. The [fresh run](records/build.log) treats warnings as errors. It replays the study layer over the prebuilt external imports. The [reconciliation](records/reconcile.log) counts 1,936 kernel records, including four identical theorem entries, and 1,203 theorem entries by distinct file hash, 936 in files with previously unseen hashes. These include helpers and generated declarations. They are not a count of new scientific discoveries.

All theorem entries in the plan passed. The kernel replay excluded 20 partial or unsafe generated **definition** records, including generated recursion helpers for go, parity, active, points and bucket. All 20 remain in the dependency ledger. Stored axiom lists, fresh traversals and an independent fixed-point closure agree. The only permitted axioms are propext, Classical.choice and Quot.sound. No sorryAx was accepted. See [network replay](logs/Network/kernel.log), [spread replay](logs/Spread/kernel.log) and [additional readout replay](input/Readout/fresh.log).

### Replay from this directory

The reader and its figures run offline. Rebuilding the formal sources requires the pinned built v6 checkout with Lean and Mathlib. Reconciliation with the previous collections uses the named sibling directories. The session rehash additionally needs the original local Codex rollouts. The manifest verifies the portable copy without them. For full reproduction use a working copy, since generators update evidence files.

```sh
shasum -a 256 -c SHA256SUMS
export V6="$HOME/Developer/obelisk-v6"
python3 -B sessions/replay.py
python3 -B sessions/replay.py --through-nine
python3 -B domains/survivors.py
python3 -B inputs/outlet/verify.py
bash run-sources.sh
bash run-extra.sh
bash validate.sh
bash verify-tower.sh
python3 check.py
python3 reconcile.py
python3 verify_inputs.py
python3 reader/build.py
node reader/test.cjs
```

The numerical checks used Python 3.9 with SymPy and NumPy, plus Python 3.12 for critical.py. Set PY310 to an interpreter supporting int.bit_count. The reader test needs Playwright resolvable by Node and Chrome. [Inherited replays](records/source-replays.log) · [Strength](records/strength.log) · [Independent checks](records/independent.log) · [Coordinates and recovery](records/tower.log) · [Reader and plates](records/reader.log). The reader test covers widths 320 to 1,260, all 64 graphs, 43 spreads, five linear cases, two covers, three relabelings, the 120 groupings, 3,570 pairs 36 choices of cells and six outlet configurations. The seven figures have [vector and 8,192-pixel versions](plates/README.md).
