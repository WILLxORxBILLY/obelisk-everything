# Learning the two terminal flags by cancellation

**Four changes, discovered without the previous four-plane or circuit enumeration.** The new code works from the live play table. Neither flag index, the earlier first product, the four-gate circuit nor an intermediate factor list is an input to [the discovery loop](recover.py). It uses native Obelisk force and repair for 15 successive conflicts. On the canonical bank two outcomes are recovered in four products. On 34 of 128 equivalent presentations this procedure stalls.

This experiment distinguishes three claims. The four-change optimum for the live pair has a checkable lower bound. A particular procedure attained it without the earlier enumeration. No uniqueness theorem forces that procedure, or promises it always succeeds.

## Open the experiment

* **Obelisk.html** is a self-contained instrument. The first view links each pad in a CAD assembly to a key, input bits, intermediate readings and output flags. Rotate the schematic, isolate plates, or choose a counterexample outside the promise. The Discovery view replays the actual conflict sets. Bounds and Cost ledger separate prior classifications, test results and accounting assumptions.
* **Plate.pdf** is the one-page scientific figure. **Obelisk.step**, **Obelisk.glb** and **Obelisk.blend** are separate solid, display and editable rendering models. The assembly is a data model with illustrative dimensions. No chip layout, physical gate cost or fabrication claim is implied.
* Each of 231 keys, sorted numerically, occupies the same index on four 16 × 16 plates. Indices increase by row. The remaining 25 sites are unoccupied. The 108 mm carriers are 47 mm apart. A 5.40 mm post means high and a 0.68 mm pad means low. [cad.py](cad.py) re-imports the STEP and verifies all 924 positions and heights, with 960 solids total. The GLB header and 22 meshes were checked. [render.py](render.py) renders the CAD geometry with Blender Cycles. The default view shows the render with analytic projection of the selected key. Dragging switches to geometry drawn from the same coordinates.
* **coordinates.csv** uses zero-based rows and columns. **keys.csv** includes all 1,024 addresses. A packed output is `terminal + 2·negative`. The zero extension for missing keys is a separate contract. The new flags disagree there on 404 of the 793 unused keys.

## Derivation and scope

The starting premises are the [four profiles][F5], [other][D2], [preservation on fibres][D4], [paid change][D5], [shared programs][F11], [formulation][F12] and [force][F16]. I followed [the stripping protocol][strip] and the [operational procedure][proc]. A fixed related pair gives the profiles 01, 10, 11, 00. Force asks which answers remain on a compatible set of cases. These two uses of four have different meanings.

The fixed inputs are the [Blueprint 25 bank][bank] and [atlas][atlas], 10 readings, declared constant one and 47 supplied answer bits. As in [the previous replay](../force-discovery/discover.py), Swift reconstructs the signed forward and pop classes and probe minimum. Python reconstructs all 47 answers from the atlas, checks them against the declared bank and sorts the keys. The [original gate file][circuit] enters only [the independent comparison](check.py). The repository's [stand-in][standin] still supplies the missing v8 Space and receipts.

**What I supplied.** I asked for the first two independent named answers, permitted free affine readout, used a degree bound to select candidate layers, and supplied a restricted recursive split and pivot procedure. The earlier experiment informed this design. This was not a blind test on a new task. Packed binary elimination, ascending key order, the retained input representation, the selected basis and the native first-witness convention affect discovery. No policy-free algorithm follows from the ontology alone.

### 1. Which answers can be sought at the next budget?

Write A for the span of available readings on the current cases, Dᵢ for the span of products of at most i generators, W for the span after adjoining all the required answers. The quantity

```text
dim Dᵢ + dim W − dim(Dᵢ + W) − dim A
```

measures independent new answer directions available in that enlarged space. A program with k paid gates has degree at most k+1. To see this, treat the first product as a fresh bit, use induction on the remainder in multilinear form, then substitute a quadratic for that bit. Degree can rise by at most one. Restricting to a bank preserves the resulting representation.

