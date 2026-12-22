# The anonymous clock

**Obelisk · December 12, 2026 · [Open the 3D experiment](Index.html) · [Lean results](Formal/README.md) · [Exact tests](#replay)**

If measuring a direction changes its future, what can still identify where it started?

**Keep the pattern of which readings agree, together with the time relations you trust.** In this study time zero may be lost, the clock may change to a different constant stride visiting every slot, and every report may be consistently renamed. The complete invariant is the equality pattern considered up to those changes of clock. Two words have the same invariant exactly when those changes and a renaming can turn one into the other. [Proof](Invariant.md#the-anonymous-clock-theorem)

A smaller answer works on the particular family below. Three integer counts identify all 72 preparations we checked. This is a finite result. The general object is the equivalence class of the pattern, which need not admit this tiny description on another family.

## Start with the observation that seems to erase everything

Keep the [original eight starts](Preparation.md) and nine bins per wire. We added a specific rule after each observation. Retain one ninth of a direction's offset from the midpoint of its observed cell, and then apply four of the old rounds. This assumes a cell-dependent operation on the exact state. The recorded bins do not supply the hidden offset.

| Observation | What the four wires distinguish | Exact states still present | Distinct histories |
|---|---:|---:|---:|
| First | 4 | 8 | 4 |
| Second | 1 | 8 | 4 |
| Third | 4 | 8 | 8 |

The second report is identical across the eight starts. At the third, each original pair splits. With the complete history no extra label is needed to recover the start. A reset to the cell midpoint instead merges the exact states. The first report then leaves one bit permanently unresolved. [Compare the update rules](Index.html#readings)

Why does retaining one ninth work here? The measured transition agrees **exactly** with two passive rounds. Both clocks visit the same 33 positions in different orders. The pairing schedule of the earlier study appears every other reading under the new rule. [Derivation](HiddenClock.md) · [Original inputs](Preparation.md)

## The distinction one count misses

Erase the report names, phase and constant unit stride. For each slot $i$ and nonzero lag $d$, count an ordered match if the readings at $i,i+d,i+2d$ are all equal, reducing indices modulo 33. Call the resulting total $T$. There are 1,056 tests on the **whole** cycle. Each comparison uses three of the 33 readings.

Among the eight original starts, rows 3 and 4 have identical histograms and identical totals for all three types of pair separation. Their ordered triple scores are **50 and 52**. Lean checked the score's invariance, all eight values, the pair tie and the identification of the original starts. [Formal proof](Formal/Three.lean#L143)

The next test changed the tag, two ternary digits that can vary without changing the seven designed pairings. Of 40,320 permutations of the original tags, just **10,350** preserve identification by $T$ alone. A swap of tags 0 and 1 already defeats it. Invariance under a clock change and identification over a family of preparations are different requirements.

### Three coordinates

For a set of sample slots $S$, form every distinct unordered image $aS+b$ on the 33-slot clock, where $a$ is relatively prime to 33. Count the images on which the reports all agree. Write the count as $C(S)$.

$$
\left(C(\{0,1\}),\ C(\{0,1,3\}),\ C(\{0,1,12\})\right).
$$

These coordinates distinguish **all 72** combinations of eight rows and nine tags. The two original points for rows 3 and 4 are $(69,37,26)$ and $(69,37,25)$. The last coordinate alone separates them.

Two implementations agree on all 72 points. We selected the shapes by exhaustive search in this family. Among the 15 individual counts for pairs or triples, no one or two recover every row with unknown tag. Of 455 choices of three, 68 recover the row and eight recover both the row and tag. Minimality here refers to choosing individual counts from this list. It does not limit arbitrary encodings of the whole table. [Exact control](Controls/README.md) · [Independent check](independent.log) · [Rotate the points](Index.html#counts)

## What it costs to lose the clock

Among 47,520 choices of preparation, phase and constant unit stride, the following worst-case prefix lengths are exact.

| What the reports retain | Goal | Minimum consecutive reports |
|---|---|---:|
| Names and order | Row, tag, stride and phase | 31 |
| Equality and order | Row only | 31 |
| Equality and order | Row and tag | 33 |
| Equality and order | Row, tag, stride and phase | Impossible in general |

The anonymous record can determine the preparation while leaving the clock ambiguous forever. An auxiliary label depending only on the row costs three bits for 0–22 reports, two for 23–27, one for 28–30 and zero from 31 on. The [prefix slider](Index.html#counts) gives checked assignments. All label costs here assume free exact decoding. The reports, clock information explicitly provided, and program bank are uncharged.

## Beyond the eight starts

For midpoint writes on the full projective circle let $Q$ be the bins per wire, $P=\mathrm{lcm}(Q,2)$ and $g=3^d\lambda$ for even gap $d$ and retained fraction $\lambda$. The maximum number of first-read states sharing an infinite observation history is as follows.

| Gain in the permitted range | Largest ambiguity |
|---|---|
| $0\le g\le1$ | A continuum |
| $1<g\le P-1$ | One state |
| $P-1<g\le P$ | Two states |
| $g>P$ | A continuum |

For $Q=9$, complete observability holds for $1<g\le17$ with this midpoint rule. The earlier eight-start experiment succeeds at passive gain 81 because it uses special inputs. For the full circle, the same gain admits 3,125 distinct starts producing one common five-report history **and one identical exact state after the five transitions**.

At gain 18 moving the anchor from $1/2$ to $31/63$ changes a written direction by $\pi/2916$ radians and restores complete observability. A grid of 5,832 midpoint samples passes both calibrations. An analytically constructed pair stays indistinguishable forever under only the midpoint rule. [Inspect that pair](Index.html#window)

The [Bell-state calculation](Quantum/README.md) is a separate quantum example. Both policies give identical fair single-report distributions. With two known qubits drawn from the Bell basis, swapping the qubits before the second read changes the exact backup cost from two bits to one. Observation statistics at individual times cannot specify the state update. This result uses projective measurement and unitary operations in a specified quantum model.

## Theorem index

Each name refers to one statement or its stated family of consequences. The evidence column distinguishes written arguments, computations on a finite family and kernel-checked results.

| Theorem | Result | Evidence |
|---|---|---|
| [The First Reading Theorem](HiddenClock.md#the-first-reading-theorem) | Reset forces a permanent one-bit deficit with history, three bits using later readings alone. | Lean for the eight starts |
| [The Silent Reading Theorem](HiddenClock.md#the-silent-reading-theorem) | Eight distinct states can survive a common reading and subsequently be identified. | Lean |
| [The Hidden Clock Theorem](HiddenClock.md) | A congruence determines when a write equals a change of clock. | Written general proof, Lean integer clocks |
| [The Anonymous Clock Theorem](Invariant.md#the-anonymous-clock-theorem) | The equality relation up to permitted time permutations is complete. | Written proof |
| [The Dyadic Pair Theorem](Invariant.md#the-dyadic-pair-theorem) | One pair count suffices under the smaller clock group generated by doubling. | Proof and exhaustive check |
| [The Three-Reading Invariant Theorem](Invariant.md#the-three-reading-invariant-theorem) | An ordered triple count survives the larger group and identifies the original eight. | Lean for invariance, evaluation and pair deficit, written aggregation proof |
| [The Tag Sensitivity Theorem](Controls/README.md#the-tag-sensitivity-theorem) | Permuting the final preparation digits can defeat the scalar. | Exact enumeration |
| [The Three Counts Theorem](Controls/README.md#the-three-counts-theorem) | Three of 15 individual orbit counts suffice for the 72 variants. No pair suffices. | Two finite checks |
| [The Thirty-Reading Theorem](Invariant.md#the-thirty-reading-theorem) | With original tags, 30 consecutive reports suffice and 29 can fail. | Exact enumeration |
| [The Unknown Tag Theorem](Invariant.md#the-unknown-tag-theorem) | The row needs 31 anonymous reports and the full preparation needs 33. | Exact enumeration |
| [The Price of Erasing Names Theorem](Invariant.md#the-price-of-erasing-names-theorem) | Named reports determine even the clock at length 31. | Exact enumeration |
| [The Prefix Backup Theorem](Invariant.md#the-prefix-backup-theorem) | Exact row-only label costs at every prefix length. | Subset dynamic program |
| [The Observation Window Theorem](Window.md) | Sharp classification of infinite histories for midpoint writes. | Written proof |
| [The Cumulative Gain Theorem](Window.md#the-cumulative-gain-theorem) | Maximum prefix gain determines the worst remaining diameter in the stated range. | Written proof, reversed-order controls |
| [The Joint Record Theorem](Calibration.md) | Reports together with the final exact state preserve the start for every positive gain at most $P$. | Written proof |
| [The Aligned Grid Theorem](Calibration.md#the-aligned-grid-theorem) | A calibrated write attains the minimum possible worst diameter at every depth. | Written proof, finite checks |
| [The Half-Cell Theorem](Calibration.md#the-half-cell-theorem) | Moving the write anchor removes a permanent twofold ambiguity. | Written proof, exact control |
| [The Hidden Branches Theorem](Calibration.md#the-hidden-branches-theorem) | For odd integer gain $m$, worst joint multiplicity after $n$ transitions is $\lceil m/P\rceil^n$. | Written proof, 3,125-path check |
| [The Equal Marginals Theorem](Quantum/README.md#the-equal-marginals-theorem) | A cyclic shift achieves the optimal backup cost for the stated quantum family and first sharp effects. | Written proof, exact amplitudes |
| [The Missing Reports Theorem](Quantum/README.md#the-missing-reports-theorem) | A sharp threshold governs shared backup for unknown subsets of later quantum reports. | Written proof and finite checks |

The invariant depends on what may be changed and what must be recovered. Arbitrary shuffles, varying strides within a run, independent renaming at each time and readout noise are outside the clock equivalence. These are mathematical models. They do not derive a gravitational interaction or establish that nature implements this intervention. No scientific priority claim is made.

## Figures

Open [the offline explorer](Index.html) in a browser. Each scene can be rotated and exported. The ring layout encodes time. The three count axes are literal integers. The color and layout conventions are stated under each view.

| View | Vector | 15,360 × 11,520 |
|---|---|---|
| [Clock change](Index.html#clock) | [SVG](Figures/obelisk-clock.svg) | [PNG](Figures/obelisk-clock.png) |
| [Closest original points](Index.html#counts) | [SVG](Figures/obelisk-counts.svg) | [PNG](Figures/obelisk-counts.png) |
| [All 72 combinations](Index.html#counts) | [SVG](Figures/obelisk-all-counts.svg) | [PNG](Figures/obelisk-all-counts.png) |
| [Three readings](Index.html#readings) | [SVG](Figures/obelisk-readings.svg) | [PNG](Figures/obelisk-readings.png) |
| [Calibration](Index.html#window) | [SVG](Figures/obelisk-window.svg) | [PNG](Figures/obelisk-window.png) |
| [Bell preparations](Index.html#quantum) | [SVG](Figures/obelisk-quantum.svg) | [PNG](Figures/obelisk-quantum.png) |

## Replay

The first command uses Python 3.9 or later, standard library only. The second additionally checks the supplied Lean environment against the recorded replay. For a different checkout, use the separate [Lean replay](Formal/README.md#replay) and inspect the output. The browser test requires Playwright, Node and Chrome.

~~~sh
bash replay.sh
bash replay.sh /Users/will/Developer/obelisk-v6
node check_view.cjs
shasum -a 256 -c SHA256SUMS
~~~

[Lean verification](Formal/check.log) · [Integer states](clockwork.log) · [Clocks](invariant.log) · [Unknown tags](independent.log) · [Named words](named.log) · [Quantum check](Quantum/checks.log) · [Browser checks](view.log)

The proof of the label computation cites the established [zero-error side information problem](https://ieeexplore.ieee.org/document/1055607/). The observation coding uses a [symbolic dynamics construction](https://u.math.biu.ac.il/~solomyb/TEACH/19/SYMDYN/Lec1.pdf#page=1). Both are background for the model-specific calculations.
