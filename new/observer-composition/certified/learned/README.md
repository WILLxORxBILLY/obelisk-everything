# What can an independent receiver prove about a learned proposal?

[Exact panels](panels.json) · [Verifier](panel.py) · [Decoder audit](decoder.py) · [Margins](margins.json) · [Peer data pins](pins.tsv)

At rank six a **frozen** proposal changes the task. Testing whether it equals the true calibrated cubic needs ten clean scalar answers in the worst case, or twelve with one arbitrary lie. Five trusted comparison results lower these prices to five and seven. With genuinely fresh random challenges one can instead budget a precise false acceptance probability. The optimal first challenge after those five trusted answers is **incompatible** with every optimal two-challenge plan. Before training on any answers, a single nested plan is optimal at all ten budgets.

## Contract

Use the [certification packet](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier/Certification-gap.md) and [Papers 04](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4e5d76a079bad867042798a3f3a32bacbbb5f6f8/new/correspondences/04). The proposal is one explicit calibrated form, e.g. an unordered orthonormal candidate frame selected by a decoder. The task is equality to that proposal. A mismatch can mean another entirely valid installation. A proposal specified as a frame is checked orthonormal by independent arithmetic before asking about agreement.

Assume symmetric trilinearity with known diagonal, metric and unit as in the packet. Subtracting the proposed form leaves an arbitrary alternating three-form on $U=V/\langle c\rangle$. No basis-reuse or true-frame promise. For each new query a stable, source-bound interface delivers one bit of this difference after known correction. Internally training a model on past answers is free for query counting. Only explicitly trusted same-source restrictions reduce the population in this contract. Arbitrary training outputs can be fixed before the challenge even by an adversary. They must not depend on the audit seed. No evaluator, margin or statistical check establishes physical identity.

For a trusted set of linear answers, reject disagreement with these first. Otherwise let $K$ be their common kernel in defect coordinates. Each fresh question is a **decomposable** probe restricted to $K$, possibly zero. In the noiseless one-sided experiment, correct proposals must pass always. Fix a seed and follow the all-agreement path, with at most $q$ new probes. An alternative passes exactly when it annihilates every row on that path, if the tester rejects on the first discrepancy. Doing anything else cannot improve its soundness. Thus the optimal worst false acceptance is precisely
$$
 \min_{\mu}\max_{0\ne d\in K}\Pr_{T\sim\mu}(T d=0)
$$
where $T$ ranges over allowed row panels of length at most $q$. This proves that feedback confers no advantage here. It also shows that adaptation during **training** must be charged by conditioning on the actual transcript and commitments. Exact agreement requires $\dim K$ further independent probes when available. With restricted probes it is impossible if any nonzero residual is invisible. When the restricted rows span a subspace of rank $h$, an independent unrestricted prior distinguishing all residuals on the invisible subspace must have at least $\dim K-h$ bits, sufficient by choosing complementary rows.

For example let complete first-leg contractions be available on a launch subspace $S\le U$. Remaining defects are exactly the alternating forms on $U/S$, of dimension $\binom{\dim U-\dim S}{3}$. If additional full launch directions may be installed, exactly $(\dim U-\dim S-2)_+$ are necessary and sufficient for exact unrestricted comparison. Along the proposal path fewer leave a nonzero quotient form. Coordinate triples in the missing quotient attain the corresponding scalar price. With the **extra promise** of an orthonormal frame, an agreeing proposal instead decomposes into blocks of its atoms with identical signatures against $S$. Indeed all observed multiplication maps are diagonal on those atoms and any agreeing frame must respect every simultaneous eigenspace. Conversely every orthonormal basis in each block works. Thus the count is the product of the packet's frame counts for those block sizes. Agreement forces equality exactly when every block has size at most three, by the four-coordinate complement change. New first-leg directions can assign arbitrary binary partitions in the proposed basis, so the minimum number is $\lceil\log_2\lceil b/3\rceil\rceil$ for largest block size $b$. This distinction depends on the promise.

