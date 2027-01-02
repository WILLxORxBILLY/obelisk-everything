# Time without a clock

**Obelisk · December 12, 2026**  
[Open the interactive experiment](Index.html) · [Order from failed identifications](Recovery.md) · [Proof on the original grid](Grid.md) · [Verification](#verification)

A cycle can be recovered even after the readings themselves have been thrown away. A second cycle determines how to identify a start as quickly as possible. Either cycle can be run backwards.

## The experiment

Imagine 33 anonymous tests. For every group of three, remove those tests and ask one question about the rest. **Can the remaining tests still distinguish every pair of starts?**

In this construction, exactly **33 of 5,456** triples fail. Put a line between two tests whenever they appear together in two failing triples. You get one cycle through all 33 tests. No timestamps, distances, order, names of outcomes or indicated successor enter this decoder.

The result depends on the pattern of failed identifications. Arbitrary tests need not have it. The [grid proof](Grid.md) derives that pattern for every nonzero point on the earlier denominator, a total of **2,779,530,283,277,760 possible starts**. A single carefully chosen orbit of 33 starts gives exactly the same identification decisions for every subset of tests. It is a certificate of that property. It does not reproduce the whole grid's frequencies.

### Why two cycles appear

In the smallest table, a row corresponds to an edge. Each test singles out its two incident rows and lumps the other 31 together. Leave one edge unseen and its row can still be inferred by elimination. Leave two unseen and they give the same reports. This is why three neighboring deletions matter.

The first cycle connects tests whose coverage **overlaps**. On the grid its step corresponds to multiplication by 3 modulo one, up to reflection. For the second cycle, take every other test. Successive tests cover **disjoint pairs**. Sixteen tests then cover 32 edges and distinguish every start. Taking adjacent tests around the first cycle needs 31 reports. The second cycle is the earlier multiplication-by-9 schedule, up to orientation. It can also be read directly from which pairs occur together most often in the minimum identifying panels.

| Question | What determines the answer |
|---|---|
| Which tests are neighbors? | Membership in the failed triples identifies the first cycle. |
| What is the smallest comparison table preserving every identification answer? | Exactly 33 rows. Its equality partitions are unique up to renaming. |
| Which cyclic schedule identifies in every 16-report window? | Only the second cycle, in either direction, up to choice of origin. |
| Which sampler actually generated the unordered tests? | All 20 full-cycle constant strides can generate the same bag. |
| Which direction is forward? | The entire grid admits a reflection. Even the uncompressed equality table permits both directions. |
| How long is a step? | The table provides no physical unit of duration. |

The extra objective is **fewest reports at equal cost per test**. Without that choice, the two cycles express different relations on the same tests. The result derives an order from a particular comparison structure. It does not establish a universal physical time or a gravitational law.

## Where the premises matter

* **The earlier 72 starts.** They give only 27 distinct test partitions. Adding three probes makes all 33 different yet removes no candidate cyclic orders in the stated unrestricted periodic completion model. [Exact counts and counterexamples](Controls/README.md)
* **Independent reconstruction.** The [53-start design](Grid.md#the-finer-cycle-theorem) recovers both cycles by counting common answers to pairs of tests. This uses a different observable and a different sample from the 33-row minimum table.
* **No periodic grid.** The complete open-cell model for repeated gain nine gives a path. Exact probabilities even recover missing integer gaps. [Open histories and finite certificates](Support.md)
* **No generator.** In an unordered comparison table, suitable balanced shared questions and four local answer patterns force paths or cycles. A fifth allows branching. Without restrictions, every graph can occur. [Static argument](Support.md#the-four-signatures-theorem)
* **A direction that can be reversed.** At nine bins, including exact cuts of zero uniform probability breaks the open-cell symmetry. At seven bins even ordinary readings distinguish orientations if the protocol is fixed. Two permitted protocols give exactly reversed records. [Direction and protocols](Direction.md)

## Theorem register

Each name labels one statement or related group of consequences. The names are local to this study. The evidence column specifies the boundary between checked computations, formal statements and written proofs.

| Theorem | Evidence |
|---|---|
| [The Three Erasures Theorem](Recovery.md#the-three-erasures-theorem) | Written reconstruction proof and all 5,456 deletions on the witness |
| [The Unique Minimum Table Theorem](Recovery.md#the-unique-minimum-table-theorem) | Written proof for all lengths at least 16, incidence checks from 16 to 77 |
| [The Sixteen Tests Theorem](Recovery.md#the-sixteen-tests-theorem) | Written count, 33 exact panel checks and Lean minimum for coded tests |
| [The Fastest Clock Theorem](Recovery.md#the-fastest-clock-theorem) | Written fixed-stride and arbitrary cyclic schedule proofs, all unit strides checked |
| [The Single Orbit Theorem](Grid.md#the-single-orbit-theorem) | Lean for the modular code, written coordinate bridge, exact comparisons |
| [The Two Orbits Theorem](Grid.md#the-two-orbits-theorem) | Written classification, two closed orbits and selected backgrounds checked |
| [The Finer Cycle Theorem](Grid.md#the-finer-cycle-theorem) | Written full-grid proof, 53-row certificate checked independently |
| [The Unmarked Direction Theorem](Grid.md#the-unmarked-direction-theorem) | Written reflection and symmetry proof, small-grid checks |
| [The Shared Bit Theorem](Support.md#the-shared-bit-theorem) | Lean for real open trajectories, anonymous support and path recovery |
| [The Mirror Theorem](Support.md#the-mirror-theorem) | Lean for reversal and equality preservation, written probability argument |
| [The Gap Theorem](Support.md#the-gap-theorem) | Written probability proof and exact checks for 33 lags |
| [The Balanced Probes Theorem](Support.md#the-balanced-probes-theorem) | Two exact 54-row designs and a lower bound under common blocks |
| [The Four Signatures Theorem](Support.md#the-four-signatures-theorem) | Written degree bound |
| [The Saturated Path Theorem](Support.md#the-saturated-path-theorem) | Written characterization of maximum tables |
| [The Fifth Signature Theorem](Support.md#the-fifth-signature-theorem) | Written construction and 13,122-record star |
| [The Arbitrary Graph Theorem](Support.md#the-arbitrary-graph-theorem) | Written counterconstruction |
| [The Boundary Direction Theorem](Direction.md#the-boundary-direction-theorem) | Written support counts and exact degree checks |
| [The Unit Slope Theorem](Direction.md#the-unit-slope-theorem) | Written classification for invertible slopes and free interval digits |
| [The Seven-Bin Direction Theorem](Direction.md#the-seven-bin-direction-theorem) | Written argument and exact overlaps |
| [The Opposite Protocols Theorem](Direction.md#the-opposite-protocols-theorem) | Written reversal map and 196 pair tests |
| [The Seven Identical Tests Theorem](Controls/README.md#the-seven-identical-tests-theorem) | Exact partition checks |
| [The Three Probes Theorem](Controls/README.md#the-three-probes-theorem) | Lower bound, construction and unchanged constraints |
| [The Neighbor Constraint Theorem](Controls/README.md#the-neighbor-constraint-theorem) | Constructive proof and enumeration |
| [The Surviving Cycles Theorem](Controls/README.md#the-surviving-cycles-theorem) | Two finite counts |

## Figures

The [offline explorer](Index.html) computes the experimental graphs from embedded comparison tables and permits rotation. Its layout separates kinds of information in depth. No surface or physical embedding is inferred. Each scene exports vector artwork or a 15,360 × 11,520 raster.

| Scene | Vector | 16K |
|---|---|---|
| [Remove three tests](Index.html#erasures) | [SVG](Figures/obelisk-erasures.svg) | [PNG](Figures/obelisk-erasures.png) |
| [Compare sampling speeds](Index.html#speed) | [SVG](Figures/obelisk-speed.svg) | [PNG](Figures/obelisk-speed.png) |
| [Reconstruct from components](Index.html#support) | [SVG](Figures/obelisk-support.svg) | [PNG](Figures/obelisk-support.png) |
| [Reverse the protocol](Index.html#direction) | [SVG](Figures/obelisk-direction.svg) | [PNG](Figures/obelisk-direction.png) |
| [Inspect the old panels](Index.html#controls) | [SVG](Figures/obelisk-controls.svg) | [PNG](Figures/obelisk-controls.png) |
| [Allow branching](Index.html#branch) | [SVG](Figures/obelisk-branch.svg) | [PNG](Figures/obelisk-branch.png) |

## Verification

Replay from this folder. The first command needs only Python 3.9 or later. The second additionally uses an existing Lean dependency checkout. The third rebuilds the explorer. Browser checks need Node, Playwright and Chrome.

~~~sh
bash replay.sh
bash replay.sh /Users/will/Developer/obelisk-v6
python3 -B build.py
node check_view.cjs
shasum -a 256 -c SHA256SUMS
~~~

[Grid Lean scope](GridLean/README.md) · [Grid replay](GridLean/check.log) · [Open Lean scope](Formal/README.md) · [Open replay](Formal/check.log) · [Orbit](orbit.log) · [Incidence](certify.log) · [Independent checks](verify.log) · [Old starts](Controls/check.log) · [Browser tests](view.log)

The optional design searches are [grid_design.py](grid_design.py) and [design.py](design.py). Both overwrite their respective JSON witnesses when run. The standard replay validates the supplied witnesses without rerunning those searches. The explorer embeds only comparison data for the new probes. The earlier controls also include their precomputed neighbor constraints. The two links to the earlier preparation study in the proof notes assume the sibling folder in the workspace. All definitions needed for replay are included here.

## Related work and limits

The general database question of identification by column subsets is established in [Demetrovics on candidate keys](https://cyber.bibl.u-szeged.hu/index.php/actcybern/article/download/3183/3168#page=1). The minimum number of rows realizing a prescribed key family is an established [extremal question](https://www.renyi.hu/~ohkatona/paper_66.pdf#page=15). Common information from a bipartite support graph is a [standard construction](https://arxiv.org/pdf/1512.07735#page=6). The study gives direct proofs for the specific structures here. This limited background check establishes no priority claim.

Everything here is deterministic and exact unless a probability law is explicitly supplied. The identification answers retain the ability to compare tests on aligned preparations. Independently shuffling rows at each test would generally destroy that resource. Finite random samples, noisy equality tests, irreversible physical time and universal dynamics are outside the conclusions.
