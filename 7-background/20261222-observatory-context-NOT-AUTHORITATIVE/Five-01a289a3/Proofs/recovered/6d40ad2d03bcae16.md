# The price of a minimum signal

Use the public schedule in the [Question Probability Theorem](Ladder.md). There are $N=255$ nonconstant binary parities of the eight input coordinates. Each row brings an independent new input pair from a fixed unknown law. The two writers cannot communicate. Their only record across the delay is the reserved memory. The fresh source and the public program are free. After writing, the controller chooses a question, with conditional probabilities $q_t$ given the program and preceding answers. It sees only the product of the two answer signs. Its conditional expectation on inputs $x,y$ is $\beta_t\chi_t(x+y)$. We require $\beta_t\ge f>0$ on **every row for every mask**, including masks that the controller need never choose. A floor $f$ means correctness of at least $(1+f)/2$ for each parity sign. The whole experiment must decide zero match probability versus at least $1/128$ with success at least 95% for every admitted law.

We price fixed whole binary widths on each arm, summed and multiplied by the number of rows reserved. A separable quantum source may correlate the stations classically. An unrestricted source may supply entanglement. The caps on the conditional probability of each question are
$$
\lambda_j=\frac{1}{2^j-1}+\frac{1}{1378}\quad(2\le j\le7),\qquad \lambda_8=\frac1{255}.
$$
The sizes $2^j-1$ describe menus in the construction. Only the probability cap constrains competing strategies.

## The Strength Schedule Theorem

For each interval below the minimum bill equals the indicated width $G$ times $R_0=175927$. It is attained at that number of trials. Each decimal is an exact rational lower endpoint. The upper endpoint for a row is in the last column. Both endpoints are included except that $0$ means all strictly positive floors up to the upper endpoint. Dashes give no assertion. The intervals are certificates of optimality, with no claim that all endpoints are transition points.

| Type and width | $j=2$ | $j=3$ | $j=4$ | $j=5$ | $j=6$ | $j=7$ | $j=8$ | Through |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Ordinary or separable 10 | .075 | — | — | — | — | — | — | $1/9$ |
| Ordinary or separable 12 | .165 | .152 | .125 | — | — | — | — | $1/5$ |
| Ordinary or separable 12 | — | — | — | .060 | — | — | — | $1/7$ |
| Ordinary or separable 14 | — | .333 | .313 | .266 | .140 | — | — | $1/3$ |
| Ordinary or separable 16 | .703 | .699 | .689 | .669 | .617 | .423 | 0 | $1$ |
| Unrestricted quantum 8 | .491 | .483 | .464 | .421 | .295 | 0 | 0 | $1$ |

For example, at $j=6$ the floor $1/3$ forces a bill of exactly $14R_0$ ordinary bit uses or separable qubit uses, and exactly $8R_0$ unrestricted qubit uses. These are minima of total billed storage over all allowed trial counts. They need not be peak-width minima if repetitions are free.

**Attainment.** Use the balanced schedules from [Ladder](Ladder.md). Their menus are the nonzero vectors of $j$-dimensional spaces and each mask receives exactly $R_0/N$ total selection mass. In the [construction by subspaces](Spread.md), use the following pairs of local width and perfect dimension in the order of the first four rows of the table,
$$
(w,h)=(5,2),\quad (6,4),\quad (6,5),\quad (7,6).
$$
Extend each public menu space to dimension $h$ by any fixed basis extension. Identify it with the perfect part of that code by an invertible coordinate change. The remaining masks have respective strengths $1/9,1/5,1/7,1/3$. Storing the two inputs directly or using four Bell pairs as in [Frontier](previous/Frontier.md) gives the last two rows with strength one everywhere.

Every selected sign is perfect. The mean vote for the match hypothesis, averaged over rows, is $(256\Pr(X=Y)-1)/255$ by character orthogonality. Hence the average correctness probability is at least $(1+1/255)/2$. The independent votes meet the [Unequal Vote Theorem](Clock.md) since $R_0/255>1$. The majority success is at least the clean binomial success, which exceeds $0.9500004289$. If every mask must be selected with positive probability on every trial, replace the late draw by an independent uniform draw with probability $10^{-13}$. This preserves the cap and all calibration conditions. Coupling costs at most $R_0\,10^{-13}$ in confidence.

**Exclusion.** The opposing laws in [Clock](Clock.md) force at least $R_0$ trials, even at unlimited storage. A competitor of total width $g<G$ with bill no larger than $GR_0$ can reserve at most $T=\lfloor GR_0/g\rfloor$ trials. A zero-width arm cannot transmit a nonconstant parity because the other marginal is independent of the first input. Thus it suffices to check the unordered positive splits of each $2\le g<G$.

