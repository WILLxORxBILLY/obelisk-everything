# Rotating polarity and the staircase theorem

**Independent theoretical continuation — 15 November 2026**  
**Status:** conditional research; fixed A-space throughout; no public-data study or canonical amendment.

## Result

A rotating polarity instrument can acquire consequential distinctions cheaply when its permitted queries support a shallow target-resolving decision tree, the required contexts can be reached cheaply, and observations distinguish branches with controlled noise. Immediate information gain about the final target is not necessary. Neither a balanced population split nor a sequence of pairwise correlations establishes these conditions.

There is a sharp positive theorem native to angular observations: \(N=2^k\) candidate angular states can be identified with \(k\) adaptive half-plane queries, whereas nonadaptive exact identification requires at least \(N/2\) orientations. This is a genuine exponential adaptivity gap in query count. It is available to a generic rotating axle and does not depend on a cone.

The 45° setpoint construction supplies a precise coordinate relation and possible relational queries. Under matched information access and costs, it provides no acquisition advantage by itself: a generic instrument can simulate the same transcript. A cone-specific advantage requires a physical mechanism that makes a consequential query cheaper, more reliable, or newly accessible.

This report establishes those statements, identifies the exact domain of an iff theorem, and separates queries, sampling, discovery, and working memory. It includes finite reproducible examples. The previous seven-row analysis was not present in the supplied reference files; the requested mathematical claims are formulated directly rather than assigning unverified statements to its rows.

## 1. One fixed A-space and explicit observation models

Fix a measurable space \(\Omega_A\). A point may contain material coordinates, internal variables, and a history, but no correspondence between them is assumed. Let \(X\sim\mu\) and declare its angular coordinate \(\Theta(X)\in\mathbb S^1\). Points on an axis require an explicit angular convention or a separate observation outcome; assume initially zero mass there.

For orientation \(\alpha\), define the half-circle

\[
H_\alpha=[\alpha-\pi/2,\alpha+\pi/2)\pmod{2\pi},
\qquad B_\alpha(X)=1\{\Theta(X)\in H_\alpha\}.
\]

The half-open convention makes opposite observations complements even for seam atoms. Put \(p_\mu(\alpha)=E_\mu B_\alpha\).

Four access models must be distinguished:

1. **Single-object query:** one unknown persistent \(x\) is interrogated repeatedly.
2. **Population sampling:** each query returns \(B_\alpha(X)\) on a fresh independent \(X\sim\mu\).
3. **Population count:** one receives an empirical count from \(n\) samples, or an ideal exact value \(p_\mu(\alpha)\).
4. **Conditional query:** one samples or counts under \(\mu(\cdot\mid C)\), with the cost of reaching context \(C\) explicitly charged.

Exact real-valued counts are not binary outcomes and may encode unlimited precision. Repeated fresh samples do not interrogate one persistent hidden state. A sequence of population moments is not a temporal trajectory.

For inference, declare a hypothesis \(Z\), prior \(\pi\), and laws \(\mu_z\); for prediction declare a response \(Y\) and a joint law or response kernel. None is implied by geometry.

## 2. Balanced orientations: existence and limitations

### Theorem 1 — existence under angular nonatomicity

If the angular marginal of \(\mu\) has no atoms, \(p_\mu\) is continuous and

\[
p_\mu(\alpha+\pi)=1-p_\mu(\alpha).
\]

Consequently some orientation has \(p_\mu(\alpha)=1/2\).

**Proof.** A small rotation changes membership only in shrinking neighborhoods of the two endpoints. Nonatomicity makes their probability tend to zero, giving continuity. Opposite half-circles partition the circle, giving complementation. The continuous function \(p_\mu-1/2\) has opposite signs at \(\alpha,\alpha+\pi\), so the intermediate value theorem applies. ∎

Nonatomicity is sufficient, not necessary. A single angular atom gives only probabilities zero and one, so balance need not exist. Randomizing between an orientation and its opposite produces unconditional probability one half for every distribution; this artificial balance need not reveal anything. Splitting atom mass by randomized tie-breaking similarly changes the observation protocol.

Balance generally is not unique: for a uniform or antipodally symmetric angular law every orientation is balanced. There need not be a preferred pole or identifiable axle.

### Theorem 2 — exact information in one binary reading

For a fixed orientation and discrete \(Z\), write \(p_z=p_{\mu_z}(\alpha)\) and \(\bar p=\sum_z\pi_zp_z\). Then

\[
I(Z;B_\alpha)
=h_2(\bar p)-\sum_z\pi_z h_2(p_z),
\]

where \(h_2(t)=-t\log_2t-(1-t)\log_2(1-t)\).

**Proof.** Apply \(I(Z;B)=H(B)-H(B\mid Z)\) to the Bernoulli conditional laws. ∎

