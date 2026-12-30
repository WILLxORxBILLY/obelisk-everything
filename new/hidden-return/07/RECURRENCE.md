# Proof appendix · A missing endpoint on a recurrent clock

## A1. The seven-name input

**Theorem 07.1.** A one-vertex legal entrance, two fair binary releases, genuine cancellation and a single exceptional positive delay admit a rational target with all finite horizons exactly feasible but no finite closed realization. It lies at the missing endpoint of a rational line of finite realizations. Across that line no uniform bound on initial support or device size can use only the alphabet, guard and linear response rank.

Use a fixed permutation $W$, a name $a$ emitting a sign on the current point and applying a permutation, and a compulsory silent undo applying its inverse. The second query is terminal. The scripts are $W^i R_a\bar R_a W^j R_b$ with early stopping. At **every** $i$ use the following menu. Sign means are zero and a prescribed correlation $g$ specifies the whole pair law $(1+uvg)/4$ at $u,v\in\{-1,1\}$. Marginal fairness refers to each fixed pair. The observer may adapt to the first answer. Supply no time parameter and no observation of a hidden path.

Use the names $X,A,B,C,S_0,S_1,S_2$. At delay zero prescribe all pairs by the following symmetric matrix with diagonal one. The entries listed are in units of $1/768$.

$$
\begin{array}{c|rrrrrrr}
 &X&A&B&C&S_0&S_1&S_2\\\hline
X&768&60&240&60&0&0&0\\
A&&768&279&-210&279&279&279\\
B&&&768&279&116&116&116\\
C&&&&768&279&279&279\\
S_0&&&&&768&116&116\\
S_1&&&&&&768&116\\
S_2&&&&&&&768
\end{array}
$$

* At delay one require $(B,A)$ and $(C,B)$ each to disagree with probability $\delta$.
* At **all** delays require $X$ followed by any $S_l$ to have correlation zero.

Everything else is unspecified. All waits before the first read return legally to the very same public vertex. No initial-only test, port history, later supply of entropy, or extra command is used. These pair probabilities have a finite conditional graph of constant size.

<!-- page -->

## A2. Why zero error is impossible

Given a seed, write $Y_t$ for the deterministic pre-action sign of any name $Y$ at $W^t$ of that seed. With actual cancellation, the first and second answers evaluate this same table. This is true even for nonidentity probe actions. A nonzero difference of signs cannot be hidden inside an almost-sure equality of a positive finite law.

The matrix annihilates $(0,2,-1,2,-1,-1,-1)^T$. Thus at every date the square of the following difference has expectation zero, forcing the identity on the whole supported table

$$2A_t-B_t+2C_t=S_{0,t}+S_{1,t}+S_{2,t}.$$

For $\delta=0$, $A_{t+1}=B_t$ and $B_{t+1}=C_t$. Put $c_j=E[X_0 B_j]$, a quantity generally **absent** from the menu. Multiply the identity at $j+1$ by $X_0$ and sum. The three all-delay tests give

$$c_0=5/16,\qquad c_1=5/64,\qquad 2c_j-c_{j+1}+2c_{j+2}=0.$$

The unique solution is $(5/16)\cos(j\theta)$ with $\cos\theta=1/4$. An entirely rational check suffices. Write $c_j=a_j/(32\,2^j)$. Then $a_0=10,a_1=5,a_{j+2}=a_{j+1}-4a_j$. Every positive-index numerator is odd. No positive period can restore $c_0$. Any finite permutation would restore it. Even a finite list of seeds on arbitrary infinite hidden space gives only finitely many signed sums and cannot meet this target.

This argument uses no averaging over prelude loops. The recurrent case gives an obstruction even for nonstationary preparations. If the undo merely inverts an abstract output operation, or the second decoder receives an external choice of table, the crucial common products have not been established.

<!-- page -->

## A3. An exact open window of any length

Here is a finite recipe for each requested length. The angle parametrizes a positive probability law. No rotations are given to the device.

Use the four phases $\phi=0,\pi/2,\pi,3\pi/2$ with equal weights and either parity of a pairing of the integer line with equal weights, independently. Write $u_t=\cos(\phi+t\theta)$. For each pair $(h,h+1)$ in that pairing select one shared sign $Y_h=Y_{h+1}$ with conditional mean $(u_h+u_{h+1})/2$. Select $X_t$ with mean $u_t$. Use independent signs for distinct pairs and the individual $X$'s given the two choices. Only the finitely many coordinates needed for the window are involved. Set

$$A_t=Y_{t-1},\quad B_t=Y_t,\quad C_t=Y_{t+1}.$$

No alternating triple of $Y$ is possible. Hence $R_t=2A_t-B_t+2C_t$ is one of $\{-3,-1,1,3\}$. Form three signs with sum $R_t$, taking positives first. Use a single uniformly selected permutation of these slots across the window. The resulting coordinates are $S_{l,t}$.

