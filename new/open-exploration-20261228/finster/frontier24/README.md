# 24 · A larger global ten-word interval and a different constrained slope

[Proof ledger](#proof-ledger) · [Offline interactive atlas](atlas/Frontier.html) · [Reproduction](Replay.md) · [Output](verification.log) · [Previous frontier](../closure23/README.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d8a09da123652825239d2fbed33156794d84911/new/open-exploration-20261228/finster/closure23)

**For the unrestricted independent population the uniform ten signed words W uniquely minimize up to common unitary throughout**
$$
 \boxed{\quad \frac3{25}\le\kappa\le\frac7{50}+\frac{2}{5\cdot2^{35}},\qquad
 \min(S+\kappa T)=\frac{1+9\kappa}{80}.\quad}
$$
The new endpoint gives $13/500$. Write $\lambda$ for the first multiplier at which W minimizes. The [attainment and coexistence theorem](../closure23/phase/README.md) makes the right endpoint of the following enclosure **strict**.
$$
 7/172\le\lambda<3/25 .
$$
This removes 5.93% of the previously open multiplier interval, measured from $7/172$ to $1/8-2^{-26}$. At $7/172$ the sixteen demicube sites D and W still both realize $47/2752$. Whether a cheaper population exists there is unresolved. We use the repaired upper theorem of [139](../contact22/transfer/README.md). The larger range proposed in [FOURTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md) has **not** passed a full directed audit.

## Two ways of changing the question

The supplied optimization takes independent samples from one Borel probability of Hermitian four by four matrices with at most two eigenvalues of each strict sign and integrable trace averaging one. For the four eigenvalue moduli of the product, S averages their sum of squares minus one quarter their squared sum. T averages the squared sum. See [152](primary/README.md) for the comparison to Finster's primary formulations, including the normalization, freedom to choose an operator measure, and the additional identity constraint. No spacetime, instrument, Hilbert geometry, action, budget or sampling schedule follows here from the binary comparison primitives.

**Vary the budget.** At $B_0=9/80$ the minimum of S under $T\le B_0$ remains $1/80$, uniquely at W. For slightly larger budgets the constrained optimum has right slope $-\sigma$, given exactly by an attained algebraic optimization over individual insertion sites. We obtain
$$
 1/36\le\sigma<7/222<7/172\le\lambda .
$$
Optimal populations spend the extra budget to first order through rare insertions at the maximizing sites, after alignment. The difference between the constrained value and the best multiplier bound grows as $(\lambda-\sigma)(B-B_0)+o(B-B_0)$ on the right. The coefficient exceeds $175/19092$. Thus the two slope experiments give different numbers even with all population constraints enforced.

**Vary the source.** The original [December 21 positive-mixture theorem](../../beal/Proof.md) gives exact finite conditional readings for all m using independent lengths at most $2m$, with $-\log_2 d(m)=(m+1)(m+2)/2+O(1)$. One such reading, deterministically mapped to matrices of any admissible traces, costs strictly more than $32/27$ in units where the crossing costs $47/50$. Repeated independent two-pair readings recover the unrestricted sign question in the limit **if an arbitrary table of matrices is supplied**. At depth h the compact minimum is approximated within $2.72(19/49)^h$. On the two fixed carriers the exact optimal assignment error has scale $49^{-h}$. The assignments, independent redraws, requested counts and enacted changes are distinct data. Shared-history predictions have a sharp stability bound. Fresh independent histories leave the marginal product price unchanged. These conclusions use the conditional and stationary hypotheses in [151](beal/README.md) and preserve the original selection-support problem.

## Proof ledger

| Report | Verified advance | Scope |
|---|---|---|
| [149](interval/README.md) and [149B](interval/Variance.md) | Exact Gram deductions, a new contact proof for the other end of an interpolation, 269,745 complete root pairs and a bound on radius variance, splitting and two angular moments | All probability laws. Computer-assisted, with written integration and equality proof. |
| [150](rank/README.md) | Sharp degree-five positivity test for positive contractions, two-sided covariance restriction, 7,765 accepted leaves | Every lower-crossing contender after trace weighting. More than $1-\sqrt{143/145}$ of weighted variance escapes every four-space, while effective rank is below $96/7$. |
| [151](beal/README.md) and [151B](beal/Single.md) | Exact selector coding, price stability, arithmetic threshold, single-output impossibility | Declared F18 experiment, native comparisons and specified decoders. |
| [152](primary/README.md) | All right secants, rare insertion characterization, [49-cone certificate](primary/Insertion.md) | Infinitesimal budgets. The exact value of the algebraic slope still needs evaluation. |
| [153](lower/README.md) | An inequality on the entire interval from 23/200 to 3/25 with an explicit quadratic correction on 5,671 of 269,745 pairs. Exactly 220 labels must be removed to erase the graph. | Sufficient test for arbitrary weighted laws. The unresolved direct inequalities remain listed. |
| [154](correction/README.md) | An exact self-pair defeats a restricted multiplier proof by over $34/10^6$ while the actual comparison has positive slack exceeding .033. A corrected bound works there. | Obstruction to one proof method. No cheaper population. |

The decisive change in 149 is to mix **exact polynomial kernels before comparison**. Only the local bounds come from interpolating verified endpoint inequalities. The global midpoint is certified independently of the unknown endpoint and ordinary floating margins. The shorter [signed frame argument](../geometry/README.md) identifies equality once the positive and upper comparisons meet. All quantities are in the specified units. The original 32-word evaluator checks actual finite judgments and their reversals. The analytic proof uses additional, explicitly declared mathematics.

[161 · Contacts](atlas/161.png) · [162 · Price](atlas/162.png) · [163 · Spectra](atlas/163.png) · [164 · Coverage](atlas/164.png) · [165 · Weighted covariance](atlas/165.png) · [166 · Budget](atlas/166.png) · [167 · Beal](atlas/167.png) · [168 · Stability](atlas/168.png)
