# The cost of keeping every answer

Obelisk · Acquisition studies VI · 12 December 2026

Open [Strength.html](Strength.html) for the offline reader. The six rotatable views use the data in [Data.json](Data.json) and the formulas in the linked proofs. Use a desktop browser for 8K export. The extracted folder preserves all proof dependencies and replays.

**The question.** Two stations receive one input each, write separate records and lose the inputs. They are asked for a joint binary parity only after writing. Give every possible question a signal of at least $b$, even if it will almost never be asked. For a calibrated binary sign the minimum probability of correctness on each individual input pair is $(1+b)/2$. All prices are conditional on the operational model described in [Spread](Spread.md). The floor and number of perfect answers are independent design parameters.

**The result to start with.** At four qubits per station and eight generators, seven independent perfect demands force every positive source Schmidt probability of every pure component to have multiplicity divisible by eight. A positive floor for every other mask requires Schmidt number at least 16. The minimum entanglement of formation at $b=1/3$ is approximately 3.18730 bits. It tends to three bits as $b$ decreases to zero. A second result shows how much the perfection assumption matters. With Schmidt number eight and $b=1/3$, one can attain parity success $20/21$ on each of those seven demands. The upper bound for arbitrary measurements is $41/42$. The commuting joint case is sharp.

## What is established

The interactive reader contains 18 named results in this extension and seven earlier schedule results for context. The labels describe derivations in this research package. No priority claim is made.

| Chapter | Main deduction | Method |
|---|---|---|
| [Span](Span.md) | Price determined by independent perfect demands, approximate bounds and gap | Ordered operator products, exact construction, compactness |
| [Tower](Tower.md) | The 85 earlier triples fit inside 17 classes | Nested binary subfields and a compatible dual identification |
| [Block](Block.md) | Exact Schmidt multiplicity, rank and entropy law for a perfect subspace | Matrix summands, symmetry, compression and source constructions |
| [Spread](Spread.md) | Sharp residual floors $1/17,1/9,1/5,1/3$ in the four specified width and core configurations | Capacity, finite lines and paired Walsh reader labels |
| [Allocation](Allocation.md) | Exact entropy and Schmidt prices for unequal line demands in the stated region | A mixture with known action on each line |
| [Schedule](Schedule.md) | 23 intervals of exact total storage cost | Two local budgets, exposure, finite inequalities |
| [Bent](Bent.md) | Nine classical bits with floor $1/18$ at the three-question cap | Quadratic signs and a finite tag assignment |
| [Graph](Graph.md) | Six qubits with floor $1/5$ at the three- and seven-question caps | Five graphs of symplectic maps |
| [Fibers](Fibers.md) | All seven classical prices at floor $1/3$ | Counting pairs identified by classical records |

### Reading the schedule table

For fresh independent pairs from a single unknown joint law, the task is to distinguish zero matches from a match probability of at least $1/128$ with at least 95% success for every admitted law. The best attainable count is 175,927 trials. A public predetermined row program, fresh preparation and readout costs are outside the storage bill. Only one product sign is observed. A conditional probability cap bounds how predictable each next question can be given the program and earlier responses.

| Menu labels for the caps | 3 | 7 | 15 | 31 | 63 | 127 | 255 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Earlier classical price in bits per row | 9 | 9 | 9 | 10 | 12 | 14 | 16 |
| Classical price at $b=1/3$ | 14 | 14 | 14 | 14 | 14 | 16 | 16 |
| Separable qubits at $b=1/3$, proved here | — | 14 | 14 | 14 | 14 | — | 16 |
| Unrestricted qubits at $b=1/3$, proved here | — | — | — | — | 8 | 8 | 8 |

An entry represents an exact minimum **reserved bill** equal to the entry times 175,927, across both stations and optimized over the allowed trial counts. A dash leaves the exact price unsettled in this study. The first six caps are $1/M+1/1378$ at the displayed menu label $M$, and the last is $1/255$. The earlier classical row assumes merely positive strength. None of the controller bounds requires it to draw from a particular fixed menu. The exact prices also hold with strictly positive sampling probability for all questions. At $b=1/5$ the first two labels give 12 classical bits, 12 separable qubits or 6 unrestricted qubits.

