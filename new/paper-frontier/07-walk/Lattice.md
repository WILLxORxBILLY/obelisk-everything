# B · Sharp exponential prices at a fixed mass lattice

These are results for the actual stationary schedule of [A](Acquisition.md), with its deadline. Assume nonnegative probability tables of mass quantum $1/Q$ for fixed integer $Q$. The initial profiles are known without error. For $Q=1$ the two endpoints determine the pair. For $Q\ge2$ write $\Delta_Q$ for the minimum over distinct equal-profile preparations of the largest absolute difference among scheduled cumulative probabilities. All constants and polynomial powers below may depend on $Q$.

## Precision theorem

$$ 2^{-m}m^{-O_Q(1)}\ \le\ \Delta_Q\ \le\ O(2^{-m}/(Q\sqrt m)).$$
Hence the exact minimax adversarial error radius is $\Delta_Q/2$ as a supremum and the fractional bit price is $m+O_Q(\log m)$. The upper bound on separation uses just the last-corner swap of unit lattice atoms. At time $d=m-1$ the gap at cut $i$ is $\binom di/(Q4^d)$, zero earlier. The peak bound holds even with every cut. Overlapping error boxes prove necessity. Nearest feasible record in maximum norm proves sufficiency. Enumeration of the at most $\binom{n(n+1)/2+Q-1}Q$ multisets is polynomial for fixed $Q$. This is stronger than rounding the exact dyadic history at $2m+O(\log Q)$ bits.

### Why sparse signed cancellations cost at most polynomial factors

Use the full reflected prefix $X=2H$. Each nonzero value has magnitude at least $1/Q$. Since the lifted difference has at most $4Q$ atoms, there is a common partition of the two axes at atom coordinates into $O_Q(1)$ consecutive intervals on whose product rectangles $X$ is constant. Every nonzero upper rectangle is strictly above the diagonal. The rectangles are disjoint. At tap $i$ the first possible signal comes from the nearest nonzero cells in Manhattan distance to $(i,i)$. Each rectangle has exactly one nearest cell by clamping both coordinates to the intervals. At distance $t>0$ a nearest upper cell $(a,b)$ contributes
$$4^{-t}\binom{t}{|a-i|}X_{ab}.$$
Both reflected copies were included. Cancellation is allowed. We use a small block of taps simultaneously.

Consider a strip of consecutive taps immediately left of the middle, ending at $\lfloor m/2\rfloor-1$, of sufficiently large **constant** width $R=R(Q)$. Every tap here is installed at both parities. It suffices to consider $m>10R$. For a nearest cell on any of these taps with $t\le m-1$, both distances are at most $m/2+O_Q(1)$. The entropy bound $\binom tu\ge 2^{t h_2(u/t)}/(t+1)$ and $h_2(p)\ge2\min(p,1-p)$ give weight at least $2^{-m}/m^{O_Q(1)}$.

On each of finitely many consecutive subintervals, the nearest rectangles, clamping cases and affine distance functions are fixed. Indeed each rectangle has at most five pieces and each pair of affine pieces crosses at most once unless identical. Split at endpoints and ties, isolating individual integer breakpoints when needed. With $p$ nonzero rectangles one may use $100(p+1)^2$ pieces, so $R=200(p+1)^3$ suffices. On an interval of at least $p+1$ consecutive taps the tied distance functions have the same slope.

* For slope $1$ or $-1$ the moving coordinate equals $i$ and the other is uniquely determined by the distance and ordering. Only one cell contributes.
* For slope $-2$ all nearest cells are fixed to the right on a common anti-diagonal. For $+2$ reflect the path. On $k$ consecutive taps for $k$ tied cells the coefficient matrix is nonsingular by the node argument in A, which works for arbitrary distinct upper columns with positive entries at the first tap.
* For slope zero the fixed cells straddle the taps with common separation $t$. At taps $i_0+h$ their columns are $\binom t{u+h}$, $u=i_0-a$ distinct, $0\le h<k$. Divide each by $\binom tu$ and clear the common column denominator $\prod_{v=1}^{k-1}(u+v)$. The row polynomials are
$$\prod_{v=0}^{h-1}(t-u-v)\prod_{v=h+1}^{k-1}(u+v).$$
They are a basis of degree at most $k-1$, by triangular evaluation at $u=t,t-1,\ldots,t-k+1$. Here $t\ge k-1$ since the cells straddle the interval.

In the last two cases normalize by the first physical weight of each column. All successive ratios are products and quotients of boundedly many integers of size $O(m)$, including the powers from tick scaling. The normalized matrix has order at most $p$ and rational heights $m^{O_Q(1)}$. Its nonzero determinant and cofactors therefore bound its inverse by $m^{O_Q(1)}$. This proves the lower gap on that interval.

There is one deadline exception to check. Write $D$ for the least occupied grade $a+b$. If $D\le2m-2R-3$, a cell on that grade is within distance $m-1$ of every strip tap. Indeed a straddling cell is always within range, a cell to the left has distance at most $2i$, and a cell to the right has distance $D-2i$. Otherwise all occupied cells lie within $2R+O(1)$ of the right end on both axes. Use the entire grade-$D$ block of A, of constant order, whose taps are within $O_Q(1)$ of the middle. Lower grades vanish, all first weights satisfy the same entropy bound, and the same normalized inverse estimate applies. The finitely many small $m$ are covered by injectivity. This completes the proof.

## Physical sampling theorem

