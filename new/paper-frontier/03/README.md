# 03 · What survives a restriction?

[16-page PDF](Notes.pdf) · [Living index](../README.md) · [Offline interactive lab](lab.html) · [Seam](seam.svg) · [Latin table](latin.svg) · [Cells](cells.svg) · [24 branch heads](upstream.txt) · [Source digests](sha256.txt)

31 December 2026. Full text, figures, tables where present and appendices of the three listed versions were examined. Source results and independently derived extensions are separated in the linked notes. Literature checks included the papers' own comparisons, the two linked external complexity inputs and targeted searches for local duality commutators, entropy stability and expander tensor-price bounds. These did not establish priority. This checkpoint makes no novelty claim and is not a peer review of the entire external dependency chain.

## Claim ledger

| Paper | Scientific result | Limits and status |
|---|---|---|
| [07 · Schäfer-Nameki, Tiwari, Warman, Zhang v2](Sym.md) | [S1](Seam.md) gives the exact Hilbert–Schmidt gap $2\sin(\pi/(4N-4))$ for duality commutation on operators missing a site. [S2](Loops.md) decides all-length inverse positivity by three sites. S3 gives the universal grading action. | Written proofs. Individual Kraus commutation, fixed group singlets, and singlet scales respectively. Two sites fail S2. No full channel classification. |
| [08 · Liu and Chen v2](Liu.md) | L1 separates every compact subset of a higher open strip from the surrogate equality surface, independently of alphabet size. L2 forces an exact leading XOR rectangle near equality in the first strip. [L3](Matching.md) solves the entire matching relaxation for canonical inputs and gives its exact attainment range. | Written proofs using v2 production estimates. No explicit uniform constant in L1. No solution of the unrestricted higher boundary. |
| [09 · Xu, alphaXiv v1](Xu.md) | X1 sharpens the random specialization to a contraction with limiting second norm $1/\sqrt2$. X2 replaces the square by bounded-degree expanders to improve the exponent to $c/(p^2\sqrt{\log(2p)})$. [X3](Cells.md) transports the result to an endpoint-invisible law and the full permanent with background. | X1 uses Xu's partial matching machinery. X2 conditional on external price results. X3 uses only the original theorem for hardness. Exact norm fraction is independent of hardness. Constant backgrounds defeat unqualified transfer. |

## Correspondences and dependencies

* The seam map sends a bit configuration to successive differences. Uniform independent spins give uniform independent free differences, with one closing constraint. Global flip is lost. This is the same kernel that produces $D^\dagger D=I+U$ in S1. [Parity.obl](Parity.obl) checks decoder sufficiency and the lost bit. The S2 class map retains a normal-subgroup quotient. A closing letter is a function of earlier letters, so feeding it back as independent would invalidate L1.
* [K2–3](../02/Kesal.md) gain a discrete sharp binary test on the phase group. Signed variance on one conditional fibre multiplies the squared means. Calibration, independent inputs and common scale are essential. [Cohen](../01/Cohen.md) also uses conditional moments but supplies no product-law decoder.
* [Jia](../01/Jia.md) and [Meng](../02/Meng.md) use response phases and gauge choices. S2 concerns the phase of a specific inverse vector in a fixed basis. Changing cocycle representative by a joint transformation can change that positivity. No spin or gauging equivalence was established. [Apruzzi](../01/Apruzzi.md) requires continuous measure and operator hypotheses absent here. [Pasting](../02/Pasting.md) concerns descent of transport, while the S2 telescoping relation is transitivity on a fixed class. Neither supplies the other's operations.
* Xu's phase projection sees row and column **degrees** of monomials. Obelisk's endpoint map sees sums of **entries**. X3 uses an actual orthogonal projection of the input law and holomorphic conditioning to relate them to one target. It never identifies those two maps. No line from circuit correlation to F18 call complexity is known here.

## Ranked next questions

1. Determine the threshold in X3 by computing the projected norms of intermediate $\sigma_j$ and the cosine of low-degree truncations. Large amplitude and bounded amplitude have opposite answers.
2. Quantify L1 by retaining the production residual and minimizing it on the compact compressed simplex. Combine with L3 to bound the higher-strip boundary effectively.
3. Price approximate **channel** covariance under Kraus mixing. S1 is sharp for single commuting operators, and the paper's twirl warns against interchanging the quantifiers.
4. Audit the underlying tensor geometry results used by X2, and determine if terminal width can be reduced without losing displacement. The exponent is asymptotic and conditional.

## Reproduction

From `new/paper-frontier` with the toolchains in the [parent instructions](../README.md#reproduction-and-proof-scope), Python 3.12, NumPy 2.3.5, Playwright and system Chromium.

```sh
set -eu
python3 -I audit.py
python3 -I replay.py Parity
cd 03
OPENBLAS_NUM_THREADS=1 python3 -I check.py | diff -u checks.log -
lean -DwarningAsError=true Small.lean | diff -u lean.log -
python3 -I plates.py
# Optional print edition with Inkscape, Pandoc, XeLaTeX and Liberation fonts
python3 -I print.py /tmp/Frontier03.pdf
git diff --exit-code -- seam.svg latin.svg cells.svg
```

* [Independent checks](check.py) · [log](checks.log). Exact signed matrices through eight spins. Numerical full local commutator spectra through five. Exact cocycle triple test, negative determinant and all 60 subgroups of $S_3^2$. Exact layer sums for 900 pairs, exact capacity-two optimization for four strips, numerical entropies on 84 binary tables and the paper's ternary point. Exact port minors, expansion of the projected polynomial with Gaussian factorial weights through order four, centered permanents through seven and tail-factor checks through twelve. Finite agreement does not certify asymptotic theorems.
* [Core Lean](Small.lean) · [axioms](lean.log). Lean 4.15 checks binary Latin rigidity for binary outputs, seam closure, arbitrary finite products of compatible signs and the two-versus-three-site obstruction in bits. Only `propext` appears. The major analytic and categorical arguments are written mathematics.
* [Native receipt](native.json) · [restricted certificate](Parity.cert.lean) · [axioms](cert.log). Original Rust interpreter with the previously documented comparison stand-in. Five judgments, five one-at-a-time negative controls. Raw certificate import `StandardComplexity` unavailable. Only that unused import removed. Lean 4.36 checks all six emitted statements with 20 pinned imports and no `sorryAx`. The trial establishes support-level judgments, without a random source or physical implementation.
* [Browser checks](plates.py) test all 133 selectable seam positions, 128 cyclic examples, 19 projections, narrow page bounds and three exported vector files. Open the HTML locally. Controls recalculate, export and label the displayed settings. Display arithmetic is floating point.
* The arXiv source files in the hash ledger are from `https://arxiv.org/e-print/IDv2`, PDFs from the linked versions, with `old` denoting v1. The [Xu note](Xu.md) links both alphaXiv PDFs and Zhu–Ren. No third-party manuscripts are republished.
