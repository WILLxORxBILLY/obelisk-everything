# Appendix B · From sign windows to arithmetic

## B1 · An observable defect

Use the notation in [§3](REPORT-12.md). For now choose a prepared point, then average uniformly over its orbit. Use a bar for a word mean and $E$ for the combined expectation. Expansion on signs gives
$$
 E\ell^2=s,\qquad E\ell C=k+(g-c)/2,\qquad
 E(\ell^2-\ell C)=2z .
$$
The mean of the edge sum $\ell$ on each word equals the mean of A. Averaging the endpoint identity independently over its two dates therefore gives
$$ k=E[\bar A\bar C]=E[\bar\ell\bar C]. $$
The two dates are averaged on the **same word**. No independence of the signs has been presumed.

Every $\ell$ belongs to $\{-2,-1,0,1,2\}$. Hence $\ell_i^2-\ell_i C_j\ge0$ for every pair of slots. On a word of length $L$,
$$
 \overline{\ell^2}-\bar\ell\bar C
 =L^{-2}\sum_{i,j}(\ell_i^2-\ell_i C_j)
 \ \ge\ L^{-1}\overline{(\ell^2-\ell C)} .
$$
Replace $L$ in the lower bound by the longest supported orbit $P$ and average. This proves $P\delta\ge 2z\ge0$. Nothing in this count charges only one seed per orbit.

For the rest of the proof orient each triple by a simultaneous sign flip, if needed, so C has nonnegative mean. Break ties arbitrarily but consistently around each orbit. All product data are unchanged. Write $h$ for the fraction of negative C in that word, $0\le h\le1/2$, and $D_i=(1-C_i)/2$. The orientation supplies no command to the observer.

<!-- page -->

## B2 · Equality forces binary defects

The contribution of a word to $H_t$ is the average of
$$
 F(\ell_i,C_i)=(1-2t)\ell_i^2-(1-2h)\ell_i+2t\ell_i C_i
$$
plus $2t^2$. Here $0<t<1/4$. Compare just the five possible edge values.

| $\ell$ | $F(\ell,+1)$ | $F(\ell,-1)$ |
|---:|---:|---:|
| $-2$ | $6-4h-12t$ | $6-4h-4t$ |
| $-1$ | $2-2h-4t$ | $2-2h$ |
| $0$ | $0$ | $0$ |
| $1$ | $2h$ | $2h-4t$ |
| $2$ | $2+4h-4t$ | $2+4h-12t$ |

The positive-C column is nonnegative, with unique minimum at zero if $h>0$. On negative C the minimum is $\min(0,2h-4t)$. Indeed when $h<2t$ the last entry exceeds the entry at one by $2+2h-8t>0$, and when $h\ge2t$ it is positive.

If $h\ge 2t$ the contribution is strictly positive. Otherwise it is at least
$$ h(2h-4t)+2t^2=2(h-t)^2.$$
Thus equality in the average forces $h=t$ and $\ell_i=D_i$ at every slot on every supported word. It follows that $\bar A=t$, $s=t$, $k=t(1-2t)$, $z=t$. This proves Theorem 12.2.

The oriented shift-averaged law now satisfies
$$ E[A_iD_j]=(E A_i-E[A_iC_j])/2=t^2 $$
for every offset. This equality is stronger than knowing the two frequencies.

<!-- page -->

## B3 · Two consecutive windows

For any cyclic signs, even before equality, let $S_n(i)$ and $L_n(i)$ be length-$n$ sums of A and $\ell$ starting at $i$. A window may wrap repeatedly. Write
$$
 X_i=S_n(i)-1,\quad Y_i=S_{n+1}(i)-1 .
$$
Then $Y_i=X_i+A_{i+n}=X_{i+1}+A_i$ and
$$
 2(L_n(i)-1)=X_i+X_{i+1}+B_{i+n}-B_i .