Thus \(I\le1\) bit; balance maximizes \(H(B)\), not necessarily \(I(Z;B)\). If \(p_z=1/2\) for all hypotheses, the reading is balanced and hypothesis information is zero. If two equiprobable hypotheses have deterministic opposite readings, it gives exactly one bit and identifies the hypothesis.

For two equal-prior hypotheses, optimal one-reading classification error is

\[
P_e=\frac{1-|p_1-p_0|}{2}.
\]

This follows by assigning each binary outcome to its more likely hypothesis. Under independent bit-flip noise \(\eta<1/2\), replace \(p_z\) by \(\eta+(1-2\eta)p_z\); information is at most \(1-h_2(\eta)\).

Exactly the same entropy identity applies to a declared response \(Y\). A split informative about a nuisance hypothesis need not predict \(Y\). For finite \(M\)-valued uniform targets and transcript \(T\), error at most \(\delta\) requires, by the elementary Fano bound,

\[
I(Z;T)\ge \log_2M-h_2(\delta)-\delta\log_2(M-1).
\]

A balanced **hypothesis-space split** in noiseless generalized binary search is different from a balanced **population mass split**. The former eliminates candidate hypotheses; the latter only describes where observations lie. [Nowak, *The Geometry of Generalized Binary Search*, v5](https://arxiv.org/html/0910.4397v5).

## 3. Uniform estimation, orientation search, and adaptive reuse

### Theorem 3 — all orientations from one iid sample

Given iid angles \(\Theta_1,\ldots,\Theta_n\), let \(\widehat p_n(\alpha)\) be their empirical half-circle fraction. For every \(\epsilon>0\),

\[
\Pr\left\{\sup_\alpha|\widehat p_n(\alpha)-p_\mu(\alpha)|>\epsilon\right\}
\le 2e^{-n\epsilon^2/2}.
\]

Hence \(n\ge2\epsilon^{-2}\ln(2/\delta)\) suffices for uniform error \(\epsilon\) with confidence \(1-\delta\).

**Proof.** Cut the circle at zero. Every nonwrapping arc probability is a difference of two CDF values; wrapping arcs are complements of such intervals. Thus the arc discrepancy is at most twice the empirical CDF discrepancy, including left limits for the half-open convention. The Dvoretzky–Kiefer–Wolfowitz inequality gives
\(\Pr(\sup|F_n-F|>t)\le2e^{-2nt^2}\); take \(t=\epsilon/2\). ∎

This uses observed angles, or an instrument capable of evaluating all required memberships on the same retained objects. One binary reading per fresh object does not automatically supply that dataset.

For a finite fixed grid of \(M\) orientations, Hoeffding and a union bound give

\[
\Pr\{\max_j|\widehat p(\alpha_j)-p(\alpha_j)|>\epsilon\}
\le2Me^{-2n\epsilon^2}.
\]

These are explicit uniform-convergence guarantees. Geometric arcs form a low-complexity class: ordinary connected circular arcs have VC dimension three, and our fixed-length subclass has dimension at most three. The direct CDF bound is sharper and avoids estimating a VC constant.

### Empirical orientation search

With probability one under angular nonatomicity, no two iid sample angles coincide modulo \(\pi\). As the seam rotates, one membership changes at each of \(2n\) crossing events. Between antipodal orientations the count changes from \(j\) to \(n-j\) in unit steps, hence takes a nearest-integer value to \(n/2\).

Sorting the crossing events and sweeping finds \(\widehat\alpha\) with

\[
|\widehat p_n(\widehat\alpha)-1/2|\le\frac1{2n}
\]

in \(O(n\log n)\) time and \(O(n)\) stored angles. Combining with Theorem 3,

\[
|p_\mu(\widehat\alpha)-1/2|\le\epsilon+\frac1{2n}
\]

with confidence \(1-\delta\). No density lower bound or unique balanced orientation is needed. With ties, the maximum simultaneous count jump replaces one; exact empirical balance may fail.

This proves balance search, not a bound on angular error from an unknown preferred seam. Such an orientation may be nonunique or unidentifiable.

### Search by an ideal population oracle

If the angular density is bounded by \(B\) per radian, then

\[
|p(\alpha)-p(\beta)|\le2B|\alpha-\beta|
\]

for nearby orientations. The changed arcs have total length at most \(2|\alpha-\beta|\). Bisection on an interval of length \(\pi\) whose endpoints have opposite signs of \(p-1/2\) gives a bracket of width \(\pi2^{-t}\). A point in that bracket has balance residual at most \(2B\pi2^{-t}\). Thus
\(t\ge\lceil\log_2(2B\pi/\epsilon)\rceil\), when positive, suffices, up to the initial evaluation and final choice.

Without a known modulus of continuity, existence alone supplies no uniform orientation-grid resolution.

For at most \(t\) adaptively selected population evaluations, use fresh batches of

\[
n_0\ge\frac{1}{2\gamma^2}\ln(2t/\delta).
\]

Conditional Hoeffding plus a union bound makes every estimated probability accurate to \(\gamma\). Stop when estimated residual is at most \(2\gamma\), giving true residual at most \(3\gamma\); otherwise its sign is reliable. If a short bracket is obtained first, use the Lipschitz bound. Cost is at most \(tn_0\) fresh binary samples. Numerical root search is not free sensing.

### Fixed and adaptive seams

For a fixed or independently trained seam, a test sample estimates its population probability by the usual fixed-query bound. A seam selected on the same sample remains covered by Theorem 3 because **all orientations** were controlled before selection.

That protection does not automatically extend to arbitrarily selected contexts, encodings, response definitions, or hypothesis classes. For \(M\) predeclared contexts and their intersections with half-circles, uniform deviation \(\epsilon_0\) for both joint and context probabilities implies

\[
|\widehat\mu(H_\alpha\mid C)-\mu(H_\alpha\mid C)|
\le\frac{2\epsilon_0}{\mu(C)-\epsilon_0},
\quad \mu(C)>\epsilon_0.
\]

The numerator follows by expanding the ratio difference. Rare contexts amplify error. If contexts are data-selected from a fixed finite/VC-controlled class, control that whole class; otherwise use independent validation or a justified stability procedure.

As an additional expected-bias bound, if \(J\) adaptively selects among empirical means of bounded \([0,1]\) functions, each centered estimate is \(1/(2\sqrt n)\)-sub-Gaussian. Russo–Zou's selection argument gives

\[
|E[\widehat p_J-p_J]|
\le\sqrt{\frac{I(J;S)}{2n}},
\]

with mutual information in nats and sample \(S\). This is an expectation guarantee, not a substitute for high-probability validation. [Russo & Zou, 2016, Proposition 1](https://proceedings.mlr.press/v51/russo16.pdf).

Finally, if a seam is selected from pilot data \(D\), the full predictive transcript includes that choice:

\[
I(Z;\alpha,B)=I(Z;\alpha)+I(Z;B\mid\alpha).
\]

The final reading contributes at most one additional bit. Any information already encoded in the chosen orientation was acquired through the pilot or another side channel.

## 4. Angular Fourier theorem and invisible structure

Let the angular density \(f\in L^2([0,2\pi])\) have Fourier coefficients
\(\widehat f_n=(2\pi)^{-1}\int f(\theta)e^{-in\theta}\,d\theta\). Define

\[
p(\alpha)=\int_{-\pi/2}^{\pi/2}f(\alpha+t)\,dt.
\]

### Theorem 4 — half-circle observation spectrum

The Fourier coefficients satisfy

\[
\widehat p_0=\frac12,\qquad
\widehat p_n=m_n\widehat f_n,\quad
m_n=\frac{2\sin(n\pi/2)}n,\quad n\ne0.
\]

Every nonzero even angular harmonic is invisible; every odd harmonic has nonzero multiplier. Two normalized \(L^2\) angular densities have identical half-circle counts at all orientations iff their difference consists only of nonzero even harmonics.

**Proof.** Substitute the Fourier expansion, or compute Fourier coefficients by Fubini. Integrating \(e^{int}\) over the interval gives \(m_n\). Normalization fixes the zero mode. Fourier uniqueness proves the characterization. ∎

Equivalently,

\[
p'(\alpha)=f(\alpha+\pi/2)-f(\alpha-\pi/2)
\]

in the distributional sense. The instrument sees the antipodally antisymmetric part, not the entire density. Recovering high odd frequencies amplifies measurement error proportionally to frequency, since \(|m_n|=2/|n|\).

The smooth positive laws

\[
f_\pm(\theta)=\frac{1\pm a\cos2\theta}{2\pi},\quad0<a<1,
\]

are different but give \(p_\pm(\alpha)=1/2\) at every seam. Consequently **any adaptive sequence of fresh half-circle Bernoulli readings has exactly the same transcript law under these hypotheses**. Induct on the transcript: each next chosen seam has the same conditional response law. Repetition and adaptive orientation cannot recover a kernel nullspace.

More generally, angular counts integrate out radius, height, and internal variables. Arbitrarily different conditional radial or material structures with the same angular marginal remain invisible.

### Additional observations that suffice

- **Variable-aperture sectors:** an aperture \(\beta\) has multiplier \(2\sin(n\beta/2)/n\). If \(\beta/(2\pi)\) is irrational, no nonzero integer mode vanishes, giving injectivity on angular \(L^2\) densities. Inversion may still be severely unstable; injectivity is not low sample complexity.
- **Joint signs on the same object:** observing both \(B_\alpha(X)\) and \(B_\beta(X)\) gives their intersection probability, a sector for suitable orientations. Varying the pair exposes even modes. Separate fresh-object marginals do not provide this joint law.
- **Spatially offset half-planes**, rather than only those through the fixed axle, can distinguish antipodal structure; their physical accessibility must be declared.
- **Conditional counts** can expose structure through known correlated tags or radial/height bins, provided the conditional query is available and its sampling cost is paid.
- **Direct harmonic/weighted measurements** expose the corresponding moments, with their own noise and resource costs.

For example \(E_{f_\pm}\cos2\Theta=\pm a/2\), directly separating the blind pair. No finite arbitrary collection of scalar measurements identifies every unrestricted density; finite identification needs a finite-dimensional hypothesis model or approximation tolerance.

## 5. The exact staircase theorem

Work first in a finite fixed state space \(\mathcal X\), permitted deterministic binary queries \(\mathcal Q\), and target \(g:\mathcal X\to\mathcal Y\). The unknown persistent state is \(x\). Queries neither change it nor resample it. A transcript defines a consistent-state set \(S\).

### Theorem 5 — exact adaptive identifiability and depth

Let \(D(S)=0\) if \(g\) is constant on nonempty \(S\). Otherwise set

\[
D(S)=1+\min_{q\in\mathcal Q}
\max_{b:S_b\ne\varnothing}D(S_b),
\qquad S_b=\{x\in S:q(x)=b\},
\]

using only queries splitting \(S\) into two nonempty parts; if none yields a finite recursion, set \(D(S)=\infty\).

Then \(D(\mathcal X)\) is exactly the minimum worst-case number of adaptive queries needed for zero-error target determination.

Moreover, a finite-depth strategy exists iff

\[
g(x)\ne g(x')\Longrightarrow
\exists q\in\mathcal Q:q(x)\ne q(x').
\]

**Proof.** A decision tree's first query divides the possible states into \(S_0,S_1\); its worst-case depth is one plus the greater child depth. Induction on \(|S|\) gives the recurrence and its attainability. If a target-discordant pair agrees on every query, induction shows every transcript identical, so identification is impossible. Conversely, finitely many target-discordant pairs exist; choose one separating query for each pair and ask them all. The resulting signatures determine \(g\). ∎

This is the valid iff domain: **finite, noiseless, persistent-state, unit-cost query access**. Weighted queries replace the leading one by \(c(q)\). An expected-cost recurrence weights children by their posterior probabilities instead of taking a maximum. Noisy statistical experiments need posterior/error analysis and do not inherit exact finite identification.

The shallow-depth criterion is recursive conditional separation with target-homogeneous leaves. Pairwise separation establishes eventual identifiability but gives no small depth. A “sequence of lower-order witnesses” is sufficient only when those witnesses can be acquired economically and compose into such a tree. It is not a universal necessity.

For nonadaptive exact acquisition, the minimum is

\[
N_{\rm fixed}=
\min\{|Q_0|:\ \forall x,x'\text{ with }g(x)\ne g(x'),
\ \exists q\in Q_0:q(x)\ne q(x')\}.
\]

This is a set-cover problem on target-discordant pairs. A depth-\(k\) binary tree contains at most \(2^k-1\) internal nodes, so asking the union of its queries nonadaptively gives

\[
N_{\rm fixed}\le2^k-1.
\]

That upper bound explains the possible scale of the adaptivity gap, without claiming it always occurs. Parity attains no gap.

### Information accounting

Let \(T_j\) be the transcript after \(j\) queries. Then

\[
I(g(X);T_k)=\sum_{j=1}^k
I(g(X);B_j\mid T_{j-1}).
\]

Query identities add no fresh information conditional on the preceding transcript and independent algorithmic random seed. They can encode substantial **routing information** already learned. Early terms of this sum may be zero even for optimal strategies.

The transcript filtration \(\sigma(T_0)\subseteq\cdots\subseteq\sigma(T_k)\) describes acquired distinctions. It is not by itself a theorem of efficiency; every sequential procedure has one.

## 6. Sharp native angular adaptivity gap

### Theorem 6 — rotating axle staircase

Let \(N=2^k\ge2\) distinct equally spaced angular candidates be possible persistent states. The target is the angle's index. Queries are noiseless half-circle memberships.

1. Adaptive worst-case query complexity is exactly \(k\).
2. Any nonadaptive set of \(m\) orientations identifies at most \(2m\) distinct signatures around the circle, so exact identification requires \(m\ge N/2\).
3. Under a uniform index, any nonadaptive randomized strategy with error at most \(\delta\) requires \(m\ge(1-\delta)N/2\), for \(m\ge1\).

**Proof.** One initial half-circle contains exactly \(N/2\) candidates, avoiding seams on candidates. The survivors lie in an arc shorter than \(\pi\). Thereafter a seam endpoint can split their ordered list into equal halves while its antipodal endpoint lies outside the survivor arc. Repeat for \(k\) steps. A binary tree distinguishing \(N\) states needs depth at least \(\log_2N=k\).

For fixed orientations, each contributes two endpoints. The sign vector is constant between consecutive endpoints, yielding at most \(2m\) angular signatures. A decoder can correctly name at most one candidate per signature; uniform success is at most \(2m/N\). Condition on random seeds for the randomized bound. ∎

This is a genuine staircase of conditional query usefulness and exponential savings relative to fixed acquisition. It works on the circle alone. It assumes one persistent state, known candidate model, exact orientation control, and repeatable nondestructive measurement. It does not establish a corresponding gain for fresh samples from an unknown density.

With independent flip probability \(\eta<1/2\), repeating each chosen query \(r\) times and majority voting gives error at most \(k\exp[-2r(1/2-\eta)^2]\). Thus

\[
r\ge\frac{\ln(k/\delta)}{2(1/2-\eta)^2}
\]

suffices for total error \(\delta\), costing \(kr\) elementary readings. Query geometry remains useful, but noise and repetition must be paid.

An implementation retains interval endpoints with \(O(\log N)\) bits and uses \(O(k)\) ideal comparison/query operations; precision grows with candidate spacing. This is execution cost with a known model, not the cost of discovering the candidate hypotheses or learning their response labels.

## 7. Addressing and XOR: necessity claims that fail

### Addressing theorem: routing can have zero target information

Let \(m=2^\ell\), address \(J\) uniform on \(\{0,\ldots,m-1\}\), and independent fair data bits \(V_0,\ldots,V_{m-1}\). Allowed queries read one address bit or one named data bit. Target \(Y=V_J\).

An adaptive strategy reads \(\ell\) address bits then \(V_J\), costing \(\ell+1\). Before the data query, every address prefix—including the complete address—has zero mutual information with \(Y\). It still selects the one relevant data query.

Every nonadaptive zero-error strategy must query all \(m\) data bits: if \(V_j\) is unqueried, choose address \(j\) and two states differing only in \(V_j\). They have identical transcripts and opposite targets. It must also read all \(\ell\) address bits: if an address bit is missing, choose two indistinguishable addresses whose stored bits differ. Thus exact nonadaptive cost is \(m+\ell\).

Even giving a nonadaptive algorithm the full address for free, querying \(s\) data bits leaves probability \(1-s/m\) that the desired bit is an unobserved fair bit. Error is at least

\[
\frac12(1-s/m).
\]

Hence error \(\delta\) requires \(s\ge m(1-2\delta)\). The exponential gap survives constant error.

The target has one bit of entropy, while choosing its informative query needs an \(\ell\)-bit address. A standard sequential implementation retains that address, costing \(O(\ell)\) bits plus counters; a binary-coded interface that must output one named data index needs \(\ell\) bits of index representation, somewhere in the controller or external interface. This is not a representation-independent lower bound against every distributed or externally stored controller.

### Parity theorem: synergy does not imply an adaptive advantage

For \(k\) independent fair bits \(X_1,\ldots,X_k\) and \(Y=X_1\oplus\cdots\oplus X_k\), every proper subset is independent of \(Y\). Reading all \(k\) bits determines \(Y\). Any strategy omitting a bit on a positive-probability transcript has conditional error one half there. Exact deterministic adaptive and nonadaptive complexity are both \(k\).

Execution uses one parity accumulator bit, plus an index/counter or preprogrammed schedule. The transcript contains \(k\) bits about the material input, yet the final predictive target needs one bit. All but the last query may provide zero immediate target information.

Thus:

- Positive target information at every step is not necessary for economical computation.
- A hierarchy of increasing conditional information is not sufficient for an adaptive saving.
- Synergistic information violates the diminishing-returns premise behind simple greedy target-information rules.

Adaptive submodularity is a useful sufficient structure for specific greedy guarantees, not a universal characterization of staircases. Its definition requires a query's expected marginal benefit not to increase after additional observations—the opposite of some unlocking examples. [Golovin & Krause, 2011, Definition 3.3](https://jair.org/index.php/jair/article/download/10731/25633).

## 8. Queries, passive samples, conditional sampling, and depletion

A \(k\)-step chain costs \(k\) ideal queries only in the declared query model. It can still be exponentially expensive to estimate its population witnesses.

Suppose stage \(j\), after previous decisions, requires the sign of

\[
\mu(B_{\alpha_j}=1\mid C_j)-1/2
\]

with absolute margin at least \(\Delta_j>0\). Let \(p_j=\mu(C_j)>0\). Assume contexts/orientations are selected from earlier data and current-stage samples are fresh.

Using

\[
n_j=\left\lceil\frac{\ln(2k/\delta)}{2\Delta_j^2}\right\rceil
\]

accepted iid conditional samples suffices by Hoeffding; a union bound makes every stage correct with probability at least \(1-\delta\). This remains valid for adaptively chosen stages by conditioning on their earlier transcripts, provided the declared margin and sampling conditions hold on all reached correct paths.

### Conditional oracle versus rejection sampling

A unit-cost oracle drawing from \(\mu(\cdot\mid C_j)\) uses \(\sum_jn_j\) accepted observations. Rejection from \(\mu\) needs exactly \(n_j/p_j\) expected raw draws at stage \(j\), hence

\[
E[N_{\rm raw}]=\sum_j\frac{n_j}{p_j}
\]

for fixed stages/probabilities; for random paths take the expectation of that path sum. To obtain a simple high-probability budget, use

\[
M_j=\left\lceil
\frac{\max\{2n_j,\ 8\ln(k/\delta)\}}{p_j}
\right\rceil.
\]

The number accepted has mean at least both quantities. A multiplicative Chernoff bound makes fewer than \(n_j\) acceptances have probability at most \(\delta/k\). Combining sampling availability and sign-error events gives failure at most \(2\delta\); allocate \(\delta/2\) to each to achieve total \(\delta\).

If nested contexts have \(p_j=2^{-j}\) and margins bounded below by a constant, raw cost is \(O(2^k\log(k/\delta))\), despite a chain of only \(k\) decisions. If \(p_j=1\) but \(\Delta_j=2^{-j}\), accepted cost itself is \(O(4^k\log(k/\delta))\). Rarity and weak separation are different obstructions.

The inverse-probability dependence is unavoidable for passive access when two hypotheses differ only inside a fixed event of mass \(p\). With probability \((1-p)^N\), no sample hits it and their transcripts coincide. For equal priors, error is at least \(\frac12(1-p)^N\). Thus error \(\delta\) requires

\[
N\ge\frac{\ln(1/(2\delta))}{-\ln(1-p)}
\sim\frac1p\ln\frac1{2\delta}.
\]

For conditional Bernoulli hypotheses \(1/2\pm\Delta\), \(0<\Delta\le1/4\), KL divergence per accepted sample is
\(2\Delta\ln[(1+2\Delta)/(1-2\Delta)]\le16\Delta^2\).
Pinsker and binary testing give \(n\ge(1-2\delta)^2/(8\Delta^2)\) for error \(\delta<1/2\). If only a fraction \(p\) of full samples carry this distinction and outside laws agree, per-sample KL is at most \(16p\Delta^2\), giving the analogous lower bound with \(p\Delta^2\) in the denominator.

### Retained samples and adaptively selected contexts

A passive pool of \(N\) contains about \(Np_j\) examples for a **fixed** context. For \(M\) predeclared tests each with context mass at least \(p_{\min}\) and margin at least \(\Delta_{\min}\), a sufficient pool size is

\[
N\ge\max\left\{
\frac{8}{p_{\min}}\ln\frac{2M}{\delta},
\frac{2n_*}{p_{\min}}
\right\},\qquad
n_*=\left\lceil\frac{1}{2\Delta_{\min}^2}
\ln\frac{4M}{\delta}\right\rceil.
\]

For each context, Chernoff supplies at least \(Np_{\min}/2\ge n_*\) retained points except with total probability \(\delta/2\); conditional Hoeffding and a union bound handle their estimates with the remaining \(\delta/2\). Uniform validity permits adaptive selection among those predeclared tests. The theorem does not cover arbitrary post hoc contexts.

A sample can be reused across stages if its measured variables suffice; a nondestructive database does not literally consume points. “Depletion” here means inadequate coverage of rare conditional events, not automatically physical destruction. Destructive tests or unknown context membership add further costs.

### Separate resource ledger

| Resource | Controlled by |
|---|---|
| Ideal decision depth | Query decision tree |
| Accepted conditional observations | Margins, confidence, noise |
| Raw/passive observations | Context probabilities and coverage |
| Orientation-search readings | Probability estimation and angular regularity |
| Working memory | State representation, routing index, counters, precision |
| Offline discovery/processing | Model class, search algorithm, hypothesis availability |
| Physical measurement cost | Repeatability, switching, energy, disturbance, hardware |

No bound in one row automatically bounds the others.

## 9. Prediction, discovery, and causal states

### A discovery lower bound even when interrogation is cheap

Suppose the \(N\) angular candidates of Theorem 6 have an unknown arbitrary response-label map \(g:\{1,\ldots,N\}\to\{0,1\}\). For a minimax lower bound, draw its \(N\) labels independently and fairly. Grant the learner arbitrary choice of training states and a noiseless label oracle. After labels at \(s\) distinct states have been acquired, every unqueried label remains an independent fair bit, even if training-state choices were adaptive. For an independent uniform test state, expected prediction error is at least

\[
\frac12(1-s/N).
\]

**Proof.** With probability \(1-s/N\), the test state is unqueried. Conditional on all training data and its identity, its label is still fair. Error there is one half. ∎

Thus error \(\delta\) needs \(s\ge N(1-2\delta)\) learned labels in the worst case, despite \(O(\log N)\) adaptive localization of any known candidate. A small final binary answer and cheap interrogation do not imply cheap discovery of the correct predictive rule. Statistical assumptions linking labels to geometry are needed to beat this bound. It is a prior-averaged bound that implies a worst-case labeling obstruction; it does not claim every structured response law is expensive.

For a stationary discrete observable process, define histories equivalent when their conditional laws of the **entire future** agree. The resulting causal state is a minimal sufficient predictive statistic, subject to the usual measurability and finite-entropy qualifications. This answers what distinctions an ideal predictor must retain. It also distinguishes hidden histories that look the same now but have different futures. [Shalizi & Crutchfield, 2001](https://arxiv.org/html/cond-mat/9907176v2).

The CSSR literature already addresses learning such state representations from discrete sequences, including reconstruction algorithms, convergence conditions, data requirements, and processing costs. It should not be described as lacking a discovery theory. Its assumptions about accessible sequence data and process structure must be compared with the actual instrument. [Shalizi & Shalizi, *Blind Construction*, 2004, Sections 2–4](https://arxiv.org/html/cs/0406011v1).

What remains distinct here is **discovery under a restricted query experiment**:

- A predictive state may have small entropy yet require a long address to locate the informative observation.
- Two candidate causal-state models may have the same half-circle marginal counts at every orientation. Then those counts alone cannot reconstruct which is correct.
- Passive sequence algorithms cannot exploit unprovided conditional-query access.
- An active instrument must pay for orientations, context access, and repeated measurements.
- The full physical state can contain distinctions irrelevant to a chosen observable future. Equating it with a causal-state quotient requires proving that discarded distinctions affect none of the declared responses.

One can make the blind-spot example temporal: at the start of a trial let a hidden hypothesis choose \(f_+\) or \(f_-\), generate a fresh angle for each reading, and define an independent future response channel whose law depends on that hypothesis. All half-circle transcripts are identical between hypotheses while the response differs. The response channel is specified explicitly; it is not inferred from the density geometry. A weighted second-harmonic probe distinguishes them, demonstrating access dependence.

Conversely, repeated signs on the **same** hidden angle can reveal joint structure unavailable in fresh-angle marginal trials. Temporal dependence, object persistence, and joint measurement are additional experimental resources.

In statistical-experiment language, prediction asks for sufficiency relative to the response kernel; discovery asks how many experiments distinguish candidate kernels; execution asks how the controller stores and processes the transcript. These are separate tasks even when the same bits contribute to several.

## 10. What the 45° construction contributes

For the fixed cone, \(D=1-h\), an exterior site \(P=(r,\theta,h)\) has

\[
R=(D,\theta,h),\qquad V=(r,\theta,1-r),
\]

with \(D\le r\le1\). Write the radial and vertical setpoint heights as

\[
a=h,\qquad b=1-r.
\]

Then

\[
0\le b\le a<1,\qquad
e=r+h-1=a-b,
\]

and

\[
|P-R|=|P-V|=a-b,\qquad
|R-V|=\sqrt2(a-b).
\]

Thus a site is exactly an ordered pair of heights \(b\le a\) plus angle. This is a natural relational parameterization. The diagonal is the shared boundary, and the gap gives both coordinate legs and normal distance \(e/\sqrt2\).

However, both setpoints preserve the **same angle**. Ordinary polarity queries at \(P,R,V\) therefore agree:

\[
B_\alpha(P)=B_\alpha(R)=B_\alpha(V)
\]

whenever angular coordinates are defined. At axis/apex degeneracies, an angular convention or exclusion is needed. Two coordinate setpoints are not automatically two independent information channels.

If the instrument can jointly read field values \(U(R)\) and \(W(V)\), compare them, condition on \(a,b\), or use their shared trace, it acquires a family of relational queries indexed by ordered pairs. The geometry defines where those queries refer. It does not supply the fields, their correlations, response consequences, measurement reliability, or the cost of conditioning.

For a slope-\(c\) cone \(r=c(1-h)\), the normalized coordinate \(b=1-r/c\) gives the same triangular ordering; 45° additionally gives equal physical legs in the fixed common unit. Equality of legs can affect transport or measurement costs only after a physical law links those lengths to costs.

### Theorem 7 — matched-access simulation obstruction

Suppose a cone instrument and a generic instrument have the same latent hypotheses, priors, target, and preparation. For every cone query and preceding transcript, assume the generic instrument can simulate its conditional observation kernel at no greater resource cost, including pilot acquisition, context filtering, noise, and setpoint access.

Then every adaptive cone strategy can be simulated by the generic instrument with the same transcript and error distribution and no greater expected cost. There is no cone acquisition advantage in that comparison.

**Proof.** Use the same random seed. At the first step simulate the cone query's kernel. Inductively, matched transcript laws induce the same next query rule, and the assumed simulator supplies the same next conditional kernel. The completed transcript and decoder outputs therefore agree in distribution. Sum the step costs, including side resources. ∎

This is the elementary sequential form of experiment simulation/Blackwell comparison. Matching only a scalar mutual information or one marginal density is insufficient; the conditional kernels and costs must match.

The theorem deliberately leaves room for a physical advantage. It would require, for example, nondestructive simultaneous setpoint readings unavailable to the comparator, a constraint that concentrates response-relevant correlations in accessible pairs, or an independently justified reduction of rare-context sampling cost. The decisive theorem would quantify that mechanism. The current primitive supplies none of it.

Geometry can make a useful query family natural to specify. It does not prove those queries exist as sensors or that their outcomes form an economical staircase.

## 11. Prior mathematics, actual consequence, and next theorem

The balancing theorem is an intermediate-value argument. The binary information formulas, CDF uniform bound, Fourier nullspace, decision-tree recurrence, parity obstruction, and addressing separation are established mathematical mechanisms. The angular adaptivity proof is an elementary specialization to this query family; no priority claim is made.

Generalized binary search provides logarithmic acquisition under appropriate hypothesis splitting conditions. It does not say a data-density bisector splits hypotheses. [Nowak v5](https://arxiv.org/html/0910.4397v5); [Mussmann & Liang, 2018](https://arxiv.org/html/1802.09751v1).

Adaptive-submodularity theory provides guarantees under its explicit objective assumptions; it does not cover all synergistic staircases. Adaptive-data-analysis theory explains why selecting a seam or context on reused observations needs uniformity or stability. Causal-state theory supplies predictive equivalence and reconstruction methods under its data-access assumptions. None gives a special theorem merely from equal 45° legs.

The specific Obelisk consequences established here are:

1. The two setpoints encode a triangular relation of height pairs.
2. Angular polarity alone is duplicated at those points.
3. Even angular harmonics remain invisible to all adaptive fresh-sample half-circle counts.
4. Conditional or joint observations can change identifiability, but must be declared and paid for.
5. Matched experiment simulation removes a geometry-only acquisition advantage.

A useful next **conditional theorem target**, before empirical work, is:

> Specify field dynamics and response kernels on one fixed A-space; define a physically realizable joint setpoint query; prove that its response-relevant version spaces admit a depth-\(k\) resolving tree with margins \(\Delta_j\) and context costs \(1/p_j\); then compare its total acquisition cost with a generic instrument whose permitted physical observations and costs are explicitly matched.

A positive result must show an actual difference in access or cost rather than granting the cone an uncharged conditional oracle. If all kernels are mutually simulable at equal cost, Theorem 7 settles the comparison negatively.

Chains of different A-spaces require explicit translations of states, queries, and response meanings. To transfer a query theorem, those translations must preserve or simulate the relevant observation kernels and account for translation cost. No such chain is assumed in this report.

## 12. Verification and evidence limits

The accompanying script exhaustively checks small angular identification problems, computes their optimal adaptive depth, verifies fixed-orientation lower bounds, checks addressing and parity examples, and verifies the even-harmonic nullspace by exact interval integration. These are finite checks supplementary to the proofs.

Literature retrieval on 15 November 2026 used arXiv metadata, requested Semantic Scholar access, Emergent Mind, and primary-text web extraction. Semantic Scholar returned HTTP 429 and was not repeatedly retried. Emergent Mind direct lookup succeeded for the prior thermodynamics reference; it supplies no new staircase theorem. arXiv discovery returned the original GBS and CSSR papers. Primary full text was obtained for Nowak v5, Mussmann–Liang v1, CSSR v1, Russo–Zou, and Golovin–Krause. The causal-state foundational paper was read in the preceding investigation; its link is retained here. This is a focused theoretical comparison, not an exhaustive literature review.

The DKW/Massart inequality and elementary concentration/testing bounds are standard tools used with constants shown explicitly; source verification for those inequalities is recorded in the evidence note. All new application arguments are supplied here so their dependence on those tools can be assessed independently.

The exact two-sided CDF constant was verified in [Massart (1990), original abstract and publisher record](https://projecteuclid.org/journals/annals-of-probability/volume-18/issue-3/The-Tight-Constant-in-the-Dvoretzky-Kiefer-Wolfowitz-Inequality/10.1214/aop/1176990746.full). Hoeffding's original bounded-sum result is available in the [1962 author manuscript, Section 2](https://repository.lib.ncsu.edu/server/api/core/bitstreams/d0e6ed15-3e1c-432f-8419-e55ffb6f3171/content), published in JASA in 1963. These sources were checked through returned primary excerpts rather than full-paper audits.

**Answer to the governing question:** cheap traversal requires shallow conditional target separation, reachable contexts, detectable branch distinctions, and affordable routing and execution. A generic rotating axle already supports strong adaptive savings under persistent-state access. The 45° geometry supplies exact relational coordinates and equal leg lengths; a further physical observation mechanism is needed to turn them into superior acquisition economics.

