## 24.15 · Rank three is the first failure

**Small-rank theorem.** For any finite wait alphabet, if the scalar word Hankel matrix of $p$ has rank at most two and $\delta\le p(w)\le1-\delta$ for some $\delta>0$, there is a finite classical realization with the same noise bounds.

Use the minimal uncentered linear representation $p(w)=lM_w v$. Take the span of rows $p(u\,\cdot)$, shift by prepending a letter to the test, evaluate at empty. The orbit spans and suffix functionals separate. All products are bounded because their entries in these two bases of vectors and tests are determined by bounded word values. Their compact semigroup closure $S$ includes identity and satisfies $lWv\ge\delta$ throughout. In rank one powers and positivity force every multiplier to be one.

In rank two, first suppose every element has absolute determinant one. The closed convex hull of the orbit is invariant by inclusion. If it has interior, volume preservation makes each inclusion equality, so all maps fix its nonzero centroid. If it is a segment, its affine line avoids zero by spanning, and the linear functional equal to one there is invariant.

Otherwise powers of a determinant-contracting element have a singular limit $T$ in $S$. It cannot vanish. Write $T=u f$ of rank one. For every $W\in S$, the powers of $TW$ remain in $S$. Since $(TW)^k=(fWu)^{k-1} TW$, uniform positivity and boundedness require $fWu=1$. In particular $fu=1$. Either $Wu=u$ always or two such vectors span since all lie on $fx=1$. In the latter case $fV=f$ for every $V\in S$ by testing on those vectors. This proves the fixed-vector or fixed-functional alternative.

<!-- page -->

## 24.16 · A finite stochastic machine, and what it prices

A common nonzero fixed functional puts the entire forward orbit on an affine line, away from the origin by spanning. Its closed convex hull is an invariant segment with valid read values. A common nonzero fixed vector instead puts the **dual** orbit $lW$ on an affine line. The dual orbit spans, so the endpoints $g,h$ of its closed convex hull are independent. Use the parallelogram
$$
             \delta\le gx,hx\le 1-\delta.
$$
It contains $v$, has valid readings and is invariant because $gM_i,hM_i$ stay in the dual segment. Thus at most four vertices suffice in all rank-two cases. For each letter take stochastic columns representing images of vertices as convex combinations. Initialize by a decomposition of $v$, read at the vertices and reinitialize after reset. The mean follows the required linear evolution. Diagonal effects are uniformly nonsharp.

This proves minimality in **scalar** word rank, even before adjoining constant tests. One blank letter cannot give a counterexample in any rank by [23.18–20](../23/WAIT.md), which decomposes the stable transient and finite torus of peripheral frequencies. Two letters and rank three are therefore simultaneously minimal. Nothing here bounds the hidden dimension needed in the general one-letter theorem by four.

The letter count is per independent legal silent choice in the open frame. There is one further binary move and a separate reopening command. No position-dependent transition law, programmed count, fresh analogue parameter, additional branch label, or history-selected device may select the next transformation. A stationary instrument may discard and replace finite ancillary systems with a fixed preparation. Deterministic generation from a finite set of seeds fails already for repeated immediate moves because every binary sequence has positive mass. This is a different comparison from finite stochastic or quantum simulation.

<!-- page -->

## 24.17 · Exact horizon price without model identification

Fix $H$ as the largest number of blank waits tested before a read, including all shorter words, with unrestricted choice. A prefix tree through $H$ is an exact finite stochastic fit. It uses $2^{H+1}-1$ open states, issues the prescribed interior probability at each node, and can saturate at the leaves. This gives a model at every finite depth, even including repeated renewals with bounded rounds of waits.

**Lower bound.** Any exact fit through $H$ by stationary quantum memory of dimension $d$ at the chosen site requires
$$
                          H\le d^2 .
$$
Complete each deterministic blank branch to a trace-preserving channel by sending the missing mass to a fixed state. For a finite-depth fit this leaves all required trajectories unchanged. Compare on the direct sum of the three real response coordinates and the $d^2$ real Hermitian coordinates. Reachable pairs satisfy that the constant coordinate equals trace. Their span has dimension at most $d^2+2$. Starting at one vector, the span of length-at-most-$j$ pairs strictly increases at each step until invariant. It stabilizes by $j=d^2+1$. If the read difference vanishes that far it vanishes forever, contradicting 24.8. The analogous stochastic bound is $H\le d$ for $d$ classical states. Count all hidden sectors. Alternatively use the entire Hilbert dimension if no isolated private block is specified. These are lower bounds, without a claim of tightness.

At fixed $d$, even approximation at the obstructing finite depth has a positive minimax error by compactness of states, channels and effects. Its positivity is effective here. The data are computable, and testing uniform error for a rational approximation to a finite table is a real polynomial feasibility question via positive Choi matrices. Refine rational approximations and shrink the proposed tolerance until infeasibility persists after adding the rounding budget. This does not give one error independent of dimension.

<!-- page -->

## 24.18 · A sharp damping threshold

Replace both waits by $\lambda A,\lambda B$, keeping the offset $1/2$ fixed. This scales the signal by $\lambda^{|w|}$. For $0\le\lambda<1$ all products decay uniformly. Choose an integer $m$ so every length-$m$ product sends the unit cube into itself, and take the convex hull of its images under all shorter products including identity. This invariant polytope contains the cube. Scale it down until every vertex gives a probability in $[3/8,5/8]$. After some depth $J$ every reachable point lies inside it. Adjoin all earlier orbit points to its convex hull. This finite invariant polytope gives an exact stochastic implementation as in 24.16.

At $\lambda=1$ no finite quantum realization exists, however small the fixed positive read amplitude replacing $1/8$ (take it below $1/2$). At amplitude zero one state suffices. For $\lambda>1$ the binary law eventually fails. By 24.14 there are mixed Fibonacci products with $\rho(M_w)\ge1-4D$ tending to one. For a sufficiently long such word the amplified product has spectral radius greater than one. Strict positivity makes its repeated upper-left entry unbounded.

Even from below, the minimum quantum dimension diverges as $\lambda\uparrow1$. A bounded subsequence would give a convergent subsequence of fixed-size states, channels and effects, padding as needed. Each fixed word then matches the critical law in the limit. In fact the finite obstructing table for that dimension alone suffices. Pointwise approximation by finite classical devices should therefore be distinguished from one exact finite model.

**Return.** A reset can prepare the same predictive start after either result. This is a many-to-one prescription on predictions. Recovering the pre-reset word given its length and the result still has $2^n$ alternatives since every result has full support. Reversible retention of the exact issued word costs $n$ bits at a known length if no other record is available. No inference about reversing microscopic noise follows from storing those bits.
