# C · Two readings at the peak

**Theorem.** Allow a longer deadline with the same PairFold tick and scalar cumulative sensors. For $Q=2$, $m\ge3$, the exact optimal worst pair gap, even against all times and locations, is
$$ G_m=\tfrac12\max_t K_t((c,c),(0,d)),\qquad d=m-1,\quad c=\lfloor d/2\rfloor,$$
where $K$ is the killed square walk of A with step weights $1/4$. If $T$ maximizes this expression, just read cut $c$ at $T-1,T$. They extend to a basis of $r$ reads on the original installation. Moreover
$$ T=\Theta(n^2),\qquad G_m=\Theta(n^{-4}). $$
Thus the price is $4\log_2 n+O(1)$ fractional bits and $\Theta(n^8)$ fresh Bernoulli starts at constant risk. The sample lower bound allows any adaptive choice of cut and time. The early deadline in B changes both rates exponentially. All statements concern cumulative measurements. Known profiles already reduce a two-atom fibre to at most two candidates.

## Why the last corner controls everything

By B, two-atom differences are constant-sign rectangles and include each individual square. Positivity makes their minimum gap precisely half the minimum over columns of the largest acquired entry. Let $F_t(a,b)=K_t((c,c),(a,b))$. For the corner the best location at each time is $c$. Indeed evolve from $(0,d)$ and reflect about $a+b=h$ between two successive diagonal locations, toward the side containing the source. The cap on the opposite side reflects inside the square. By induction the values there are no larger than at their mirrors. This compares every pair of adjacent diagonal locations, with equality across the middle for odd $d$.

Here is the reflection rule used throughout. For a horizontal, vertical or diagonal mirror at integer intercept, assume the outer cap reflects inside and contains no source in its open interior. Compare values across it. At time zero the inequality holds. A step sums paired neighbors, with equality on the mirror, and any missing neighbor on the outer side contributes zero. No step crosses the mirror without hitting it. This proves the rule also for comparisons at distance two on one axis. For instance an axis cap below $h$ reflects inside if $2h\le d$, and above if $2h\ge d$. For a diagonal use the analogous threshold at the center of the square.

Write $C_t=F_t(0,d)$, nonzero only at parity $t\equiv d$. At such a time it is the **minimum** of $F_t$ over distinct-coordinate cells of that parity. At the preceding tick every distinct-coordinate cell of the other parity has value at least $C_t$.

* If $d$ is even, reflection toward the center on each axis gives the minima at the endpoints for even coordinates and at $1,d-1$ for odd coordinates. The two-odd minimum $F_t(1,d-1)$ dominates $C_t$ by reflection across $b-a=d-1$. At the preceding tick the minimum is at $(1,d)$ or its symmetric images, each with value $2C_t$ by the corner update.
* If $d$ is odd, on either axis among even positions the minimum is at zero and among odd positions at $d$. This follows by reflecting each candidate directly against the stated endpoint. In the even list excluding zero the minimum is at $d-1$, and in the odd list excluding $d$ at 1, by the same rule. This proves the first assertion and leaves only $u=F_{t-1}(1,d)$ and $v=F_{t-1}(0,d-1)$ for the second. Use coordinates $x=a,y=d-b$, with source $(c,c+1)$, and write $J$ for the values at $t-2$ in these coordinates. Then
$$4u=J(0,0)+J(1,1)+J(2,0),\qquad
4v=J(0,0)+J(1,1)+J(0,2).$$
  Both last terms are at most $J(1,1)$ by reflection across $x-y=1$ and $y-x=1$. Thus $u,v$ are within a factor two and $\min(u,v)\ge (u+v)/4=C_t$.

This proves the exact formula. The two rows are nonzero on disjoint parities, so extend by adding independent rows of A until full. A smaller deadline $D\ge d$ simply truncates the maximum to $t\le D$ with the same proof. For $m=2$ read once at tick one. Any scalar lazification of the step gives convex mixtures of the original readings, so cannot beat the corner ceiling.

## Size and location of the peak

