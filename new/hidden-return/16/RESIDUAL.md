# A · Joint constraints on the three residual moments

## A1 · The precise question

One silent permutation W, arbitrary recurrent entrance waits, two fair binary releases, compulsory actual return to the source after the first. Draw one private preparation for the trial. A,C,B are deterministic signs at the current point. Use a prime for one wait. In order, the ten specified products and their expectations are
$$
\begin{array}{c|rrrrrrrrrr}
 &AC&AB&CB&BB'&AA'&CC'&AB'&CB'&BA'&BC'\\
 E&k&b&c&d&a&e&f&g&j&i .
\end{array}
$$
An AC tail constant after the first step forces $E A_s C_u=k$ at every pair of dates by adding whole periods. Call this saturation. Average over the common phase. Conversely any finite mixture of cyclic sign triples satisfying the equations implements the law. Draw a uniform phase and one fair common sign, use nondisplacing reads with actual identity undo. Each joint cell for signs $u,v$ and mean product $m$ is $(1+uvm)/4$. Conditional and adaptive two-read experiments follow. Negative offsets are mathematical comparisons.

Write $w_h=E B_0 C_h$, with $(w_{-1},w_0,w_1)=(g,c,i)$. Let $P_q$ average translations by multiples of $q$, or condition on the invariant sets of that translation for a two-sided stationary law. [Report 15 A1–4](../15/PHASE.md) proves that for even q the existence of a saturated law with
$$
 E B_0(I-P_q)C_h=0\qquad(h=-1,0,1)
$$
is equivalent to realization with C period dividing q. It resamples C conditionally, matching its neighbor product by interpolating common and alternating thresholds, then uses a balanced flow. A common W order dividing $12q$ suffices. The question here is whether to expect such a **joint** repair.

<!-- page -->

## A2 · Exact prime family

For prime $p\ge5$ let $t=1/p$, $u=2t(1-t)$, $v=(1-2t)^2$. Define
$$
 Y=(t-2t^2,0,u,v,2t-1,v,-u,-u,u,u),\qquad Z=Y-t^2 e_i ,
$$
where $e_i$ is the last coordinate vector. The background consists of all coordinates except $g,c,i$. The temporal rank $d_C$ is the dimension of the real span of C and its translates in the prepared stationary law. On a cyclic mixture it counts the union of occupied Fourier frequencies, counting both members of each complex pair. Indeed the shift is a finite order operator and interpolation isolates each distinct eigenvalue in the cyclic span. W order is the least common multiple of the lengths used, after discarding unused points.

**Theorem 16.1.** On Y each single BC request together with the background is attainable with C period two or a divisor. On all ten requests the minimum C rank is $2p-1$, the minimum even projection modulus is $2p$ and the least W order is $2p$. On Z each pair with the background is feasible. All three are incompatible even with a stationary saturated law.

![The alternating mode is absent on Y. Period two keeps no useful cross term on the plotted plan.](atlas/02.png)

<!-- page -->

## A3 · A quantitative joint test

Orient each word by a simultaneous sign flip so its C mean is nonnegative. Put
$$
 D=(1-C)/2,\quad x=\bar D,\quad L=(A+A'+B'-B)/2,\quad s=1+(a-d+f-j)/2.
$$
Here D is a mark indicator. Bars denote means on the same orbit. Expansion gives $EL^2=s$, $2ELC=2k+g-c$ and $E\bar L\bar C=k$ by saturation and $\bar L=\bar A$. For a stationary law take bars conditional on the invariant sets. The same last equation follows by Cesàro averaging AC, and the orientation is invariant.

**Lemma 16.2.** For any such law and $0<t\le1/5$,
$$
 H=(1-2t)(s-k)-t(c-g)+2t^2\ge0,\qquad
 |R|\le 24 H/t^2+\sqrt{2H},\quad R=2k+c-i-1+2t+e.
$$
In particular $H=0$ forces $x=t$ and $L=D$ almost surely.

**Proof.** Conditional on the invariant sets, H averages the following cost plus $2t^2$. The table gives $(1-2t)L^2-(1-2x)L+2tLC$, as in [12 B2](../12/RECIPROCAL.md).

| L | $C=+1$ | $C=-1$ |
|---:|---:|---:|
| $-2$ | $6-4x-12t$ | $6-4x-4t$ |
| $-1$ | $2-2x-4t$ | $2-2x$ |
| $0$ | $0$ | $0$ |
| $1$ | $2x$ | $2x-4t$ |
| $2$ | $2+4x-4t$ | $2+4x-12t$ |

The column minima are zero and $\min(0,2x-4t)$. Consequently $H\ge2E\min((x-t)^2,t^2)$.

<!-- page -->

## A4 · A forced price for moving i