Expand the recipe into its finite law on sign words. At both sine phases every conditional mean is a rational multiple of $\sqrt{15}$ with opposite signs between the two phases. Averaging cancels all odd powers. At the cosine phases all entries are already rational. Every resulting word weight is rational. Equivalently this is a symbolic recipe for a table distribution with no phase variable needed during operation. The [exact generator](recurrent.py) sums the two conjugates in rational arithmetic before interning words.

The four-phase quadrature is exact for means and products of two sinusoids. In particular $E[u_i u_j]=\cos((j-i)\theta)/2$. It need not give a stationary law of entire words. Only the required moments are declared translation invariant. Where a stationary finite law is desired below, an explicit uniform cyclic phase is included in its initial state.

<!-- page -->

## A4. Checking every comparison and closing the seam

Averaging the two possible pair partners gives $E[X_i Y_{i+j}]=c_j$ at every signed lag. For distinct double cells, the product of their conditional means averaged over phase is $(5/16)\cos((h-h')\theta)$ at cell heads $h,h'$. Hence the correlation $r_j=E[Y_iY_{i+j}]$ for positive $j$ is

$$r_1=\tfrac12(1+c_2)=93/256,\quad
r_j=c_j\ (j\text{ even}),\quad r_j=c_j/4\ (j\ge3\text{ odd}).$$

Indeed for even separation the cell heads have that separation. At odd separations at least three they have separation $j\pm1$ with equal chances. At one they coincide half the time. In particular $r_2=-35/128$. These formulas supply the upper left four-by-four block. Exchangeability of the three slots gives

$$E[Z S_{l,t}]=E[Z R_t]/3,\qquad
E[S_{l,t}S_{m,t}]=(E[R_t^2]-3)/6\quad(l\ne m),$$

where $Z$ is any $X_i$ or $Y_i$. These give all remaining entries of A1. The $X_i$ products vanish by the recurrence for every signed lag. Every sign is fair. All interior one-step copies agree. Thus a word on dates 0 through $H$ supplies every script through date $H$. Make its phases a cycle started at zero. No demanded copy crosses the seam at that horizon.

Now take a word of length $n$ and start at a **uniform** cyclic phase. Keep the chosen word and phase as physical state, advance modulo $n$ and use identity probes with their actual inverses. Every ordered pair of distinct or equal positions passes the all-delay tests. Each exceptional copy has only one edge on which it can disagree, giving

$$\delta_n=(1-r_n)/(2n)>0.$$

For example $n=5$ gives $3791/40960$. This is a different exact target. No numerical tolerance is being substituted for equality.

<!-- page -->

## A5. Price of approaching zero

**Exact endpoint classification.** For $0\le\delta\le163/512$ the target has a finite realization iff $\delta>0$. Indeed $\delta_1=163/512$, and $\delta_n\le1/n$. Mix the one-column and an adequate $n$-column witness at preparation, taking a disjoint union of their permutations. Rational input permits rational weights. A1–A2 exclude zero. By affine dependence the cyclic witness at $n$ needs only $O(n)$ whole-word orbits, since only a fixed number of local rows and $3n$ shifted products are needed, including the first margins. Thus $O(\delta^{-2})$ physical points suffice. No optimal order is asserted.

**Unbounded support, with finite witnesses.** On the exact open window $c_j$ has denominator $2^{j+5}$ for $j\ge1$. All $2^H$ subset sums of $c_1,\ldots,c_H$ are distinct. In a difference use the highest differing index and reduce the cleared numerator modulo two. Each separation is at least $2^{-H-5}$. With $k$ seeds the coefficient of each weight in such a sum lies between $-H$ and $H$ and is integral. Consequently

$$k\ge H/\log_2(2H+1).$$

For the perturbed input put $b_j=E[X_0B_j]$. Then $b_0=c_0$, $|b_1-c_1|\le2\delta$ and $|2b_j-b_{j+1}+2b_{j+2}|\le8\delta$ by the two copy discrepancies. Each unit impulse propagates under the divided recurrence with coefficients $\sin((l+1)\theta)/\sin\theta$ of magnitude less than two. Thus $|b_j-c_j|\le8j\delta$ for $j\ge1$. The same counting bound applies whenever $8H^2\delta<2^{-H-5}$.

The guard and target dimension are fixed. Exact response rank can take only finitely many values. Even a noneffective uniform resource bound from these parameters alone is impossible. A computable bound allowed to depend on the numerical data is a different question. A2–A5 settle this particular line and do not reduce general halting to the recurrent case.

<!-- page -->

## A6. Six names suffice for the obstruction

Drop $A$ as a probe name. Keep the six-by-six local principal submatrix and every all-delay row. At delay one prescribe the original $C$ to next $B$ equality, and compare $B$ to each of the next six signs using the old $A$ row of A1. These are consistent ordered requests. At each positive date interpret $A_t$ in the proof as the preceding $B_{t-1}$. The entire quadratic identity follows from these two-date products. At zero delay we need only $X_0 B_0$ and $X_0 C_0$. Therefore the identical hidden recurrence is forced from the start. A3–A4 restricted to these names give every open horizon.

Repeating the finite window from a uniform phase gives rational positive-instance vectors converging to the impossible one. In this variant several one-step entries vary. Each change in a pair-cell probability is at most $1/n$. No other row changes. Fixed initial support cannot suffice along this sequence. Otherwise take a converging subsequence of its bounded list of weights, padding by zeros and fixing an order, and a diagonal subsequence of the sign tables converging at each date. Every fixed cylinder passes to the limit. That would give finitely many sign paths with the impossible infinitely many distinct correlations in A2. This also proves unbounded physical size. A claim that six is minimal would require new arguments.

**Control on the obstruction.** Dropping the three all-delay rows restores a finite realization at zero discrepancy. The stationary adjacent-window marginal of any stationary extension of the pair construction gives a balanced flow on the finite alphabet of local sign vectors. For an explicit stationary extension, use a uniform angle in place of the four phases for this existence proof. Its second moments are identical. Alternatively average adjacent pairs over increasingly long finite windows and take a subsequential limit. Decompose the balanced flow into finite directed cycles and realize those cycles. The adjacent-law constraints are rational, so an exact rational flow exists. Replacing the exceptional copies by unconstrained edges instead allows the one-column construction. Both ingredients matter.

<!-- page -->

## A7. Five names by sharing a response across dates

**Theorem 07.8.** The fixed-guard obstruction and unbounded positive-instance costs already hold with five names $X,A,B,S,V$. One of the three residual signs now belongs to the next date. Its mass must agree on both sides of the transition.

Use fair signs. Set $C=B_{t+1}, U=S_{t+1}$ in the following six columns. Require all within-date and one-step pair products among $(A,B,S,V,C,U)$ given by the edge law $f$ below, and $A_{t+1}=B_t$. These specify only products of two signs per test. The letters $C,U$ reuse names. Also require

$$E[X_t A_t]=1/64,\qquad E[X_t B_t]=1/16,\qquad
E[X_t S_{t+j}]=E[X_t V_{t+j}]=0\quad(j\ge0).$$

Take each listed row and its global sign negative. On negatives keep $f$ and negate the auxiliary coefficients $h,k$.

$$
\begin{array}{rrrrrr|rrr}
 A&B&S&V&C&U&18f&8h&8k\\\hline
 -&-&-&-&-&-&1&0&-1\\
 -&-&-&+&+&+&1&0&-1\\
 -&-&+&+&+&-&2&-2&-1\\
 -&-&+&-&+&+&1&0&1\\
 -&+&-&+&+&-&1&0&2\\
 -&+&-&-&+&+&1&-2&0\\
 -&+&+&-&+&-&2&0&0
\end{array}
$$

The rows give $2A-B+2C=S+U+V$. The specified products force the same identity by its expected square, regardless of whether the device uses the listed edges. Multiply at each date by $X_0$ and average. The lag-zero condition on $A$ supplies the missing negative index. For $b_j=E[X_0B_j]$ this gives $b_0=1/16$, $b_1=1/64$ and the old recurrence. Thus $5b_j=c_j$ of A2. The same odd-numerator obstruction applies.

<!-- page -->

## A8. The shared edge really transports

Let $O,I$ sum edge weights by source $(A,B,S)$ or destination $(B,C,U)$. Summing the fourteen entries gives

$$Of=If,\quad Ih=-Ok,\quad Ik=Oh+Ok/2.$$

The column sums against $h,k$ are respectively $(1,0,0,0,-1,0)$ and $(0,1,0,0,1/2,0)$. Against $f$ they vanish. Choose uniformly one of the following two sequences or their negatives, negating $z$ together with $u$.

* $u_t=\cos(t\theta)$ and $z_t=u_t$.
* $u_t=-\sin(t\theta)/\sin\theta$ and $z_t=15u_t/16$.

Both sequences satisfy $u_{t+1}=u_t/2-u_{t-1}$ with rational initial pairs $(u_{-1},u_0)$ equal to $(1/4,1)$ and $(1,0)$. Thus $|z_t|\le1$, $|u_t|<16/15$. At date $t$ assign edge law

$$g_t=f+(u_{t-1}h+u_t k)/8.$$

It sums to one. Each perturbation has size at most $(16/15)(3/8)/8=1/20<1/18$. The identities give $I g_t=O g_{t+1}$. Start with the source law and use each edge weight divided by its source mass. This produces one consistent finite path law. Given the chosen modulation draw $X_t$ independently of the path with mean $z_t$. Expand everything into rational words before execution.

Averaging restores $f$. The conditional means of $S,V$ vanish. Those of $A,B$ are $u_{t-1}/8,u_t/8$. Since $E[z_i u_j]=\cos((i-j)\theta)/2$, all required products hold, even at signed offsets for the tail. Thus every horizon works. Closing the path into a cycle with a uniform initial phase changes only one-step cells by at most $1/n$. The compactness argument of A6 gives unbounded costs. [Exact data](data/five.json) include the six-column Gram matrix. [Replay](five.py) constructs whole words as well as checking the transport equations. No minimality below five is asserted.