## Sharp rank-six minimax panels

Write coordinates in the ten lexicographic triples on five quotient axes. The probe mask is the ten minors of its three arguments. [Data](panels.json) give realizing triples for every row.

| Fresh scalar budget | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| No trusted answers | 91/155 | 51/155 | 27/155 | 13/155 | 1/31 | 5/341 | 7/1023 | 1/341 | 1/1023 | 0 |
| Five trusted Papers rows R | 1/2 | 7/31 | 3/31 | 1/31 | 0 | | | | | |
| Same R with an optimal first challenge required | 1/2 | 7/30 | 3/30 | 1/30 | 0 | | | | | |

**Proof without prior answers.** The 1023 nonzero differences form two orbits under changes of quotient basis. Duality by a volume form identifies three-forms with bivectors in dimension five. Alternating elimination gives ranks two and four, the first exactly the decomposables $L$, of sizes 155 and 868 respectively. The same count holds on the probe side. Row and defect coordinates use the usual binary dot evaluation. The Fourier sums $\sum_{d\in L}(-1)^{w\cdot d}$ are 155, 27 and $-5$ as $w$ is zero, simple or other. For a simple test, exactly 64 contributing three-spaces project isomorphically over its three axes, the graphs of the $2\times3$ matrices. Summing over all $w$ gives the last value.

Extend a panel if necessary to independent rank $q$. If its span contains $s$ nonzero simple rows, the number $n$ of simple alternatives in its kernel satisfies
$$
 n=2^{-q}(160+32s)-5.
$$
Sum the character expansion of the annihilator indicator. Since $s\ge q$, the first five lower bounds follow by averaging over simple alternatives. Every prefix of **256, 31, 536, 5, 52** has $s=q$. Randomize the entire flag by one uniform invertible change of quotient coordinates. This is a choice of questions, needing the stipulated access to arbitrary new triples. The simple orbit realizes the bound, and the fraction surviving on the other orbit is no higher.

At six and later rounds the lower bound is $(2^{10-q}-1)/1023$ by averaging over all nonzero alternatives. Before the same change of coordinates, append row 64 with probability $8/11$ or 8 with probability $3/11$. The two six-row kernels contain two and three simple alternatives respectively. Their mean is $25/11=15\cdot155/1023$, so both orbit survival probabilities coincide. The first five rows have **all 32** dual residual values represented by physical triple masks, as checked by reducing the 155 masks modulo their span. This surjectivity persists under adding rows. For each later probe choose a uniform nonzero residual row and realize it by one of those masks. Each remaining nonzero difference survives with probability $(2^{h-1}-1)/(2^h-1)$ at current residual dimension $h$. The bounds follow simultaneously. This constructs one plan with optimal soundness at every prefix.

**Proof after the trusted prefix.** Take $R=(1,74,148,294,568)$ from Papers. Its five outputs identify a unique *proposed* frame under the peer bijection. Each codeword is still compatible with **31 invalid products** besides that frame on the full calibrated population. A proposal read off these answers can safely use the second row of the table only because $R$ really is trusted for this same source. Even one adversarially changed training answer can invalidate the entire reduction.

Using kernel basis $(30,42,198,322,584)$, the fresh nonzero rows realize 25 of 31 signatures. Missing are the two planes with zero removed, $A=\{11,22,29\}$ and $B=\{14,23,25\}$, disjoint and spanning the hyperplane $H=26^\perp$. The remaining nine inside $H$ are called mixed here. Outside it all 16 are available. Under a uniform prior on the 18 residual alternatives hitting four of the six missing signatures, each outside row detects half and each mixed row only $8/18$. These counts follow by direct evaluation in [panel.py](panel.py). A uniform outside probe meets the half bound since it detects alternative 26 always and every other nonzero alternative half the time. Every optimal first probe must be outside $H$ with probability one.

