# Recovering the signed alignment from four-bit differences

**The unrestricted $1/e$ upper bound remains open.** I found no nonvanishing advantage. The new reduction recovers the leading scale from a subset of the balanced power that contributes exponentially little probability. There is also a small strict improvement in the general upper bound.

[Interactive figures](explore.html) · [Proof of the change of cut and upper bound](Proof.md) · [Four-bit theorem](Local.md) · [Lean](Probe.lean) · [Kernel audit](audit.txt)

[Research synthesis](Synthesis.md) · [Chronological dialogue](Dialogue.md) · [Turn index](Turns.tsv) · [Coverage and limitations](Coverage.md)

![Matched cuts, negative mass, entropy estimates and an incoming phase collision](overview.png)

## The reduction

On one odd component set $M=2^{r-1}$, $k=Mr$, $T=\sum_e\sigma_eP_e/(M\sqrt r)$, $B=\|T\|$ for a maximizing signing. Write $p_d,q_d,c_d$ for real Pauli coefficients of $T^{2k},T^{2M},T^{k+M}$ in the same endpoint coordinates. Keep the [previous retained set](../README.md) $\mathcal R$. The full matched trace is $P=\sum p_dq_d=\sum c_d^2$. The two stages of the proof are

$$
 \sum_{d\in\mathcal R}p_dq_d
 =\left(1+O(e^{-0.003M/r})\right)\sum_{d\in\mathcal R}c_d^2 ,
$$
$$
 \left(\frac{\sum_{d\in\mathcal R}p_dq_d}{p_0}\right)^{1/M}
 =\frac{2r}{k^2}\sum_{d\in\mathcal F}\sqrt{\pi(d)/\pi(0)}+O(1/r)
 =B^2+O(1/r),\qquad \pi(d)=c_d^2/P .
$$

First move the cut through the same word. The full trace is invariant. Excluded totals are small uniformly in the cut by pressure and one-sided return counting. This is an aggregate comparison. Then let $\mathcal F$ consist of masks of two edges with neither cross incidence present. They have exactly two site bits and two center bits. Those masks and the identity eventually all lie **outside** $\mathcal R$. Their ratios to the identity give the absolute two-edge correlations in the balanced power state. Sparse conditioning makes the cost of the wrong signs $O(1/r)$ at this scale. In particular, counting only the probability mass of the discarded region would miss what its entries reveal. See [Local.md](Local.md) for the proof and the sampling-cost distinction.

For any signing the new response-entropy argument gives $B<1.64847$ on odd components. It improves the prior asymptotic bound of approximately $1.64872127$. The key inequality is $2\log\mu+\mathbb E w\log w\le e/\mu^2$ for normalized absolute edge responses $w$ with scaled mean $\mu$ before normalization. A smooth function of the signed cube adjacency imposes the opposite entropy constraint. Combining the two excludes the high endpoint. The squared asymptotic interval left by these results is $[1/e,2.7174533409]$. A persistent excess also forces the balanced distribution to escape small families of differences on every almost complete compatible list, by [Proof §5](Proof.md).

## Numerical and formal checks

Each entry in this table is a fraction of the full matched trace, in percent. The computation uses all 65,536 dimensions at $r=5$ with flat signs. Negative mass is the absolute sum of negative retained terms before grouping. Here both masks must be nonzero.

| Cut | Retained signed share | Negative mass |
|---|---:|---:|
| 96 + 96 | 90.845556% | 0 |
| 128 + 64 | 90.576692% | 0.161532% |
| 160 + 32 | 89.510018% | 0.995765% |

The displayed numbers are rounded point estimates. The fixed-point error radii are below $2\cdot10^{-8}$ in fractional units before display rounding. The final cut matches the earlier data byte for byte. [Regrouping](regroup.txt) · [Error derivation](../Certificate.md) · [Four-bit computation](shadow.txt) · [Exact three-direction cases](cases.txt) · [Scalar comparison](scalar.txt) · [Plot checks](visual.txt)

The [21 Lean declarations](probe.txt) verify the finite inequalities, cancellation and recovery implications, including the finite entropy contradiction under explicit sweep and witness bounds, and the conversion of local ratio budgets to an error estimate. The matrix identities, matching sweep, analytic witness construction, combinatorial counts, pressure inputs and asymptotic limits are written mathematics. The rational polynomial tests are separate. There is no end-to-end Lean theorem proving the unrestricted constant.

Run `bash verify.sh` here for the Obelisk replay, three-direction fixtures, rational certificates, single-file Lean 4.36.0 and plot checks. `bash verify.sh full` also regenerates the more expensive five-direction data. The scripts use the existing read-only source tree, compiled dependencies, Python with NumPy and SciPy, Node and macOS sips. The archive search is separate because live histories change. The interactive viewer is self-contained. Its controls were exercised with a mock canvas and the overview was inspected as a PNG. No build was run.

## 1. What the record forced

The relevant target for the collision is the vector of retained signed responses to every allowed continuation. For the matched return, equality of the full trace across cuts is exact. The near equality of retained totals needs the excluded-set estimates. The identity-normalized four-bit statistic needs a common power state and the maximizing condition for its upper bound. These are distinct claims.

## 2. What it did NOT force

On the flat three-direction 24 + 8 cut, the incoming gauges 0 and 15 have the same magnitudes and spectrum. With continuation 0 the retained shares are respectively $14809316101532872648276574208/25664976211498397350987038720$ and $-4250508090270927286626680832/25664976211498397350987038720$. The full switched trace stays nonnegative. The switched example does not improve the matched norm. The earlier public-record instrument, abstract Gram relaxation and physical cube are different models. Even a classical independent-site majority control reaches $\sqrt{2/\pi}$ for the relaxed cross tests. This gives no physical advantage.

## 3. Exact minimum repair

There are 64 distinct response vectors on that flat orbit. Six binary answers are necessary. The signs of incoming coefficients at decimal mask pairs $(3,3),(3,12),(3,15),(5,5),(5,15),(9,6)$ suffice. The [native tests](cases.py) use core finite, local recovery and analyze, and compare local quantum probabilities with the six Pauli effects. This counts exact expectation signs on that orbit. It gives no six-shot measurement guarantee or universal six-bit solution. The five-direction calculation makes no global optimality claim.

## 4. Next foundational reduction

Prove or refute the bound $J\le1/e+o(1)$ in [Local.md](Local.md) for the **same** balanced power. The signed deficit on those isolated pairs already vanishes, so the issue is the size of the absolute responses. The next useful constraint must see common Pauli products beyond the edge cross tests. One concrete target is the joint consistency of the three pairings of four edge operators, including the signs from reordering them, while enforcing the spread theorem for that very power. The current results neither bound this remaining term sharply nor produce a violating family.
