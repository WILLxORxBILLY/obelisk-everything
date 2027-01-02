# A distinction can survive a reversal

## Question and verdict

Take the original phrase “Two fields meet at a boundary. The dualities emerge.” Nothing in the static predicates identifies a time shift, a detector, or an operation that forgets a direction. This study tests the stronger implication after supplying the same signed shift apparatus as in the [threshold study](../wave-function-01a288e6/sign/README.md).

**Verdict.** Preserving every equality between finite rationally weighted batches, even after every common future operation in the specified menu, does not force a winner to stay the winner. The decisive additional input can be reduced to the existence and persistence of **one particular tie between two pairs**. With a separate overlap assumption it suffices to check the tie at depths zero and one. A different route using survival and restricted self-comparisons appears at the end.

[Interactive proof sheet](Orbit.html) · [Recurring tie](#one-tie-and-one-repeated-displacement) · [Lean](Probe.lean) · [Numerical control](identity.log) · [Native receipt](identity-receipt.json)

## Apparatus and definitions of identity

Use a real signed displacement and an expected contrast $c=2p-1$ normalized by $c(0)=1$. Set units so that $a=\pi/2$. One independently hidden shift is
$$
M_hc(x)=[c(x+h)+c(x-h)]/2.
$$
The equal weighting, real scale, and ability to prepare the specified shifts are supplied. All exact equalities and signs concern expectations. Neither is read off one binary shot.

The earlier starting conditions are the two persistent endpoint ties $M_hc(\pm a)=0$ for all $h$, and $M_hc(x)\ge0$ for $|x|,|h|\le a$. Call these the **base conditions**. As proved earlier, they imply evenness, monotonic decrease on $[0,\pi]$, $c(x+\pi)=-c(x)$, period $2\pi$ and $|c|\le1$. Monotonicity need only be weak. We do not assume the later repeated sign conditions.

Consider three records, each stronger than simply retaining a label.

1. **Survival.** $M_h^n c(x)\ne0$ whenever $|x|,|h|<a$, for all $n\ge0$. This asks only whether an initially distinguishable answer becomes a tie. It does not label the winning side.
2. **All ties after all finite words.** For any start and any finite list of independently hidden displacements, which final scores are zero?
3. **All equalities of finite batches.** Take arbitrary finite lists of starts with arbitrary hidden words and rational weights. Which two aggregate scores are equal? Include the same comparisons after every common continuation. Signed integer sums on the finite leaves suffice by clearing denominators. The directions are hidden afresh at each step. Arbitrary real mixture weights or an explicit orientation test would enlarge this menu.

### A pair of explicit detectors

Let $q_1$ be $1/4$ for detector A and $3/4$ for detector B. For $k=2,\ldots,12$ use the first eleven terms of the concatenated lists $j/2^m$, $1\le j<2^m$, $m=1,2,\dots$. From $k=13$ on, enumerate all positive rationals with every term recurring infinitely often, for instance by concatenating the square tables $i/j$ for $1\le i,j\le m$, $m=1,2,\dots$. The terms beyond 1 simply define the extension outside the physical range. Write
$$
H(s)=\sum_{k\ge1}2^{-k^2}\,\mathbf{1}_{q_k<s},\quad
F(u)=\operatorname{sgn}(u)H(|u|)/H(1),\quad
c_F(t)=F(\cos t).
$$

The functions $F$ are odd, strictly increasing and normalized at 1. Both detectors see the same ordered raw cells, for instance the identical [cell realization](Probe.lean#L529) with both depths $(2+\cos t)/4$. Both preserve every raw ranking. Both satisfy the base conditions since for odd strictly increasing $F$ the sign of $F(u)+F(v)$ is the sign of $u+v$. They jump at a dense countable set of amplitudes.

**Separation lemma.** The positive values $F(s)$ at distinct $s>0$ are linearly independent over the rationals. Clear denominators in a proposed relation and multiply by $H(1)$. The result is $\sum_k b_k2^{-k^2}=0$, with bounded integer $b_k$ equal to the sum of the coefficients for the arguments exceeding $q_k$. Multiply by $2^{N^2}$. The prefix is integral. For large $N$ the remaining tail has absolute value at most $\sup |b_k|/(2^{2N+1}-1)<1$. The prefix must therefore be zero for all sufficiently large $N$. Consecutive prefixes force all late digits to vanish. Every rational cut between two consecutive arguments occurs arbitrarily late, as does a cut below the first one. Subtract the resulting zero suffix sums. Every coefficient vanishes.

**Consequences.** An integer sum of readings vanishes exactly when positive and negative occurrences have equal multiplicity at each nonzero absolute raw amplitude. This test is identical for A and B. In particular all finite rational batch equalities, including all continuations, coincide. This is an obstruction for every decoder of that record.

The tie pattern for individual words even coincides with the unmodified cosine. A zero sum for either new detector forces a zero cosine sum by the lemma. Conversely the cosine average for the word is $\cos x\prod_i\cos h_i$. If the initial cosine vanishes, pair opposite displacement paths. If a shift cosine vanishes, flip just that one branch. In either case the paired cosines are negatives, so oddness preserves the tie. Both new detectors therefore survive all finite words with input and steps strictly inside the central interval.

### The earliest possible reversal

At $x=h=\pi/3$, the two-step output is
$$
M_h^2 c_F(x)=[3F(1/2)-1]/4.
$$
Three leaves have raw amplitude $1/2$, one has amplitude $-1$. The first digit has weight $1/2$, and the sum of all later weights is less than $1/8$. Thus $F_A(1/2)>1/3>F_B(1/2)$. A is positive and B is negative. Both were positive initially and after one shift. The base conditions exclude strict reversal earlier for any interior start or displacement. At two steps a single observed sign distinguishes this pair and predicts the specified winner. The lower bound is the collision of their entire equality records. The cost counts additional binary outcomes for this pair, not experimental shots or a universal identification of detectors.

The null pattern alone also fails to determine agreement, since the cosine has exactly the same single-word zero pattern and obeys agreement, whereas B reverses. The stronger comparison of *all batch equalities* here is between A and B, not between B and the cosine. Neither A nor B satisfies the agreement law.


## One tie and one repeated displacement

Here is a shorter way to force agreement if the apparatus can actually prepare **one specific kind of equality**. It needs no survival premise, no hypothesis about repeated signs and no overlap inequalities. The price is explicit. One designated equality has to exist and remain an equality. A table of identities may contain no such entry.

Normalize $c(0)=1$ and require $c(\pi)\ge-1$. The latter bound is automatic for binary contrasts. In this proof we need only that $c$ is even, $2\pi$-periodic and weakly decreasing on $[0,\pi]$. The earlier base conditions imply all three. When comparing binary readings, swapping the labels of one output changes its contrast from $c$ to $-c$. Under the base conditions the same reversal can be obtained by adding $\pi$ to its starting displacement. It persists under every common direction average.

Find a single setting $0<r<\pi$ where the pair $(r,r)$ ties the pair consisting of the reference and the reversed reading at $r$. Apply the **same** independent hidden shift $\pm r$ repeatedly to all four entries. Write $C_n(x)=M_r^n c(x)$. The whole extra premise is
$$
\boxed{2C_n(r)=C_n(0)-C_n(r)\qquad(n=0,1,2,\ldots).}
$$
At depth zero this means $c(r)=1/3$, or $p(r)=2/3$. The angle is unknown. No one supplies a cosine calibration, a continuum of remainders or numerical measurements of the subsequent values.

**Theorem.** This single recurring equality is equivalent, under the stated shape assumptions, to $c(x)=\cos x$ and $r=\arccos(1/3)$.

### The equality determines a whole array of readings

Every $C_n$ is even. Consequently $C_{n+1}(0)=C_n(r)=C_n(0)/3$. The first two columns at $0,r$ are $3^{-n},3^{-n-1}$. Every further column is determined by
$$
C_n((k+2)r)=2C_{n+1}((k+1)r)-C_n(kr).
$$
Put $\theta=\arccos(1/3)$. Direct substitution gives the same two columns and recursion for $3^{-n}\cos(k\theta)$. Induction on $k$ proves
$$
C_n(kr)=3^{-n}\cos(k\theta),\qquad c(kr)=\cos(k\theta).
$$
No conditions on unobserved shifts enter this deduction. The converse follows immediately by averaging the two cosines.

### Why the unknown step is forced

The numbers $b_k=3^k\cos(k\theta)$ satisfy $b_0=b_1=1$ and $b_{k+2}=2b_{k+1}-9b_k$. They are integers and none is divisible by 3. Thus $\cos(k\theta)$ has reduced denominator $3^k$. The orbit never repeats. Both $\theta/\pi$ and $r/\pi$ are irrational, since rationality of either would make the readings repeat.

For an irrational multiple $u$ of $\pi$ between 0 and $\pi$, the signs of successive increments of $\cos(ku)$ are the signs of $-\sin((k+1/2)u)$. Between increment 0 and increment $K$ the number of sign changes is exactly
$$
\left\lfloor(K+1/2)u/\pi\right\rfloor.
$$
Indeed each step has length less than $\pi$, and a change occurs exactly when it crosses a multiple of $\pi$. Evenness, periodicity and weak decrease make $c(x)$ weakly increasing in $\cos x$. Along this orbit the readings are all distinct. Thus the increment signs for $\cos(kr)$ equal those for $c(kr)=\cos(k\theta)$. The counts agree for every $K$. Divide by $K$ and take the limit to get $r=\theta$.

The multiples of $r$ are dense modulo $2\pi$. To see this, divide a turn into $N$ bins and place the first $N+1$ multiples in them. A difference, with either sign, gives a positive step below $2\pi/N$ modulo a turn. Multiples of this step approximate every point to that precision. Negative multiples are available by evenness. On $(0,\pi)$ squeeze $c$ between orbit readings on either side to get $c(x)=\cos x$. At $\pi$ one needs either the original half-turn rule $c(\pi)=-1$ or the usual contrast bound $c(\pi)\ge -1$. Without it one could lower just that endpoint and its periodic copies. At 0 use the reference. Reflection and periodicity finish the proof. In physical units replace $x$ by $\pi x/(2a)$.

### Sharp controls

* **One reading against one reading.** Every strictly increasing function of $\cos x$ has precisely the same raw ties. Tied starts differ by a sign modulo a full turn, so all such ties survive every common finite sequence of hidden shifts. Odd calibrations also match ties with flipped outputs. Even keeping every existing equality between finite rational batches through common hidden shifts cannot force the particular equality to exist. The two digit detectors above have this preservation property. At every nonzero magnitude their signed counts cancel, and equal or opposite cosine inputs give equal or opposite future readings by reflection and half-turn symmetry. Neither can have $F(s)=1/3$ by rational independence. In this comparison menu two entries per side suffice, and one per side fails.
* **A half instead of a third.** Let $f(x)=(100\cos x+\cos(5x))/101$. This satisfies the base conditions. Its derivative is negative inside $(0,\pi)$ since $|\sin(5x)|\le5\sin x$ there by repeated angle addition. Evenness, the half-turn and monotonicity give the one-shift sign by comparison with the reflected argument. With $r=\pi/3$ both harmonics have multiplier $1/2$. The half-value tie $2C_n(r)=C_n(0)$ survives forever, even under arbitrary common hidden shifts. Yet $f$ differs from the cosine. Directly, $M_x f(x)-f(x)^2=100(\cos x-\cos(5x))^2/101^2$, positive at $x=\pi/6$. The choice $1/3$ escapes this finite orbit. The same proof works for any reduced rational contrast in $(0,1)$ with denominator greater than two, by the denominator argument below.
* **Any finite stopping depth.** Through depth $N$ only multiples $kr$ with $|k|\le N+1$ are read. At $r=\theta$, choose an open interval strictly inside $(0,\pi/2)$ avoiding all these finitely many folded points. Replace the cosine there by the chord joining its two endpoint values, and extend by reflection and half-turn negation. This is continuous and strictly decreasing on the half-turn, satisfies the base conditions and passes every tested equality. It differs from the cosine by strict concavity. It cannot obey agreement, which would propagate the tie forever. Thus no finite stopping rule along this one schedule certifies the exact global law.
* **Why other rational settings work.** For $d=\cos\theta$ write $2d=A/B$ in lowest terms with $B>1$. Then $D_k=2B^k\cos(k\theta)$ has $D_0=2$, $D_1=A$, $D_{k+2}=A D_{k+1}-B^2D_k$. Modulo each prime dividing $B$, $D_k\equiv A^k$ for $k\ge1$. Hence $2\cos(k\theta)$ has denominator $B^k$. Replace $1/3$ by $d$ in the recurring equality $C_n(r)=dC_n(0)$ and use the same proof.

The premise here includes a very small amount of quantitative structure in the form of equal-weight counting and output reversal. It says that one chosen equality is preserved under one chosen operation for all depths. It does not say which side should win any future comparison. Static boundary admissibility supplies neither the preparation nor its persistence.


### With overlap information, a single finite equality suffices

Suppose $c(s-t)$ is the inner product of unit vectors $v_s,v_t$. This is an additional assumption on the **contrast**. Positivity of a different kernel such as the raw transition probabilities alone does not license this step.

Form $Z=3v_r+3v_{-r}-2v_0$. Expansion gives
$$
D=11+9c(2r)-12c(r)=\tfrac12\|Z\|^2.
$$
Hence the single scalar equality $D=0$ forces $Z=0$. Taking inner products with $v_x$ yields
$$
3[c(x+r)+c(x-r)]=2c(x).
$$
At $x=0$ this forces $c(r)=1/3$. At every $x$ it yields $M_r c(x)=c(x)/3$, so the entire recurring tie follows. We only need these inner products at multiples of $r$. Conversely, the tie at depths 0 and 1 already says $c(r)=1/3$ and $c(2r)=-7/9$, making $D=0$. Within the shape and overlap assumptions this proves an equivalence between the full cosine with its designated step, the two successive ties, and one exact scalar equality. Under the base conditions $D=0$ can be tested as a tie between 11 references plus 9 starts at $2r$ and 12 starts at $r$ plus 8 balanced starts, all equally weighted within each batch.

A weaker sufficient positivity test has just four sites. For each $x=kr$ require nonnegativity of the quadratic sum with kernel $c(s-t)$ on the signed counts $m(3e_r+3e_{-r}-2e_0)\pm e_x$ for arbitrarily large integers $m$ and each sign. Expansion gives
$$
0\le 2m^2D+1\pm 2m\{3[c(x+r)+c(x-r)]-2c(x)\}.
$$
At $D=0$ the expression in braces must vanish. This uses no ambient vector space. The chord control above at $N=1$ has $D=0$ and a different curve, so the extra positivity condition has real content. The next control shows that the initial tie alone fails even with full overlap information.

**Finite precision.** For full inner products, Cauchy–Schwarz bounds the error in the last recurrence after dividing by 3 by $\eta=\sqrt{2D}/3$. Put $e_k=c(kr)-\cos(k\theta)$, so $e_0=0$, $|e_1|\le\eta/2$, and $e_{j+1}-2\cos\theta\,e_j+e_{j-1}=\epsilon_j$ with $|\epsilon_j|\le\eta$. The solution, verified by angle addition, is
$$
e_k=\frac{e_1\sin(k\theta)+\sum_{j=1}^{k-1}\epsilon_j\sin((k-j)\theta)}{\sin\theta},
\qquad |e_k|\le k\sqrt D/2\quad(k\ge1).
$$
Here $D$ is the true residual. An experimental upper bound would have to account for measurement uncertainty. The error estimate concerns orbit readings, and gives no exact global certification at nonzero tolerance.


### A uniform error bound even when the angle is unknown

Assume the shape conditions and full contrast overlaps. Suppose $D\le s^2$ and put $a_k=\cos(k\theta)$. No knowledge of $r$ beyond $0<r<\pi$ is needed. For the first $L$ increments require
$$
|a_{k+1}-a_k|>(2k+1)s/2\qquad(0\le k<L).
$$
The orbit error bound forces the same strict directions for the measured increments. The angular order forces those same directions for $\cos(kr)$. The counting proof now works on this finite prefix even if $r/\pi$ is rational, since none of the inspected increments vanishes. Let $m_j$ count direction changes from increment zero through increment $j$. Intersect $[0,1]$ with the intervals
$$
\left[\frac{2m_j}{2j+1},\frac{2m_j+2}{2j+1}\right],\qquad 0\le j<L.
$$
Both $r/\pi$ and $\theta/\pi$ lie in the resulting $[l,u]$. Thus $|r-\theta|\le\Delta=4(u-l)$, using $\pi<4$.

Independently choose a mesh size $K$. Let $G_K$ be the largest gap in the sorted values $-1,a_0,\dots,a_K$. Write $c(x)=A(\cos x)$, with $A$ weakly increasing. For $k\le K$ the horizontal error $|\cos(kr)-a_k|$ is at most $K\Delta$ and the vertical error $|A(\cos(kr))-a_k|$ is at most $Ks/2$. At any $y$ between $-1$ and $1$, take the first mesh score above $y+K\Delta$ and the last below $y-K\Delta$. The corresponding actual abscissas bracket $y$. Where one side runs out, use the direct bound $-1\le A(y)\le1$ on that side. Monotonicity gives the uniform certificate
$$
\boxed{\sup_x |c(x)-\cos x|\le G_K+K(\Delta+s/2).}
$$
The corresponding probability error is at most half this number. The agreement defect $|M_h c(x)-c(x)c(h)|$ is at most three times the bound, by the triangle inequality and normalization. For any desired accuracy first fix a sufficiently fine finite mesh by density, then take enough increments to narrow $[l,u]$, then choose $s$ small enough to protect those finitely many signs and control the vertical error. This proves uniform convergence as $D$ tends to zero.

[Exact rational calculations](bounds.py) give the following **hypothetical** certificates. Error bounds in the last column are rounded upward. These values describe the price of using a finite mesh and a conservative inequality, not experimental precision or lower bounds.

| Assumed upper bound on $D$ | Certified increments used | $K$ | Upper bound on contrast error |
|---|---:|---:|---:|
| $10^{-4}$ | 20 | 4 | 1.214106 |
| $10^{-8}$ | 122 | 47 | 0.116678 |
| $10^{-12}$ | 1,025 | 415 | 0.012948 |
| $10^{-16}$ | 1,025 | 415 | 0.012742 |

The last two rows use the same cap of 1,025 increments. Increasing this cap can sharpen the angle bracket. For measured estimates with absolute uncertainties $e_1,e_2$ at $r,2r$, the true $D$ is at most $11+9\widehat c(2r)-12\widehat c(r)+12e_1+9e_2$. A negative upper bound is inconsistent with the overlap assumption and the stated uncertainty intervals.

### Matched control at exactly the same step

At $r=\arccos(1/3)$ use the two detectors
$$
c(x)=\cos x,\qquad g(x)=\frac{300\cos x+5\cos(3x)+9\cos(5x)}{314}.
$$
The second is a sum of dot products in three planes with positive normalized weights. It is strictly decreasing on the open half-turn since $300>5\cdot9+9\cdot25$ and $|\sin(jx)|\le j\sin x$ there. The angle addition formula proves this bound by induction. Both match every ordering of individual raw readings. At the same $r$ the values $\cos(3r)=-23/27$ and $\cos(5r)=241/243$ make $g(r)=1/3$. The tie breaks after one hidden shift for the rival.

| Reading | Cosine | Three frequencies |
|---|---:|---:|
| Initial contrast | 1/3 | 1/3 |
| One shifted contrast at $r$ | 1/9 | 150293/1030077 |
| Tie defect $3C_1(r)-C_1(0)$ | 0 | 35840/343359 |
| Residual $D$ | 0 | 71680/114453 |

The [exact calculation](pair.py) compares the initial records and uses the binary follow-up as the repair. Both [native](pair-receipt.json) and [local](pair-local.json) engines confirm the one-bit minimum for the pair. The algebra above proves sufficiency on the entire indicated overlap class under exact tests. Initial matching at a prescribed $r$ alone therefore fails even at the correct physical angle.

## An alternative using survival and self-comparisons

Under the base conditions and survival, the following are equivalent.

1. The restricted signed-list tests below pass.
2. The response is continuous.
3. All repeated prime-grid comparisons in the [threshold theorem](../wave-function-01a288e6/sign/README.md) preserve the nonnegative side.
4. $c(t)=\cos t$.
5. The translation kernel $c(s-t)$ is positive semidefinite on all finite lists.

A cosine is the dot product of two rotating unit vectors. Thus (4) implies (5), and (5) gives (1). The earlier threshold theorem proves (3) implies (4). We prove (1) implies (2) and (2) implies (3) next. These equivalences are relative to the specified menu. They do not determine a unique weakest axiom in all languages.

### A small family of tests replaces positive semidefiniteness

For a signed list $w=\sum_i b_i e_{t_i}$ write
$$
Q(w)=\sum_{i,j} b_i b_j c(t_i-t_j).
$$
The coefficients are signed counts. At each $0<t<\pi$ and each positive integer $m$, use the single pattern
$$
w_\delta=m e_t+\sum_{j=1}^{m^2}(e_{-j\delta}-e_{j\delta}).
$$
Require only that $Q(w_\delta)\ge0$ for arbitrarily small positive $\delta$ at each $t,m$. In fact it suffices that the limit is nonnegative. These are extra comparisons, not rules of the static cone. The repeated points in a list are preparations, not a claim of simultaneous physical copies.

Let $L=c(0+)$, and $J=c(t-)-c(t+)\ge0$. These limits exist by the forced monotonicity. Off-diagonal comparisons within the cluster tend to $L$. The diagonal terms are 1. The signed coefficients of the cluster sum to zero. Its limiting self-comparison is therefore $2m^2(1-L)$. The reference contributes $m^2$ and the cross terms tend to $-2m^3J$. The limit inequality is
$$
0\le(3-2L)m^2-2m^3J.
$$
As $m$ grows this forces $J=0$. Monotonicity then fixes the point value between the two limits. This gives continuity at every interior point of $(0,\pi)$. Only the possible jump between 1 and $L$ remains, and its reflected copies. The same calculation can be read as a quantitative witness. Any jump of size $J>0$ makes all sufficiently tight clusters fail as soon as $2mJ>3-2L$.

### The reference jump would erase a distinction

Suppose $L<1$. By survival at depth zero and monotonicity, $L>0$. Choose an even integer $N\ge4$ with $NL>1$. Consider the synchronized path
$$
\frac{\pi}{2N}<h<\frac{\pi}{2(N-1)},\qquad x=\pi-Nh.
$$
Both $x$ and $h$ are strictly inside $(0,\pi/2)$. One path always lands at the opposite reference $\pi$. The unnormalized repeated readout is
$$
S(h)=2^N M_h^N c(x)=\sum_{j=0}^{N}\binom Nj c(\pi-2jh).
$$
For $1\le j<N$ the arguments stay strictly in $(0,\pi)$. The last stays strictly in $(-\pi,0)$. Consequently $S$ is continuous on the open interval. This choice of path avoids the remaining possible jumps rather than presuming continuity through them.

At the lower endpoint approached from inside, terms $j$ and $N-j$ for $1\le j<N$ cancel by reflection. The limit is $-1+L<0$.

At the upper endpoint approached from inside, term 0 is $-1$, term $N-1$ tends to $NL$, and term $N$ tends to $c(\pi/(N-1))\ge0$. For $1\le j<(N-1)/2$, pair $j$ with $N-1-j$. Their limiting scores are opposites. The nonnegative one carries weight $\binom N{j+1}$, larger than $\binom Nj$. The upper limit is at least $-1+NL>0$.

Thus an interior $h$ gives $S(h)=0$. Survival forbids this. Hence $L=1$. The endpoint reflections give continuity everywhere. This is why the no-erasure requirement must cover a suitable family of shifts, not just the preselected rational grids. In fact the path argument needs only arbitrarily large even $N$ and the indicated short interval at each such $N$.

### From survival to orientation

For fixed $x,h$ and depth $n$, vary the entire experiment over $0\le s\le1$ using
$$
g(s)= M_{sh}^n c(sx).
$$
It is a finite sum of continuous functions. It starts at $g(0)=1$. For $|x|,|h|<a$, survival precludes a zero, so $g(1)>0$. For closed endpoints $g(1)\ge0$ by the same intermediate-value argument. The sign now follows without any repeated-orientation postulate.

The earlier cyclic cancellation proof gives $\sum_{j=0}^{q-1} c(x+2\pi j/q)=0$ for each odd prime $q$. Each such sum kills all harmonics divisible by $q$. Half-turn negation kills all even frequencies. Evenness and reference calibration leave $\cos x$. [The full spectral uniqueness argument](../wave-function-01a288e6/sign/README.md#3-only-the-fundamental-frequency-survives) is a written proof. The frequency is $\pi/(2a)$ in the original units. This supplies the previous agreement law, common continuation and two-state Schrödinger calculation. It asserts no universal law of combined quantum systems.

### A second route that makes no signed-list assumption

If every intermediate score between 0 and 1 can be approximated on $[0,a]$, monotonicity alone already implies continuity there, endpoints included. A jump would omit a nonempty open interval, even if a single intermediate point were attained at the jump. Reflections complete the curve. Thus **dense calibration and survival** also suffice. The discontinuous detectors show why mere ordering of the attainable scores is weaker. Dense calibration is necessary for a cosine, so this is another equivalent condition in the same regime.


## What the reduction buys for the wave function

Once $c(x)=\cos x$ has been forced, angle addition gives $M_hc(x)=c(x)c(h)$. Setting $p=(1+c)/2$ gives
$$
\tfrac12[p(x+h)+p(x-h)]=p(x)p(h)+(1-p(x))(1-p(h)).
$$
Calling the right side a probability of agreement supplies the usual independent pairing. For physical time $t$ put $\omega=\pi/(2a)$. A minimal two-state realization with a chosen phase convention is
$$
\psi(t)=\begin{pmatrix}\cos(\omega t/2)\\-i\sin(\omega t/2)\end{pmatrix},
\quad i\hbar\dot\psi=\tfrac12\hbar\omega\begin{pmatrix}0&1\\1&0\end{pmatrix}\psi,
\quad |\psi_1(t)|^2=p(\omega t).
$$
Here $p$ uses the dimensionless angle. Substitution verifies the equation. A single measured contrast does not select an absolute phase, a unique underlying Hamiltonian, a general state space, or a composition rule for independent systems. The distinction between an exact scalar prediction and its realization matters here.

## Verification and limits

The [proof sheet](Orbit.html) is standalone. [Node checks](verify.cjs) exercise its arithmetic, controls and generated coordinates directly. [Exact orbit checks](pair.log) use integer and rational arithmetic for the comparison, angle bounds and 1,024 binomial averages. The two new finite native collision calculations use [the two detectors with the same equality record](identity-checked-request.json) and [the analytic control with the same initial tie](pair-checked-request.json). In the first case [the script](identity.py) checks 8,190 combinations of six starts and four shift magnitudes through depth five, then sends both engines the first 126 class labels per world through depth two. The 14 different scores are distinct within each world. Class labels compare equalities across the worlds, not absolute values. The engines verify the minimum among supplied binary columns. Identical records and unequal targets prove the zero-bit lower bounds independently.

The same script also checks the reference-jump argument for half a cosine plus half a signed spike at multiples of $\pi$. The spike takes $(-1)^k$ at $k\pi$ and is zero elsewhere. It is a dot product kernel by assigning orthogonal basis vectors to the different classes modulo $\pi$ and reversing the sign each half-turn. At $N=4$ only the branch fixed at $\pi$ hits a spike in the indicated interval. Hence with $u=\cos^2 h$ the unnormalized sum is $-8(8u^2-8u+1)u^2-1/2$. The exact bracket in [the log](identity.log) forces a tie near $u=0.8374312260$. Even a positive kernel can fail survival.

[Probe.lean](Probe.lean) begins with the previous threshold file including the archived purity reduction. The new section begins at [Identity](Probe.lean#L1178). Lean passed with warnings treated as errors. All [95 axiom reports](lean.log), including 16 new ones, use only propext, Classical.choice and Quot.sound. In particular [one_pair_orbit](Probe.lean#L1397) concerns every column and depth given evenness, calibration, the recurring equality and a cosine with the designated third. [four_sites](Probe.lean#L1445) is the scalar implication after expanding the signed tests. [identity_collision](Probe.lean#L1358) applies recovery to two readouts given equality of their sum records and the strict inequalities at one half. The constructions of the detectors, identification of the angle, density, the extension to all points, the overlap expansion, stability estimate, limit arguments and final Fourier step in the alternative route are written proofs. No experiment on a physical system was performed.

Run `bash check.sh` in this directory with the shared Lean 4.36 cache, Python 3, SymPy and Node. The script compares the archived reduction verbatim, checks the historical logs, reruns the finite calculations, checks the interactive sheet and validates the printed axiom lists. All study writes stay in this directory.