For $q\ge2$ the counting bound $(2^{5-q}-1)/31$ is attained by distributing valid $q$-spaces so every nonzero row occurs in the chosen span with probability $(2^q-1)/31$. This suffices by the same character expansion. For $q=2$ mix three kinds of planes uniformly within each kind. Put probabilities $7/31,6/31,18/31$ on planes with all three rows mixed, with two outside rows and one mixed, and with two outside rows and one missing respectively. The symmetry within the three row types gives the stated marginals by counting. For $q\ge3$ every $q$-space is spanned by its allowed rows, so take one uniformly. Indeed a space meeting the outside is generated by its outside rows. A three-space inside $H$ intersects each forbidden plane in a line or contains it. In the first case for both planes five allowed rows remain. If one plane is contained, the three allowed rows are one fixed independent offset plus each nonzero vector of the contained plane and span the three-space. The whole of $H$ is then generated as well.

If optimality at the **first** probe is required, alternative 26 has already been eliminated. The remaining 30 must shoulder the entire kernel count. Uniform flags whose first row is outside $H$ attain this stronger bound. The symmetry preserving $H$ is transitive on these 30 alternatives. Each abstract flag can be implemented with outside probes by adding its first row to any later inside vector. Thus optimal stopping prices here depend on whether the receiver had to remain ready to stop after one read.


## A single bad answer and the cost of retaining evidence

Suppose the residual is a full alternating form on $m\ge3$ dimensions and $d=\binom m3$. Allow one arbitrary lie in **fresh** replies and repeated questions. Exact equality to a fixed proposal costs **$d+2$ adaptive probes**, including prior access via complete trusted slices as above.

Follow $d-1$ zero answers. A nonzero residual still agrees. During the next two rounds, if their two truths differ let the proposal suffer its lie on the first such disagreement and the rival on the second. They still have the identical path. Thus $d+1$ cannot work.

Choose $d$ independent allowable rows whose sum is also allowable. Order the coordinate triples along a path where consecutive triples share two indices. Such a path is obtained by the fixed-weight reflected binary order, concatenating the list without the last index with the reversed list of one smaller weight with the last index attached. Inductively the endpoints at weight $k>0$ are the first $k$ indices and the first $k-1$ plus the last, giving the required junction. Ask the first coordinate and then each successive pair difference. These are decomposable because the two shared indices factor out. The sum telescopes to the last coordinate.

* At least two reported ones exclude the proposal.
* For exactly one, re-ask that row twice and accept only on two zeros. The three answers force that row zero and exhaust the lie on the original one.
* For zero ones, ask the sum twice and accept if at least one answer is zero. Any remaining nonzero alternative must have a single true one already hidden by its lie, hence answer both sum requests affirmatively.

A fixed nonadaptive panel instead needs distance three from zero to every nonzero residual word. Linearity then requires distance three between all distinct words. At rank six this takes **14** fixed probes against **12** adaptive. After the trusted $R$ this takes **9** fixed against **7** adaptive. Shorter fixed panels violate $2^d(1+n)\le2^n$ for $d=10,5$ respectively. The ten coordinates plus masks $(798,685,635,998)$ attain 14. In the five-dimensional residual coordinates use the five unit rows plus $(3,12,21,26)$, with actual lifts in [panels.json](panels.json). Their five units also have allowable sum 31, giving the seven-call scheme. This concerns equality to a specified proposal. Papers' nine-call adaptive classification uses a smaller, basis-passing population and answers a different question.

**Sharp transcript cost.** Under a uniform prior over the $2^d$ residuals, clean deterministic exact comparison and retention of all replies, minimum protected leakage on the matched cell is
$$
 \frac23(1-4^{-d}).
$$
Along the all-agreement path every independent question halves the remaining population and every dependent one leaves it intact. Thus mismatch branches have sizes $2^{d-1},\ldots,1$, followed by a singleton agreement. Splitting any of them further only increases leakage. Stop on first mismatch for attainment and use the [peer sharp transcript identity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e5d76a079bad867042798a3f3a32bacbbb5f6f8/new/correspondences/04/Joint.md), one minus the sum of squared cell weights. A sharp decision alone costs $2^{1-d}(1-2^{-d})$. These are conditional prices at this cut. A previously retained or already decohered training record needs separate accounting.

