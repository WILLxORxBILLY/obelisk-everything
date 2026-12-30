# 18 · Which clock measures participation?

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Eleven plates](atlas/Plates.pdf) · [Every record](atlas/records.csv) · [Scope and replay](Replay.md)

## 1. What is forced

**A second encounter can give every attained name the same time share.** In the disjoint waiting experiment of [report 17](../reciprocal/README.md#43-a-single-stream-clock-that-gives-the-raw-ratio) this works on a single history for every finite irreducible Markov stream of names, even a periodic one. It also works in a stationary ensemble for *every* stationary input stream. A three-state mixing source with every finite word possible separates those conclusions. Two observers running the very same reversible rule can see limiting shares of $1/3$ and $3/5$ for the first name.

The decisive test is entry intensity times exposure per entry, applied on each component that actually runs. For a conclusion independent of the transition probabilities, it becomes a test on directed cycles. This gives a common observable test for three surrounding studies, including cases in which the time, the answer and the private state all matter.

**The packet adds an independent obstruction.** Keep the full Markov law of the names, fair incoming signs, the counted incoming words and uniform waiting names. Changing only the relation of a mark to the next name realizes an entire seven-dimensional sphere of scalar crossings. Exactly one vector of conditional means gives the original counted point. No point on this sphere admits the literal hidden-plane compression.

[Appendix A](Return.md) proves the parser and minimal failures. [Appendix B](Gates.md) builds a reversible packet process with sharp port and input bounds. [Appendix C](Bridges.md) connects the observations across experiments. Sections 1–4 give the general tests, limits and repairs. The probability models and mathematical terminology here are adjacent language. No native rule is added.

### 1.1 The general clock theorem

Take a stationary ergodic sequence of selected blocks. Include all marks, memory, choices, resets and durations in the sequence. At block entry let $I$ have law $b$. For each visited state $t$ let $c_t\ge0$ be the time credited and $R_t$ the record read. Assume finite positive expected total credit. Define
$$
K_{ij}=E\left[\sum_t c_t\,\mathbf1_{R_t=j}\mid I=i\right],\qquad
M_j=\frac{(bK)_j}{bK\mathbf1}.
$$
Ignore zero entry rows. **The attained records are uniform exactly when all their column totals are the same positive number.** This includes interventions that move the record. For persistence within the block put $w_i=E[\sum_t c_t\mid I=i]$. The criterion reduces to $b_iw_i=$ constant. Independence within or between blocks is unnecessary.

Indeed the ergodic theorem on the numerator and denominator gives the ratio through complete blocks. A terminal fragment is negligible since for total credits $B_n$ the sum of $\Pr(B_n>\epsilon n)$ is finite by stationarity and integrability. Thus $B_n/n\to0$ almost surely. The same proof with conditional expectations on the invariant events gives the component version. Even without stationarity the argument needs only the respective frequency limits and negligible ends.

Separate four readings. An input letter has its **arrival** law. At opportunities with that law $p$, acceptance at conditional rate $a_i$ gives starts $b_i\propto p_i a_i$. Fresh opportunities can themselves have a different law. **Elapsed occupation** uses $K$. **Successful service** replaces each credit by the number of successful replies and reads their own labels. Exactly one eventual same-name success gives $b$ again. A **stationary trajectory** additionally needs a time shift, a preparation and transitions realizing the observations. Even perfect knowledge of the other three histograms cannot specify that path law.

### 1.2 Existence of a time origin and sharp distortion

For a stationary sequence of intervals with lengths $B>0$ of finite mean, give a path weight $B/E B$ and pick an origin uniformly in its first interval. With piecewise constant records this realizes the time marginal above. For a bounded test $f$ on the translated path, average $\int_0^B f(\theta_s\omega)\,ds/E B$. Translating by $a>0$ changes the numerator by the integral from $B$ to $B+a$ less that from 0 to $a$. Their expectations agree by the block shift. This constructs a stationary process. It says nothing yet about its memory budget. Zero lengths can be suppressed when the positive intervals continue in both directions. With infinite mean this normalization is unavailable. Even independent equal choices of two names with the first duration of infinite mean and the second of length one give time share one to the first by applying the ergodic theorem to every truncation from below.

Equivalently let $w$ be the law of detailed occurrences. A positive integrable rate of credit $c$ gives
$$
w^c=cw/z,\qquad z=E_w c.
$$
Successive changes multiply on the same underlying path. Only the conditional mean of $c$ on each read atom affects its new mass. Lost support cannot be recovered by a further finite tilt.

If $1\le c\le s^2$ after rescaling, $s>1$, then
$$
\operatorname{TV}(w^c,w)=\frac{E|c-z|}{2z}
\le\frac{(z-1)(s^2-z)}{z(s^2-1)}
\le\frac{s-1}{s+1}.
$$
The chord of $|c-z|$ proves the first bound. The second has a squared gap proportional to $(z-s)^2$. Equality holds on the two endpoints with upper probability $1/(1+s)$. Odds change by a factor at most $s^2$. Both bounds already hold for conditional mean credits when only the read law matters. [Algebra](Shell.lean)

### 1.3 When participation alone fixes the measure

Suppose finite directed edges have fixed nonnegative durations $c_e$ and additive rewards $y_e$. Keep exactly the edges on directed cycles. Permit every stationary flow on this support. A value $v$ is common to all positive-duration flows **if and only if**
$$
y_e-vc_e=g(\mathrm{head}\ e)-g(\mathrm{tail}\ e)
$$
for some function $g$ of the retained state. Assume one positive-duration flow exists. For uniformity use a reward per name, its duration at that name, and $v=1/N$.

Sufficiency is telescoping, also giving a finite path error at most $\operatorname{osc} g$ divided by elapsed time. Conversely run each directed cycle. A cycle with zero duration must also have zero total reward by mixing with the positive flow. Within each strongly connected part integrate the difference along any path from a root. A common return path proves independence of the chosen path. This constructs $g$. When all durations are positive the exact range is the interval between the least and greatest cycle ratios. Peel the smallest available mass off a positive cycle repeatedly. The resulting ratios combine with weights proportional to time on those cycles, and any intermediate ratio is attained by pooling two flows. For strictly positive flows take the closure for the two endpoints.

This is a necessary test only for the specified family. Fixed odds, partial observation and available controls restrict it. With affine restrictions $Aw=b$ and a positive feasible point, test $(y-vc)\ker A=0$ and equality at one positive point. [Appendix C](Bridges.md) proves the restricted version. Thus a claim of uniformity from a graph can be settled without choosing a preferred generator. A failure returns either a cycle or a feasible difference invisible to the stated readings. [Lean](Flow.lean) includes the potential implication.

### 1.4 A local test for the intervention

Read a slot before each input. It is fresh with stationary probability $b_0$ or holds name $i$ with probability $\nu_i$. Here 0 in $b_0$ denotes fresh. The only changes are fresh to $i$ at conditional probability $u_i$ and $i$ to fresh at conditional probability $h_i$. Count the closing attempt. With positive traffic, stationarity of each occupancy indicator gives
$$
\nu_i h_i=b_0 u_i,\qquad
M_i\ \propto\ \frac{u_i\bar c_i}{h_i},
\qquad \bar c_i=E[c\mid\text{holding }i].
$$
This is exact with hidden phases and memory. Mean attempts per start are $1/h_i$ by dividing visits by exits. The hazard is averaged over **visits**. Averaging over new blocks can give a different answer.

Suppose every fresh letter starts a block with law $p$, the chance of a matching guest while holding $i$ is $p_i$, and only successful matches close it. Let $\sigma_i$ be the success probability conditional on such a match. Then $h_i=p_i\sigma_i$. At unit cost all shares agree iff the $\sigma_i$ agree. A single certain flat forces that common value to be one. Since every conditional failure probability is nonnegative, no positive-mass hidden context can lose a hit. On an active disagreement requiring an immediate correct sign this forces the effective turn there. Legal zero-mass cases still need a support test. [Cut and anchor proofs](Flow.lean)

This **conditional** necessity disappears if starts are thinned, failed hits also reset, exposure varies or conditional arrivals change. In general the displayed ratios alone are decisive. It supplies no imperative to pursue blind service. The [earlier independence result](../reciprocal/README.md) stands.

### 1.5 A reversible update forced by local requirements

The input reads a name $a$ and updates a slot in $\{\bot,1,\ldots,N\}$, with the input name retained. Install $a$ on a fresh slot, keep every different held name, and require injectivity on this slot alone. One image remains. **A hit must clear the slot.** The letter acts by the transposition $(\bot\ a)$. [Slots.lean](Slots.lean) proves this, inversion and conservation of the uniform sum on every input word. Enlarging the memory or changing the required outputs changes the inference.

Consequently one copy in each initial slot gives one copy in each slot after *any* common history. The uniform slot is stationary and independent even of the full stationary incoming name path at each fixed time. Discard the fresh slot when counting guest attempts. This gives uniform occupied names with no geometric waiting assumption.

There is a stronger uniqueness statement. If the same independent slot law must survive each allowed letter, transposition invariance gives equal mass to fresh and every attainable name. Even invariance of the averaged one-step slot marginal under one independent full-support arrival law suffices by the cut equation. This is uniqueness for a specified preparation contract. A stationary joining of slot and stream can violate independence.

For a single run the missing condition is equal occupation in every reached ergodic component. [Appendix A](Return.md) gives a finite test by loop permutations, proves it for Markov names and bounds convergence under positive transitions. All-start return intervals satisfy $p_iE T_i=1$ by covering each instant exactly once for each name. Selecting disjoint intervals can break that argument. The transposition theorem identifies precisely what must replace it.

### 1.6 The signed observable and its clocks

Use the [December record](../fork/README.md#from-force-to-a-quarter-turn). Give each name $i$ its elapsed mass $M_i$, signed mass $Z_i$ and conditional mean $m_i=Z_i/M_i$ for the sign $X$. With $P=E[\cdot\mid R]$, $T=M_X$, $L=(I-P)TP$, the signed defect on record functions is
$$
D=PT(I-P)TP=L^*L=M_\delta,\qquad \delta_i=1-m_i^2 .
$$
In the orthonormal basis consisting of the normalized indicator and its normalized hidden residue, $T$ has diagonal $(m_i,-m_i)$ and off-diagonal $\sqrt{\delta_i}$ on a free name. Hence $JT$ with $J=2P-I$ is a quarter-turn exactly at $m_i=0$. This also means orthogonality of that indicator to its signed image, maximal binary entropy and unit conditional variance.

Here is the complete test for a positive clock change on fixed support. Average its duration on each raw atom, multiply the masses and normalize. Apply the following tests to the resulting law, using primes for new quantities.

* $J'=J$ on all functions iff the conditional raw law in every fibre is unchanged, equivalently the mean factors are constant within each fibre. Test indicators to see necessity.
* $J'X=JX$ iff $m'_i=m_i$, equivalently the two sign classes at each free name have equal mean factors. For original masses $p,n$ and factors $u,v$ the bias change is $2pn(u-v)/[(p+n)(pu+nv)]$.
* The same visible defect function needs only $|m'_i|=|m_i|$. A binary map with $X\circ S=J'X$ on a free fibre requires balance and reversal at each word, by $J'X=2m'_i-X$. Whether that map is executable is another test. The actual hidden-leaf toggle realizes it under the public star access.

### 1.7 The geometric tests

Write $\mu=\sum_i Z_i$, $d=|\mu|$, $U=\sum_i M_i\delta_i$, $t=r^2=d^2+U$ and $V=1-t$. Thus $U+V=1-d^2$. At fixed azimuth the cone cell has height $h=1-d$ and $0<d\le r\le1$. Its feet $(d,h),(r,1-r)$ have equal offsets $r-d$. Folding gives transverse length $s=\sqrt U$. The unit sphere wall at depth $d$ has azimuth scale $\sqrt{1-d^2}$ and meridian scale its reciprocal, giving the same area element as the unit cylinder. This area identity does not set the weights of visits.

At fixed orientation convention the radial coordinates survive iff $|\mu'|=d$ and $U'=U$. Preserving the signed chart also needs $\mu'=\mu$. Remaining anywhere on the counted crossing requires just
$$
4k^2(r^2-d^2)=r^4,\quad k=4/\sqrt3,\qquad F=64U-3t^2=0
$$
with positive $t$. The **counted point** has $d=6/7$, $U=4/147$, $t=16/21$. Its occurrence law is a yet stronger specification.

For $g(x)=h_2((1+x)/2)$ the spectral, axial, conditional and joint entropies are respectively $g(r),g(d),\sum M_i g(m_i),H(R)+H(X\mid R)$. In the general closed cell the first three peak at the centre, on the upper disk and on its rim respectively. Joint entropy needs the actual record law. Uniform supported pairs maximize it on fixed pair support. At fixed depth the exchange $t\mapsto1+d^2-t$ fixes $U=V$. The upper equilibrium circle has $d=0,t=1/2$. Attaining the simultaneous spectral and conditional entropy bound there also needs constant $|m_i|$. [Geometry and equality proofs](../fork/README.md#why-the-equilibrium-circle-recurs)

### 1.8 Exactly which families survive pooling?

Pool two normalized laws with fractions $a,1-a$ strictly between zero and one. Use bars for linear averages and a star for quantities computed after pooling. For each name put $x_i=aM_i$, $y_i=(1-a)M'_i$. With missing terms interpreted as zero, define
$$
B=\sum_i\frac{x_i y_i}{x_i+y_i}(m_i-m'_i)^2,\qquad
Q=a(1-a)(\mu-\mu')^2 .
$$
Expanding the square of each conditional mean gives $U_*=\bar U+B$ and $t_*=\bar t+B-Q$. Consequently
$$
F_*-\bar F=3a(1-a)(t-t')^2+
 [64-3(t_*+\bar t)]B+3(t_*+\bar t)Q .
$$
The coefficient of $B$ is at least 58. **Two positive crossings pool to a crossing iff their radii, signed means and every shared conditional mean agree.** Any one interior fraction suffices to test all. This proves quantitative stability as well, by bounding each nonnegative term by the observed gap. [Lean identities and rigidity](Shell.lean)

On a convex family with a full-support crossing witness this reduces the entire nonlinear question to linear tests. Fix its $m_i,\mu,U$. Require $Z'_i=m_i M'_i$ for every name, $\sum Z'_i=\mu$ and $\sum M'_i\delta_i=U$. They suffice by substitution and are necessary by mixing with the witness. Apply section 1.3 after clearing total duration. Positive normalized duration tilts of flows form a convex family when the underlying flows do and the exposure map is fixed, by adjusting the input mixing fraction for the two totals. If only a nonconvex set of clocks is admitted, use the individual test in section 1.7. Mixing preparations and mixing elapsed visits can use different fractions.

### 1.9 All crossings with uniform attained names

Keep 269 forced positive and 17 forced negative names, with eight active means $m_i$. Write $u=\sum_{\rm active}m_i/8$, $q=\sum_{\rm active}m_i^2/8$, $b=4/147$. Uniform names give
$$
\mu=d=6/7+bu,\qquad U=b(1-q).
$$
At fixed $u$ the residual decreases strictly with $q$ on $[u^2,1]$ since the derivative is $-b(64-6t)<0$. It ends negative. At the other endpoint,
$$
F(u,u^2)=\frac{-16u f(u)}{155649627},\quad
f(u)=20449u^3-72072u^2+15827784u+2074464 .
$$
The cubic is strictly increasing with root $\beta$ between $-131/1000$ and $-130/1000$. Thus exactly $\beta\le u\le0$ work. There is a unique required second moment given by
$$
t=\frac{2d^2}{1+\sqrt{1-3d^2/16}},\qquad q=1-\frac{3t^2}{64b}.
$$
The other root exceeds one. As $d$ increases, $q$ decreases from $\beta^2$ to zero. Every vector in the hyperplane of mean $u$ at distance $\sqrt{8(q-u^2)}$ from the constant vector works. The sign bounds never clip this sphere since $|m_i|\le\sqrt{8q}<0.371$. For interior $u$ this is a six-sphere. At each endpoint it collapses to a point. The continuous parametrization is the suspension of that sphere, homeomorphic to a seven-sphere by compactness and the Hausdorff property. [Checked polynomial and bounds](Locus.lean)

Only zero biases give the counted point. Uniform names plus balanced signs still allow unequal masses within the 256 words of each sign.

### 1.10 All these crossings can occur, none passes the hidden-plane test

Use the same stationary Markov name path in every experiment. Repeat the current name with probability $1/2$, otherwise choose uniformly among the other 293. At an active arrival mark a repeat positive and a departure negative, then flip independently with probability $\epsilon_i$. Choose a uniform completion of that sign. This joint edge draw preserves the incoming counted distribution on every raw word. At a start the conditional means of the waiting times before the flip are 1 and 587. [Appendix A](Return.md) proves
$$
m_i=-\frac{293}{294}(1-2\epsilon_i).
$$
Independent noise choices therefore realize the whole section of 1.9 without changing the unmarked process or incoming sign law. With $j=4,86,94,1010$ take both signs in each pair
$$
m_i=\frac{-1155\pm j}{10519}.
$$
This gives $u=-1155/10519$, $q=1593112/110649361$, $d=62894/73633$, $t=55696/73633$ and $F=0$ exactly. [Exact computation](atlas.py)

Now keep the constant $e$ as first vector and require the second unit vector $f$ wholly beyond $P$. The off-diagonal $\sqrt U$ forces $f=Le/\sqrt U$ by equality in Cauchy–Schwarz. Its diagonal is $-\sum M_i m_i\delta_i/U$. Thus the [literal test](../fork/README.md#when-is-the-chart-a-literal-compression) requires the defect-weighted mean to be $\mu$. On every crossing of 1.9 all active means lie strictly below $\mu$, and only active rows carry defect. This excludes the whole section. The Gram geometry still exists. Even a scalar crossing at the exact counted point cannot by itself identify the compression or a physical reply event.

## 2. What is supplied

Use the [algorithm, steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ebfc81da0fdb1a6cb1f342bb40a72851e9bce5e/algorithm-20261223/ALGORITHM.md#L1226-L1269). The question spans transition, memory, acquisition and enactment. In the finite formulation $\mathcal F=(X,S,T,\mathcal A,C)$ use the following data.

* **Cases and readings.** The [actual packet](../intrinsic/packet/README.md) has 4,382 words. Grant the same 294 addresses as [report 17](../reciprocal/README.md). In its early part read the three parities on $z_j,z_{j+3},z_{j+6}$, $j=0,1,2$. The signed answer is $(-1)^{W/2}$ on the twelve leaves of signed sum $W$. Reversal of $c_0$ toggles it. The other histories have forced signs. For transitions include the incoming and outgoing registers and the designated private state. Native case order is stored in each source.
* **Targets.** Determine the next slot and the old rank from the retained joint output. At a hit also test the temporary reply. For a repeated experiment ask separately about elapsed masses, closing states and paths.
* **Constructions and costs.** Grant one, `other` and `change` for the finite circuits. Test equality after inversion and composition. Charge distinct `change` nodes when comparing formulas. Count persistent states, peak port multiplicity and fresh inputs separately for execution. Each minimum below names its competitors.
* **Additional data.** A source, selection opportunities, clock, persistence and reset policy, port access and disclosures must be specified. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) separates selection and execution. [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) permits further requirements. The [F18–F21 audit](../reciprocal/README.md) and [enactment study](../enact/README.md) remain in force. Equal odds at ready comparisons fix conditional draws in that experiment. They do not set the frequency or duration of every record.

### 2.1 Removing the hypotheses

**Persistence and reset.** With fresh independent names $p=(2/3,1/3)$, holding until the first match gives means $3/2,3$, uniform occupation and closing law $p$. Replacing the held name after every attempt gives occupation $p$ and successful-match law proportional to $p_i^2$. Counting only strict misses at the original waits gives unnormalized times $1-p_i$. Even endpoint inclusion matters.

**Choice and intervention.** On success-only closure with conditional probabilities $(1,1/2)$ the mean waits are $3/2,6$, occupation $(1/3,2/3)$ and successful law $p$. Durations $(1,1/2)$ restore uniform elapsed shares without repairing a single failure. So does thinning starts by those factors at unit duration. In the packet the idle sign on disagreement has success $1/2$ at each active match with fair independent requests. The [exact laws](atlas.log) give $U=8/151$ at successful waiting and $4/147$ at first-hit waiting. The all-ready arrivals and closings give $6/155$ with the same sign convention.

**Correlations.** A random phase of the periodic word $001$ and the corresponding first-order chain have identical adjacent letter counts. The word admits a component giving $(1/4,3/4)$ on both attained names, the chain gives $(1/2,1/2)$. Period three is minimal. [Appendix A](Return.md) also constructs a full-support mixing input with the minimal three hidden states for binary failure. Thus neither matching one-step statistics nor loss of source memory in distribution licenses replacing a selected interval by a typical return.

**Marks.** At zero noise in 1.10 the active held means are $-293/294$, attaining the extremal magnitude for fair starting signs at that mean duration. This violates the counted geometry despite exact cancellation on names. The intervention is read after the pre-attempt mark. Counting a changed answer as the held state changes the question.

### 2.2 Memory-dependent hazards and exact sensitivity

Within a persistent wait include the service memory, arrival phase and current mark. Let $\alpha$ be their entrance row, $Q$ the substochastic matrix of transitions surviving a tick and $c$ the vector of expected credits on that tick, including closing ticks. In the finite reachable part, a.s. closure is equivalent to absence of a closed nonexiting class. In that case a bounded length of time gives uniformly positive chance of exit by following a path out of each state. Iteration gives a geometric tail. Hence
$$
\Pr(T>n)=\alpha Q^n\mathbf1,\qquad
E B=\alpha G c,\qquad G=\sum_{n\ge0}Q^n=(I-Q)^{-1}.
$$
Use a separate credit vector for each read. The exit law into reset states is $\alpha G H$ for one-step exit matrix $H$. Its stationary feedback determines future entrances when resets carry memory. For an embedded chain with several classes solve for each reached class. A probability of never exiting invalidates normalization by completed blocks on those histories.

For $0\le c\le1$ and exit probabilities at least $\eta>0$ at every step in both models, the inverse row-sum norms are at most $1/\eta$. The exact identity $G'-G=G'(Q'-Q)G$ gives
$$
|\alpha(G'-G)c|\le\|Q'-Q\|_\infty/\eta^2 .
$$
The induced norm is maximum absolute row sum. The constant is sharp as a supremum by one phase with rates $\eta,\eta+\epsilon$ for $0<\eta<1$. Add $\|\alpha'-\alpha\|_1/\eta+\|c'-c\|_\infty/\eta$ when those inputs change as well.

No uniform continuity holds through zero hazard. Equal starts at rates $(\epsilon,\epsilon)$ and $(\epsilon,\epsilon^2)$ give first shares $1/2$ and $\epsilon/(1+\epsilon)$. Two names suffice. A one-bit controller closing on the second match has the same mean wait $2/p$ as independently accepting half the matches. Its one-tick exit chance is zero versus $p/2$. One homogeneous memoryless phase cannot implement that delayed exit with positive eventual closure.

### 2.3 Changing a running clock

For an irreducible finite Markov transition $P$ of stationary law $\pi$, run its step with probability $h_i\in(0,1]$ in state $i$, otherwise hold. Use fresh coins. The new transition and stationary probability are
$$
P_h=I-H+HP,\qquad \pi^h_i=\frac{\pi_i/h_i}{\sum_j\pi_j/h_j},\qquad H=\operatorname{diag}(h).
$$
Substitution proves stationarity. The distribution conditional on taking a step is exactly $\pi$, including self-transitions of $P$. Every positive desired stationary marginal $\rho$ arises by taking $h_i=\lambda\pi_i/\rho_i$ for $0<\lambda\le\min_i\rho_i/\pi_i$. These are all solutions under this mechanism. The work of supplying those coins matters. Observing actual changes instead biases further by $1-P_{ii}$.

Detailed balance survives in both directions. For reversible $P$ write $\gamma$ for the Poincaré gap, the infimum over nonconstant functions of the edge energy divided by the variance. Then
$$
(\min h)\gamma(P)\ \le\ \gamma(P_h)\ \le\ (\max h)\gamma(P).
$$
Indeed the normalizing sum cancels. The energy is unchanged and the denominator becomes $\min_a\sum_i\pi_i(f_i-a)^2/h_i$. Bound this above and below before minimizing. Constant clocks attain equality. The gap controls ordinary $L^2$ contraction directly for nonnegative spectrum. For periodic kernels negative eigenvalues need a separate check.

Markov holding times are a genuine dynamic realization of a change of measure. Deterministic lengths with the same means generally have different path laws. For a fixed finite-state source and fixed ports any homogeneous finite machine has a rational survival generating function $\alpha(I-zQ)^{-1}\mathbf1$. A prescribed survival sequence $1/(n+1)^2$ has finite mean but cannot arise this way by the exponential tail test. This obstruction includes irreversible finite machines with independent fresh ports.

### 2.4 When the geometry of two preparations disagrees with their pool

Take total masses $1067/1176,59/1176,25/588$ in the positive, negative and active classes. Split equally within each class. Give the first four active names bias $3/5$ and the last four $-3/5$. Interchange the signs in a second law. Both have $d=6/7,U=4/147,t=16/21$. Both have the original positive support. Their equal pool has
$$
d=6/7,\qquad U=25/588,\qquad t=457/588,\qquad
F=34917/38416 .
$$
Every interior mixture leaves the crossing. The forgotten choice of preparation contributes extra conditional variance. Each law is an available duration tilt of any strictly positive raw law by the ratios of their atom probabilities, with uniform completion within signs. This gives a calculation on ensembles. A scheduler needs access to enough information to implement such a tilt.

**Consequences for the raw ratio.** With uniform names, an active rank gets $1/(294\cdot512)$ precisely under conditional uniformity of its 512 ranks. A flat gets $1/294$. Thus the ratio 512 to one requires more than name cancellation, and more even than balance. Tilt two ranks of the same sign by factors $1+\epsilon,1-\epsilon$ from uniform ranks, $0<\epsilon<1$. This preserves both sign masses and the counted chart while changing the raw conditional projection. A support-preserving perturbation inside a single sign pair is minimal since one changed atom alone cannot keep the sign total and its name mass fixed before normalization.

[Plates 1, 6 and 10](atlas/Plates.pdf) compare the scalar, pooled and uniform-name questions. The [interactive atlas](atlas/Atlas.html) keeps arrival, waiting and reply distributions separate and exposes the rank-averaged means for all 294 names.

## 3. The minimum repair

**For an observation**, the exact unrestricted linear repair of a list of totals $F$ on an affine mass family $Aw=b$ has dimension $\operatorname{rank}(FZ)$, with the columns of $Z$ spanning the kernel of $A$. A smaller measurement misses a direction by rank. Independent rows on the missing directions suffice. For a proposed invariant ratio use the centred reward from 1.3. For a full path question include all requested suffixes. The [Blueprint example](Bridges.md) needs one more direction even under detailed balance. This dimension counts scalar linear measurements with unrestricted coefficients. It does not give their cost in native gates.

**For a clock**, if positive arrival and exit rates are fixed and each name admits an arbitrary positive duration, all restoring durations are
$$
\bar c_i=\lambda h_i/u_i,\qquad \lambda>0 .
$$
Only a common time unit remains free. A timer reading a partition of the names can implement the solution precisely when the required ratios are constant within its cells, if it must assign deterministic durations from that reading alone. Thus the number of distinct ratios is the minimum number of timer labels. For random timing from a coarser signal $S$ with known conditional law while holding $i$, achievable mean vectors from positive timers are exactly $E[c(S)\mid i]$. This linear feasibility test assumes timing leaves the event sequence intact. If the intervention changes future arrivals, recompute the joint flow.

**For a physical transition**, logical reversibility requires enough outputs to recover every preimage. The following results concern specified finite ports and observable clocks. The original ordered-product requirement on particular crossings imposes a further restriction. Restoring the exact private product under that requirement still forbids a nontrivial pivot as proved in [the private-state obstruction](../enact/Theorem.md).

### 3.1 One letter at a time, with actual packet words

Grant the transposition contract of 1.5. Keep the incoming address unchanged on the output wire. For an active letter include its nine-bit rank. In addition to the slot keep a nine-bit register $x$ at all times. On an active start or hit swap $x$ with the guest rank. Otherwise leave both unchanged. For a flat or fresh slot $x$ is private padding. This installs the exact incoming word on every start. The trigger for exchange is invariant under the slot transposition, so the whole map is its own inverse. [Lean](Slots.lean) proves it for arbitrary rank sets. [SlotWire.obl](SlotWire.obl) checks the relative slot and one rank bit exhaustively. On a hit one can compute, read and uncompute the temporary correct sign before exchange as in [Appendix B](Gates.md).

Supply independent uniform ranks conditional on the whole name path. A uniform slot and independent uniform register remain so conditional on the names by permutation and independent rank exchange. On a single ergodic component of the slot process, the held active rank is the rank at its unique most recent start. The name path determines that index once the initial slot is fixed. It therefore has uniform conditional law. For empirical frequencies, adjoining independent marks to an ergodic component preserves ergodicity. Indeed correlations of products of base functions and finite mark cylinders factor at sufficiently separated times. Cesàro averaging gives the product of means, and approximation gives the test on all events. This proves the claimed empirical raw ratio for Markov names. The rank hypothesis can be weakened exactly to equal expected credited totals of all ranks within each name by 1.1. Fair marks at arrival alone fail by 1.10.

The register exchanges information with the outgoing stream. Reversibility retains those wires. Discarding them changes what can be reconstructed.

### 3.2 Sharp state count and a read-only obstruction

Use a full Cartesian domain of internal states and incoming letters, with a bijective update for each fixed address and an outgoing rank of the same alphabet. Require the fresh or held slot, the held word at every active slot, and the exact macro update on every input. Write $c_q$ for the number of persistent states over slot $q$. At address $i$, all fresh inputs go to held $i$ and conversely. Counting both sides, with identical guest multiplicity, gives $c_\bot=c_i$. Each active slot must distinguish 512 ranks. Thus the exact minimum over all encodings is
$$
(294+1)\cdot512=151040
$$
persistent states, or 18 bits in a fixed binary encoding. Section 3.1 attains it, including the public slot. With names alone 295 states suffice and the visible values require them all. A source generator, clean computation scratch and external transcript are excluded from this state count.

If the incoming rank must leave **unchanged** as well, fixing each incoming active rank forces $c_\bot$ distinct images inside that held rank. The 512 disjoint possibilities require $c_i\ge512c_\bot$, contradicting equality. No finite private enlargement within this contract suffices. Retaining the old rank on the outgoing wire is a sharp repair when exactly one fresh internal state per rank is used as in 3.1. At a fixed fresh-to-active address and incoming rank, 512 possible old registers must be distinguished if the new state is exactly the installed register. Nine outgoing bits suffice and are necessary.

The least collisions after dropping the returned guest, the new internal bit or the match indicator in [the bit control](SlotWire.obl) are $(4,6),(0,2),(5,22)$ respectively. The last is relative to the displayed observation. The first two show why an internal update checked before discarding its outputs need not be reversible after projection.

### 3.3 At the guest-attempt clock

For independent fresh draws with name law $p_i>0$ and uniform rank on each of $n_i$ words, the pre-attempt held-word transition is
$$
W_{ix,jy}=(1-p_i)\mathbf1_{(i,x)=(j,y)}+p_i p_j/n_j .
$$
The disjoint parser consumes a new start after a hit, so two letters can be read between observed attempts. [Appendix B](Gates.md) also builds a fixed-budget involution realizing this same transition at every tick. It exchanges the held and second guest words on a hit, updating the first address while retaining a uniform 512-valued first rank. The full independent port law with held masses $1/(294n_i)$ is invariant. This is an actual reversible update with input and output wires. It starts from arbitrary held preparation and converges in distribution. The held Markov chain itself satisfies detailed balance. Neither claim requires the parser's nonreversible stream to have detailed balance.

Two costs are sharp under the respective contracts in the appendix. The exact matched address exchange requires peak auxiliary multiplicity 512. A universal finite homogeneous machine realizing the exact path law for a continuum of incoming laws needs at least $2d$ fresh draws in its worst-case budget for each even $d$ attempts. Both lower bounds permit alternative encodings. The latter permits parameter-dependent initial state and extra parameter-independent randomness.

This does not imply two draws on average. The variable schedule uses one per attempt plus one per hit, hence $1+1/294$ on average in stationarity. Its hit-conditioned receiver has law $p$. At unit attempt cost the slowest record can have arbitrarily small hit probability while all names have identical stationary occupation. [The spectrum](Gates.md) distinguishes time to converge from time share. A stationary output does not certify an optimal one-step guarantee.

### 3.4 A general finite open realization test

Let $P$ be a specified finite irreducible Markov kernel with positive rational stationary law $\pi$ and rational entries. Allocate $c_i$ equally weighted internal copies of each record and a fresh uniform alphabet of size $D$. Retain an output of the same size. Demand a permutation and the transition row $P_{i\cdot}$ from **each** copy over $i$. The necessary and sufficient arithmetic conditions are
$$
cP=c,\qquad DP_{ij}\in\mathbb Z\quad\text{for every }i,j .
$$
For an involution add $c_iP_{ij}=c_jP_{ji}$. Necessity follows by counting all inputs to each output fibre and, for an involution, pairing opposite directions. For sufficiency divide each source copy's ports into groups of sizes $DP_{ij}$. Match all inputs destined for $j$ bijectively to its $Dc_j$ output ports. For the involution pair opposite groups in aggregate and fix self-directed ports. Fresh independent ports now give the required path law from any copy. Uniform microstates and ports are stationary. The least total copies and alphabet sizes are the least common denominators of $\pi$ and $P$ respectively. This is a strong requirement on the hidden copies.

An irrational row is impossible here even with extra copies. With general specified finite positive port weights, a specified stationary internal measure and preservation of their full product, an invertible gate can only permute atoms of equal product mass. Within each equal-mass class solve the finite matching problem with the required row totals, pairing opposite atoms if an involution is required. This is again exact by reading off or assembling the permutation. Specifying a gate library further restricts allowable permutations. With the unrestricted Boolean access of Appendix B any fixed finite permutation can be implemented with clean scratch by using its inverse to clear the old bank. Invalid binary codes can be fixed.

### 3.5 A closed machine and the shortest calendar

A finite autonomous reversible machine is a permutation. Its stationary visible processes are **exactly finite mixtures of periodic sequences with a uniform phase on each orbit**. Decompose the permutation into cycles for necessity and use one cycle per orbit for sufficiency. For an irreducible stationary finite Markov law this works exactly for a deterministic cycle. A branching row can be visited repeatedly with two choices followed by fixed first-return paths, giving arbitrarily many distinct positive-probability prefixes. No finite set of periodic sequences supports them.

There is a sharp weaker realization. For a rational stationary adjacent flow $F_{ij}=\pi_iP_{ij}$ with connected positive support after forgetting orientations, let $D$ clear its denominators minimally. Draw $DF_{ij}$ directed edges. Balanced degrees and connectedness give an Euler tour. Advancing around its $D$ phases is reversible and has exactly those pair counts, with $D\pi_i$ phases above name $i$. Any single periodic realization must clear all denominators. Thus the period and the required state count on that orbit are minimal. Disconnected support requires separate orbits.

Take $p=(2/3,1/3)$ in the attempt kernel. Its diagonal entries are $7/9$ and off-diagonals $2/9$, with uniform invariant probability. The minimum calendar has 18 phases. One word is `000000001111111101`. A stationary open path gives `0101` probability $4/729$, whereas this calendar never produces it. [Exact control](atlas.py) and [plate 8](atlas/Plates.pdf) show the difference. A longer calendar may fix that one witness but cannot realize all lengths. A clock based only on counted records or adjacent flows cannot certify the requested physical process.

### 3.6 How far to check after composition

For a specified finite source and machine absorb the source phase and all retained memory into the state. On each observable output $a$ use the matrix $B_a$ of joint next-state and output probabilities. The probability of a word $w$ is $\alpha B_w\mathbf1$ with matrices multiplied in time order. Include clock flags and receipts when they are part of the question. For bounded or almost surely finite silent runs with finitely many phases, eliminate silence by the resolvent of 2.2 on reachable transient states before the next observation.

Two candidate laws of dimensions $m,n$ agree on all words iff they agree through length $m+n-1$. Take block diagonal output matrices, concatenate the two initial rows with a minus on the second, and generate the span of columns $B_w\mathbf1$ by successive left multiplication. It starts at dimension one and a step without growth makes it invariant. Thus lengths through $m+n-1$ span all tests. Agreement is annihilation by that initial row. This proves a finite exact test under weak stationary preparation as well as a way to recover a witnessing suffix. A different preparation must be tested with its own row.

For fixed finite ports and a fixed memory bound this gives a decision procedure even when individual hidden copies need not have the same row. Enumerate allowed reversible tables, solve the linear stationarity equations for a nonnegative normalized initial law, and impose these finite word tests against the target. For an exogenous Markov source include any required source marginal or independence constraint with its fixed law. A fixed external preparation is just another restriction. The argument concerns rational data or exact arithmetic with the supplied constants. An unspecified source can itself contain unbounded memory, so the memory of a device alone cannot decide this question.

### 3.7 Exact memory growth at every finite horizon

For one periodic orbit with uniform phase and a positive stationary finite Markov target, the **shortest period matching every word through length $l$** is the least common denominator of all length-$l$ probabilities, if rational. Necessity is counting. Sufficiency uses the overlapping words of length $l-1$ as vertices. Each length-$l$ word gives an edge from prefix to suffix with its cleared multiplicity. Stationarity balances degrees and positivity connects the graph. Read the last letters of an Euler tour. Shorter laws follow by marginalization. At $l=1$ take the empty vertex.

For the binary example of 3.5 this is $2\cdot9^{l-1}$ since the all-zero word alone has numerator $7^{l-1}$ over that denominator. Thus the next all-zero word always distinguishes a shortest replay. Already the 18-phase example gives $1/3$ for `000` against $49/162$. [Constructed cycles](atlas/calendars.json) reach 118,098 phases at six observations.

Now let $p_i=a_i/D$ with **least** common denominator $D$ and $N$ names in the independent waiting kernel of 3.3. At the name level the answer for every length is exactly
$$
C_l=N D^{2(l-1)} .
$$
It is a common denominator by multiplication. Each prime dividing $D$ misses at least one $a_i$. The constant word at that $i$ has numerator $(D^2-a_iD+a_i^2)^{l-1}$ over $C_l$ and retains the entire power of that prime. Every prime in $N$ is already required at one letter. This proves minimality including common factors of $D$ and $N$.

These costs are for a **single history**. Sampling a mixture of cycles with arbitrary real probabilities changes the question. The shortest closed replay of a window also need not be a faithful physical execution of the hidden operations.

### 3.8 How the 512 ranks change the minimum

For the packet, let $r_0=\min_{i\ {\rm active}}v_2(a_i)$, where $v_2$ counts powers of two. Set $E=(9-r_0)_+$, $S=(9-2r_0)_+$. The exact minimum period reading whole words is $512N$ at one letter and for $l\ge2$ is
$$
\boxed{\operatorname{lcm}(512N,\ C_l\,2^{2E+(l-2)S})}.
$$

**Proof.** Projecting to names and taking a one-word marginal require $C_l$ and $512N$. Odd primes require nothing further since all ranks have multiplicity one or a power of two. Write $q=v_2(D)$, $c_i=v_2(a_i)$ and $b_i=v_2(n_i)$. Strip off $1/N$. Expand each transition as a hold or a redraw. With $j\ge1$ redraws there are $j+1$ runs, keeping a run boundary even when the same word is redrawn. The factor at each end contributes denominator exponent $b_i-c_i\le E$, and every interior run contributes $b_i-2c_i\le S$, from incoming rank and incident selection factors. Each redraw adds $2q$ and each hold at most $q$. The total is bounded by
$$
2E+(j-1)S+2jq+(l-1-j)q\ \le\ 2E+(l-2)S+2(l-1)q .
$$
With no redraws the bound is $b_i+(l-1)(q-c_i)_+$. For $q\le c_i$ use the 9 from the marginal. Otherwise use $b_i-c_i\le E$ to obtain the displayed bound. These common denominators survive summation. The marginal term is essential, for instance at masses $(1,2,32)/35$ with only the last name active.

### 3.9 Attainment and the all-ready cost

It remains to force the full power of two in 3.8. If $E=0$ both required factors already follow by projection. If $S>0$, alternate two distinct ranks of a minimizing active name. All transitions in that word are redraws and attain the bound. This works also at $l=2$ whenever $E>0$.

If $E>0=S$ and $l>2$, use that active name at both ends with a single repeated flat in between whose $a_i$ is odd. Such a flat exists since every active numerator is even and the representation is reduced. Its diagonal numerator $D^2-a_iD+a_i^2$ is odd whether $D$ is even or odd. Both end transitions are between different names, giving the required endpoint exponents. This proves attainment for every rational source in the stated packet family.

**Actual values.** At the all-ready preparation the three per-name numerators are $37995,40081,54876$ with denominator $11341040$. Thus $r_0=2$, $E=7$, $S=5$. Matching adjacent held names needs exactly $37\,814\,041\,354\,790\,400$ phases. Matching adjacent whole words needs $619\,545\,253\,556\,885\,913\,600$ phases, or 70 bits. Each further word multiplies this by $32D^2$. These are exact minima of a closed calendar. An open register can use the same small device repeatedly by exchanging information with external ports.

[Independent recurrence](horizon.py) propagates least common denominators for words ending at each symmetric state using the full transition row, including diagonal addition before reducing. Multiplication by a common transition scales the prime-wise minimum valuation over preceding paths by addition. Taking the least common multiple combines incoming families. [All 264 controls](atlas/periods.csv) cover lengths 1–12 on seven packet sources and 15 additional source families, including both thresholds of the two exponents. [Plate 11](atlas/11-calendar.svg) shows the cost in bits.


## 4. The next irreducible reduction

**A common invariant survives at the level of marked paths.** Fix the admitted tests, clock, disclosure and suffixes. On the full path keep mass, credited time, the requested additive rewards and their signed versions. Push these totals to the visible bins before dividing. Two preparations give the same requested ratios exactly when each corresponding pair of numerator and denominator totals is proportional, with availability tested separately. When the totals themselves are visible use equality. Section 1.3 identifies precisely the directions invisible to one proposed ratio, and 3.6 tests the entire continuation family for specified finite processes. Nonlinear statistics such as $D$ then follow from the measured signed and unsigned totals.

There is **no universal scalar shortcut** using only the arrival law, mean dwell times, service frequency or even the transmission coefficient. [Appendix C](Bridges.md) gives three specific reductions.

* A Blueprint square has identical margins and a one-dimensional missing cycle. Doubling the duration of a single edge makes that cycle visible.
* In the two-pair Beal preparation, counts $0,2,3$ have selection weights $(3,24,64)/91$ and request-time weights $(0,1,4)/5$. The conditional terminal law $(3,3,1)/7$ changes to $(21,45,14)/80$ just after a typical requested turn.
* For hidden-return, the final sign and move parity recover the initial sign exactly. Erasing receipts or keeping only the match flags can give the very same transmission $w$ while attaining opposite sharp defect bounds $1-w^2$ and $1-w$. At one tick with $p=1/294$ the defects are $587/86436$ and $1/294$. The observation itself enters the projection.

A two-phase actuator with a conserved signed phase can retain contrast forever despite the same stationary move rate as an exponentially forgetting one. Slowing one phase can erase the stationary contrast while preserving the conserved sign. The exact criterion and limits are in Appendix C.

### 4.1 What a stronger claim would have to supply

To derive a law from participation for **every** process with stated restrictions, first declare the accessible marks, time origin and exposure. For every reachable recurrent component the name totals must agree. To recover the raw counted packet, require equal rank totals within active names as well. For the scalar crossing alone apply 1.7, or 1.8 for a convex family. These necessary and sufficient tests leave the choice of process open. In particular a sign answer at a single ready comparison gives no right to identify a random visit, a successful service and a random rank.

For the experimentally narrower task of installing a fresh word, holding it through misses and keeping an injective update on named slots, a striking part of the rule *is* forced. The transposition leaves no choice of reset. Markov names remove the remaining component ambiguity. Conditioned uniform independent marks remove the rank ambiguity. The open wire of 3.1 executes this experiment within a sharp finite bound. Yet the same incoming record law with different mark correlations misses the target, and even complete recovery of the counted distribution leaves the literal compression impossible on these fibres.

For any proposed more restrictive physical library the residual question is whether its generated transformations contain a gate with the specified port law and path tests, or whether an allowed alternative changes those tests. The witnesses and bounds above separate exact private restoration, an open invertible register, an exogenous stochastic source and a closed finite machine. No identification of those resources follows from a common scalar geometry.

[Return intervals and correlations](Return.md) · [Port proofs](Gates.md) · [Memory and parity](Bridges.md) · [Verification and replay](Replay.md)