[recover.py](recover.py) increases the bound until the first nonempty layer, then tries **every named column** in that layer outside A. It does not scan arbitrary XOR combinations or claim this works for every output encoding. First there is one eligible column, a1. After reusing a1 the first two budgets produce zero new directions. At three, there are 16 possible directions in the span relaxation, with two eligible named columns, a0 and a15. Both are tried. The stalled a15 attempt is charged. The [earlier exhaustive classification](../forced-continuation/README.md) independently rules out a15 at this price. Failure of the new method alone would not.

### 2. Turn a failure of recovery into a condition on the discovery process

All products here mean AND and sums mean XOR. Work on a current fibre M with desired answer t and remaining budget k.

* Restrict attention to affine masks h in A for which **h·t is also in A**. Solve the linear kernel of `h ↦ h·t mod A`. This extra restriction is sufficient and convenient. It is not required of every possible circuit. Set h = 0 initially.
* On the remaining cases e = 1 + h, a continuation with k−1 products must belong to Dₖ restricted to e. If it does, recurse on e. At zero cost solve the affine equations. A successful continuation u gives `t = h·t + (1+h)·u`, one new product. Every affine expression valid on the restricted cases uses the same named wires and so extends to the larger domain.
* If the test fails, elimination gives a parity witness w supported on e. It cancels every generator of Dₖ but is odd on t. In the [original cancellation theorem][cancel] this is a collision between the empty subset and w, applying D4 to parity readings. Any repaired mask must take value 1 somewhere in w. Otherwise w still defeats every possible degree-k continuation.
* Form the case reading “can any remaining homogeneous direction move this case?” and pass it with w into [native force](evidence/Hit0.obl). The actual least true witness on the w fibre selects the pivot. If none exists, this path stalls. [Native finite repair][swift] receives zero and that pivot as the two records to distinguish, with the remaining kernel basis as probes. Its first minimum selects the update. This two-record minimum is one whenever a pivot exists. It proves no global optimum of search effort.
* Fix the pivot to 1, eliminate it from every remaining direction and repeat. Each update removes one dimension. Thus a call with kernel dimension d makes at most d successful updates and one further test. The limit is structural. No ranking of trial circuits, enumeration of candidate planes, retry schedule or hidden fallback is used. Linear elimination, products of generators and the native engine's own probe-subset checks still cost work.

The hit disjunction is necessary. The chosen member of that disjunction is a convention. Setting all unassigned coefficients to the current representative is also a choice. This distinction is measurable.

### 3. What the replay actually chose

[The trace](evidence/result.json) has 15 parity conflicts, 14 acquired pivots and one stalled branch. The successful branches consume 12 pivots. Native calls, case counts and response hashes are in [core.json](evidence/core.json) and the corresponding receipts. [Recovered.obl](evidence/Recovered.obl) evaluates these expressions on all 231 keys.

```text
G1 = r9 · (1 + r1 + r8)
G2 = (1 + r1 + r6 + r7) · (r5 + r6)
G3 = (r0 + r1 + r3 + r7 + r8) · (G2 + r6 + r7)
G4 = (1 + r0 + r2 + r9) · (G3 + r7 + r8)

negative = G1
terminal = G1 + G4
```

G1 is high on 16 keys and G4 on 28. On this bank they are disjoint. G2 and G3 have support 54 and 46. The three-product positive branch does not require G1. This makes the CPU comparison different from the earlier four-change implementation. The pair needs 4 ANDs and 18 binary XORs as written, counting each occurrence before optional sharing. The original pair's backward slice has 16 ANDs and 21 XORs. The improvement does not subtract 12 gates from the entire shared controller.

## A short lower bound, independent of the old enumeration