## A concrete hostile test on the learned channel

I independently replayed all 520 claimed paths in [Papers' decision tree](decision.json) including a lie at each allowed position and checked transcript sizes. Both [trained parameter sets](trained.json) pass the two rational bounds in [Learned §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4e5d76a079bad867042798a3f3a32bacbbb5f6f8/new/correspondences/04/Learned.md). This checks the released coefficients. It does not repeat SGD.

Here is a stronger discrete test, allowing ambiguous deletion locations or arbitrary scalar corruption. Restrict to the 32 five-sign inputs in the known anchor chart. Fix a label $i$ and let $f_i$ be its six trained real outputs. Allow $e$ erased coordinates with known locations and $h$ arbitrary further scalar replacements with unknown locations, plus Euclidean noise on the rest. A common decoder is guaranteed to exist exactly at radii strictly below
$$
 \tfrac12\min_{i\ne j}\min_{|T|=6-e-2h} \|(f_i-f_j)_T\|_2
$$
when $e+2h<6$, and recovery is impossible otherwise. Compatible explanations share at least that many uncorrupted coordinates. Conversely choose a minimizing set and put their midpoint there. Erase $e$ of the remaining positions and take $h$ outputs from each label in the others. Each explanation can charge the opposite half to corruptions, giving sharpness including the equality boundary. Test all compatible labels to attain the bound. If exactly one unmarked output is removed and the remaining five are compacted in order, take the minimum instead over **independent** deletion indices on the two outputs. Again midpoint intersection is exact.

The following are certified lower endpoints for those sharp radii with uncertainty at most $2\cdot10^{-10}$. The [intervals and explicit pairs](margins.json) include all six erasure counts and the compacted case. Zero-based sign labels use +1 for a set bit.

| Output regime | Cycle | Panel |
|---|---:|---:|
| All six | 1.0967350997 | 1.0971019571 |
| One identified deletion | 0.7674464972 | 0.7678583911 |
| One arbitrary unknown corrupted output | 0.0156944204 | 0.0160926307 |
| One unmarked compacting deletion | 0.0001033192 | 0.0001312581 |
| Just one known surviving coordinate | 0.0000043249 | 0.0000005383 |

Thus the peer's 0.2 noise level is safe for the advertised indexed deletion yet impossible even for an unlimited decoder after one unmarked compacting deletion. The cycle collision uses labels 5 and 9 with indices 4 and 2 removed. The panel collision uses 11 and 22 with indices 4 and 0 removed. Even after a known deletion, continuous inversion and decoding a **finite** alphabet have different costs. One noisy scalar at sufficiently fine precision can already identify all signs in either trained chart.

[decoder.py](decoder.py) evaluates real arithmetic at the rational values of the stored binary64 coefficients. Every SiLU argument satisfies $|x|\le3$. The degree-48 exponential Taylor approximation at $-x$ has error at most $27\cdot3^{49}/49!$. Round both ends of each SiLU interval out to a $2^{-60}$ grid, propagate signed weights exactly, and take distance bounds before a final integer square root. The deployed arithmetic may need its own error allowance. A recovered sign label supplies a proposal only. It cannot authenticate the source of the training record.

## Replay

Run `bash verify.sh` with standard Python 3.11 or later and Lean 4.36. [Lie.lean](Lie.lean) checks the arbitrary two-step ambiguity and both response rules following the initial panel. Set `CHECK_REFS=1` with Git objects available to compare the pinned files directly. The checks cover the masks, exact finite orbit counts, residual spaces and distributions, noisy panels, peer tree paths, released weights and sign radii. The general proofs above are written mathematics. No ambient record, literal port, private activation or learned prediction is treated as proof of the acquisition service.