$$
The following averaged inequality holds on every word.
$$ \overline{(L_n-1)Y}\ge0. $$

If $n$ is even then $Y_i$ is even. Each of $X_i+B_{i+n}$ and $X_{i+1}-B_i$ differs from $Y_i$ by at most two. Its product with $Y_i$ is nonnegative. If $n$ is odd, use the exact split
$$
\begin{aligned}
 2(L_n(i)-1)Y_i={}&X_i(Y_i+B_{i+n})+X_{i+1}(Y_i-B_i)\\
 &+A_{i+n}B_{i+n}-A_i B_i .
\end{aligned}
$$
Now the two X values are even, so the first two products are nonnegative by the same reasoning. The final difference telescopes. [Lean](proof/Windows.lean) checks the split and the cyclic argument for arbitrary window and word lengths from these adjacent recurrences and parity hypotheses.

On equality $\ell=D$, so B2 gives the expectation of the product as $(nt-1)((n+1)t-1)$. Taking $n=\lfloor1/t\rfloor$ forces $t=1/p$ for an integer $p$. The number of defects in each period $L$ is $L/p$, an integer. The sum of A is also $L/p$ and has the parity of $L$. Thus $p\mid L$ and even $p$ requires $2p\mid L$.

<!-- page -->

## B4 · A different even-window test

Take $n$ even, $x=X_i$, $y=X_{i+1}$, $a_0=A_i$, $u_0=A_{i+n}$, $b_0=B_i$, $v_0=B_{i+n}$. Here $y$ is odd and $x=y+a_0-u_0$. Pointwise,
$$
 (x+y+v_0-b_0)y\ \ge\ a_0 b_0+u_0 v_0 .
$$
For $y>0$, subtract the right side and collect the terms as $y(x+y)+v_0(y-u_0)-b_0(y+a_0)$. Both parentheses from the sign terms are nonnegative. The lower bound is $(y-1)(x+y)\ge0$. Simultaneously negate all six variables for $y<0$. [Lean proof](proof/Skew.lean).

Averaging on equality gives $(nt-1)^2\ge b$. Reverse indexing by $A_i^*=A_{-i}, B_i^*=-B_{-i}, C_i^*=C_{-i-1}$. The transformed edge sum equals $\ell_{-i-1}$, so the same argument applies with $-b$. This proves Theorem 12.3 by choosing the nearest even $n$ to $p$.

**Forced moments.** Write $u=2t(1-t)$ and $v=a-(2t-1)\ge0$. Indeed the A repeat rate dominates the signed mean $t$. Expand $E[A_i\ell_i]=E[A_{i+1}\ell_i]=t^2$ and $s=t$. This gives
$$
 f=b-u-v,\quad j=b+u+v,\quad d=(1-2t)^2-v .
$$
Put $w_h=E[B_{i+h}D_i]$. Expansion of $B_i\ell_i$ and $B_{i+1}\ell_i$ gives $w_0=b-u/2, w_1=b+u/2$.
Also $w_{h+1}-w_h=2E[D_iD_{i+h}]-2t^2$ is even in $h$. Thus $w_h+w_{1-h}=2b$. Average over one common period to get $t E B=b$. Consequently $c=(p-2)b+u$ and $g=(p-2)b-u$. At $v=0$ these are all the claimed necessary equations.

<!-- page -->

## B5 · Explicit realization at zero skew

Take $b=0$ and $P=p$ for odd $p$, $P=2p$ for even $p$. Index cyclically from zero. Put defects at the outgoing edges $i\equiv0\pmod p$ and take $C_i=1-2D_i$. Choose a fair initial spin $X_0$. Here X denotes the spin, independent of the window notation above. Keep $X_{i+1}=X_i$ at defects and negate it elsewhere. The number of flips is even.