Use the next two theorems at the lower endpoint of each interval. In all but one case the first theorem forces conditional average strength at most $(R_0-2)/T$ on every row and history. The [Random Exposure Theorem](Ladder.md) then bounds success by the failed clean count $R_0-2$. The exceptional case has $j=3$, $G=14$, $g=13$, split $6+7$ and $f=.333$. The first theorem forces conditional mean strength at most $.941$ and the second theorem excludes this last case. Stronger floor requirements preserve each exclusion. The [rational checker](Schedule.py) and [log](Schedule.log) cover 23 intervals and 784 smaller splits counted across the intervals. This proves optimality. ∎

## The Two Budgets Theorem

On one row, put $B=\sum q_t\beta_t$, $s=1/\lambda$, and let the widths be $a\le b$. Write $c=1$ for ordinary or separable and $c=2$ for unrestricted quantum. Set $X=\min(N,2^{ca}-1)$ and $Y=\min(N,2^{cb}-1)$. Then $sB^2\le X$ and
$$
(N-s)f\le
\begin{cases}
\sqrt{XY}-sB,&B^2Y\le X,\\
\sqrt{(X-sB^2)(Y-s)},&B^2Y>X .
\end{cases}
$$

**Proof.** The [Schmidt Capacity Theorem](previous/Frontier.md) gives numbers $a_t,b_t\in[0,1]$ with $\beta_t\le a_tb_t$, $\sum a_t^2\le X$, $\sum b_t^2\le Y$. Explicitly use root mean squares of the local Fourier amplitudes over pure components and coins, then Cauchy–Schwarz over these components at each mask. The capacity proof bounds the local sums, and the bound $N$ follows from each amplitude being at most one. Fresh reader coins independent of writing may be included in this average. Use $A=\sum q_t a_t^2$ and $C=\sum q_t b_t^2$. Then $AC\ge B^2$, $A,C\le1$, and $sA\le X$, $sC\le Y$ since $sq_t\le1$. Applying Cauchy–Schwarz with the remaining weights gives
$$
(N-s)f\le\sum_t(1-sq_t)a_t b_t
\le\sqrt{(X-sA)(Y-sC)}.
$$
For $B>0$ decrease $A$ to $B^2/C$. The product on the right is $XY+s^2B^2-s(XC+YB^2/C)$. Its maximum for $0<C\le1$ is at $C=\min(1,B\sqrt{Y/X})$. This proves both branches. The first also holds directly by summing the products over all masks. The bound on the right decreases with $B$ in the feasible range, allowing rational comparisons at a proposed upper limit. ∎

## The Triple Exposure Theorem

Under the opposing populations let $z=1/255$. Suppose every strength is at least $0<f\le1/3$ and all conditional averages are at most $\rho$. Put $p=(\rho-f)/(1-f)$. With at most $T$ rows the worst-case success is at most
$$
J\left(T\left[p+(1-p)\frac f2\right]+f\right),
$$
where $J$ is the increasing concave interpolation of odd clean successes including the zero-trial point as in [Ladder](Ladder.md).

**Proof.** The two hypotheses give signs of bias $\pm z\beta_t$. A stronger experiment supplies independent marked signs with clean bias magnitude $z$ with probability $p$ and weak bias magnitude $fz$ otherwise. To simulate a row of conditional mean $B$, reduce the clean fraction to $(B-f)/(1-f)$ by randomly converting some clean signs into weak signs through independent flips. Given the resulting mark, choose the question proportionally to $q_t(\beta_t-f)$ for clean and $q_t(1-\beta_t)$ for weak, ignoring unused branches. The mixture gives $q_t$ and the precise conditional sign law. Induction covers adaptive choices, and unused trials may be discarded.

Condition on the original marks and collect the weak signs in triples. Let $P_\pm$ be the laws of one triple under the two hypotheses. Pair each outcome $u$ with its negative. The unordered pair has hypothesis-independent probability $P_+(u)+P_-(u)$. Given the pair the orientation has bias of magnitude
$$
d=\frac{|P_+(u)-P_-(u)|}{P_+(u)+P_-(u)}
\le\frac{3fz+(fz)^3}{1+3(fz)^2}\le3fz\le z.
$$
The maximum occurs when all three signs agree by multiplying the likelihood ratios. Expose one clean sign with probability $d/z$, orienting it according to the more likely outcome under the positive hypothesis. Otherwise choose a fair orientation. Averaging over pairs, exposure probability is $\mathrm{TV}(P_+,P_-)/z=(3fz-(fz)^3)/(2z)\le3f/2$ by summing the majority outcomes. Each leftover weak sign needs exposure probability $f$, so the at most two leftovers add at most $f$ above the per-sign rate $f/2$.

All exposure decisions are independent of the hypothesis and the clean signs. Conditional on that auxiliary randomness, the transcript can be obtained from the exposed clean signs. Their expected count is bounded by the displayed argument of $J$. Concavity proves the bound. For the exceptional split above, $T=189459$, $p=608/667$, and the expected count is at most $46820977839/266800<175925$, which cannot achieve 95%. ∎