The first answer is a product of two free readings, outside the initial affine span. If a circuit for both flags with three products existed, the [exchange theorem](../force-discovery/Exchange.lean) would allow the first product to be this answer, leaving two. The [two-gate lemma](../forced-continuation/Barrier.lean) then puts the second answer in the cubic span. The actual ranks are 12 with a1, 137 after cubics, and 182 with all targets. Each of the [45 independent witnesses](evidence/certificate.json) annihilates every cubic and isolates a basis answer. In particular a0 fails a cubic parity test. So three products cannot suffice. Shorter circuits can be padded with redundant gates.

[Repair.lean](Repair.lean) proves assembly, a pivot identity and the general pair lower-bound implication against the original [Build][build]. [Lean output](evidence/Repair.log) reports no sorry and no extra axioms beyond propext, Classical.choice and Quot.sound. The instantiated ranks, traces and timing observations are computational evidence. [check.py](check.py) independently checks the rank and parity conditions with low-bit pivots and verifies the two flags at every live key. Exact price of a0 **alone**, uniqueness at the third return and the 49-change full live lower bound continue to rely on the [prior classification](../forced-continuation/README.md).

## Apply minimum repair to discovery itself

[meta.py](meta.py) runs **after** synthesis and cannot affect it. It asks how many binary affine readings of a selector's coordinates would force local feasibility at the point actually chosen. A yes case means that the degree test for the remaining fibre passes. This is local and need not imply a complete program.

For d independent selector coefficients, a transcript of r affine yes/no queries through a point leaves an affine subspace of dimension at least d−r, even for adaptive queries. The largest passing affine subspace through the selected point therefore gives an exact lower bound by codimension. Reading an annihilator basis attains it. The post hoc audit explicitly labels 180 selector cases across five states, finds the passing subspaces and asks the Swift engine to distinguish the chosen point from all negatives, first with just the observed pivot readings and then with the derived annihilator. [validate.py](validate.py) checks the maxima separately by testing XOR closure.

| Local question | Kernel dimension | Pass / total | Observed pivots | Do their readings alone certify success? | Minimum affine bits |
|---|---:|---:|---:|---|---:|
| a1, one product left | 6 | 9 / 64 | 2 | No | 5 |
| a0, three left | 6 | 2 / 64 | 4 | No | 5 |
| a0, two left | 5 | 2 / 32 | 4 | Yes | 4 |
| a0, one left | 2 | 1 / 4 | 2 | Yes | 2 |
| a15, three left | 4 | 2 / 16 | 2 | Stalled | — |

The first two rows show exactly where the procedure supplies information through its defaults. The pivot transcript by itself does not force an admissible choice. The four minima concern different conditional banks and are not a lower bound on wall time or an additive universal discovery price. See [all selector masks and separating probes](evidence/meta.json).

For [128 seeded equivalent presentations](evidence/stress.json), the program permutes the case order and the input and output columns, and independently complements input readings. It found both flags at price four in 94 runs, recovered one in 28 and stalled immediately in six. These runs mirror least-witness and first-minimum behavior in Python. [Three native controls](validation.json) for seeds 0, 2 and 9 reproduce one example of each outcome exactly. This is an order-sensitivity test on one function. It is not a population success estimate.

## Accounting for discovery

[Series A](evidence/costs.json) and [series B](repeat.json) each have nine fresh Python runs, nine independent checks and five C compilations with 31 timed batches per compilation. Both series have identical deterministic artifacts. The benchmarks use GCC 14.2 with `-O3`, a fixed warmed pseudorandom stream of 65,536 live keys repeated 64 times per batch, alternating call order, and two scalar outputs per call on AMD EPYC 9V45. The reported nanoseconds are medians of five run medians, each over per-batch mean times. [Generated C](evidence/pair.c) checks both circuits against the live truth table before timing.