At $t$ of matching parity near $K n^2$ with sufficiently large fixed $K$, the sine expansion in E below gives $C_t\gtrsim n^{-4}$. Indeed modes $(1,1)$ and $(m,m)$ add and after multiplication by $n^4$ tend jointly to $8\pi^2 e^{-K\pi^2/2}$. Reflect both indices $p,q$ to $n-p,n-q$ when the eigenvalue is negative. Absolute summands after scaling are bounded by $4\pi^2 p q\exp[-(p^2+q^2)t/n^2]$ using $1-\cos(\pi p/n)\ge2p^2/n^2$. The remaining indices have sum of squares at least five, so for large $K$ their total is smaller than the leading pair. The same bound shows $o(n^{-4})$ for $t/n^2\to\infty$.

For a uniform upper bound condition on the binomial allocation $s,v=t-s$ of axis moves. A killed path from the left endpoint to $i$ has probability
$$ k_s(i)\le P_s(i)-P_s(i+2)=\frac{2(i+1)}{s+i+2}P_s(i), $$
by ignoring the far wall and reflecting at $-1$. Here $P_s(j)=2^{-s}\binom{s}{(s+j)/2}$ with impossible entries zero. Stirling or central binomial ratios give $P_s(j)\le C(s+1)^{-1/2}\exp[-c_0j^2/(s+1)]$ for absolute positive constants. Multiply by the analogous bound from the right with $r'=d-i$. For $s,v\ge t/4$ the product is at most $C t^{-2}\exp[-c_1d^2/t]$. Outside that range use the binomial tail $2e^{-t/8}$. Since $t\ge d$ is required this proves both assertions about the peak. The [finite replay](late.py) certifies the infinite tail by contraction of the maximum entry.

## Statistical lower bound with no deadline

We give details because the likelihood can improve the early rate. Compare just the two corner preparations. Even revealing the assignment counts $s,v$ to the initially lower and higher walkers does not help enough. Conditional on them the gap is $k_s(i)k_v(r')/2$, by telescoping each one-dimensional reflecting update. The aligned success probability is at least $p_0 p_d/2$, where $p_j$ is the chance of ending at most $i$ from bin $j$ with the appropriate count. Failure has probability at least half the chance of ending above $i$ from $d+1$. Work on the balanced allocations, with $L=\sqrt{t+1}$, $a=(i+1)/L$, $b=(r'+1)/L$.

Folding unrestricted paths gives, with absolute constants,
$$ p_0\gtrsim\min(1,a),\qquad 1-p_{d+1}\gtrsim\min(1,b),\qquad
p_d\gtrsim P_v(r')\,\frac{L\min(1,a)}{1+b} .$$
The first two follow by summing central atoms in the interval and its reflection at the starting wall. For the third use displacements $-r'-2j$ with $0\le 2j\le i$. If $P_v(r')=0$ the gap is zero. Otherwise the first order $1+\min(i,v/(r'+\sqrt v))$ terms are comparable to $P_v(r')$, taking a sufficiently small constant fraction of the range. Indeed for $r'>v/2$ one term suffices. Else the product of successive binomial ratios is bounded below by $\exp[-O((jr'+j^2+j)/v)]$ in that range. This gives the stated bound even when the target interval is very short.

By the killed-path estimate,
$$ k_s(i)^2/p_0\lesssim L^{-4}\min(1,a)e^{-c_2 a^2},
\qquad k_v(r')^2/p_d\lesssim L^{-4} e^{-c_2 b^2}/\min(1,a). $$
For the second bound retain one factor $P_v(r')$ until after division, absorbing polynomial factors in $b$ into the Gaussian. Also $k_v(r')^2/(1-p_{d+1})\lesssim L^{-4} e^{-c_2 b^2}$. Consequently both terms of the squared Hellinger upper bound in B are $O(L^{-8} e^{-c_3d^2/L^2})=O(n^{-8})$. The unbalanced allocations have exponentially small probability for $t\ge d$ and earlier gaps vanish even conditionally. Average the conditional distances and apply the adaptive affinity argument. Conversely the two peak readings and Hoeffding achieve the rate. This counts starts. Running these trials sequentially uses $O(n^{10})$ elementary ticks. A single observed trajectory has a different likelihood.