### What the diagrams encode

| Rotatable view | Vector plate | Raster plate |
|---|---|---|
| Rank and entropy | [SVG](plates/View0.svg) | [8K](plates/View0-8K.png) |
| Residual lines | [SVG](plates/View1.svg) | [8K](plates/View1-8K.png) |
| Exact storage intervals | [SVG](plates/View2.svg) | [8K](plates/View2-8K.png) |
| Seven independent demands | [SVG](plates/View3.svg) | [8K](plates/View3-8K.png) |
| Priority versus residual strength | [SVG](plates/View4.svg) | [8K](plates/View4-8K.png) |
| 85 triples in 17 classes | [SVG](plates/View5.svg) | [8K](plates/View5-8K.png) |

The [8K overview](plates/Overview-8K.png) includes the controls and numeric readout. The storage intervals are certified portions of an optimum, with no interpolation across gaps. The nested lines and residual lines views allow independent coordinate systems. A point denotes an actual mask. Distances between labels are for display only. The priority surface samples an explicit entropy function. The dots at exact discontinuities in the rank view select the lower value.

### Proof audit and reproduction

These are written mathematical proofs with finite and partial formal checks. The principal dependencies are the [Schmidt Capacity Theorem](previous/Frontier.md), [Schmidt Compression and Entropy Curve Theorems](previous/Entropy.md), the [clean trial bound and unequal votes](Clock.md) and the [balanced cap construction and exposure argument](Ladder.md). The first three steps in the rank proof concern algebraic sign symmetry, the size of its matrix summands and grouping equal Schmidt probabilities. The stronger claims about its entropy use the earlier convex-envelope argument. The ordered tests in the span proof need no assumption that the original readers can measure every ordered product.

- [Check.py](Check.py) reconstructs all four spreads and four classical Walsh assignments, tests all nonempty support subsets up to dimension 16, checks the rank table, all 255 signs for the approximate construction, the nested field labels, line mixtures, fiber arithmetic and a further 56 split comparisons. [Check log](Check.log).
- [Bent.py](Bent.py) checks the tags and every mask and input difference. [Graph.py](Graph.py) checks the disjoint graphs and the controlled overlaps. [Schedule.py](Schedule.py) checks 784 competing splits across the main intervals with rational arithmetic. [Bent log](Bent.log) · [Graph log](Graph.log) · [Schedule log](Schedule.log).
- [Strength.lean](Strength.lean) verifies seven finite-sum or scalar implications using Lean 4.36.0 and Mathlib. The [axiom report](Strength.log) lists only propext, Classical.choice and Quot.sound. The operator argument, matrix decomposition, entropy optimization and statistical theorems are outside that formalization.
- Run **bash replay.sh** in the extracted folder with Python 3.9 or newer and NumPy for the inherited circuit simulations. Supply the absolute path of a Mathlib project as the first argument for the Lean checks. The [replay log](replay.log) also covers the previous numerical and Lean checks. Use **shasum -a 256 -c SHA256SUMS** for file integrity.
- The HTML can be rebuilt with **node build.cjs** using marked 15.0.12 and KaTeX 0.16.22, with NODE_PATH pointing at their module directory and KATEX_ROOT at the KaTeX package folder. Use **node test.cjs** with Playwright and Chromium. PW_PATH and CHROMIUM can specify their package and executable. SNAP and EXPORT may point to the previews and plates directories. **node poster.cjs** exports the overview. [Browser checks](screen.log) · [Export checks](export.log).

The chosen $1/3$ is an illustrative benchmark. The family of 255 parity questions is fixed at the outset. These results do not establish that arbitrary future interactions belong to this family. The operational prices do not determine heat or work.