| Work | Series A | Series B |
|---|---:|---:|
| Input reconstruction inside process | 15.18 ms | 14.50 ms |
| Repair and synthesis, including a15 | 29.84 ms | 27.70 ms |
| Native final verification | 3.69 ms | 3.60 ms |
| Certificate and output | 10.01 ms | 10.10 ms |
| Process wall time with startup | 92.03 ms | 88.09 ms |
| Independent check | 46.73 ms | 41.51 ms |
| Generation + independent check + C compilation | 191.55 ms | 179.24 ms |
| Above plus meta audit, stress and three Lean modules | 2.134 s | 1.842 s |
| Original pair | 2.869 ns | 2.862 ns |
| Recovered pair | 2.055 ns | 2.047 ns |
| Calls to repay generation, check and compilation | 235.3 million | 219.7 million |
| Calls to repay the study including local Lean modules | 2.62 billion | 2.26 billion |

For the amortization model add the preparation time to calls times recovered time, and compare against calls times the original time. The threshold is the ceiling of preparation time divided by time saved per call. This assumes a ready baseline and unchanged workloads. The [cold dependency rebuild](cold.json) added 250.51 s wall, 266.08 s CPU, with peak child RSS 4,432,360 KiB. Including that rebuild in Series A's study raises the threshold to about 310 billion calls.

The two repeated measurement suites consumed 7.16 s and 6.84 s of summed subprocess wall times including repeated benchmarks. A separate three-seed native validation and flat audit took about 0.13 s. Together with one dependency rebuild this accounts for approximately 264.64 s of measured research replay work. This is different from deploying the result once. The cold build starts with installed toolchains, cached crates and Git objects. Historical data acquisition, prior experiments, uninstrumented exploratory coding and design effort, human/model time, CAD rendering and distribution are outside the algorithm replay. There is no exact money or whole-project energy bill.

The earlier 27.78 s exhaustive discovery classified all shortest prefixes and ruled out extra returns. The new algorithm answers the narrower construction and pair-price question. A ratio between those times is not a same-task speedup.

## Reproduce

The source bundle contains all three sibling directories. Place them inside the private Git checkout with pinned objects present. From the repository root, with the [documented Linux tools](../force-discovery/README.md), Python 3.12.14 and Lean 4.15.0 on PATH, run

```bash
cd new/discovery-cost
sha256sum -c SHA256SUMS
python3 -B cold.py
# Use the build path printed by cold.py
python3 -B replay.py /path/to/build
export CORE=/path/to/build/finite
export OBL=/path/to/build/engine/w/fundamental/rust/target/release/obelisk-lang
python3 -B validate.py
```

I ran `cold.py` once, then `replay.py "$build" --record` followed by `replay.py "$build"`, and `validate.py`. All exited 0. Replay writes into a fresh temporary directory, printing its location. The optional validation script rewrites the local validation timings. The original [engine manifest][manifest] is checked by the build. No checkout of a different branch is needed.

For the models and browser tests I used CadQuery 2.7.0, Blender 4.3.2, Chromium and Playwright. Set out and shots to fresh absolute directories.

```bash
python3 -B cad.py "$out"
blender -b -t 3 -P render.py -- "$out"
python3 -B publish.py "$out"
mkdir -p "$shots"
python3 -B test_view.py "$out" "$shots"
```

All final commands exited 0. The browser test loads local content in memory, checks widths 320, 390, 940 and 1,350 px, switches panels, tests the failed branch and an off-bank case, exports 1,024 keys and generates the plate. The distributed viewer is frozen to this discovered circuit and this evidence set. The 3D solids and the first render are separate from the lightweight interactive projection.

[strip]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#L290-L307
[proc]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#L1283-L1310
[cancel]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L1667
[build]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L8250-L8261
[bank]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/native/DeriveControl.obl
[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
[circuit]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/generated/circuit.json
[standin]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/40b85a58275272ba094c78797fd6b204e1c877b2/obl-20261223/obl/obelisk-core-stand-in/src/lib.rs
[swift]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/core/upstream/Finite.swift#L156-L194
[manifest]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-dec21/archive/engine.sha256
[D2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md
[D4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[D5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md
[F5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F12]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
[F16]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md