Choose one threshold $J$ uniformly in $0,\ldots,p-1$. For each nondefect edge $i$ of residue $r$ with $X_i=-1$, assign its two slots A signs $(+,-)$ when $J<r$ and $(-,+)$ otherwise. Such pairs are disjoint because the spin flips. Fill every remaining slot by positive A. Put $B_i=X_i A_i$.

To check the edges, write
$$
 \ell_i=(A_i-B_i)/2+(A_{i+1}+B_{i+1})/2 .
$$
At nondefects both terms vanish or the two paired signs cancel. At defects a negative spin selects the uncovered first slot, a positive spin the uncovered second. Hence $\ell_i=D_i$.

Represent a slot's residue by $1\le r\le p$. Conditional on negative spin the mean of A there is $2r/p-1$, including the uncovered endpoint $p$. Conditional on positive spin it is $1-2(r-1)/p$, including the uncovered start 1. Thus every slot has mean $t$. C is fixed before the common sign is applied. Every AC lag after phase averaging has mean $k$. Negative A signs cannot be adjacent. Inside a pair they are separated, and between consecutive pairs a negative last sign requires a positive first sign on the next pair by threshold monotonicity. A defect has at least one positive endpoint. Thus $a=2t-1$. The spin mean is zero, and B4 gives the other entries.

<!-- page -->

## B6 · Realizing the odd endpoints

Suppose $p$ is odd. To obtain $b=\sigma/p^2$ for $\sigma=\pm1$, let $M=(p+\sigma)/2$. Use $p$ equally weighted rows, $M$ starting with positive spin and $p-M$ starting negative. In each group of size $N$ number its rows $J=0,\ldots,N-1$. Use the same paired edges as in B5 but assign the first sign positive exactly if
$$ 2J<r-M+N. $$
Each paired start has $1\le r<p$. For even $r$ its group has $N=M$ and the right side is $r$. For odd $r$ its group has $N=p-M$ and the right side is $r-\sigma$. Both are even and lie in $[0,2N]$. The signed sum among rows starting a pair there is $r-M$. This formula extends to $r=p$ for negative-spin uncovered slots, contributing $p-M$.

At residue 1 the positive-spin uncovered slots contribute $M$. At every later residue $r$ the other contribution is the negative of the starts at $r-1$, namely $M-r+1$. Hence **each column sums to one**. This proves the lag identity as in B5. Monotonicity within each group again excludes consecutive negatives. For each row the spin sum over a period is its starting spin, giving $b=(2M-p)/p^2$. Mixing the endpoint plans with weights $(1\pm b p^2)/2$ realizes every allowed skew. For even $p$, B5 already realizes the only allowed value.

