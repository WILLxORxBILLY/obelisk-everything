# Precision at the first possible period

[Study](README.md) · [Integer certificate](period.py) · [Exact data](atlas/period.json) · [Execution log](period.log)

The [finite-order obstruction](../carrier/README.md#33-even-rational-masses-suffice-for-the-obstruction) rules out exact recurrence at rational record masses for **every** literal counted repair, even with irrational posteriors. We quantify the price of approaching that boundary. All distances below use the full signed pair on its named closure, so a rare row cannot be hidden by its probability. The constructions keep the three target moments exact, with no adjustment of the cone coordinates.

## 1. Which kind of periodic approximation?

On a mixed row the signed turn is the rotation with cosine $m_i$. A pure negative row requires even period. For target period $P$ and horizon $L$ in **periods**, ask
$$
 E_{P,L}=\max_{1\le j\le L}\|Q^{Pj}-I\|\le e,\qquad
 b(e)=\arcsin(e/2)/\pi,\qquad 0<e<\sqrt3.
$$
The norm is Euclidean operator norm. Equivalently compare $Q^{n+Pj}$ against $Q^n$ at any start $n$. Write $\alpha_i=\arccos(m_i)/(2\pi)$, with the same formula on pure signs, and $\|x\|_{\mathbb Z}$ for nearest-integer distance. Then exactly
$$
 E_{P,L}\le e \ \Longleftrightarrow\
 \max_i\|P\alpha_i\|_{\mathbb Z}\le b(e)/L .
$$
Indeed if all multiples through $L$ lie within $b<1/3$ of integers, consecutive signed remainders differ from the first remainder by an integer of magnitude at most $3b<1$ after taking their difference. Hence no wrap occurs. The converse follows by addition and the chord formula. At the endpoint $b=1/3$ a step of $1/3$ can wrap.

For **synthesis** by a period-dividing-$P$ rotation on each same labelled plane, require the powers of the two rotations through ordinary tick $T$ to differ by at most $e$. The exact test instead is $\max_i\|P\alpha_i\|_{\mathbb Z}\le P b(e)/T$ by choosing the nearest grid angles. The grid surrogate need not satisfy the original moment constraints. Replacing a signed plane by a larger device with only terminal mean obligations would again change the problem.

## 2. A variable period and a fixed repair

These tests give a finite sharp search for the first permitted $P$. For example write $C_n$ for the Chebyshev polynomial $C_n(\cos x)=\cos(nx)$. For the original H=1 and H=13 repairs the squared return norm at even $P$ is exactly
$$
 \max_{i\ {\rm mixed}}2(1-C_P(m_i)).
$$
The successive strictly better even periods through 600 are $2,12,52,64,116,180$ and $2,10,12,58,360,418$ respectively. The first return meeting any rational tolerance through $L$ can be found by exact rational comparisons at $P,2P,\ldots,LP$. In dimension $k$ distinct mixed angles, the pigeonhole principle on $0,2\alpha,\ldots,2D^k\alpha$ modulo one guarantees an even $P\le2D^k$ for $D=\lceil L/b(e)\rceil$ by equal boxes of side $1/D$. As $L$ increases the first feasible period must diverge for either repair. This is an exact decision procedure with a uniform upper bound, without a claim of an optimal general Diophantine exponent for these particular angles.

Even if the repair varies, let $B$ be a common denominator of its **record masses**. Snap each angle to the nearest grid value. Every cosine changes by at most $\eta=2\pi b(e)/(PL)$. If the snapped first and second moments of the cosine agree exactly with the targets, report 20 gives $E[\bar m(1-\bar m^2)]\le U/2$, missing $dU$ by at least $U(d-1/2)=10/1029$. This is impossible for $2\eta<10/1029$ by the derivative bound. Otherwise at least one of the first two cosine harmonics differs. In the real cyclotomic field of degree $D=\max(1,\varphi(P)/2)$ multiply its difference by $294B$. This gives a nonzero algebraic integer, all conjugates of magnitude at most $588B$. Its integral norm has modulus at least one. Since the second harmonic changes by at most $2\eta$ in angular distance, necessarily
$$
 2\eta\ \ge\ (294B)^{-1}(588B)^{1-D}
$$
in the small-error regime. This lower bound is uniform in the number of rows.

## 3. A sharp split at period twelve

The smallest possible exact period even with arbitrary mass splitting is 12. For $P\le11$, a mixed grid cosine is at most $\cos(2\pi/11)<d$. A sequence of snapped laws with errors tending to zero would have a subsequential limit on this finite grid satisfying the literal identities, impossible by the defect-weighted mean. Period 12 permits the irrational split of report 20.

Set $\rho=b(e)/L$ and take $P=12$. As $\rho\downarrow0$, minimizing over repairs within the indicated contracts gives

* Only record masses on a common grid $1/B$, real posteriors allowed. The least $B$ is $\Theta(\rho^{-1/2})$.
* All joint sign and record masses on a common grid $1/N$. The least $N$ is $\Theta(\rho^{-1})$. In particular the least **uniform auxiliary copy count** $H$ for deterministic repartition of the actual packet satisfies $H=\Theta(\rho^{-1})$.
* In the narrower construction with only one mobile mixed value and the second fixed at $1/2$, others pure, the least $H$ is $\Theta(\rho^{-3/2})$.

The corresponding leading bit costs are $1/2,1,3/2$ times $\log_2(1/\rho)$ up to bounded additive terms. These are **minimum budgets** with a free choice of denominator up to the budget. They do not assert feasibility at each prescribed integer denominator.

**Record masses.** The degree-two bound gives the first necessity. For sufficiency set $s=\sqrt3/2$. Use mixed cosines $s,1/2,0$ and pure signs. Give them defect shares $w,1-w-\xi,\xi$ with $\xi=1/1000$ and $w=(d-(1-\xi)/2)/(s-1/2)$. These are strictly positive. Assign each mixed mass $U$ times its share divided by $1-m^2$ and fill the pure signs to restore the mean. Their masses are positive since the mixed total is at most $4U<1-d$, and all mixed means are nonnegative. All masses belong to $\mathbb Q(\sqrt3)$.

Replace $\sqrt3$ in the linear forms for the masses by Pell approximants $p/q$ with $p^2-3q^2=1$. Normalization persists. Errors are $O(q^{-2})$ at common denominator $O(q)$. Adjust the three mixed cosines to restore moments one through three. Their Jacobian has columns $M_i(1,2m_i,3m_i^2)^t$, invertible by the three distinct values. The implicit function theorem gives changes $O(q^{-2})$, also in angle since these values are interior. Successive Pell denominators have bounded ratio by multiplication by $2+\sqrt3$. Conditional splitting by sign realizes the prescribed law on the old marginal. It can require irrational probabilities.

**Joint necessity.** Write $M_i=n_i/N,\ m_i=k_i/n_i$ with integral counts. If $N\eta$ is bounded below by a fixed positive constant we are done. Otherwise take $N\eta<1/2000$. Every value snapped to a rational grid point equals it exactly by the denominator bound $2n_i$. All snapped squares lie in $\frac14\mathbb Z$. As $E m^2=143/147$, their average must equal it exactly since $2\eta<1/(588N)$. There must be at least one irrational grid destination, or we have an exact recurrent repair.

On rows snapped to $\pm s$ write $J=\sum n_i$, $K=\sum |k_i|$. The average square of the absolute cosines there is exactly $s^2$. Consequently
$$
 0<s-K/J=\frac{\sum n_i(|m_i|-s)^2}{2sJ}\le \eta^2/(2s).
$$
But $3J^2-4K^2$ is a positive integer, hence $s-K/J\ge1/(8J^2)$. This proves the stronger lower bound. The actual packet has $N=150528H$.

## 4. An exact quadratic allocation

A direct single adjustable cosine wastes a power of the Pell denominator. Here is an explicit cancellation across **nine** mixed outputs. This is a feasibility witness with large constants. It optimizes the exponent, with no small-device claim.

Use variable $x$ close to $\sqrt3$. In each row use $n=(x-a)(x-b)$ omitting the second factor for a dash. Choose $k$ by taking the remainder of $xn/2$ modulo $x^2-3$ for type S, or of $n/2$ for type H, then adding $j(x^2-3)$ and multiplying by the indicated sign. The unnormalized mass and signed mass of the row are $cn,ck$. The negative $c$ in the last line compensates for $n<0$.

~~~
 a   b    type     j    sign         c
-3  -2      S     3/4     +       27991360512
-3  -2      S      9      +           3770388
-3   –      S    -1/4     +        3539137536
-2  -1      S      1      +       12478029102
-2   1      S      1      +       19146244590
-2   –      S     -9      −           4458564
-2   –      H     -9      +           8518697
-2   –      H      9      +           5303287
 2   –      S     1/2     +       -6807681936
~~~

**Polynomial identity.** Write $W_j=\sum cn(k/n)^j$ for $j=0,1,2,3$. In increasing powers of $x$, the four coefficient rows of $2W_j$ are

~~~
357807384000   386611445088   119238809184
289630850652   357730249536    96748581204
268474774788   289944761832    89380146636
216466965099   268290776160    72808886205
~~~

One exact proof is interpolation. Multiply the differences by the product of the nine squared denominators. The degrees are at most 38. [The checker](period.py) verifies the four equalities at all integers 4 through 44 by rational arithmetic. A changed cubic constant fails. No statistical fit enters this step.

Put $Z=(W_1-W_3)/(dU)$. Add a zero-bias row of mass $Z U-W_0+W_2$ and divide the remaining mass up to $Z$ between pure signs with total signed contribution $Zd-W_1$. The resulting normalized first three moments are exactly $d,1-U,d(1-U)$. Every mass and each mixed sign count is strictly positive near $\sqrt3$. To verify, lower-bound each unnormalized quadratic by summing the smaller endpoint value of each monomial on $[1.73205,1.73206]$. All these bounds are positive. The denominator lcm of the unnormalized mass and signed-mass polynomial coefficients is 32.

Now set $x=p/q$ as in `3. After multiplication by $64q^2$, all **sign counts** are integers of total $O(q^2)$. All mixed biases differ from their grid values by $O(q^{-2})$ by smoothness, including the sign-reversed sixth row. Pure signs and the zero row are exact. Thus normalized joint masses have a common denominator $O(q^2)$ at error $O(q^{-2})$. This proves the exponent claimed.

To implement on the packet take as $H$ the least common multiple of the denominators of the normalized sign masses multiplied by 150528 (multiply the masses before reducing). For each sign, allocate residues modulo 512 from the $2048H$ unit copies. At most $12\cdot511$ are needed, so threefold replication suffices even for the smallest admissible example. Bundle the unused unit copies by 512 and allocate them along with the flat copies to fill the remaining multiples. This is a deterministic mapping of the old words and uniform labels. For the examples the residues fit without replication. The [saved counts](atlas/period.json) are integers, including the large ones. The resulting observation is different from the two fixed labels of Report 20.

## 5. Why the narrower split costs more

Keep just two mixed posteriors, $y$ and $1/2$. Literal forces $y\ge d$, so in the small-error regime $y\to s$. Its mass is necessarily
$$
 M_y=\frac{U(d-1/2)}{(1-y^2)(y-1/2)}.
$$
If $y=a/b$ is reduced, the right side is a fixed rational times $b^3/((b^2-a^2)(2a-b))$. Here $\gcd(b,b^2-a^2)=1$ and $\gcd(b^3,2a-b)$ divides eight. Its denominator is therefore $\Theta(b^3)$ near $s$. The irrationality bound gives $b=\Omega(\rho^{-1/2})$. Conversely take $y=p/(2q)$. The second mixed mass is $4(U-M_y(1-y^2))/3$. After multiplying the first mass by $y$ its denominator still divides a fixed multiple of the same product, so pure masses and joint signs cost only $O(q^3)$ on one common grid. Positivity holds by continuity at the period-12 split. The packet allocation works as above.

The unrestricted construction eventually saves a full half-logarithm of precision. The recorded finite examples also show why the exponent comparison cannot be used as a small-budget recommendation. At $p/q=1351/780$ the nine-row construction uses $141911148926148217$ labels before possible simplifications, against $7295312409$ for the narrower one. Their actual return errors differ.
