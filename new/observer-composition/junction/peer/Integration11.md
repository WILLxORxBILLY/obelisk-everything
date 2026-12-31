# Integration 11 · The quantum toggle staircase

[Interactive atlas](index.html) · [Calculator by saving](bands.py) · [Certificate at nine cases](certificates/path.json) · [Full replay](certificates/replay.log) · [Report 10](../report-10/README.md)

**The four-center path needs fourteen dimensions at equality.** At nine cases the price jumps from 14 to 15 as the squared bias $p=\beta^2$ passes
$$
 0.641439361502515499741806 < B^2 < 0.641439361502515499741807 .
$$
The exact value is specified by an isolating interval and a degree-20 polynomial in the bias. Its Galois group is $S_{20}$. A universal breakpoint formula in rational numbers and radicals is impossible. A closed formula for the dimension using integer polynomial **signs** does exist.

For every $n$ and $1/2<p\le1$, the answer is
$$
 D_Q(n,\beta)=2n-\sum_{k=1}^{\lfloor(n-1)/2\rfloor} A_k .
$$
To read a step, divide $n-1$ by $k$. Write $n=(r-1)k+j$, $1\le j\le k$. The step for saving $k$ dimensions lies in a single degree band. Its endpoint lies between $1-k/n$ and $1-1/r$, reaching the latter **exactly when $2j\ge k$**. [Chapter 04](04-bands.md) specifies $A_k$ directly at the input by finite sums, products and signs, including the difficult interval between these bounds. Each diagram uses at most $3k-2$ combined rows and columns before taking polynomial signs. This is a bound on the test, not a discount on the working device. For $0<p\le1/2$ the price remains $2\lceil n/2\rceil$.

## Experiment and proof dependencies

The case and bit are loaded once. The binary command table has independent rows over the binary field. All finite words are legal. One fixed unitary per command and one common final binary read must achieve bias at least $\beta=1-2e$ on every case, initial bit and word. The lower bound allows arbitrary mixed preparations and noncommuting unitaries. No classical selector, intervening answer, side information, refresh or external program memory is free. Computing the preparation from an incoming history is a separate access question. See the [original contract](../report-09/05-toggle.md).

Following the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/algorithm-20261223/ALGORITHM.md), first retain the relative sign forced after every continuation. Test its simultaneous realization in one observable. Cut the middle link and derive a reflection from the inequalities on both sides. Restore the deleted coordinates before pricing the result. The reverse implication must work on the same loaded state for every subsequent word. No language primitive or historical access rule changes.

~~~text
09 · all legal continuations
        ↓
10 · character blocks → forest → private compression
        ├──→ 11.1 · reflection → four-center contact → S20 obstruction
        │                └──→ 11.3 · order-ten test at all degrees
        └──→ 11.2 · quartic residuals → finite determinant signs
                         └──→ 11.4 · one band per saving
                                         └──→ 11.5 · limiting Gram geometry
~~~

| Chapter | Result |
|---|---|
| [01 · Nine cases](01-path.md) | Explicit attaining matrix and phase rule, matching global converse, impossibility by radicals |
| [02 · Direct formula](02-staircase.md) | Two finite signatures for each dimension. No recursion, continuous optimization or implicit choice of roots |
| [03 · Four savings](03-use.md) | Four order-ten signatures at any hub degree, with independent Sturm checks and a cubic limit |
| [04 · One band per saving](04-bands.md) | Equivalent closed staircase with expression size bounded independently of $n$ at fixed saving |
| [05 · Limiting geometry](05-limit.md) | Bank projections of edge differences, strict obstruction and constructive second-order precision law |

## Reading the evidence

The theorems have written proofs. The [algebraic discovery](discover.py) regenerates two discriminants and linear subresultants. The [exact verifier](path.py) uses rational Bernstein inequalities and modular factor degrees with [field coordinates](certificates/coords.json). The separate [numerical companion](witness.py) evaluates 9,216 signed expectations and checks the reflection at 90-digit precision. Its small residuals are a check on transcription. The field calculation proves attainment.

[Sign checks](signs.py) evaluate the determinant formula on reduced orders 5 and 25 including a repeated root and a continuum. The unreduced determinant bound is extremely large. It is not evaluated at nine cases. The [four-saving test](four.py) and [interval audit](audit.py) check the exact endpoints at 15 degrees through 1,000, including the two adjacent rational inputs surrounding $B^2$. [Band checks](bandcheck.py) cover 396,967 combinatorial templates through six savings, 3,772 dimension comparisons, all steps through ten cases, and a factored construction on 300,000,001 cases. Template counts check the size and edge identities, not feasibility of every template.

[Lean](FourPath.lean) verifies 18 supporting results, including arbitrary-word sign transport, step counting, dimension bounds, the limit weight implication and the saturation arithmetic. [Native Obelisk](FourPath.obl) verifies the Boolean comparisons with 41 judgments and 41 individual negative controls. [Axiom and reversal log](certificates/finite.log). Neither checker formalizes the entire spectral, Galois or real algebraic proof.

Use Python 3 with the dependencies listed in the replay archive. The arguments are the case count and rational **squared bias**.

~~~sh
python3 -B bands.py 9 16/25
python3 -B bands.py 9 64144/100000
python3 -B bands.py 9 16/25 --save 4
~~~

The results are 14, 15 and True. For speed the calculator uses the small analytic rules, then compressed real equations in Z3 where necessary. [The component calculator](price.py) is a second implementation extending Report 10. Both use [four.py](four.py). Solver time can be prohibitive. Unknown results are never converted to negative judgments. The general sign expression is independent of the solver.

After building the pinned engine and setting B as described in the archive README, run the following from the archive root.

~~~sh
bash new/integration/report-11/verify.sh --render
~~~

This replays Reports 01–11. Omit --render to skip Chromium. The [browser check](render.py) tests 1,001 grid inputs, exact contacts, all parity classes, the 30 interval endpoints, both bank views, 78 residue tiles and five viewport widths. [Browser log](certificates/render.log).

[Staircase](figures/01-stair.png) · [Working device](figures/02-device.png) · [Lower endpoint](figures/03-banks.png) · [Signature](figures/04-signature.png) · [Upper endpoint](figures/05-banks.png) · [Mobile](figures/06-stair.png) · [Limit](figures/07-residue.png) · [Finite construction](figures/08-residue.png)
