# The positive sea as a derivative of an integer storage price

## 1. What is forced

The [return problem](RETURN.md) has an operational response that requires neither a choice of starting distribution nor a rule for marking open half words. We derive a dimensionless matrix on the **mathematical** orientation space of [III](../selection/CHARGE.md). Physical realization remains separate.

### Finite stationary experiment

Let $M$ be a symmetric nonnegative integer matrix of **distinguishable** one-step possibilities, including multiplicities. A finite device retains one of $c_X\ge1$ internal labels at current subset $X$. It must handle *every* internal label and legal block of $b$ transitions, and emit one of $Q$ symbols while keeping the new subset and a new internal label. The output and new record must determine the previous record and consumed labeled block. No access to older output. The table can be reused indefinitely. Only the emitted alphabet is minimized for now.

**Integer theorem.** For a nonempty transition system the exact minimum is
$$
 Q_b(M)=\left\lceil \rho(M)^b\right\rceil .
$$
For a specified internal allocation the exact test is $M^b c\le Qc$ entrywise. Count all arrivals at each destination. Ranking them into its $Q c_Y$ output slots proves sufficiency. Symmetry makes arrivals the indicated matrix product. Multiplication by a nonnegative leading eigenvector gives the lower bound.

For the upper bound write $D=M^b$. On each connected component of $D$ with radius below $Q$, $(QI-D)^{-1}\mathbf 1$ is positive by its geometric series. Clear denominators. At equality use a positive Perron vector. The eigenspace there has a rational basis because $D,Q$ are integral, so the vector can be scaled to positive integers. Isolated zero rows take one. This also handles even powers of a bipartite matrix. The least allocation in componentwise order at this price is obtained by starting at all ones and iterating $c\leftarrow\max(c,\lceil Dc/Q\rceil)$ coordinatewise. Monotonicity bounds every iterate by every feasible vector and proves termination. With a hard internal budget use this exact test at each candidate $Q$. If two emitted labels occupy one bit, a general block needs $\lceil\log_2 Q\rceil$ fixed bits, not $Q$ bits.

For explicit implementation store the subset plus $\lceil\log_2\max_X c_X\rceil$ bits and a codebook, or $\lceil\log_2\sum c_X\rceil$ bits for combined states. The number of legal input entries for a direct table is $\sum_Y (Dc)_Y$ and there are $Q\sum c_Y$ inverse slots, some unused. Each valid forward entry stores a destination and slot, each inverse entry an origin, prior label and a block index. Ranking and unranking can replace this table with counts and arithmetic. Inputs, block buffering, replication controls, installation and reverse access have separate costs. The optimum concerns a finite-state device with no a priori internal cap. The codebook need not itself use zero `change` nodes.

### A two-step price measurement

Use the pure hit matrix $A$ on **all** subsets. No stay is needed. Write
$$
 L=\csc(\pi/(2(n+1)))-1,\qquad
 \Delta=2\sin(\pi/(2(n+1))).
$$
By [the finite spectrum](../selection/VACUUM.md) the largest eigenvalue is $L$, simple with gap $\Delta$ to the next largest eigenvalue. It lives at half filling. Let $v$ be its nonnegative unit vector, zero off that sector. This is an ordinary matrix calculation after the combinatorial problem. No probability is used in defining the price.

Give each hit $N$ distinct realizations, then supply **one extra alternative** on each transition marked by the symmetric zero-one matrix $H$. A single edge and its reverse suffice for a local experiment. The extra mark is owed on inversion. Write $h=\|H\|_2$ for the operator norm. Measure only two integer alphabet sizes, and put
$$
 D_N(H)=\frac{Q_2(NA+H)-Q_2(NA)}{2NL}.
$$
For $N\Delta>2h$,
$$
\boxed{\quad
 |D_N(H)-v^T H v|
 \ \le\ \frac{h^2}{N\Delta-2h}+\frac{h^2+1}{2NL}.
\quad}
$$
The numerator is a difference of actual optima. The denominator can also be replaced by $2\sqrt{Q_2(NA)}$ with relative scale error at most $1/(2N^2L^2)$. A single-step alphabet difference generally cannot converge to this answer. Its values are integers, whereas on any one half-sector edge $0<2v_Xv_Y<1$. Thus two is the **least fixed block length** for this direct successive-copy difference experiment with a nonintegral limit. Other multi-sample procedures are outside this minimality claim.

