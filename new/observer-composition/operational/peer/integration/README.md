# Integration 10 · Exact quantum memory for independent toggles

[Interactive atlas](index.html) · [Dimension calculator](price.py) · [Exact matrix](certificates/seven.json) · [Previous problem statement](../report-09/05-toggle.md)

**Every bias above $1/\sqrt2$ admits an optimal implementation by commuting involutions.** This follows from the unlimited reuse requirement and a dimension bound on twisted irreducible representations. It is a conclusion about the minimum. The physical converse allows arbitrary fixed unitaries, mixed preparations and a common binary POVM. The system retains no free flags or history. The indicator menu can be replaced by any binary table with independent rows. Every word is legal. There is only one answer, at the end.

## Exact answer

The minimum dimension is $2n-C(n)$, where $C$ is the [finite tree recurrence](01-normal.md). Each edge is a requested case, identified with one necessary pair of subspaces. Each tree's bias threshold is a [specified real algebraic number](02-algebra.md). A tree saving $s$ dimensions has an equivalent [test of size at most $3s-2$](04-certificate.md) in total rows and columns, even if the physical device is much larger. All removed coordinates are paid when the device is built.

This is an exact algorithmic formula for every $n$ and bias. Its general algebraic calculation can grow very costly. No elementary closed form or practical runtime for every instance is claimed. The atlas uses the analytic shortcuts and labels any interval they leave for the algebraic test. The solver accepts rational **squared bias** as its second argument. From this directory try

~~~sh
python3 price.py 7 9/14
python3 price.py 7 2/3
python3 price.py 1075200 2/3
python3 price.py 9 16/25 --emit /tmp/obelisk-trees
~~~

The first three answers are 11, 12 and 1,720,320. The last instruction exports the remaining polynomial tests for that point without claiming a verdict. Omit the emission option to invoke the real solver. The root prescription supplies an independent mathematical procedure. The replay exercises small exact real decisions and checks the large analytic families. It does not construct the general elimination determinant on large trees.

For example, let $p=\beta^2$. Seven cases have the following complete staircase.

| Squared bias | Quantum dimension | Classical points |
|---|---:|---:|
| $0<p\le1/2$ | 8 | 14 |
| $1/2<p\le9/14$ | 11 | 14 |
| $9/14<p\le3/4$ | 12 | 14 |
| $3/4<p\le6/7$ | 13 | 14 |
| $6/7<p\le1$ | 14 | 14 |

For every integer $r\ge3$ and every $n$, at $p=1-1/r$ the answer is $2n-\lfloor 2n/(2r-1)\rfloor$. In the band $r=\lceil1/(1-p)\rceil$ where $1+(r-2)(1-p)\ge 2\sqrt p$, it is $2n-\lfloor(n-1)/(r-1)\rfloor$. At perfect accuracy it is $2n$. The [branching obstruction](05-stars.md) explains why pairwise checks can accept a collection that cannot share one measurement.

## Dependency and evidence

| Step | What it contributes | Depends on |
|---|---|---|
| [01 · Normal form](01-normal.md) | Assign each required sign to a single block, eliminate expensive sectors, realize a forest with one terminal read | The all-word experiment of 09 |
| [02 · Algebraic thresholds](02-algebra.md) | Finite root selection, inclusive endpoints and reconstruction | Rectangular contractions from 01 |
| [03 · Closed regimes](03-breaks.md) | Exact saturation converse, chains and the first joint obstruction | 01, projections and singular values |
| [04 · Certificate](04-certificate.md) | Compression by rank interlacing and the exact 11-dimensional witness | 01 and the triple of 03 |
| [05 · Further thresholds](05-stars.md) | Arbitrarily many neighbors, a failure of pairwise checks, two large spelling fixtures | 03 and the case counts of 09 |

Following the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/algorithm-20261223/ALGORITHM.md), the derivation starts with the observable answer and the permitted future words. It tests the surviving distinction after composition and strips away the unneeded implementation freedoms. Compare the [loaded edge](figures/02-operate.png) with the [full measurement](figures/03-matrix.png) and the [failed deletion](figures/05-matrix.png). The native comparisons implement the Boolean prescription. An admissible loader and the ability to implement the mathematical matrices are separate from truth of the prescription. There is no change to the December primitives or to hidden-predecessor access.

The theorems have written proofs. [Lean](Toggle.lean) checks 16 supporting lemmas, including an arbitrary-word relative sign induction, the integer part of the saturation argument and the seven-case edge masks. The [axiom receipt](certificates/finite.log) lists theorem dependencies, with only standard Lean axioms and no proof holes. [Native Obelisk](Toggle.obl) checks 33 judgments and their 33 individually reversed controls. [Exact checks](checks.py) use symbolic radicals, rational comparisons and six real feasibility decisions. [Results](certificates/exact.log) · [Full replay](certificates/replay.log). These controls do not formalize compact group representation theory, real algebraic elimination or the full analytic converse.

The [price plate](figures/01-price.png), [threshold geometry](figures/04-boundary.png) and [mobile view](figures/06-operate.png) complement the interactive atlas. [Browser replay](render.py) checks 20,040 prices or shortcut intervals, all 1,792 signed outcomes and five viewport widths. Numerical spectrum bars are display aids. The acceptance tests are exact. [Browser receipt](certificates/render.log).

From the archive root build the pinned engine as described in its README, set B to the executable, and run

~~~sh
bash new/integration/report-10/verify.sh --render
~~~

Omit --render to replay without a browser. The verification includes Reports 01–09. Report 10 adds z3-solver 5.5.0.0 to the earlier Python dependencies.