A query selects one scheduled time and cut on a fresh start and returns one Bernoulli indicator of the larger endpoint being at most that cut. The statistician may select queries adaptively. The objective is exact table identification with worst-case failure at most $1/3$. Margins are supplied. Counting starts, the optimal complexity, up to factors polynomial in $m$ at fixed $Q$, is

| Promise | Exponential rate of starts |
|---|---|
| $Q=2$ | $2^{\kappa m}$ with $\kappa=1.45689339367\ldots$ |
| $Q\ge3$ | $4^m$ |

This excludes simultaneous multicut records, marked particles and joint trajectory observations. Independent trajectories can be run for at most $m-1$ ticks each. For higher confidence, repetition and majority cost a factor $O(\log(1/\delta))$.

For two Bernoulli parameters $p,q$ write $h^2=(\sqrt p-\sqrt q)^2+(\sqrt{1-p}-\sqrt{1-q})^2$. It is at least $(p-q)^2/[4\max(p,q)]$ for positive maximum. It is at most $(p-q)^2(1/\max(p,q)+1/\max(1-p,1-q))$ with zero terms understood by continuity. If every available query has squared distance at most $b$, then the transcript affinity for $T$ queries is at least $(1-b/2)^T$ by conditioning on the common history at each node. Thus constant-error testing needs $\Omega(1/b)$ starts, also for adaptive choice. Conversely if every pair has some query with squared distance at least $b$, sampling every tap $O(b^{-1}\log(|\mathcal P|/\delta))$ times suffices by the likelihood-ratio square-root bound and union bound over the finite hypothesis set $\mathcal P$. This adds only polynomial factors.

For $Q\ge3$ the precision theorem or Hoeffding gives the upper rate. For the lower rate pad the last-corner pair with $Q-2$ identical atoms at $(0,0)$. Before the last tick the probabilities agree. At that tick the common atoms give a probability at least inverse polynomial even at cut zero. To see this, condition on the numbers of updates assigned to the walkers. Reflecting walks started at zero have probability at least $c/\sqrt{d+1}$ of ending at zero after at most $d$ moves, by folding the central atom at 0 or $-1$ of the unrestricted walk. The opposite outcome has probability at least inverse polynomial from the high endpoint starting at $m$ by reflection. Thus $h^2\le m^{O(1)}4^{-m}$.

### The two-atom exception

Write $I(x)=2[1-h_2((1-x)/2)]$ for $0\le x\le1$ and
$$ f(x)=4-2h_2(x)-I(x),\qquad \kappa=f(1/\sqrt2).$$
On $[1/2,1]$ the derivative is $\log_2(x^2/(1-x^2))$. The minimum is at $1/\sqrt2$ and $f(x)\le2$ there and throughout this half interval. A single walker's displacement in $t$ ticks before reflection has probabilities $4^{-t}\binom{2t}{t+k}$. Its tail at $xt$ costs $2^{-tI(x)}$ up to polynomial factors. Reflection is folding the integer line at half-integer walls, so traveling a given distance in the box requires at least that unrestricted absolute displacement.

For the lower bound use the two unpadded last-corner preparations. At $d=m-1$ let $x=(d-i)/d\ge1/2$ for installed taps. The gap is $\binom di/(2\cdot4^d)$. The aligned success probability is at least $2^{-d I(x)}/m^{O(1)}$. Use the atom at $(0,m-1)$, require the high walker to have exact unfolded displacement $-(d-i)$ and the low walker to end at zero. Conditional on the number of high moves and their signs the latter probability is at least inverse polynomial as above. The failure probability is bounded below by the high endpoint at $m$ returning there. This gives $h^2\le m^{O(1)}2^{-d f(x)}$. Earlier ticks have zero gap.

Conversely two distinct two-atom preparations with the same margins must exchange two rows $a<a'$ and columns $b<b'$, $a'\le b$. Their prefix difference has constant sign on $[a,a'-1]\times[b,b'-1]$ above the diagonal. Put $A=a'-1$, $B=b$, $d=B-A$. Let $c=\lfloor m/2\rfloor-1$, the last tap always available.

1. If $A\le c$, choose $i$ near $B-d/\sqrt2$ clipped to $[A,c]$, rounding down. At $t=d$ the nearest upper cell is $(A,B)$ alone. For $x=(B-i)/d$ the gap is $\binom d{B-i}/(2\cdot4^d)$. Success of either preparation requires its high walker to travel at least $B-i$, giving $h^2\ge 2^{-df(x)}/m^{O(1)}$. Without clipping $df(x)\le\kappa m+O(\log m)$ by binomial entropy continuity. When clipped on the right, $d/\sqrt2\le B-c\le m/2+O(1)$, hence $df(x)\le\sqrt2 m+O(1)$.
2. If $A>c$, use $i=c$ and $t=B-i+\max(0,a-i)$. The nearest cell is $(\max(a,i),B)$. For even $m$ this is within the deadline. For odd $m$ the only possible overrun is $t=m$, requiring $a=m-2,B=m-1$. In that case use $i=c+1$ and $t=m-2$, an odd tick. A success at first arrival must spend all moves decreasing the coordinates that need to travel. Its probability is at most the corresponding binomial path weight, and the gap is half this weight. With $x=(B-i)/t\ge1/2$ the exponent for inverse squared Hellinger distance is at most $t(2-h_2(x))+O(\log m)\le2(B-i)+O(\log m)\le m+O(\log m)$. This uses the chord bound on entropy.

These upper and lower exponents agree. The sampling improvement for two atoms comes from using probabilities of rare events in the likelihood. Constant absolute-variance bounds alone miss it.