*Proof.* Let $\mu=\rho(NA+H)=NL+\delta$. Nonnegativity, symmetry and the variational bound give $0\le v^THv\le\delta\le h$. On the orthogonal complement to $v$, the compressed matrix has largest eigenvalue at most $NL-N\Delta+h$. Solving the complementary eigenvector equation and substituting in the $v$ equation gives
$$
0\le\delta-v^THv
=\langle P H v,(\mu I-P(NA+H)P)^{-1}_{v^\perp}P H v\rangle
\le h^2/(N\Delta-2h)
$$
with $P=I-vv^T$. The leading vector has nonzero projection onto $v$ by the same gap bound. Expand $\mu^2-(NL)^2$. The square term costs at most $h^2/(2NL)$ and the difference of the two rounding errors less than $1/(2NL)$. This proves the estimate. It uses the gap on the **positive** side even though the unperturbed hit spectrum has two opposite extremes.

### What actually determines the state

For an existing undirected edge $e=\{X,Y\}$ let $H_e$ mark both directed versions. Define $d_e=\lim D_N(H_e)=2v_Xv_Y$. No new paths or diagonal marks are needed. Then
$$
 v_X^2=\frac{1}{2L}\sum_{e\ni X}d_e,\qquad \sum_e d_e=L .
$$
This follows by the eigenvector equation. Taking nonnegative square roots and outer products constructs the real rank-one matrix $vv^T$. More strongly, **if** the measured responses are required to be expectations of the corresponding exchanges in any normalized positive complex state $\sigma$, the only compatible state is $vv^T$. Indeed the sum is $\operatorname{Tr}(\sigma A)=L$. The gap forces unit mass on the top line. With summed absolute error at most $\epsilon$, the half trace distance is at most $\min(1,\sqrt{\epsilon/\Delta})$ by [IV](../closure/CALIBRATION.md). An instrument can group all edges of each addressed command into a single mark with $h=1$ since they form a matching. These $n-1$ grouped tests still sum to $L$. The finite bound then scales with $n-1$, without enumerating all edge readings. In particular $N/n^3\to\infty$ suffices for the resulting worst-case distance certificate, assuming the readings are matched to within summed error $o(\Delta)$ in addition to finite price error. This is a sufficient bound, with no asserted optimal exponent.

### Exactly how much freedom is left in one-step internal memory

For $M=NA$ and **one-step** emission take $Q=\lceil NL\rceil$. Restrict $A,v,c$ to the connected top sector only. If $Q=NL$, the slack $w=(QI-NA)c$ is nonnegative and orthogonal to the strictly positive $v$, hence zero. Every feasible allocation is proportional to $v$.

For $a=Q-NL>0$ put $G=(QI-NA)^{-1}$. Among all feasible positive integer allocations the largest tangent of the angle with $v$ is **exactly**
$$
 \max_j \frac{a\|(I-vv^T)G e_j\|_2}{v_j}
 \le \frac{a}{(a+N\Delta)\min_j v_j}.
$$
Indeed $G$ is strictly positive by the geometric series and connectivity. Every allocation is $G w$ with nonnegative slack. The tangent is the norm of the perpendicular projection divided by $v^Tc$. By the triangle inequality it is bounded by the worst single column ratio, since $v^TG e_j=v_j/a$. Each column is rational and can be scaled to a feasible integer allocation, proving sharpness. The upper bound follows by restricting the resolvent to $v^\perp$. Merely multiplying the capacity inequality by $c^T$ would give an upper bound on a Rayleigh quotient and could not establish closeness.

Thus at fixed size the internal capacities themselves approach the positive ray. The displayed estimate is not uniform in size. Arbitrary overprovision on lower sectors invalidates an all-sector assertion. The derivative theorem has no such restriction. For even blocks, unequal rescalings on the two bipartite components give another counterexample to inferring the positive ray directly from unrestricted allocations.

## 2. What is supplied

Each alternative is distinguishable and must be recovered. A price response is a property of a family of reversible coding tasks. It is neither a trajectory distribution nor an actual material's exchange expectation. Identifying the instrument with this response is a further testable physical premise. Interpreting the selected projection as a fermion sea also uses the signed difference representation. The real scalar response does not produce units of time, energy, area or a spacetime metric.

## 3. Minimum repair and countermodels

* If copies can merge, the extra label need never be emitted. If they are counted as distinct attempts including misses, the base matrix changes. A regular attempt graph has a uniform leading vector in each connected regular block.
* With a forced single internal label everywhere the price is the maximum column sum of $M^b$. At one step only maximum-degree sites govern it. With a fixed-bit readout of $Q_b$ the integer optimum can be hidden on large plateaus. Exact alphabets are essential to the stated difference test.
* The unmarked even-block score alone cannot choose between $v$ and its alternating-sign partner. The edge derivatives are positive in the active sector. Assigning the negative exchanges gives the same diagonal records and fails the response test.

## 4. Next irreducible reduction

Establish which ports actually require lossless emission, the available internal states, and whether physical exchange readings track these integer price responses. Only with those bridges can the prior continuum and modular limits be applied to a carrier.