If $|x-t|\le t/2$, the unique minimizing choice is $L=D$ and each error costs at least t above the column minimum. For example on negative C the gaps to zero and two are $4t-2x$ and $2+2x-8t$. The exceptional probability outside this interval is at most $2H/t^2$. Hence
$$
 E|L-D|\le 3(H/t+2H/t^2)\le9H/t^2,\qquad
 E|x-t|\le\sqrt{H/2}+2H/t^2 .
$$
Use Cauchy–Schwarz on the near set. Finally $2ELC'=2k+c-i$ and $2EDC'=1-2Ex-e$. Subtract to get $R=2E(L-D)C'+2(t-Ex)$. The bounds prove the lemma with room to spare.

Both targets have $H=0$. Y gives $R=0$, Z gives $R=t^2$. This proves the joint rejection. The test depends only on measured signs, with no claim that an infinite legal tail without recurrence automatically saturates.

**Which test is new?** [Report 13 B1–3](../13/PAIRS.md) already forces i on this equality surface and gives the order. The quantitative penalty also rejects off the surface. We next price the least rank over **all** completions, show why separate tests fail and obtain sharp minima with no support pruning at any finite depth.

**A limitation on attempted relaxations.** The disjointness of the Z requirements is about one positive law. The two-coordinate certificates below are complete cyclic realizations with AC at *all* offsets. Thus improving the time horizon of each separate pair solver, even to infinity, cannot suffice. A relaxation keeping a single joint positive-semidefinite matrix can impose further restrictions. Pairwise feasibility by itself makes no assertion that this stronger relaxation accepts Z.

<!-- page -->

## A5 · Why a short spectrum cannot hide a pair

**Lemma 16.3.** If one cyclic C word has oriented negative density $1/p$, then its shift rank is at least p. Below $2p-1$ it must be p-periodic.

**Proof.** Let n be its length, $p^a$ the exact p part of n. For the integer polynomial $\sum_{j<n}D_j z^j$ the value at one is $n/p$. If all primitive frequencies of orders $p,p^2,\ldots,p^a$ vanished, the product of their cyclotomic polynomials would divide it in $\mathbb Z[z]$. At one that product is $p^a$, impossible. One such order occurs, with the entire conjugacy class, also in C. Its nonzero mean adds frequency zero.

Below $2p-1$ the class must be order p since $\varphi(p^2)=p(p-1)$. Any additional order divisible by p costs at least $p-1$ further modes. The remaining orders therefore have common multiple m coprime to p. Write C as a sum of one function modulo p and one modulo m by Fourier inversion. All pairs of residues occur. If both real functions varied, their sum would take at least three distinct values, using the two minima, a mixed pair and the two maxima. Thus C is p-periodic.

With $H=0$ each oriented word has this density. If all were p-periodic each would have a single isolated minus per period, so $e=1-4t$. On Y the excess is $4t^2>0$. At least one word costs $2p-1$ modes. Its period is a multiple of p larger than p. This proves all lower bounds, including for even q by A1.

**Extension on the entire feasible face of 13 B1.** For the prime case with fixed adjacency $h=EDD'$ the least rank is p if $h=0$ and $2p-1$ if $h>0$. For the latter use $e=1-4t+4h$. In the former the p-periodic construction there suffices. When h is free minimize over its feasible interval.

<!-- page -->

## A6 · A simultaneous upper witness

