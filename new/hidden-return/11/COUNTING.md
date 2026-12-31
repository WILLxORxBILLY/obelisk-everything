# Appendix A · The interval argument

## A1 · A three-sign budget from two answers

Use the date convention and means in [§1–2](REPORT-11.md). Put
$$
 D_t=\{C_{t-1}=C_t\},\quad E_t=\{B_{t-1}=B_t\},
 \quad X_t=1_{\{B_t\ne C_t\}} .
$$
Here $r_C=(1+CC')/2$, $r_B=(1+BB')/2$ and $E X_t=H$. On signs, the exact identity
$$
 4\,1_{D_t}1_{\{a=C_t\}}=1+C_{t-1}C_t+a(C_{t-1}+C_t)
$$
holds pointwise. For $a=A_s$ each of the last two expectations is $k$, even at adjacent or identical dates by the tail lift. Consequently
$$
 \Pr(D_t, A_s=C_t)=q=(r_C+k)/2.
$$
This holds for every pair of fixed dates in the original law. Take representatives at nonnegative dates with $t\ge1$, using a full common period when necessary. The identity applies to counterfactual signs on the same hidden point, regardless of the public script's choice.

Time-average each seed uniformly on its own orbit for the next two counts. All fixed relative date expectations used below survive this averaging. In particular one can first average on the order of the permutation, which is a multiple of every orbit length. Put $b=AB$, $c=CB$, $f=AB'$, $g=CB'$, $j=BA'$. Three applications of the identity give
$$
\begin{aligned}
 l&=\Pr(D_t,X_t=0)=(2r_C+c+g)/4,\\
 x&=\Pr(E_t,A_{t-1}\ne B_t)=(2r_B-b-f)/4,\\
 y&=\Pr(E_t,A_t=B_t)=(2r_B+b+j)/4.
\end{aligned}
$$
The cancellation of $b$ in $x+y$ is useful. The lower bound itself does not require the $AB$ row.

<!-- page -->

## A2 · Count the good intervals

Cut a word at each arrival $t$ with $D_t$ or $E_t$. No cuts means no counted interval. With just one cut take a full circuit. Otherwise an interval consists of the slots $t,\ldots,t+h-1$ up to the next cut at $t+h$. Each interval has constant $X$ because both signs alternate at internal edges.

Count starts with $D_t$ and $X_t=1$. Their density is $r_C-l$. Require the end to have $E_{t+h}$. A failure ends at a $C$ repetition alone, so $X$ switches to zero there. Distinct failing intervals end at distinct events counted in $l$. At most another $x+y$ ends fail one of
$$
 A_{t+h-1}=B_{t+h},\qquad A_{t+h}=-B_{t+h}.
$$
Call the survivors good. Simultaneous repetitions count as one cut, and an end can also start the next interval. The density of good starts is at least
$$
 r_C-2l-x-y=-(c+g)/2-r_B+(f-j)/4=\alpha.
$$
At a good end,
$$ B_{t+h}=B_{t+h-1}=-C_{t+h-1}=(-1)^h C_t. $$
Thus $A$ matches $C_t$ at offset $h$ if $h$ is odd and $h-1$ if it is even. For $i\ge1$, let $g_i$ be the density of good starts of either length $2i-1$ or $2i$. Both require the **same** event in A1 at $s=t+2i-1$. Hence $g_i\le q$. This uses one bound for the two lengths together. It would be wasteful to allow $q$ separately to each.

If $P$ is the maximum supported orbit length, no group above $\lceil P/2\rceil$ occurs. Summing proves the first order bound, including the $q=0$ obstruction.

<!-- page -->

## A3 · Occupancy, seeds and parity

Let $J$ be the averaged fraction of slots covered by good intervals. Disjointness and $X=1$ throughout give
$$
 H\ge J\ge\sum_{i\ge1}(2i-1)g_i
 \ge (2n+1)\alpha-2\sum_{i=1}^{n}(n+1-i)q
 =L_n(\alpha,q).
$$
Indeed lengths in the first $n$ groups have the displayed maximum deficits from $2n+1$. All later groups contribute at least $2n+1$. For $q>0$, consecutive bounds differ by $2(\alpha-(n+1)q)$, so the maximum occurs at $\max(0,\lfloor\alpha/q\rfloor)$. This proves the occupancy part of Theorem 11.1.

