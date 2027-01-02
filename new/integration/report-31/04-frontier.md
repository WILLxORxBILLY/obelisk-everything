# 31.4 · Extra memory can make erasure cheaper

## What is forced

Use the exact game of §31.3. Logs are binary unless indicated. Put $n=256$, $N=nL$, $s_*=32/15$, $b=N/s_*$ and $R_0=\log b$. Bound persistent dimension by $2^{RT+o(T)}$, classical alphabet by $2^{mT+o(T)}$ and quantum dimension by $2^{qT+o(T)}$. Here $q$ denotes communication rate. A zero rate allows sublinear logarithmic cost. Write $c=m+2q$ and $R'=\min(R,\log N)$.

**Theorem 4.** No service exists below $R_0$. At or above it the optimal limiting guaranteed recovery fidelity is one for $c\ge R_0$, zero for $c<\log L$. In the remaining wedge $\log L\le c<R_0$ put
$$
 s_g=N2^{-c},\qquad s_b=N2^{-R'},\qquad
 p_*=\frac{s_*-s_b}{s_g-s_b}.
$$
Then $\limsup F\le p_*$. The bound is attained for **every split** of the rate whenever $s_g,s_b$ belong to the following explicit set $\mathcal S$. It contains 1, 256, the interval $[254/253,254]$ and more. At minimum memory **rate** any fixed rate deficit kills recovery in the limit. At full label rate a writer with no messages in the unguarded game can recover with sharp worst fidelity $1/225$. The result optimizes the writer, not just the receiver.

Take $\mathcal S$ to be the closure within $[1,n]$ of rational tight sums obtainable from $1,n,[2,n-2]\cap\mathbb Q$ by $s\mapsto n-s$ and $s\mapsto s/(s-1)$ when defined in range. It includes the entire interval between the two roots of $s(n-s)=n$. No classification of optimal encoders enters the upper bound.

**Converse.** Truncate after $k=\lceil C 2^{\sqrt T}\rceil$ terms. The second term in §31.3 tends to zero since $\lambda_{k+1}\le1/(k+1)$. Each component has rank at most $d=\min(D,N^T)$. Apply the power mean to each part and then Jensen over seeds. With $p=\bar p_k$,
$$
 \frac1b\ \ge\ p^{1+1/T}k^{-1/T}+(1-p)^{1+1/T}d^{-1/T}.
$$
At any limit point $s_*\ge p s_g+(1-p)s_b$ while $F\le p+o(1)$. Below $\log L$ use the destination bound in §31.3. For $c\ge R_0$ choose paired slots as in §31.3, rounding down the number of pairs and adding any required vanishing extra classical rate. Before taking limits the truncation inequality is a finite upper certificate.

## What is supplied

Assume complex coherent control, arbitrary installed finite unitaries, exact real preparation and terminal operations including filters. This prices dimension and communication. The receiver holds the actual control register for the **erasure alternative only**. The writer and all answer effects are independent of that choice until stop.

### A · Families on the actual 256 labels

Use equal-rank projections $P_x$ of rank $r$ on dimension $d_0$ with $\sum P_x=sI$, so $d_0/r=n/s$. Orthogonal and identical projections give 1 and $n$. For rational $s=p/q_0\in[2,n/2]$ take $nq_0$ rows and $np$ columns. Fill consecutive rows to squared mass $s$ by fresh coordinate columns until the remainder is $0\le a<1$. For positive $a$ add a pair with upper entries $\sqrt{a/2},\sqrt{a/2}$ and lower entries $\sqrt{1-a/2},-\sqrt{1-a/2}$ on the next row. The next incoming mass is at most two, the last remainder integral by total mass. Rows are orthogonal. Each row meets at most $\lfloor s\rfloor+4<n$ consecutive columns, so colouring cyclically with $n$ colours gives orthonormal columns per colour. Take their range projections. Orthogonal complements give $n-s$. For $s/(s-1)$, concatenate frames and divide by $\sqrt s$ to get orthonormal rows. Complete to a unitary. The remaining rows have Gram diagonal blocks $(1-1/s)I_r$. Rescaling yields the claimed family. These are standard frame operations.

Start with $a_0=2$. If $[a_i,n-a_i]$ is covered in closure, applying the second operation to $[2,n-a_i]$ reaches down to $a_{i+1}=(n-a_i)/(n-a_i-1)$. Reflect. The decreasing limit is the smaller root. Discrete towers from 1 and $n$ are also available. For $1<s<n/(n-1)$ the complementary Gram would have rank $nr-d_0<r$ despite an invertible diagonal block. For $n-1<s<n$ the complementary projections would sum to a positive scalar below one. Neither obstruction excludes non-tight limiting writers.

### B · A closed writer and one joint test

Here are the details from [Report 29 §3](../report-29/03-writer.md) needed to rule out a hidden environment reset. Within a block of length $h$ take layer widths $w_0=1$, $w_t=d_0\lceil w_{t-1}/r\rceil$. Embed the old layer by zero padding, signed permutation then the frame of $P_x$ tensored with the identity on the ceiling factor. Different depth layers map to different layers, so each letter extends to a unitary. The current reduced state is supported inside $P_x$. A uniform signed permutation gives conditional mean $P_x/r$ even for a fixed previous input. For $B$ blocks average a paid list of independently chosen full schedules until every prefix output $\omega$ differs from this mean by at most $1/(2rB)$ in norm. Entrywise tolerance $1/(4d_0rB)$ on real and imaginary parts suffices. Hoeffding and a union bound over at most $4d_0^2(h+1)n^h$ tests need only polynomial list size in $B,h$ for the fixed family.

Use a paid orthogonal choice of one exceptional block among $B$. There store the literal word including length and decode $B P_x/r-(B-1)\omega$ if stopped there. It is a state by the within-support bound. All other branches use the schedule average there. Thus every prefix is exact. For $B=\lceil\sqrt T\rceil$ and balanced blocks, retaining all blocks and seeds costs $T\log(n/s)+O(\sqrt T\log T)$ bits at fixed parameters. Indeed $w_t=O((n/s)^t)$ for $s<n$, the literal block uses $O(h)$ bits and layer sums and lists add $O(B\log T)$. The constant family at $n$ needs no grade tape. A cyclic counter controls the corresponding block update. Use a coherent superposition of orthogonal seed labels and block-diagonal tests, so the path-conditioned states are pure. No seed is discarded. Keep accumulated optional transport in a finite group register, writing its inverse applied to the current grade and using the inverse on the late question. Keep the guard tape as in §31.2. This costs at most a fixed chart factor and $L^T$. Only $\exp(O(T))$ distinct final vectors occur, even for arbitrarily many transports, since only the net group element in each interval matters.

For each branch keep one paid uniform affine relabelling $\pi$ of the 256 labels. The group is triply transitive by binary independence of two different nonzero offsets. Let $Q_x=P_{\pi(x)}$, $H=I-Q_z$. The return test $Q_z$ has off-diagonal mean $f=(s-1)/255$ by summing pair overlaps. The good branch $s_g$ has the smaller rate and is chosen coherently with squared weight $p_*$. The other branch uses $s_b$. The mean false return is exactly $f_*=1/225$.

The second test must fit the **same** instrument. For $s\le3$, let $d_1,d_2$ be the respective means of $\operatorname{Tr}(Q_x H Q_y H)/r$ for $y=x$ and $y\notin\{x,z\}$, with $x\ne z$. Then $d_1\ge1-2f$, $d_2\ge0$ and $d_1+254d_2=s(1-f)$, giving $d_1-d_2>0.97$. With $\mu=127/255$, $h_y=(1+K(y+z))/2-\mu$ for $y\ne z$, set
$$
 H_z=\frac{\mu-f}{1-f}H+
     \frac{H(\sum_{y\ne z}h_y Q_y)H}{d_1-d_2}.
$$
The $h_y$ sum to zero and have magnitude below $1/27$. The constant coefficient lies in $[0.49,0.51]$, the perturbation has norm below $0.12$, and averaging gives the required other agreement exactly. Take $H-H_z$ for disagreement.

For $s_g>3$ choose other agreement $H/2$ in that branch. In the $s_b$ branch replace the constant coefficient by
$$
 \tfrac12+\frac{\mu-(1+f_*)/2}{(1-p_*)(1-f_b)}
$$
and divide the perturbation by $1-p_*$. Indeed $p_*\le17/30$, $s_b\le32/15$ and $f_b\le1/225$. The coefficient is between 0.48 and 0.51 and the perturbation has norm below 0.20. The weighted agreement is exactly the target. Thus even the widest separation of branch costs preserves the signed margin. At $s_g=n,s_b=1$ simply store the destination alone and always return on the cheap branch, store exact grades and emit the residual law on the other. With no guard the cheap branch leaves the path unchanged, giving the zero-message endpoint.

For closure parameters take rational attainable pairs tending to the specified pair, adjusting branch probabilities to keep the **target** exact each time. The boundary at $s_*$ is handled directly by the minimum writer. Use a diagonal sequence of sufficiently long horizons so all fixed-family overheads divided by $T$ vanish.

## Minimum price and construction

### C · Erase the good branch at its dimension rate

A general pure writer need not have flat amplitudes. The following lemma supplies the missing step. Suppose a pure writer has width $d\le 2^{cT+o(T)}$ and at most $\exp(O(T))$ distinct path vectors. For any nonnegative split $m+2q=c$ it admits exact heralded recovery with probability $1-o(1)$ within those rates. It needs no prior entanglement. Limit $q=0$ here can use a polynomial quantum dimension.

**Proof.** Take $Q\ge T^6$ with $\log Q=qT+o(T)$, $e=\lfloor Q/T^5\rfloor$, and $M_0=\lceil d/(Qe)\rceil$. Embed the writer by a common isometry into $M_0$ blocks of shape $Q\times e$ chosen from Haar measure once in the existence argument. For each path and block let $X$ be its amplitude matrix. With positive probability simultaneously
$$
          X^*X\succeq \frac{1-1/T}{M_0 e}I_e .
$$
Indeed each fixed unit vector is sent to a complex Gaussian vector divided by its norm. For an unnormalized block $G$ and fixed unit $v$, $\|Gv\|^2$ is a sum of $Q$ unit exponentials. Its relative deviation beyond $1/(8T)$ has probability at most $2\exp(-Q/(192T^2))$ by the exponential moment. A $1/4$-net of size at most $9^{2e}$ and the net norm bound (factor two by expanding the quadratic form at the nearest net point) give relative operator error at most $1/(4T)$. Union over blocks and paths still succeeds since $Q/T^2$ dominates $e+T$. On this event the total norm squared also lies within relative error $1/(4T)$ by summing traces. Normalization proves the inequality.

Send the block index and the $Q$ system, keeping $e$. Controlled on path and index, apply the successful contraction $\sqrt{(1-1/T)/(M_0e)}\,X^+$, using the Moore–Penrose left inverse. Its product with $X$ is a scalar identity, hence the resulting pair is independent of the path, with probability $(1-1/T)/M_0$ for that block. Summing gives the claim, with the success bit available at the receiver. Failure of the initial good-branch projection costs one more classical symbol. The total embedding dimension is $M_0 Qe$ and terminal apparatus is separate from persistent width. This is a finite-dimensional existence argument with possible exponential tables of controlled contractions.

Apply the lemma to the good branch of Step B. The lower bound on heralded probability tends to $p_*$. The fidelity bound therefore holds with equality in the limit for both scores at these rates. This completes Theorem 4.

## Next irreducible reduction

Inside the residual strips the spectral inequality gives upper certificates. Rounding **up** $s_b,s_g$ to attainable parameters on the proper sides of $s_*$ gives lower values, or one may use the minimum writer. For example $s_b=1.002,s_g=256$ is excluded for tight frames. Choosing $s_b=256/255$ gives a lower bound within $0.000008$ of the spectral upper bound. An all-device equality or gap there would need a further argument about near-extremal spectral paths. A second open problem is strict $Q=1$ at intermediate rates. The polynomial quantum slack in Step C cannot simply be thrown away in light of §31.3.