Use the corner from [13 B6–7](../13/PAIRS.md). Write $N=(A+A')/2$, $X=AB$. Take p equally weighted units, period $2p$. List the positive sets of D and N, zero elsewhere.

| Units | D | N | $X_0$ |
|---|---|---|---|
| Two copies | $0,1$ | $1,p+1$ | $+1$ |
| One for each $2\le j\le p-1$ | $0,p$ | $j,p+j$ | $(-1)^{j+1}$ |

Start $A_0=-X_0$. Flip A except at N and X except at D. Put $B=AX$, $C=1-2D$. Parity gives positive A repeats, and the interleaving gives $B'-B=2(D-N)$. Count differences from D to N modulo $2p$. Each paired unit contributes $0,1,p,p+1$ and each regular unit contributes $j,p+j$ twice. Thus $E D_s N_r=t^2$ for every pair. The error $E D_s A_r-t^2$ alternates in r and is p-periodic since A is. It vanishes. AC saturates.

Mix equally with $(A_{-r},C_{-r-1},-B_{-r})$. This preserves saturation, $L=D$ and the mark counts, and zeros b. We have $a=2t-1$, $E DD'=t^2$, and $E DN=t^2$. Thus $d=1-2E|D-N|=v$. Multiplying $L=D$ by A and $A'$ yields $f=-u,j=u$. Multiplication by B and $B'$ gives $E BD=-u/2,E B'D=u/2$. Reflection gives $EB=0$ before global sign symmetrization, hence $c=u,g=-u$. A4 gives $i=u$.

All C words in this construction and the positive-h interpolations of 13 B6–8 are p-periodic or have exactly two adjacent marks modulo $2p$. Neither uses the alternating frequency. This proves attainability, including A5's extension.

<!-- page -->

## A7 · How to pass every pair

Here are finite certificates for all p at once. As $0\le t\le1/5$ set $\lambda=5t$. A quadratic vector $V(t)$ is the convex combination with weights $(1-\lambda)^2,2\lambda(1-\lambda),\lambda^2$ of
$$
 V(0),\quad 2V(1/10)-(V(0)+V(1/5))/2,\quad V(1/5).
$$
Use the indicated background of Y throughout. The entries below are the **actual** BC triples on three lifts. Each table entry is ordered $g,c,i$.

| Lift | At zero | Middle control | Right control |
|---|---|---|---|
| U | 0 | $(2,2,2)/10$ | $(8,8,8)/25$ |
| V | 0 | $(2,2,2)/10$ | $(7,8,7)/25$ |
| G | 0 | $(-2,-2,-2)/10$ | $(-8,-4,-8)/25$ |

The backgrounds of the three columns, ordered $k,b,d,a,e,f,j$, are
$$
 (0,0,1,-1,1,0,0),\quad (1,0,6,-8,6,-2,2)/10,\quad (3,0,9,-15,9,-8,8)/25 .
$$
See the nine explicit rational [word lists](data/residual.json) under `bernstein` in order `ci`, `minus`, `g`. To check each, sum the signed products over its phases, multiply by its weight and add. [Independent verifier](checks/audit.py) checks all twelve AC residues, every other column, total mass, positivity and two-step C periodicity.

Thus U meets c and i of Y, G meets g of both, and V meets c and i of Z. For Z take Y for g and c. For g and i mix Y with G in proportion $1/(4(p-1))$ on G, since G has $i=g=-u$. The change in i is exactly $t^2$. This finishes 16.1.

<!-- page -->

## A8 · Full-dimensional rational inputs

**Theorem 16.4.** Take closed sup-norm boxes of radius $\rho$ around $(1-\epsilon)Y$ and $(1-\epsilon)Z$, respectively, where
$$
 \epsilon=2^{-4p-10}p^{-6},\qquad \rho=\epsilon/(4(p^2+9p)).
$$
Throughout the first box the three minima of 16.1 are unchanged. Throughout the second every pair has a finite lift but no joint stationary saturated law exists. All individual observed binary pair cells are strictly positive. On the first box any finite block support graph can be completely unrestricted.

**Upper proof.** Write the perturbation as $\epsilon U$ with $\|U\|_\infty\le1/(4(p^2+9p))$. On independent fair triples at p cyclic dates weight the product law by one plus the following polynomial.

* Sum $U_k A_s C_r$ over all $p^2$ pairs.
* For each of the other nine entries sum its requested U coefficient times its signed product over all p starting dates.

The characters are distinct, centered and orthogonal under the product law, so this is a probability density at least $3/4$ giving exactly U, including all AC residues. It is invariant under phase and common sign. Mix with Y, or with the appropriate pair lift of Z, assigning the new law mass $\epsilon$. The positive solution adds only p-periodic frequencies within the nonalternating $2p$ grid. The same method works for separate pair lifts with the unused coordinate free.

To see the support assertion, reserve half the perturbation mass for independent signs cyclically repeated on any desired larger length. They give the zero vector for lengths at least three. Double the U coefficients on the other half. Every requested finite block then has positive mass in a suitable exact plan, though these larger plans need not attain either minimum. Thus even at unbounded finite depths support pruning alone cannot tighten the free graph. There the two-column and three-column ranks of the rational identity test of 15 A3 are two and three, respectively.

<!-- page -->

## A9 · Lower proof and decision rule

For either box $H\le6\epsilon$ by the linear formula, using $H(0)\le1$ and coefficient norm at most four. In the second $R>t^2/2$ by substitution, while $24H/t^2<t^2/4$ and $2H<t^4/16$. Lemma 16.2 rules it out. In the first $e>1-4t+2t^2$.

Suppose either $d_C\le2p-2$ or the order is below $2p$. Each individual C word has least period at most $M=2^{2p-2}$. For the rank bound there are at most M binary prefixes of length $2p-2$. More explicitly the first dependent shift is a linear combination of preceding shifts, and equal prefixes of length $2p-2$ have equal futures. The small-order alternative is immediate. A word with $x=t$ is p-periodic by A5 or divisibility, giving $e=1-4t$ on it. Since every other word contributes at most one, the exceptional mass must exceed $t/2$.

For each exceptional word $|x-t|\ge1/(pM)$ by integer denominators. A3 gives $H\ge t^3/M^2$, contradicting $6\epsilon<t^3/M^2$. Shorter even q is now excluded too. This argument bounds replacements, allowing arbitrary seed count.

**Algorithm.** Search primes near $1/k$. Indeed $1/(t-2t^2)=p+2+4/(p-2)$ and the small box changes this by less than $1/2$. Test box membership exactly. [residual.py](residual.py) returns the two minima and the perturbation, a numerical inequality certificate of rejection, or `outside`. The unscaled face is separately decidable by [13](../13/pairs.py) and A5. On the scaled centers even the one-test rank bounds still hold by dilution with period-two independent fair signs. No bound depending only on individual ranks and the forced block graphs can work there. **Dependence on the actual rational input remains essential.**

<!-- page -->

## A10 · An identity for the actual three projection errors

The rank argument concerns replacement. We can also price projection on the *same* law. Take any saturated stationary law, $V_h=(I-P_q)C_h$, $r_h=EB_0V_h$ and $K_h=E V_0V_h$. Allow any positive q here. Orientation commutes with $P_q$ since the common sign flip is invariant. Put $U=L-D$ in that orientation.

**Theorem 16.11.** For all h,
$$
 r_{h-1}-r_h=-K_h+2E U_0 V_h .
$$
On $H=0$ the exact residual triple, in order $g,c,i$, is
$$
 \boxed{(r_{-1},r_0,r_1)=(-K_0/2,\ K_0/2,\ K_0/2+K_1)}.
$$
In particular preserving **either** g or c by phase projection already forces $P_q C=C$. The cheap individual completions of A7 change the original law.

**Proof.** Stationarity turns the left side into $E(B_1-B_0)V_h$. Use
$$ B_1-B_0=1-C_0-A_0-A_1+2U_0 .$$
The constant has zero pairing. Saturation kills each A pairing separately, since averaging shifts by q leaves the same AC correlation. Orthogonal projection gives $EC_0V_h=K_h$. This proves the first formula, with the actual incidence error U retained.

At equality A3 forces $U=0$. The evenness $K_h=K_{-h}$ implies $r_h+r_{-1-h}$ is independent of h by differencing. Its Cesàro mean is zero in both directions because the shift-invariant projection of V is zero. This argument needs no mixing. Thus $r_{-1}=-r_0$. Use the difference equation at zero and one. Finally $K_0=\|V_0\|_2^2$ proves the claim.

Here the joint price is a squared prediction loss for the **specified phase information**, rigorous even if the graph admits no common identity for its three spectral columns. The subspace consists of invariant events under the q-step translation. It need not be observable by a device.

<!-- page -->

## A11 · A uniform error floor before any resampling

**Corollary 16.12.** With the same notation, put $\phi_q(y)=4\{qy\}(1-\{qy\})/q$ where braces denote fractional part. On every saturated stationary law,
$$
 r_0-r_{-1}\ \ge\ \phi_q(t)-4\sqrt{H/2}-44H/t^2 .
$$
On the entire positive box of A8, every even $q<2p$ therefore loses more than $t^2/2$ in at least one measured BC entry. This includes all starting laws, without a finite-orbit hypothesis.

**Proof.** Write $a_j=P_qD_j$. These random numbers lie in $[0,1]$ and are q-periodic. Their average over one period is x, since the resulting projection is invariant under one step and agrees on invariant tests. By conditional variance and stationarity,
$$
 K_0=4 E\,q^{-1}\sum_{j<q}a_j(1-a_j)\ge E\phi_q(x).
$$
At fixed sum one minimizes by filling whole slots before using a fractional slot. Replacing two fractional entries $a,b$ with the same sum by an extreme pair saves $2ab$ if $a+b\le1$, otherwise $2(1-a)(1-b)$. The periodic pieces of $\phi_q$ join continuously and have slopes bounded by four. Apply A4's bound on $E|x-t|$. The error term in A10 costs at most $4E|U|\le36H/t^2$ because $|V|\le2$.

For the stated q, $p\nmid q$ and $\{qt\}$ lies between t and $1-t$. Thus $\phi_q(t)\ge 2(1-t)t^2\ge8t^2/5$. With $H\le6\epsilon<t^4/1024$, the two deductions together cost less than $t^2/2$. The triangle inequality finishes the proof. [Exact checks](projection.py) cover 310 moduli, including odd ones for the identity, with all-offset reflection checked independently.

The floor does not imply undecidability. It obstructs low-period joint phase repair even where each one-entry completion is cheap. The least-rank result still needs A5, since a sparse spectrum can have a long period.
