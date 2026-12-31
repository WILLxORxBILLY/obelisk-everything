# A · Stationary acquisition on the sealed triangle

**Attribution.** The all-size schedule, dimension argument and path-polynomial proof were supplied by the user. This note verifies them, gives a second proof in cut coordinates and records what was formalized. Use $n$ bins, $m=n-1$ cuts and $r=m(m-1)/2$. Indices for bins, cuts and matrix entries begin at zero. Time begins at zero. Assume $m\ge2$. With fewer cuts the invisible space is zero and no installation is necessary.

## Which observable?

The [setpoint definition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Pairs.lean#L4-L20) gives $0<1-h\le r_{\rm radial}\le1$ at fixed meridian. On common ordered bins a preparation is upper triangular. Compare tables with the same two given endpoint profiles. For their signed difference $V$ lift to $W=(V+V^T)/2$ and let $H_{ab}=\sum_{i\le a,j\le b}W_{ij}$, $0\le a,b<m$. The diagonal is initially zero. Above it $X_{ab}=2H_{ab}$ is the ordinary double prefix of $V$. The mixed-difference inverse gives precisely the [alternating square coordinates](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/EndpointKernel.lean#L5-L29). Extend $H$ by zero beyond its box.

Use the [PairFold generator and fold_intertwines](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44) with tick $I+\mathrm{sealedL}/4$. In the lift one of two walkers attempts a unit step in one of two directions, all four choices equiprobable. A blocked move holds. The two walkers are sorted for readout. As proved by [06 X9](../06/Walk.md), summing the reflecting Laplacians through both cuts gives
$$ H_{t+1}=(A H_t+H_t A)/4,\quad y_{ti}=(H_t)_{ii}, $$
where $A$ is path adjacency on $m$ vertices. The observable is the **difference of vertical cumulative masses through bin $i$**. The radial difference is its negative. For a single preparation subtract the simulated profile of any common-margin representative. The equation uses the residual. The initial profiles and the common dynamics are supplied. One scalar read is one exact expectation at one time and one cut. A single draw has a separate price. This law is added beyond the primitive geometry.

## The theorem and the price

Install cuts $0,\ldots,\lceil m/2\rceil-1$. At ticks $1,\ldots,m-1$ read every installed tap except the last at positive even ticks when $m$ is odd. This uniquely recovers the hidden table. Odd ticks have width $\lceil m/2\rceil$, even ticks $\lfloor m/2\rfloor$. A pair of ticks costs $m$ reads, so the total is $r$.

For any deterministic adaptive rule follow the transcript at zero perturbation. Its acquired linear rows must span the $r$-dimensional space. Otherwise add a small multiple of a kernel vector and induct on the transcript. This works inside a positive fibre around an interior table, also over the rationals for rational measurements. With $s$ installed cuts and deadline $m-1$ at most $s(m-1)$ independent rows are available. Thus $s\ge\lceil m/2\rceil$. On any shorter horizon the last corner $X_{0,m-1}$ has not reached any diagonal. These are simultaneous sharp worst-case bounds. They do not apply unchanged to a fixed discrete promise, to taps repositioned between ticks, or to a longer deadline.

## Verification in the supplied moment basis

Let $P_0=1,P_1=x,P_{i+1}=xP_i-P_{i-1}$. The path recurrence gives $e_i=P_i(A)e_0$ for $i<m$ and $P_m(A)e_0=0$. The moments $\mu_{ab}=e_0^T A^a H A^b e_0$ are symmetric and related to the entries of $H$ by unit triangular transformations. Commuting the left and right actions gives
$$4^t y_{ti}=\sum_{s=0}^t\binom ts e_0^T P_i(A) A^s H A^{t-s}P_i(A)e_0.$$
At grade $D=t+2i$ the leading terms are $\mu_{i+s,i+t-s}$. Smaller powers and any index at least $m$ reduce to earlier grades by the monic recurrence. For even $D$ the known diagonal equation $H_{D/2,D/2}=0$ determines the middle moment from lower grades. Its leading coefficient is one. This eliminates the missing middle unknown even when that diagonal lies outside the installed range.

Put $L=\max(0,D+1-m)$, $U=\lfloor(D-1)/2\rfloor$, $k=U-L+1$, $i_0=\lceil L/2\rceil$. The remaining columns are $a=L,\ldots,U$, $b=D-a$. For $1\le D\le2m-3$ the scheduled equations of grade $D$ are precisely $i=i_0,\ldots,i_0+k-1$. Indeed the minimum comes from $t\le m-1$. The maximum is the smaller of $U$ and the largest tap for parity $D$, equal to $U-\lfloor L/2\rfloor$. With unknowns $2\mu_{ab}$ the block is
$$ B_{ia}=\binom{D-2i}{a-i},\quad
 B_{i+1,a}=\frac{a(D-a)-i(D-i)}{(D-2i)(D-2i-1)}B_{ia}.$$
The multiplicative form also holds after an entry reaches zero. At the first tap all entries are positive. The nodes $z_a=a(D-a)$ are strictly increasing on these columns. After extracting the first-row factors this is evaluation of polynomials of successive degrees with nonzero leading coefficients. In particular
$$\det B=\prod_a B_{i_0 a}
\frac{\prod_{a<b}(z_b-z_a)}
{\prod_{h=0}^{k-2}[(D-2i_0-2h)(D-2i_0-2h-1)]^{k-1-h}}.$$
The product over $a<b$ here is over column indices. This proves invertibility, including one-column blocks. The [moment decoder](moments.py) constructs every polynomial and reduces high powers with the terminal relation before solving for the symmetric moments. The product of the grade determinants times $4^{-\sum t}$ gives the absolute physical determinant in $X$ coordinates.

## Independent proof and implementation

For a tap of grade $D$, an initial entry of grade above $D$ cannot contribute. At equality all steps from $(i,i)$ must increase one coordinate. Each monotone path stays inside the box and contributes $4^{-t}$. There are $B_{ia}$ paths to $(a,D-a)$ and the same number to its reflection, cancelling the factor $1/2$ in $H$. This gives the identical leading block directly on $X$. [decode](pairfold.py) uses these blocks in ascending grade and subtracts already reconstructed columns. It checks each block against a separately evolved adjoint matrix.

[Acquisition.lean](Acquisition.lean) proves rational uniqueness for all sizes, starting at the prefix recurrence. Its division-free elimination is the node argument above. Write $R_t(F;i,j)$ for the Pascal sum obtained by taking only increasing steps. Marking one step in each coordinate proves
$$R_{t+2}(abF;i,i)=i(i+t+2)R_{t+2}(F;i,i)+(t+2)(t+1)R_t(F;i+1,i+1).$$
On grade $D$, multiplying by $ab-L(D-L)$ kills the outer pair. Consecutive zero readings give one fewer zero reading for this new array. Induct inward, then use positivity of the first Pascal row on the surviving outer pair. The proof checks the boundary padding, the time/cut inequalities, parity omissions, read count, capacity arithmetic and uniqueness for two arrays. The link from the physical generator to the prefix equation and the adaptive transcript argument are written proofs. [Replay](checks.py) also compares all physical control histories to the linear operator.

[Six-bin exchange data](PEERS.md) uses the resulting exact convention. On the original four bins the time-one cut 1 gap is $1/8$. Tick two alone ties I and II again. The last four-bin corner is tied through tick one and has gap $1/32$ at the installed tick-two cut. A history is essential.
