# 08 · Stress test of the paired interval benchmark

This chapter keeps the [ten vertices and the hidden side](../report-07/01-crossover.md) exactly. Independent letter unitaries, one actual preparation, no exit side input, no released outcomes, no public clock and one common terminal decoder. $A=|0\rangle$, $B=|+\rangle$. The exponent in [Report 07](../report-07/08-rate.md) is a benchmark for this one contract.

## Theorem 8 · A localized inequality without a spectral tail

Use the normalizations of [07 §09](../report-07/09-converse.md). For positive contractions $P,Q,P'$ suppose both $P,Q$ dominate $\beta V^*P' V$, with **one** unitary $V$ and $0<\beta\le1$. Set $S=(P+Q)/2$, $f_{a,u}(x)=(\min(x,u)-a)_+$, $[f:P]=\sum_i f(-\ln\lambda_i(P))$, with zero eigenvalues contributing at infinity. Write $N_{P'}(v)$ for the count with $-\ln\lambda_i(P')\ge v$. Then for $0\le a,b\le u$,
$$
 [f_{a,u}:P']+[f_{b,u}:S]\ \ge\
 [f_{a,u}:Q]+[f_{a+b,u}:P]
 -\ln(18/\beta)\,N_{P'}(a-\ln(2/\beta)).
$$
Unlike the soft determinant estimate, this has zero additive charge for every direction below the shifted log cutoff. The estimate is finite, independent of horizon and valid at singular inputs.

**Proof.** Floor $P,Q$ spectrally at $e^{-u}$ giving $P_c,Q_c$. Put $X=(e^{-u}I+\beta V^*P'V)/2$, $z=e^{-a}$, $H=zX^{-1}$, $A_0=zP_c^{-1}$ and $B_0=zQ_c^{-1}$. Both $A_0,B_0$ lie below $H$. For a positive matrix $Y$ write $Y^\vee$ for its spectral maximum with the identity. Define
$$
 B_1=B_0^\vee,\qquad C=B_1^{-1/2}A_0 B_1^{-1/2},\qquad
 M=B_1^{1/2} C^\vee B_1^{1/2}.
$$
This is not a lattice maximum of two noncommuting operators. Since $B_1^{-1}\ge Q_c$, the matrix
$$
 I+zP_c^{-1/2}B_1^{-1}P_c^{-1/2}
 \ \ge\ 2zP_c^{-1/2} S P_c^{-1/2}.
$$
The eigenvalues of its left side are those of $I+C$. Put $Y=P_c+zB_1^{-1}$. Its ordered eigenvalues are at least both those of $P_c$ and those of $2zS$. To use this observation **without pairing eigenvectors**, take the ordered log differences $d_i=\ln\lambda_i(Y)-\ln\lambda_i(P_c)$ in increasing eigenvalue order. For every subset $I_0$ of $k$ indices,
$$
 \sum_{i\in I_0}d_i\le\sum_{j=1}^k\ln(1+\lambda_j^\downarrow(C)).
$$
To see this, set $Z=\ln(P_c^{-1/2}Y P_c^{-1/2})$ and follow $P_c^{1/2}e^{tZ}P_c^{1/2}$, $0\le t\le1$. The ordered log eigenvalues are Lipschitz on this compact positive path, by the eigenvalue perturbation bound. At differentiability points choose orthonormal eigenvectors diagonalizing the restricted derivative in multiple eigenspaces. If $G=e^{tZ/2}P_c^{1/2}$, the derivative of each log eigenvalue is the Rayleigh quotient of $Z$ on the corresponding normalized $Gv$. These vectors are orthonormal because $G^*G$ is the path matrix. The variational principle for sums of eigenvalues and integration give the claim.

Choose $I_0$ where $\ln(z\lambda_i(S)/\lambda_i(P_c))>0$ with increasing ordering on both sides. Since $\ln(1+x)-\ln2\le\ln\max(1,x)$,
$$
 \sum_i(\min(x_i(P),u)-a-x_i(S))_+
 \le \ln\det C^\vee .
$$
Adding $[f_{b,u}:S]$ covers the extra interval at $a+b$ by the scalar inequality in 07. Also $\ln\det B_1=[f_{a,u}:Q]$. Their two determinant payments add to $\ln\det M$.

It remains to bound that determinant. We have $I\le M\le B_1+A_0\le I+2H$. Let $m$ count eigenvalues of $H$ strictly above one. The rank of $B_1-I$ is at most $m$. The rank of $C^\vee-I$ is also at most $m$, by inertia of $A_0-B_1\le H-I$. Thus $M-I$ has rank at most $2m$. Comparing the largest $2m$ eigenvalues (or all if fewer),
$$
 \ln\det M\le \ln\det H^\vee+2m\ln3
 \le [f_{a,u}:P']+m\ln(18/\beta).
$$
The last step uses $X\ge e^{-u}I/2$ and $X\ge\beta V^*P'V/2$. It also gives the stated count bound. This proves the result.

### Attempts to break the argument

* The common reset pullback is essential. Take $P,Q$ interchanged diagonals $(s,1),(1,s)$, $P'=P$, individual conjugacies and $\beta=1$. At $a=b=0,u=-\ln s$ the two averages contribute bounded volume, whereas the extra source costs $u$. One may take $s$ arbitrarily small. Distinct command maps selected by predecessor would invalidate this converse.
* Replacing the common terminal channel by a decoder told which bank was demanded removes the gate angle estimate. A one-point device would then answer both demands given the extra bit. In the actual proof, common dilation bounds absolute overlap on the two low spaces by $1/\sqrt2+O(e^{-x/2})$. Once this is below $3/4$ the concatenation has minimum singular value at least $1/2$. A fixed gate maps the two spaces injectively on their sum. This argument uses only the complementary legal positions.
* The smooth minimum needs its **derivative** estimate. The factor $e^{g(\sigma(v))}$ increases with $v$ and cannot simply be moved inside an integral as an upper bound. Differentiating in time before integrating, as in 07 §09, is valid since $|\partial_n\sigma|\le2\|g\|_\infty\sigma/k$. At fixed mesh the height argument is uniform even as $\sigma\to0$ by $\mathrm{Var}(s)\le K\sigma$. The two density ratios use bounded log displacements only for fixed $K$. Taking $K\to\infty$ first remains unsupported.
* In the slot upper bound the input pair can enter a **less** separated slot because the excess separation remains on charged orthogonal side directions. Discarding those directions would not be an isometry. A single exit remains side independent, and the distance estimate compares whole word images, not counterfactual measurement outcomes.

I find no failure of the fixed-rate proof under these tests. The new bound substitutes directly in the height argument. Its shift is constant, so the bound by the supremum density over $v\le x+T$ used there still suffices for large $T$. This is not an extension of that limit exchange to small $L$.

## A smaller low-precision upper bound

Let $L=\ln(1/\varepsilon)$, $1\le L\le\sqrt T$. Uniformly in this range,
$$
 \ln D_Q=O\!\left(\sqrt{T\ln(2+L)}\right).
$$
This replaces the $\ln T$ inside the square root by $\ln(2+L)$, for example $\ln\ln T$ at inverse-polynomial error.

Set $K=\lceil C\sqrt{T\ln(2+L)}\rceil$ and $m=\lceil L\rceil$. For sufficiently large $T$ sample a uniform subset of $q=\lceil 32Tm/K\rceil$ position dates (cap at $T$). In a fixed word with $K$ gates the preceding dates are distinct. The probability of fewer than $m$ hits is at most $e^{-3m}$ by the hypergeometric lower tail, or zero at the cap. Keep a bank log until the $m$th hit or $K$th gate. On a sampled position write use the pending qubit of [06 §02](../report-06/02-coherence.md) with $z=(1-2^{-1/(2m)})/2\le1/m$. On a gate collect the sampled qubit before writing the next position. All $m$ collected qubits then have overlap $1/\sqrt2$ between legal sides. A single terminal isometry can produce the two desired rays. Fewer than $K$ gates need no hit guarantee because the bank log still answers. Freeze with failure only at $K$ misses of the **threshold**, meaning $K$ gates with fewer than $m$ hits. No dates of ordinary gates are recorded.

For unused sampled probes the excitation count is stochastically bounded by $\mathrm{Bin}(q,z)$ on every fixed word, since the assignments of dates to used and unused roles are fixed by that word and the plan. Retain a sparse subset of at most $w=\lceil 16(q/m+m)\rceil$ excitations, freezing all overflow amplitude in separate dated sectors as in 06. The probability beyond $w$ is at most $e^{-3m}$ by $(\mathrm e qz/w)^w$, or zero when $w\ge q$. No measurement takes place. Collection count and pending status plus a flag and freeze time make each routing invertible for the supplied letter and clock. In particular a sampled predecessor always routes to the collection on a gate and to its own dated tape cell otherwise. A block-diagonal final channel ignores coherences between overflow and successful sectors. The tape costs $O(w\ln(2+q/w))$ bits, which by itself could overspend when $m>T/K$. In that regime use instead the $O(\sqrt{T\ln T})$ upper bound in 07 §02, because $m>T/K$ implies $\ln(2+L)=\Omega(\ln T)$. In the remaining range $w=O(T/K)$ and $q/w=O(m)$. Sample indices are hardwired by plan. A list of $O((T+1)e^{2L})$ plans suffices by Hoeffding and a union bound with slack $\varepsilon/2$, costing $O(L+\ln T)$ bits. Since $2e^{-3m}\le\varepsilon/2$, the total error fits. The bits for bank, tape, collection, seed and clocks satisfy the displayed bound. The initial preparation can be pure.

The lower bound for schedules eventually bounded below the midpoint by a fixed margin remains $\Omega(\sqrt T)$ from the paired Hellinger proof. This narrows the low-precision logarithmic gap without closing it for general vanishing error.