Return to the original seed weights. The total weight of those seeds whose orbit has at least one good interval is at least $J$, since each contributes at most its own weight to $J$. Each such seed satisfies one particular event of A1 at some fixed dates. Those dates may depend on the seed. Its original weight is bounded by $q$ because the corresponding event has that probability in the original law. Thus $Nq\ge J$ for $N$ positive initial points. No uniform-phase assumption on the actual preparation has entered this lower bound.

**Odd-order check.** When $AA'$ is requested and the common period $p$ is odd, every $C$ word has a repeat. Choose such a repeat. Every $A$ flip has at least one endpoint agreeing with that repeated sign. Therefore the flip count is at most twice the number of agreeing slots. Bound this by twice the number of matches summed over *all* repeating edges and slots. Its expectation is $2p^2q$ by A1. Consequently
$$ p(1-AA')/2\le2p^2q. $$
A small three-sign budget and frequent $A$ flips can exclude odd clocks much longer than the shortest feasible even clock. This argument concerns an odd common period, not the presence of an individual odd orbit.

<!-- page -->

## A4 · An odd plan attaining the bound

Take $m\ge2$, $p=2m-1$, $r=1/p$, $q=r/m$, $k=2q-r$. Work on slots $0,\ldots,p-1$. Choose row $i$ uniformly in $0,\ldots,m-1$ and set $h=2i+1$. Before the common phase shift and sign flip, use
$$
 C_t=(-1)^t,\qquad B_t=\begin{cases}-C_t&t<h,\\ C_t&t\ge h.\end{cases}
$$
Set $A$ negative except at $h\bmod p$ and at $2((i+1)\bmod m)$ if the latter is nonzero. Call this the upper plan. The lower plan replaces $i+1$ by $i-1$. Both avoid $h-1$. In either plan the first exceptions cover the odd slots and zero once each. The second exceptions cover the positive even slots once each. So the row average of $A$ is $-1+2/m$ in every column. Since $C$ is common with mean $1/p$, the mixed endpoint mean at **every** offset is $k$.

The only repeats are $D_0$ and $E_{h\bmod p}$. The latter has $B=-1$ and neighboring $A$ signs $-,+$. All starts are good, $H=m/p$ and $c=g=-r$. Indeed the mean length is $m$ and $l=0$ in A1. Also $x=y=0$, so $f=2r-b$, $j=-2r-b$.

Each row sums to $-1$ in $B$. Starting with all-negative $A$ gives total product sum $m$. The first exceptions subtract $2m$. The other $m-1$ exceptions meet positive $B$ in every upper row that has one, and in just one lower row. Thus $b=-k$ above and $b=3k$ below. In the upper plan the positive slots form one circular run, so $AA'=1-4r$. Finally $BC'=-c+2E[1_{D_t}B_{t-1}C_{t-1}]=r-2k$ since the product at zero is positive except when $h=p$. This proves Theorem 11.2 by A2–3.

<!-- page -->

## A5 · Terminating decision on a larger sector

For 35678 take rational $0<r\le1/3$, $-r\le k\le0$,
$$
 3k\le b\le-k,\qquad 0\le H\le(1+r)/2.
$$
Set $r_B=r_C=r$, $c=1-2H$, $g=-2r-c$, $f=2r-b$, $j=-2r-b$. Reject out-of-range products. Then $\alpha=r$. The exact test is $q=(r+k)/2>0$ and $L=L_m(r,q)\le H$ for $m=\lfloor r/q\rfloor\ge2$. Necessity is Theorem 11.1.

For sufficiency put
$$
 d_m=m((m+1)q-r),\qquad d_{m+1}=(m+1)(r-mq).
$$
These are nonnegative and sum to $r$. Their quotients by the respective indices sum to $q$. Mix the A4 laws of indices $i=m,m+1$ with masses $(2i-1)d_i$. The masses sum to $2L-r\le1$ and contribute $\sum i d_i=L$ disagreement. Their aggregate tail is $2q-r=k$. Use the same upper fraction $(b-3k)/(-4k)$ in each law, taking all upper for $k=0$.

The remaining mass $w=1-2L+r$ must supply $H-L$ disagreement. If $w>0$, alternate $B,C$ with relative mismatch probability $(H-L)/w\in[0,1/2]$. Use constant independent fair $A$. If $w=0$ the hypotheses imply $H=L$. The filler contributes zero repeat rates, zero tail and zero $AB,AB',BA'$. Its $CB'$ is the negative of its $CB$. All entries follow by linearity.

At $H=(1+r)/2$ and $b=-k$ the filler has $CB=0$ when present. Its $AA'=1$ and $BC'=0$ complete exactly the full affine vector of §3. This proves Theorem 11.3. The three lengths divide $2(2m-1)(2m+1)$. At $r=k=0$ in the full slice the filler alone works.

<!-- page -->

## A6 · Why no fixed algebraic test works

Use the full affine slice of Theorem 11.3 in coordinates $(r,q)$, $k=2q-r$. The origin is included. The construction and inequalities hold also for real probabilities. The slice is cut out inside $0\le r\le1/3$, $0\le q\le r/2$ by
$$
 (4n+1)r-2n(n+1)q\le1\qquad(n\ge0).
$$
In particular $q=0$ forces $r=0$. For $n\ge2$ the indicated line supports the segment between
$$
 (r_n,q_n)=\left(\frac1{2n-1},\frac1{n(2n-1)}\right)
 \quad\text{and}\quad (r_{n+1},q_{n+1}).
$$
Both endpoints are attained by A4. The segment follows by mixing. The interior of each such segment has a feasible side and an excluded side in the slice, also with rational points arbitrarily close on each side. The slopes $(4n+1)/(2n(n+1))$ are distinct. The closed inequalities even constrain limits approached off the slice, so passing to the closure does not remove any segment.

Suppose a fixed finite real polynomial sign test agreed on all rational inputs. After affine substitution remove identically zero polynomials. At any point avoiding all remaining zeros the result is locally constant. Thus the product of the remaining polynomials must vanish on each of these segments. Restriction to each line is a univariate polynomial vanishing on an interval. Every such line therefore contributes its linear factor, impossible for a nonzero polynomial of finite degree. Real quantifier elimination gives the same obstruction with finitely many auxiliary real variables.

The proof applies to any projection retaining 35678, by necessity on the smaller set and the full construction for sufficiency. Swapping endpoints or reversing all word indices yields the three other five-step versions. Reversal compiles new forward words. It is never executed as a negative wait. [B3](CUTOFF.md) lists the resulting eleven menus. An unbounded integer index such as the floor in A5 is outside the excluded class of tests.

<!-- page -->

## A7 · Fixed noise floor and robustness

Put $e=1/10$, $a=1/3$. For the odd plan of A4 with $m\ge3$ use its upper version with mass $e$. Give constant $A=B=-C$ mass $u=a-er$. In the remainder $v=1-e-u$ alternate all three signs. Choose the relative signs $AB,CB$ independently with means $2eq/v,0$. Both are admissible. Use uniform phases and common fair sign throughout. Direct addition gives
$$
\begin{aligned}
 (AC,AB,CB,BB',AA',CC')&=(-a+2eq,a,-a,-a,-a+2e(1-3r),-a),\\
 (AB',CB',BA',BC')&=(a,-a,a-4er,-a+2e(r-k)).
\end{aligned}
$$
All magnitudes are at most $a$. The new $\alpha$ is $er$ and the new budget is $eq$. A2–3 give order at least $2m-1$ and seed count at least $m^2$. The mixture uses order $2(2m-1)$. For the full menu, A3 excludes every odd common period below $(1-AA')/(4eq)$, which exceeds this constructed even order. This proves Theorem 11.4.

**Even the noisy box is nonpolyhedral.** The limiting vector has zero budget and zero start bound. It is feasible with mass $a$ on the constant component, mass $e$ on independent constant $A$ with independent alternating $B,C$, and the remaining mass on three independent alternating signs. A polytope of feasible points or their closure in this box has finitely many vertices. At $q=0$ all satisfy $\alpha\le0$ by the closed occupancy inequalities for all $n$. At positive budget the ratios have a finite maximum over vertices. A nonnegative such bound would extend by convexity, contradicting the ratios $m$.

For each $m$ the strict inequality $\alpha>(m-1)q_{\rm new}$ survives sufficiently small perturbations. Mix in a sufficiently small positive mass of the realizable radius-$1/5$ cube of [10 C2](../10/FULL.md). Its interior supplies an open set of feasible laws with magnitudes strictly below $1/3$ still forcing order at least $2m-1$. Their distance from the boundary need not be uniform in $m$.