The construction has isolated defects, so $e=1-4t$. In B4 this makes $w_{-1}=w_0+2t^2$, giving $i=E[BC']=(p-2)b+2t(1-3t)$. This proves Theorem 12.4 at minimum repetition. [drift.py](drift.py) implements the test in the eight requested coordinates and returns exact rows.

<!-- page -->

## B7 · Original preparation and dilution

For a feasible target of Theorem 12.4 orient each prepared point as in B1, **without** resampling its phase. At each fixed date $i$ the oriented expectation satisfies
$$ (1-2t)E A_i=E[A_i\bar C]=k . $$
The first equality uses the forced majority on every individual word. The second averages the original fixed-date endpoint equations over the second date. Hence $E A_i=t$ and $E[A_i D_j]=t^2$ for every pair of dates. The repeat rate of A equals its mean, so no negative repeat occurs. Thus $N_i=(A_i+A_{i+1})/2$ is the indicator of an A repeat and
$$ \Pr(N_i=1,D_j=1)=t^2 .$$
Every word contains both events somewhere. A chosen atom belongs to at least one of these coincidences, so its weight is at most $t^2$. This gives $p^2$ as a lower bound. The constructions use at most $2p$ rows, $P$ phases and two signs. This proves Theorem 12.5.

**Dilution.** Use A equal to the word `-+-++-+-` and B equal to `++++----`. Independently select C uniformly from the two constant and the two alternating words at length eight. The [filler](data/filler.json) has all AC offsets zero, $d=j=1/2$, $a=f=-1/2$ and every other entry zero. It has $s=\delta=z=0$. Mix nine tenths of this law with one tenth of the centered construction. Every correlation now has magnitude at most $11/20$, yet $2z/\delta=p$ so the longest orbit is at least $p$. The construction uses a common period dividing $\operatorname{lcm}(P,8)$.

The repeat and defect probabilities in this proof are consequences of the common word table. They do not permit an extra release, a reset or a new preparation between reads.

<!-- page -->

## B8 · Exclusions with nonzero slack

Return to arbitrary 34678 data. Orient as in B1 and put $d_*=E|\ell-D|$. I claim $d_*\le6H_t/t^2$. When $h$ is outside $[t/2,3t/2]$, the word contributes at least $t^2/2$ to the slack by B2, and the absolute error is at most three. Inside this interval, the table in B2 shows that each mismatch costs at least $t$ above its column minimum. The average of the column minima plus $2t^2$ is nonnegative. So the error there is at most $3/t$ times the slack. Averaging proves the claim.

Write $m=E A=E\ell$. We have $|s-m|\le3d_*$ by checking the five integers against $D\in\{0,1\}$. For any offset $E[A_iD_j]=(m-k)/2$. In particular the expected product of the length-$n$ D sum and the length-$(n+1)$ A sum equals $n(n+1)(m-k)/2$.

Take the expectation of the B3 window product. Expand the original expression first. Its linear terms already give $-(2n+1)m$. Replacing $E[L_n S_{n+1}]$ costs at most $n(n+1)d_*$. Replacing $m$ by $s$ then costs at most $3|n(n+1)/2-(2n+1)|d_*$. Their sum is at most $4n(n+1)d_*$ for $n\ge1$. B3 proves Theorem 12.6.

For a violated affine row with deficit $v$ and nonconstant coefficient norm $M$ in $\ell^1$, the closed cube of radius $v/(2M)$ still violates it. [The checker](checks/gaps.py) gives 41 examples. The join estimate of [10 §5](../10/REPORT-10.md) even rejects the corresponding balanced block test at any length greater than twice the reciprocal radius. This last bound is sufficient, often very large.

<!-- page -->

## B9 · Bounding the missing repeat probability

Remove the assumption of minimum A repetition. Keep equality from B2 and write $t=1/p$, $X_i=A_iB_i$, $U_i=(A_i+B_i)/2$, $V_i=(A_i-B_i)/2$. For every slot,
$$
 D_i=V_i+U_{i+1},\qquad G_i=(U_i-V_{i+1})/2 .
$$
The three possibilities are as follows.

* At $D_i=1$, exactly one term of $V_i+U_{i+1}$ is nonzero, equal to one. The spin stays fixed, at least one A endpoint is positive and $|G_i|=1/2$. B repeats precisely when both A signs are positive. This contributes $E[D_i(A_i+A_{i+1})]/2=t^2$.
* At $D_i=0$ with negative spin, the spin flips, the A signs are opposite, B repeats and $G_i=0$. This transition has frequency $(1-t)/2$ since opposite spin changes occur equally often on a cycle.
* At $D_i=0$ with positive spin, the spin flips and $G_i=(B_i+B_{i+1})/2$. Its absolute value counts a B repeat.

Thus
$$ r_B=(1+d)/2=t^2+(1-t)/2+E[(1-D_i)|G_i|]. $$
We need a lower bound on the last term. At any fixed positive distance $j$, put $d_j=E[D_iD_{i+j}]$. With $w_j$ as in B4,
$$
 E[G_i D_{i-j}]=(w_j+w_{j+1})/4
 =(t+b-2jt^2)/2+\sum_{r=1}^{j-1}d_r+d_j/2 .
$$
The A terms cancel by B2. Likewise $-E[G_i D_{i+j}]$ has the same formula with $-b$ replacing $b$, by $w_h+w_{1-h}=2b$. Adjacent defects may occur. Dropping their contributions before summing could count the same repeat too many times.

<!-- page -->

## B10 · Exact overlap cancellation

At edge $i$ count defects in the preceding $n$ and following $m$ slots by $P_i,F_i$, excluding $i$ itself. Pointwise,
$$
 G_i(P_i-F_i)\le (1-D_i)|G_i|+
 \binom{P_i}{2}+\binom{F_i}{2}+D_i(P_i+F_i)/2 .
$$
For a marked edge use $|G_i|=1/2$. Otherwise use $|G_i|=0$ or 1 and $r\le1+\binom r2$ for nonnegative integer counts. This proof also works when a window wraps. [Lean](proof/Overlap.lean) checks the two integer cases after doubling.

Average this inequality. In the past window, the pair term contributes $\sum_{j=1}^n(n-j)d_j$ and the marked term contributes $\sum_{j=1}^n d_j/2$. These are precisely the extra terms obtained by summing B9. The future terms cancel in exactly the same way. Consequently
$$
 2E[(1-D_i)|G_i|]\ge
 \sum_{j=1}^n(t+b-2jt^2)+\sum_{j=1}^m(t-b-2jt^2).
$$
Take $n=\lfloor(p-1)/2\rfloor$ and $m=p-1-n$. Replace the second index by $p-j$ and use B4's parity bound. The right side becomes
$$
 \sum_{j=1}^{p-1}|t+b-2jt^2|=2n(p-n-1)t^2 .
$$
For odd $p$ the two halves have equal lengths and the $b$ terms cancel. For even $p$ we have $b=0$, with a zero middle term. Substituting $r_B=1-2t+2t^2-v/2$ from B4 proves
$$
 0\le v\le v_*:=1-3t+2t^2-2n(p-n-1)t^2 .
$$
The next page proves sharpness without additional observations.

<!-- page -->

## B11 · Attaining the entire interval

Take a B5 centered construction for even $p$, or either B6 endpoint for odd $p$. Group the rows by initial spin. Inside each group the rank $J$ is uniform on $0,\ldots,N-1$. At each paired start of residue $r$ with $\lfloor r/2\rfloor$ odd replace $J$ by $N-1-J$ for that pair only. This is one deterministic assignment of a word per initial rank. The entire group keeps the same spin sequence and defects. At every slot the distribution of A is unchanged, so all its endpoint lags survive. The pair signs remain opposite, hence $\ell=D$ still holds. Negative A repeats are now allowed.

Fix an edge of residue $j=1,\ldots,p-1$. On rows starting this edge with negative spin $G$ vanishes. Given positive spin at this edge, the two A signs come from the end of the previous pair and the start of the next, with a fixed positive slot at an uncovered end. Away from those ends, write $S,T$ for the two paired starts. Then $G=-(S+T)/2$. Their start residues differ by two, so their thresholds now use opposite ranks. Two initial segments of sizes $a,b$ approached from opposite ends have common members only if $a+b>N$. Both complements overlap only if $a+b<N$. Thus $G$ cannot take both strict signs. The same holds when a slot is fixed positive. The conditioning on local spin fixes which initial-spin group is active at that date. In the even construction the two laps exchange groups, with identical rank laws at a given residue.

Consequently the mean absolute value at this residue equals the absolute mean. The defects are exactly $p$ apart. B9 gives the contribution from residue $j$ as $|E[G_i D_{i-j}]|=|t+b-2jt^2|/2$. Summing gives equality in B10. The zero and maximum plans have identical $p,b$. Mix the two to realize any intermediate excess. For odd $p$ mix the two skew endpoints as well. The extra rows of B6 still hold. This proves Theorem 12.4 in full. [Constructor](boundary.py) · [Exact cases](data/boundary.json).
