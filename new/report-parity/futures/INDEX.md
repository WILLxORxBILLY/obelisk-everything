# Sources, status and replay

[Result and assumptions](README.md) · [Parent index](../INDEX.md) · [Earlier branch audit](../FIRST-SESSION.md)

## Source boundaries

* The [register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) supplies [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) on profiles, [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) for crossing under factor preservation and [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md)–[F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) for indexed future answers. The supplied view and menu matter. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) leaves execution and selection open.
* [Future Comparison](../../../3-studies/exchange-and-witnesses/future-encounter/README.md) gives the profile injectivity criterion and distinguishes possible experiments from one-run identification. [UnifiedDots](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/UnifiedDots.lean#L276) proves the two-sided congruence criterion for an arbitrary record. [Obl](../../../obl-20261223/checks/Obl.lean#L359) treats forward coherence and least state. These are prior results.
* The first session's [Principles.pool_iff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/preservation/Principles.lean#L28) handles a single decoder on pooled paths. [ActionLaw](https://github.com/WILLxORxBILLY/obelisk-everything/blob/956705d5f8894425615271b28532d746f2d50a26/new/open-exploration-20261228/ActionLaw.lean) tests all recoverable functions after each reply in another model. This study takes deterministic signed turns. There is no choice of reply by an adversary.
* The [maker study](../makers/INDEX.md) at `61822173a45f87cf69649caee9f0bc15154b881c` derived the minimum bit law, the four-turn bound locally, the fifteen-gap geometry and the symmetry classification. The [compact control](../makers/native/FOUR.md) is case 11. [Chain](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8733f475a4acca00c9de984d6c67e71d3d55f5f3/algorithm-20261223/checks/lean/Chain.lean#L9489) proves signed word identities independently. Our issue is the distinction between survival and product symmetry. No claim of historical priority is made.

## Initial counterexample

| Scope | Lean source and printed axiom reports |
|---|---|
| Classes, injectivity, all old questions, prefix labels | [Future](Future.lean) [12](logs/Future.log) |
| Mask representation, arbitrary offsets, recovery and four turns | [Turns](Turns.lean) [17](logs/Turns.log) |
| Common restoration, exact disclosure test, hidden actor | [Undo](Undo.lean) [7](logs/Undo.log) |
| Sign decoding and impossibility of exchange | [Compact](Compact.lean) [11](logs/Compact.log) |

[Clean build](logs/compact.txt) with module argument `Compact`. [Native derivation and scope](native/FUTURES.md) · [source](native/Futures.obl) · [receipt](native/Futures.json) · [certificate](native/Futures.cert.lean) · [41 reports](native/Futures.lean.log) · [dictionary bridge](native/FuturesRows.lean) · [7 reports](native/FuturesRows.lean.log) · [replay](native/replay_futures.py) · [log](native/replay_futures.log).

## Reproduction

Run from this directory with Python 3.12, Lean 4.36.0 and Lake on PATH. [verify.py](verify.py) uses the [earlier driver](../six/verify.py) with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Most study modules import Std and one another. The minimum count also uses Mathlib for finite sums, subsets and parity. The driver compiles from source in a new temporary directory, using `lean -j2 -DwarningAsError=true`, rejects placeholders and compares printed reports byte for byte. The reports are empty or use only standard Lean axioms.

~~~sh
python3 -IB -u verify.py /workspace/scratch/leancheck/mathlib4
python3 -IB native/replay_futures.py /workspace/scratch/leancheck/objs \
  /workspace/scratch/obltest/w/fundamental/rust/target/debug/obelisk-lang
~~~

The native runner uses the [same dictionary and archived stand-in](../FIRST-SESSION.md) as the earlier replays. The native run exits 0, and all 14 individually reversed judgments fail at their changed index. Raw certify exits 2 because the stand-in lacks StandardComplexity. The verified copy omits only that unused import. Both certificate and dictionary bridge compile successfully with warnings as errors. This verifies the example within that workflow, without asserting general compiler correctness.

## Partitions and named actions

[Theorems and proof guide](PROFILES.md) · [depth replay](logs/depth.txt) · [same-test and crossing replay](logs/cross.txt)

| Scope | Source and reports |
|---|---|
| Unsigned local geometry and two adjacent clusters | [Reach](Reach.lean) [2](logs/Reach.log) |
| Exact partition trichotomy, two-turn bound and sharpness | [Depth](Depth.lean) [11](logs/Depth.log) |
| Keeping the identical distinguishing test | [Single](Single.lean) [2](logs/Single.log) |
| Separately renamed readings and actors, equality of answer rows | [Conjugacy](Conjugacy.lean) [12](logs/Conjugacy.log) |
| Unsigned crossing, sign error, agreement of all continuations | [Cross](Cross.lean) [4](logs/Cross.log) |

[Anonymous continuations](ANONYMOUS.md) · [independent script](Anonymous.py) · [run](logs/anonymous.txt). Run `python3 -IB Anonymous.py`. The arguments for general trees, word substitutions and the full word-group order are by hand with the finite checks indicated there. The earlier [compact native control](native/FUTURES.md) realizes the separating sign view. No experimental access to all future rows in a single run is presumed.

## Optimal sign schedules

[Derivation and assumptions](native/SCHEDULE.md) · [source](native/Schedule.obl) · [receipt](native/Schedule.json) · [certificate](native/Schedule.cert.lean) · [14 reports](native/Schedule.lean.log) · [bridge](native/ScheduleRows.lean) · [3 reports](native/ScheduleRows.lean.log) · [search and replay](native/schedule.py) · [log](native/schedule.log).

Use the native replay command above with `native/schedule.py`. The four judgments pass, each reversal fails, and the same raw export exception applies. The bridge proves the two explicit schedules separate the 30 signed words. The lower bounds are counting arguments, and existence for all sign namings uses an independent enumeration of six orbits.

## Selected crossing comparisons

[Theorem, proof and limits](THRESHOLD.md) · [clean replay](logs/full.txt) using `Threshold Single Compact` · [rank enumeration](span.py) via `python3 -IB span.py` · [output](logs/span.txt)

| Scope | Source and reports |
|---|---|
| Reference table, relative bit and edge coordinates | [Signs](Signs.lean) [13](logs/Signs.log) |
| Triangle and four-site propagation | [FaceSpan](FaceSpan.lean) [3](logs/FaceSpan.log) |
| Deriving local relations from visible crossings | [Detection](Detection.lean) [5](logs/Detection.log) |
| Independent sign names and global cancellation | [Normalize](Normalize.lean) [6](logs/Normalize.log) |
| Exact support of an output change | [Hidden](Hidden.lean) [3](logs/Hidden.log) |
| The edited gap is fixed | [Obstruction](Obstruction.lean) [5](logs/Obstruction.log) |
| Threshold for transport, symmetry and one further turn | [Threshold](Threshold.lean) [9](logs/Threshold.log) |

The driver also checks the original [Paths](../makers/Paths.lean) and [Axial](../makers/Axial.lean) from commit `61822173` using `git show`. The verification checkout needs that object.

[Native example](native/THRESHOLD.md) · [source](native/Threshold.obl) · [receipt](native/Threshold.json) · [certificate](native/Threshold.cert.lean) · [50 reports](native/Threshold.lean.log) · [runner](native/threshold.py) · [log](native/threshold.log). Substitute `native/threshold.py` in the replay command. All 11 judgments pass, all 11 reversals fail, and the raw export has the same missing import.

[Eight branch comparison](BRANCHES.tsv) gives full pins, the [prior snapshot](../makers/BRANCHES.tsv), remote tips and left/right commit counts for each comparison. Two moved since that snapshot. Algorithm added the signed dictionary and actual four-wire reports through `9ea0203c`. Framework added balanced starts and scope distinctions about totality through `9e2ebc5e`. These are relevant precedents for the words and the choice of menu. In the changes checked I found no proof of the present crossing threshold or counterexample.

[Fixed menus and sharp four comparisons](Probes.lean) · [8 reports](logs/Probes.log). Replay with the module argument `Probes`.

## Minimum number of failed crossings

[Proof, classification and limitations](DISTANCE.md) · [symbolic check and raw histogram](incidence.py) via `python3 -IB incidence.py` · [output](logs/incidence.txt) · [clean replay](logs/distance.txt) with `Distance Probes Compact Single` · [mask replay](logs/signature.txt) with `Signature`

| Scope | Source and reports |
|---|---|
| Symbolic multiset of all nonzero error forms | [Signature](Signature.lean) [3](logs/Signature.log) |
| Reduced local truth tables | [LocalCount](LocalCount.lean) [3](logs/LocalCount.log) |
| Incidence of mixed faces | [DoubleCount](DoubleCount.lean) [7](logs/DoubleCount.log) |
| Odd tetrahedra in five-sets | [ParityCount](ParityCount.lean) [3](logs/ParityCount.log) |
| Bound and equality for the decomposed counts | [Distance](Distance.lean) [5](logs/Distance.log) |

[Native witness](native/DISTANCE.md) · [source](native/Distance.obl) · [receipt](native/Distance.json) · [certificate](native/Distance.cert.lean) · [61 reports](native/Distance.lean.log) · [signed count and word bridge](native/DistanceRows.lean) · [5 reports](native/DistanceRows.lean.log) · [runner](native/distance.py) · [log](native/distance.log). Substitute `native/distance.py` in the native command. Ten judgments pass and all ten reversal controls fail. The same raw export exception applies.

## A minimum list of actual tests

[Use and lower bounds](SUITE.md) · [50 triples](suite.tsv) · [independent search and deletion checks](suite.py) · [output](logs/suite.txt) · [clean replay](logs/suite-lean.txt) with `Suite`. Run `python3 -IB suite.py` to compare the checked-in list and its Lean encoding. The optional `--record` regenerates both.

| Scope | Source and reports |
|---|---|
| Linear interpretation of the row masks | [Mask](Mask.lean) [4](logs/Mask.log) |
| Encoding the test list | [SuiteData](SuiteData.lean) [1](logs/SuiteData.log) |
| Reduction of all crossing rows | [Eliminate](Eliminate.lean) [6](logs/Eliminate.log) |
| Sufficiency of both protocols, including the endpoint view | [Suite](Suite.lean) [4](logs/Suite.log) |

[Four sensor routes](native/SENSOR.md) · [source](native/Sensor.obl) · [receipt](native/Sensor.json) · [certificate](native/Sensor.cert.lean) · [43 reports](native/Sensor.lean.log) · [runner](native/sensor.py) · [log](native/sensor.log). Substitute `native/sensor.py` in the native command. The five judgments pass and all five reversals fail. The same unused StandardComplexity import is omitted from the checked certificate.
