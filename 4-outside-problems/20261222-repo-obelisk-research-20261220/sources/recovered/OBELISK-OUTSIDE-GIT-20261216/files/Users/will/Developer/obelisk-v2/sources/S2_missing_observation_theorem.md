# The missing observation theorem

## Relational addressability versus relational observability

Independent continuation • 15 November 2026

**Decisive result.** The existing geometry does not supply the missing instrument. Elementary angular cuts have two independent information ceilings: loss of association between heights, and loss of angular features even when readings are synchronized. Both admit exact indistinguishable countermodels with different endpoint information and different future relevance.

There is a sharp conditional escape. In a specified parity family, the necessary enrichment is **access to a common episode across every participating coordinate, together with enough retained angular readings to recover its relevant contrast**. Multiplying those ordinary observed contrasts yields a one-bit sufficient statistic for the interaction parameter. It detects the specified higher-order relationship with an explicit finite-sample bound, without estimating the joint table. Pair synchronization suffices for a pair interaction, but not for an arbitrary higher-order one.

This supplies Route B and a restricted Route A. It does not derive a universal sensor for unknown relationships. A generic geometry with the same retention, synchronization and readout capabilities has exactly the same performance.

The starting point is the [completed investigation](/Users/will/Documents/Codex/2026-11-15/files-pasted-by-the-user-independent/outputs/independent_investigation.md). Its endpoint hierarchy is used, not reproved. No predictive OR-gate is used here. All sensing laws below are conditional research models, outside canon; no historical repository material or foundational reinterpretation is involved. The original definitions from the side session were not supplied, so its three claims are assessed using explicitly defined substitute experiments.

## 1. What an angular observation actually returns

Let one experimental episode have joint boundary state

$$
\Theta=(\Theta_1,\ldots,\Theta_n)\in(\mathbb S^1)^n,\qquad \Theta\sim P.
$$

Episodes are iid unless a transient model is explicitly introduced. Finite angular alphabets are allowed. Write

$$
H_\phi=[\phi,\phi+\pi)\pmod{2\pi},\qquad
b_\phi(\theta)=\mathbf1\{\theta\in H_\phi\}.
$$

Half-open arcs fix the atomic endpoint convention. The following experiments are distinct.

| Experiment | Return and kernel | Information actually supplied |
|---|---|---|
| Fresh single-height cut | Choose $(i,\phi)$, draw a fresh $\Theta$, return $B=b_\phi(\Theta_i)$; $K_{i,\phi}(b\mid\theta)=\mathbf1\{b=b_\phi(\theta_i)\}$ | One Bernoulli draw from the ith marginal |
| Fresh cuts at many orientations | Repeat the preceding experiment on new independent episodes | Several marginal probabilities; no within-episode angular or cross-height association |
| Retained-sample rotation | Draw once; later cuts use the same $\Theta_i$ | Joint pattern $(b_{\phi_1}(\Theta_i),\ldots)$; subsequent response laws condition on earlier answers |
| Synchronized height set $J$ | Return $(b_{\phi_i}(\Theta_i):i\in J)$ from the same episode | A quantized joint marginal $P_J$ |
| Exact population mass | Return $\mu_i(H_\phi)$ with no sampling error | An ideal functional oracle for a one-point marginal, not a realizable single-sample sensor |
| Noisy/rounded population mass | Return according to a declared kernel $Q_q(\cdot\mid\mu_i(H_\phi))$ | Only the mass if the **entire kernel** has this factorization |
| Noisy sample cuts | Apply a specified channel to the realized cut bits | A garbling of the relevant sample experiment; noise correlations must be specified |
| Synchronized pooled count | Return $\sum_{i\in J}b_{\phi_i}(\Theta_i)$ | A joint statistic whose distribution can depend on correlations even when its mean does not |

Sampling a random height $I$ and returning $(I,\Theta_I)$ identifies a distribution on **height × angle**. That distribution is a weighted collection of one-height marginals. It is not the joint distribution of angles at multiple heights in a common episode.

Finite empirical counts computed on a shared cohort are not exact population masses. If counts at different heights are returned together, their joint fluctuations can retain dependence. The marginal-mass no-go theorem below applies to them only after verifying the required factorization of their entire response law.

An episode can be a frozen specimen, a repeatable trial, or a sufficiently stable state sampled at several sites. Reading different heights in succession is synchronized only if it preserves the same state or a justified joint sampling model. Independent channels, nondestructive retention, simultaneous sampling, synchronization accuracy and cost are additional instrument assumptions. Two geometrical setpoints do not establish any of them.

## 2. Complete no-go statements for elementary cuts

### Theorem 1: fresh-query equivalence, including adaptive rotation

For fresh-query experiments, write

$$
R_P^q(do)=\int K_q(do\mid x)\,P(dx).
$$

Assume each query consumes a fresh episode, and the policy selects its next query from its observed history and parameter-independent private randomness. Then:

**(a)** If $R_P^q=R_Q^q$ for every allowed q, every finite adaptive transcript has the same law under P and Q. The same holds for any almost-surely finite stopped transcript.

**(b)** Conversely, equality of all transcript laws implies equality of every one-query response law. Thus equality of the response laws is the exact equivalence relation for this experiment.

**Proof.** Condition on the query-history pair. The response kernels are identical under the two models; the policy's query-selection kernel is also identical. Induct on transcript length. A stopped transcript is the union of its finite stopping events, so the result extends. The converse follows by choosing any fixed first query. Consequently, for any binary decision between P and Q, the false-positive and miss probabilities sum to one. ∎

For fresh single-height cuts, the response law is Bernoulli with success probability $\mu_i(H_\phi)$. Identical one-height marginals therefore suffice for indistinguishability, regardless of all cross-height dependence. Equality of the half-circle mass functions is actually weaker than equality of the marginals and still suffices.

For noisy mass queries, the same result holds if their complete response kernels factor through these mass functions. **Equality of expectations alone is insufficient.** For example, two binary heights can satisfy either $X_2=X_1$ or $X_2=1-X_1$, with $X_1$ fair. The synchronized count $X_1+X_2$ has mean 1 in both cases. In the first model it is 0 or 2; in the second it is always 1. One pooled count distinguishes the models perfectly despite identical means.

This is the elementary statistical-experiment simulation principle, consistent with [Blackwell's comparison of experiments](https://doi.org/10.1214/aoms/1177729032). It is not a limitation on computation: the data laws themselves coincide.

### 2.1 Angular aliasing persists even with exact population counts

For a finite signed measure $\nu$ on the circle,

$$
\nu(H_\phi)=0\ \text{for every }\phi
\quad\Longleftrightarrow\quad
\nu(\mathbb S^1)=0,\quad R_\pi\nu=\nu.
$$

The Fourier multiplier of a half-circle is nonzero at frequency zero and every odd frequency, and zero at every nonzero even frequency. This proves necessity. Conversely, the two complementary half-open semicircles have equal mass under antipodal invariance and partition the circle, so each has half the total mass, namely zero. The result is pointwise, including atoms.

Hence the laws

$$
\mu_0=\tfrac12(\delta_0+\delta_\pi),\qquad
\mu_1=\tfrac12(\delta_{\pi/2}+\delta_{3\pi/2})
$$

give mass $1/2$ at **every** half-circle. Neither exact mass queries nor fresh Bernoulli cuts distinguish them. An infinite budget and adaptive rotation do not help. This is an elementary circle version of hemispherical-transform noninjectivity; [Rubin (1999)](https://doi.org/10.1007/BF02791259) supplies broader transform context, not a substitute for the atomic argument here.

However, apply cuts at $0$ and $\pi/2$ to the **same retained sample**. Under $\mu_0$, their bit pairs are $(1,0)$ or $(0,1)$; under $\mu_1$, they are $(1,1)$ or $(0,0)$. The two experiments are perfectly distinguishable. Theorem 1 cannot be applied by replacing retained conditional response kernels with their fresh one-query marginals.

With unlimited retained cuts, the family of semicircle memberships separates individual angles. After the first cut confines the angle to a semicircle, each subsequent suitable cut bisects the surviving arc. In the noiseless retained model, angular resolution $\eta$ is achievable with at most $\lceil\log_2(2\pi/\eta)\rceil$ cuts for $0<\eta<2\pi$. This is a sample-localization statement, not distribution reconstruction; it assumes free choice of orientations and retention throughout the sequence.

### Theorem 2: the exact ceiling of one synchronized cut per height

Suppose each fresh episode returns one cut bit from **every** height, at any predetermined orientation vector $\boldsymbol\phi$. Let $\nu=P-Q$ be a finite signed measure on the n-torus, with Fourier coefficients

$$
\widehat\nu(k)=\int e^{-i\sum_{j=1}^n k_j\theta_j}\,d\nu(\theta).
$$

The full vector response distributions agree for every $\boldsymbol\phi$ if and only if

$$
\boxed{\widehat\nu(k)=0
\quad\text{whenever every }k_j\text{ is either }0\text{ or odd}.}
$$

Thus a dependence component involving a nonzero even angular frequency in at least one coordinate can be invisible even to synchronized cuts of all heights.

**Proof.** The all-ones response probability is

$$
F_\nu(\boldsymbol\phi)
=\int\prod_{j=1}^n b_{\phi_j}(\theta_j)\,d\nu(\theta).
$$

Fourier transformation in the orientation vector multiplies $\widehat\nu(k)$, up to an irrelevant sign convention, by a product of one-dimensional half-circle multipliers. Exactly the frequencies in the box have nonzero products. Consequently the displayed condition is equivalent to $F_\nu=0$ almost everywhere.

For exact atomic equality, let $\boldsymbol\phi^{(v)}$ approach any specified orientation vector coordinatewise from below. The half-open indicators converge pointwise, including at each endpoint; dominated convergence with respect to the total variation measure gives convergence of $F_\nu$. One can choose the approaching vectors outside its null exceptional set, so $F_\nu=0$ everywhere. Every other bit pattern is an all-ones pattern with some orientations shifted by $\pi$, since the complementary semicircles partition exactly. This proves equality of every response probability. ∎

Adaptive orientation selection between fresh episodes cannot break this equivalence by Theorem 1. Nor does sequentially choosing the orientations within an episode help when each coordinate is read at most once: each decision-tree leaf fixes one orientation and outcome for each read coordinate, so its probability is a probability already covered by the theorem. Randomized policies are mixtures of such trees.

### 2.2 A finite-alphabet joint countermodel, not just a continuous Fourier example

Take each $U_i$ to be one of $0,\pi/2,\pi,3\pi/2$, and define

$$
f(u)=\cos(2u)\in\{-1,1\},\qquad
p_\theta(u_1,\ldots,u_m)=4^{-m}
\left[1+\theta\prod_{i=1}^m f(u_i)\right],\quad -1\le\theta\le1.
$$

Every proper-subset marginal is uniform. Every half-circle contains two adjacent alphabet points, whose f values sum to zero. Therefore **every synchronized one-cut-per-height response distribution is exactly the same for all $\theta$**: its bits are independent and fair.

Yet, using the established endpoint hierarchy,

$$
\kappa(1,m)=\kappa_m(1,m)=g(\theta),\qquad
\kappa_q(1,m)=0\quad(q<m),
$$

where

$$
g(t)=\frac{1+t}{2}\log(1+t)+\frac{1-t}{2}\log(1-t),
$$

with $0\log0=0$. At $\theta=0$ there is no dependence; at $\theta=1$ there is one bit of pure order-m endpoint information and exact support zeros. To check the formula without redoing the hierarchy, all proper marginals are uniform and the log likelihood for $|\theta|<1$ contains only a constant plus the full product contrast. The endpoint baseline is uniform, and its KL difference is $g(\theta)$.

The same construction can have different predictive laws: let a future response copy $f(U_1)$ through the specified channel in Section 4. The conditional usefulness of $f(U_m)$ then varies with $\theta$, even though every elementary one-cut-per-height calibration transcript is unchanged.

## 3. The smallest missing capability in declared observation classes

There is no universal “weakest sensor” over all possible kernels. We can give two exact minimality statements in explicit classes.

### Theorem 3: synchronization order is necessary and sufficient for a known parity family

Let $X_1,\ldots,X_m\in\{-1,1\}$ have law

$$
p_\theta(x)=2^{-m}(1+\theta Z(x)),\qquad
Z(x)=\prod_{i=1}^m x_i,\quad -1\le\theta\le1.
$$

An **r-coordinate episode instrument** may adaptively inspect at most r distinct coordinates from one episode, at any precision, then apply arbitrary parameter-independent processing or noise. It may use infinitely many fresh episodes. The cumulative number of inspected coordinates in a retained episode is what counts; serial inspection cannot evade the restriction.

**(a)** For $r<m$, every transcript has the same law for every $\theta$. Detection of $\theta=0$ versus any specified nonzero $\theta$ with error sum less than one is impossible.

**(b)** For $r=m$, the ordinary product statistic $Z$ has

$$
P_\theta(Z=z)=\frac{1+\theta z}{2},\qquad z\in\{-1,1\},
$$

and identifies $\theta$.

**(c)** In this family, Z is a minimal sufficient deterministic statistic for $\theta$. A full m-vector observation and Z are equivalent experiments for this parameter.

**Proof.** Summing $p_\theta$ over any unobserved coordinate cancels the product term. Every proper-subset marginal is therefore uniform and independent of $\theta$. For an adaptive within-episode strategy, each leaf fixes values on a particular subset of at most r coordinates; its probability is the corresponding marginal probability. Thus the entire episode transcript is independent of $\theta$, and the fresh-episode induction proves (a). Summing over the two parity classes gives (b).

Given Z=z, the vector is uniform over the $2^{m-1}$ vectors with that product, independently of $\theta$. It can therefore be simulated from Z without knowing the parameter. Conversely Z is a deterministic function of the vector. To prove deterministic minimal sufficiency, any statistic that merges vectors of opposite product has a within-fiber likelihood ratio $(1+\theta)/(1-\theta)$ that varies with $\theta$; its conditional distribution cannot be parameter-free. Hence every sufficient deterministic statistic determines Z. This argument uses an interior subfamily and remains valid when the zero-support endpoints are included. ∎

Encode $X_i=+1$ at angle zero and $X_i=-1$ at angle $\pi$. One cut at $\phi=-\pi/2$ recovers the bit. Thus m synchronized cut readings implement the sufficient product. This is an ordinary finite-alphabet operation, not a conditional-information oracle.

For $m=2$, this says synchronized paired readings are the necessary first enrichment over one-coordinate episodes. For $m=b+2$, endpoints plus b intermediate variables are necessary within this family. There is no uniform guarantee with a fixed b for arbitrary-order interactions.

### 3.1 Angular resolving power is a separate requirement

In the four-angle family of Section 2.2, retaining two cuts per height, at $0$ and $\pi/2$, yields signs $s_0=2b_0-1$ and $s_1=2b_{\pi/2}-1$, with

$$
f(U_i)=-s_0(U_i)s_1(U_i).
$$

Multiplying the m decoded contrasts then yields the same Bernoulli-product experiment as Theorem 3.

There is a sharp **2m-cut threshold** in the class of protocols using only individual half-circle cuts on a retained four-angle episode, with no side information. Any decision-tree path using fewer than 2m cuts leaves at least one coordinate with at most one cut. Its leaf event is a product of coordinate-wise constraints. For that coordinate, summing f over its allowed alphabet points gives zero, whether it was unread or cut once. Thus the $\theta$ contribution to the leaf probability vanishes. Every transcript is parameter-independent. Two fixed cuts at each coordinate attain identification, so 2m is sufficient.

This lower bound permits adaptive orientation and coordinate choices. It is about total cuts in an episode, not parallel hardware count. It would not apply to a sensor that directly returns the nonlinear contrast $f(U_i)$; that sensor is a stronger primitive.

### 3.2 What each enrichment does and does not identify

| Operation | What it distinguishes | Remaining obstruction |
|---|---|---|
| Two synchronized raw signs | Pair dependence, including correlation versus independence | Proper subsets still miss order-m parity for m>2 |
| Endpoints plus observed interior M | Conditional relationships on that recorded block | Missing or noisy M changes the experiment; outside-interval conditioning is not supplied |
| Full synchronized m-vector | Every law on its finite alphabet, in the infinite-sample limit | General law estimation can be expensive |
| Product of m observed signs | $\theta$ in the specified parity family, with one-bit output | Many unrestricted laws have the same parity-product distribution; it is not a generic $\kappa$ estimator |
| Two retained cuts per four-angle coordinate | The required angular contrast | Does not replace cross-height episode association |
| Joint height–angle sample $(I,\Theta_I)$ | Height-specific angular marginals | No within-episode dependence between different heights |

Sufficiency is target-relative. Z is sufficient for **calibrating $\theta$ in this family**, not for every downstream prediction problem on the raw vector. In particular, a full vector also reveals $X_1$ directly; a product need not preserve that information.

## 4. A constructive bridge to a future response

### 4.1 Declared state, response and context

Use the binary parity law from Theorem 3 on an interval. Its endpoints are $A=X_1$, $B=X_m$, and its interior is $M=(X_2,\ldots,X_{m-1})$. Let $C\in\{-1,1\}$ be an independent historical bit in complete state, written by a preceding event. Define the future response by

$$
Y_{t+H}=C A R,\qquad R\in\{-1,1\},\qquad ER=\rho,\quad0<\rho\le1,
$$

where R is independent future noise. This is a stipulated target-channel law, not a propagation law inferred from the cone. It must be known from separate calibration or checked on completed labeled episodes.

Suppose the observer already has C and the interior M for the current episode, and considers acquiring B. A is **not in that observer's present information**. We assess this specified observation policy; if A itself is cheaply accessible, direct observation of A is a competing policy, not something the theorem rules out.

Writing $m_\times=\prod_{k=2}^{m-1}X_k$ (empty product 1),

$$
E[A\mid M,B]=\theta Bm_\times,\qquad
E[Y\mid C,M,B]=\rho\theta C Bm_\times.
$$

Before B is read, Y is fair even given C,M. Consequently,

$$
\boxed{I(Y;B\mid C,M)=g(\rho\theta),\qquad
\Delta_{\rm Bayes}^{0\text{–}1}=\frac{\rho|\theta|}{2}.}
$$

The Bayes prediction after calibration is $\widehat Y=\operatorname{sign}(\theta)CBm_\times$. Thus the same specified full-order boundary interaction that gives $\kappa_m=g(\theta)$ creates a calculable improvement for a declared future target and observer context.

If C is fair and inaccessible, Y is independent of the entire boundary vector. Strong $\kappa_m$ then has **zero** predictive usefulness to that observer. This identifies exactly where memory access enters. It does not turn observer records into system trace or establish a causal role for a measured boundary variable.

### 4.2 The actual instrument

For calibration, acquire a synchronized boundary tuple by the finite-angle cuts above and compute its product. With independent sign-readout errors $N_i$, $EN_i=\lambda_i=1-2e_i>0$, the returned statistic is

$$
W=\prod_{i=1}^m\widetilde X_i
=\prod_{i=1}^m X_iN_i,\qquad
a=\prod_{i=1}^m\lambda_i.
$$

The kernel is generated explicitly from the raw bits and ordinary readout noise:

$$
K(w\mid x)=\sum_{n\in\{-1,1\}^m}
\mathbf1\left\{w=\prod_i x_in_i\right\}
\prod_iP(N_i=n_i).
$$

Therefore $EW=a\theta$ and $P(W=w)=(1+a\theta w)/2$. No activation flag, dependence answer or population information value appears in its output. One may transmit only W, but acquiring or physically coupling its m inputs is still charged. Geometry supplies none of this coupling.

Independent errors are a sufficient instrument hypothesis, not an assumption of independent geometrical channels. More generally, error signs independent of the state with known $E\prod_iN_i=a$ give the same product law. If $a=0$, the product channel is blind. Arbitrary state-dependent or uncalibrated noise can imitate or erase the interaction.

### Theorem 4: finite-sample predictive interaction detection

Fix $0<\theta_{\min}\le1$ and error allowance $\delta\in(0,1)$. Test

$$
H_0:\theta=0,\qquad H_1:|\theta|\ge\theta_{\min}.
$$

Acquire n fresh eligible product observations and declare an interaction if

$$
|\overline W|>\frac{a\theta_{\min}}2,
$$

reporting the sign of $\overline W$. It suffices to take

$$
\boxed{n=
\left\lceil\frac{8}{a^2\theta_{\min}^2}
\log\frac{2}{\delta}\right\rceil.}
$$

The false-positive probability is at most $\delta$. Under the alternative, with probability at least $1-\delta$, the procedure detects the interaction and reports its correct sign. Under the future-channel assumptions in 4.1, that sign enables the stated Bayes predictor, whose improvement is at least $\rho\theta_{\min}/2$ for noiseless deployment observations.

**Proof.** $W\in[-1,1]$ and $EW=a\theta$. Hoeffding gives

$$
P(|\overline W-a\theta|\ge u)\le2e^{-nu^2/2}.
$$

On the event $|\overline W-a\theta|<a\theta_{\min}/2$, the null cannot cross the threshold and either alternative crosses it on its correct side. The displayed n bounds the complement by $\delta$. ∎

For estimation, $\widehat\theta=\overline W/a$ has exact variance

$$
\operatorname{Var}\widehat\theta
=\frac{1-a^2\theta^2}{na^2}.
$$

The $a^{-2}$ penalty matters: fixed independent error rates attenuate the m-way product exponentially with m. This is not a generally cheap high-order sensor at arbitrary order.

If deployment reads B and M through independent calibrated sign errors, let $a_{\rm pred}=\prod_{i=2}^m\lambda_i$. Their observed joint channel gives conditional gain $\rho a_{\rm pred}|\theta|/2$ and information $g(\rho a_{\rm pred}\theta)$. Noise on C adds its own factor if independent and calibrated. Calibration attenuation and deployment attenuation are different quantities.

For example, $m=4$, $\theta_{\min}=0.4$, four calibration error rates $e_i=0.05$, and $\delta=0.05$ give $a=0.6561$ and **429 episodes**, or **1,716 single-height cut readings**. If $\rho=0.8$, noiseless deployment gain is at least 0.16; with the same 5% errors on the three deployed boundary readings, it is at least 0.11664. These are guarantees under the specified law, not empirical findings about an actual Obelisk device.

### 4.3 Direct labeled validation rather than assuming the future channel

If the response model is not already known, boundary dependence alone is insufficient. On completed labeled episodes acquire $Y,C,M,B$ and compute

$$
W_Y=YCBm_\times.
$$

In the declared model, $EW_Y=\rho\theta$. More generally its mean is simply a measurable predictive correlation for this fixed candidate rule. After choosing a sign on separate training data, the signed score has a direct 0–1 risk interpretation against a fair-coin baseline. An independent validation sample gives a Hoeffding lower bound for its mean, hence for half that mean as predictive gain. If the baseline is claimed Bayes optimal given the observer's context, that requires the corresponding model assumption; beating an arbitrary poor baseline is a weaker conclusion.

Explicitly, freeze a sign s using training data and let $D_e=sW_{Y,e}$ on $n_v$ new labeled episodes. With probability at least $1-\delta_v$, its predictive gain over the fair-coin baseline is at least

$$
\frac12\left[\overline D-\sqrt{\frac{2\log(1/\delta_v)}{n_v}}\right].
$$

For a predeclared alternative $ED\ge\mu_{\min}>0$, the threshold $\overline D>\mu_{\min}/2$ has false-positive probability at most $\delta_v$ under $ED\le0$, and miss probability at most $\delta_v$, whenever $n_v\ge8\mu_{\min}^{-2}\log(1/\delta_v)$. This validation cost adds $n_v$ labeled records of the indicated width. If the witness or sign is selected using many candidates, freezing it before this independent validation avoids reusing selection data as confirmation.

This labeled record contains $m-1$ boundary coordinates plus Y and C. In the noiseless case Y, after removing C, supplies the missing A coordinate. It does **not** violate the m-coordinate no-go theorem by treating the future label as free information.

When $\rho$ is to be calibrated separately, synchronized completed records $(Y,C,A)$ estimate $E[YCA]=\rho$. Such calibration, its uncertainty, and its label delay are extra resources. Unlabeled observations of the same boundary law cannot distinguish a target driven by A from an independent future target.

## 5. Known versus unknown interaction patterns

The product sensor is economical only when its contrast and participating coordinates are specified. Unknown-pattern discovery is a different experiment.

Let $X_1,\ldots,X_N$ be independent fair signs and, for an unknown k-subset $J_*$, let

$$
Y=\chi_{J_*}(X)R,\qquad
\chi_J(X)=\prod_{i\in J}X_i,\qquad ER=\rho>0.
$$

There are $L=\binom Nk$ candidates. A labeled episode observing fewer than k input coordinates has the same distribution for every candidate and no predictive information: a missing input randomizes Y.

### 5.1 Restricted k-coordinate episodes require essentially searching candidates

Suppose a query selects at most k coordinates **before** the fresh episode and returns their raw values and Y. For a selected k-set B, its distribution is the signal distribution if $B=J_*$ and the independent distribution otherwise. An ideal exact equality oracle answering “is $B=J_*$?” can simulate this entire noisy experiment by generating the corresponding raw record. It is therefore a stronger comparator, not the proposed physical instrument.

Even that oracle, with a hard budget T queries, has success probability at most $(T+1)/L$ for a uniform unknown $J_*$. Along the all-negative path it tests at most T candidates; at most those candidates plus one final guess can be correctly identified. Randomization averages the same bound. Therefore any raw-record procedure with success at least $1-\delta$ uniformly over candidates needs

$$
T\ge(1-\delta)L-1
$$

episodes in the worst-budget sense. Repetition and noise cannot improve this bound. This claim is restricted to preselected k-coordinate subsets; it is not asserted for more general within-episode adaptive input selection or richer linear/nonlinear sensing primitives.

### 5.2 Full labeled snapshots trade sample economy for width and computation

With a complete $(X,Y)$ snapshot, every candidate witness is computable:

$$
E[Y\chi_J(X)]=\rho\mathbf1\{J=J_*\}.
$$

Orthogonality of distinct parity characters proves this identity. A union bound and Hoeffding show that empirical maximization over the L candidates identifies $J_*$ with probability at least $1-\delta$ using

$$
n\ge \frac8{\rho^2}\log\frac{2L}{\delta}
$$

snapshots. A direct implementation reads $N+1$ variables per episode, computes L products of k signs, and maintains L sums: $O(nLk)$ elementary operations and $O(L\log n)$ bits of counter storage, or a different time/storage tradeoff using retained snapshots.

For uniform $J_*$, each full labeled episode carries at most $g(\rho)$ nats about the unknown candidate because X is independent of it and

$$
I(J_*;Y\mid X)\le\log2-h_2((1-\rho)/2)=g(\rho).
$$

Fano therefore requires

$$
n\ge\frac{(1-\delta)\log L-\log2}{g(\rho)}
$$

when the numerator is positive. Thus the sample bound is of the right order for small $\rho$, although the naive computation can be enormous. This is not a polynomial-time noisy-parity learning theorem. [Kearns (1998), §5](https://homepages.math.uic.edu/~lreyzin/papers/kearns98.pdf) supplies a primary warning about the distinction between statistical-query access and access to individual examples; its specific lower bound is not substituted for the raw-record bound proved here.

### 5.3 Why nonnegative information does not create a physical pool

For $k\ge2$, the predictive correlation of Y with **any linear sum of individual inputs** is zero in the preceding model. Linear pooling does not recover the k-way witness merely because its conditional information is nonnegative.

A noncancelling statistical pool can be constructed after acquiring sufficient raw data. Let $\mathcal F$ be a finite candidate set, $Z_{e,J}=Y_e\chi_J(X_e)$, and $w_J\ge0$. Then

$$
T_{\mathcal F}=\sum_{J\in\mathcal F}w_J(EZ_J)^2
$$

has the unbiased estimator

$$
\widehat T_{\mathcal F}
=\sum_Jw_J\frac{(\sum_{e=1}^n Z_{e,J})^2-n}{n(n-1)}.
$$

It estimates a sum of squares, so cancellation of opposite coefficient signs is removed **by declared nonlinear processing**, not by geometry. For $W=\sum_Jw_J$, the pair kernel lies in $[-W,W]$; its one-sided deviations obey

$$
P(\widehat T_{\mathcal F}-T_{\mathcal F}\ge t),\
P(\widehat T_{\mathcal F}-T_{\mathcal F}\le-t)
\le e^{-\lfloor n/2\rfloor t^2/(2W^2)}.
$$

Under independent fair Y and uniform independent inputs, its exact null variance is $2\sum_Jw_J^2/[n(n-1)]$ by character orthogonality. Thus adding alternatives adds noise and computation as well as potential signal. The instrument must read the union of their input coordinates and obtain their matching labels. The estimate can itself be negative. This is a legitimate pooled statistic, but no constant-cost OR behavior or automatic economical support recovery follows from it.

## 6. The three side-session claims

### Claim A: “Under a particular polarity, a zero pair reading certifies an empty cell”

There is no definition-independent version of this claim.

* **Empty expression or support.** If an instrument measures $\int f_q\,d\lambda$ for a nonnegative expression measure $\lambda$, exact zero implies $\lambda$ is supported where $f_q=0$. It implies total emptiness only if $f_q>0$ everywhere on the possible expressed support. A single half-circle fails this coverage requirement. Two complementary exact nonnegative counts both equal to zero do imply zero total angular mass.
* **Zero probability of a declared joint event.** A synchronized pair of indicators has exact conjunction probability zero if and only if that particular event is null. Other events can have mass, and the endpoints can be highly dependent.
* **Zero conditional dependence.** A zero covariance, a zero signed product mean, or a zero single cell-event count does not imply $\kappa=0$ over unrestricted laws. In the specified one-parameter family, $EW=0$ with known $a\ne0$ does imply $\theta=0$ and hence $\kappa=0$. The implication comes from model identifiability, not from a polarity label.
* **An observed finite-sample zero.** If an event has true probability p, n independent trials show no events with probability $(1-p)^n$. After zero successes, a one-sided level-$\alpha$ upper confidence limit is $1-\alpha^{1/n}$. No finite n certifies exact p=0 without additional assumptions. To rule out $p\ge p_{\min}$ by this event, it suffices that $(1-p_{\min})^n\le\alpha$.

“Empty,” “zero dependence,” and “below the present detection threshold” are different conclusions. A balanced signed reading can be zero through cancellation even when its nonnegative activity is large.

### Claim B: “A freely rotating cut has an exact response law and optimal guaranteed sensitivity”

The exact response law for a fresh cut is Bernoulli$(\mu(H_\phi))$. That identity alone is not an optimality theorem. Against unrestricted nonuniform alternatives, the minimax separation from uniformity is zero: antipodally invariant nonuniform measures have the same half-circle masses as uniformity, including singular measures at total-variation distance one from it.

A genuine, restricted design theorem is possible. Specify the first-harmonic family

$$
f_{a,\psi}(t)=\frac{1+2a\cos(t-\psi)}{2\pi},
\qquad0<a\le\tfrac12,
$$

unknown phase $\psi$, known amplitude a, centered semicircles $[\phi-\pi/2,\phi+\pi/2)$, and independent cut-bit error probability $\eta<1/2$. Then

$$
p_\phi-\tfrac12=(1-2\eta)\frac{2a}{\pi}\cos(\phi-\psi).
$$

For a predeclared randomized orientation design $\xi$, define sensitivity as the **worst-phase expected squared mean contrast**

$$
\mathcal S(\xi)=\inf_\psi
E_{\phi\sim\xi}(p_\phi-\tfrac12)^2.
$$

Averaging over $\psi$ proves

$$
\mathcal S(\xi)\le (1-2\eta)^2\frac{2a^2}{\pi^2}.
$$

Equality holds whenever $\int e^{2i\phi}\xi(d\phi)=0$, including uniform rotation and two equally weighted orthogonal orientations. Indeed their expected squared cosine is exactly $1/2$ for every phase. This is an exact minimax result for the declared design criterion and family.

It does not guarantee that each sampled orientation is sensitive, optimize every hypothesis-testing loss, cover higher harmonics, or make rotation and calibration costless. If random orientations are not recorded, averaging the bit over uniform rotation gives a fair coin for **every** angular law. If phase is learned adaptively, discovery data, orientation changes and selection-adjusted validation must be charged.

Finite angular precision requires a noise or quantization kernel. In the antipodal binary construction, a bounded orientation error strictly below $\pi/2$ preserves the cut bit when the intended cut is centered on the atoms. More generally, mass near endpoints can make arbitrarily small orientation errors consequential.

### Claim C: “Angular cuts detect imbalance but not height-indexed conditional information”

The correct version is conditional on the experiment: fresh marginal cuts identify only accessible half-circle marginal masses, and even synchronized one-cut-per-height observations identify only the Fourier coordinates in Theorem 2. Neither determines general $\kappa$ or its order allocation. A cut can detect some imbalance; it does not detect every angular imbalance.

The smallest enrichment depends on the law class. For antipodal binary pair interactions, paired same-episode readings suffice and are necessary over one-coordinate episodes. For pure order-m interactions, m-coordinate association is necessary. For the four-angle family, two retained cuts at every participating height are additionally necessary in the individual-half-circle primitive class. These statements are proved, not inferred from two-setpoint geometry.

## 7. Economic comparison and complete resource accounting

### 7.1 Cost of the positive construction

For the known binary witness of Theorem 4, let

$$
c_{\rm ep}(m)=c_{\rm trial}
+c_{\rm retain/sync}(m)
+\sum_{i=1}^m c_{{\rm cut},i}(\varepsilon_i)
+c_{\rm product}(m)
+c_{\rm record}.
$$

These are declared nonnegative costs in common units; precision $\varepsilon_i$ determines the corresponding readout reliability. Add $C_{\rm setup}$ for orientation and noise calibration, and $C_{\rm response}$ for establishing or validating the future-response channel. Then

$$
\boxed{C_{\rm targeted}
=C_{\rm setup}+n\,c_{\rm ep}(m)+C_{\rm response}.}
$$

* **Samples:** n independent eligible episodes, not n independent readings of each marginal.
* **Joint width:** m boundary coordinates for unlabeled interaction calibration; for direct predictive validation, $m-1$ boundary coordinates plus matching Y and any required C.
* **Conditioning access:** all $m-2$ interior variables are acquired from the corresponding episode. There is no free upper-conditioning oracle.
* **Orientations:** one calibrated cut per antipodal coordinate, or two retained cuts per four-angle coordinate. No data-dependent scan is needed in this specified family.
* **Precision:** attenuation a enters the sample bound. A systematic score-mean error bounded by b permits the same threshold argument only if $a\theta_{\min}>2b$, replacing the denominator $a^2\theta_{\min}^2$ by $(a\theta_{\min}-2b)^2$. Calibration uncertainty can use a valid lower bound for a.
* **Processing and memory:** O(m) operations per episode; the product can be accumulated in one bit plus an O($\log n$)-bit count. Reconstructing a four-angle contrast costs two cuts per coordinate. Required local buffers, synchronization hardware, retention and deployment context storage remain charged.
* **Prediction:** each new prediction uses B, its interior context and C. Learning a useful relation does not supply those current-episode values for free.
* **Labels:** H-horizon outcomes must have matured before they are used for validation. They cannot be used to certify the same prediction before its outcome.

A sufficiently informative calibrated statistic can require fewer repetitions; an uncalibrated systematic bias cannot be removed merely by taking more samples.

### 7.2 An exact weaker-access comparison

Give the comparator arbitrary computation, exact coordinate readings, arbitrary adaptive fresh episodes, and at most $m-1$ distinct coordinates per retained episode. Exclude other informative channels, including matching Y labels that reveal the omitted coordinate. By Theorem 3, its required cost for detecting $\theta=0$ versus $\theta=\theta_{\min}$ with error sum below one is infinite.

The targeted instrument has finite cost given above when $a>0$. The strict improvement comes from **m-coordinate episode association**. For the four-angle primitive class, the analogous missing capability is the additional retained cuts, not more marginal data.

This is a comparison of a stronger and a weaker access technology on the same state law, not a claim that the cone itself upgrades the weaker instrument.

### 7.3 A finite comparison against reconstructing everything

Within the known one-parameter parity family alone, estimating $\theta$ already reconstructs its complete law. **There is no exponential reconstruction disadvantage in that restricted family.** Counting $2^m$ table entries as if they were free unknown parameters would be an unfair comparison.

A legitimate larger model adds d unrelated binary boundary coordinates V, independent of the target block, with an **arbitrary unknown** distribution Q on $D=2^d$ symbols. This independence and the known location of the relevant block are declared structure. Targeted inference ignores Q, while uniform full-law reconstruction must estimate it. This comparison makes explicit that reconstructing irrelevant nuisance structure is a harder task, not a necessary predictive baseline.

Here is a self-contained finite lower bound. For even D, consider

$$
Q_v(2j-1)=\frac{1+\zeta v_j}{D},\quad
Q_v(2j)=\frac{1-\zeta v_j}{D},\quad
v\in\{-1,1\}^{D/2},\quad0<\zeta\le\tfrac12.
$$

Neighboring models differing in one sign have one-sample KL at most $8\zeta^2/D$. With

$$
N_R\le D/(64\zeta^2),
$$

their N_R-sample total variation is at most $1/4$, by Pinsker. For a uniform random v, every inferred sign therefore has average error at least $3/8$, so the expected number of wrong signs is at least $3D/16$.

For any estimated Q, decode each sign by the ordering of its paired estimated probabilities. Every wrong sign contributes at least $\zeta/D$ to TV error. Let $d_0=D/2$ and let K be the number of wrong signs. Since $EK\ge3d_0/8$ and $K\le d_0$,

$$
P(K>d_0/8)\ge 2/7.
$$

Setting $\zeta=16\epsilon_R$, where $0<\epsilon_R\le1/32$, shows that some Q has reconstruction failure probability at least $2/7$ whenever

$$
\boxed{N_R\le\frac{D}{16384\,\epsilon_R^2}.}
$$

Indeed $K>d_0/8=D/16$ implies TV error greater than $\epsilon_R$. Marginalization cannot increase TV, so this lower bound applies to reconstructing the entire boundary law as well. The independent target block supplies no information about v. A hard sample cap permits adaptive stopping without avoiding the bound, since all such records can be simulated from that many full snapshots.

Thus for reconstruction error probability below $2/7$, with each full snapshot costing at least $c_{\rm snap}$, a sufficient strict break-even condition is

$$
C_{\rm setup}+n c_{\rm ep}(m)+C_{\rm response}
<
\frac{D\,c_{\rm snap}}{16384\,\epsilon_R^2}.
$$

The constants are deliberately conservative. For d=20 and $\epsilon_R=1/64$, the lower bound is 262,144 snapshots, versus the 429 targeted calibration episodes in the earlier numerical example, before its separately declared setup/response costs. This is a comparison of specified tasks and law classes, not a lower bound for prediction from full snapshots. The broader distribution-estimation rates agree with [Han–Jiao–Weissman (2015), Theorem 2](https://arxiv.org/pdf/1411.1467).

### 7.4 Where the apparent advantage disappears

If a generic sensor supplies the same synchronized tuple, orientations and noise at the same cost, it computes the same product and has identical performance. If full snapshots are available at no higher cost, they simulate the targeted sensor and can use the same sufficient statistic; **there is no acquisition advantage**. Retaining only the statistic may still save storage, but the generic device can do that too.

If all joint-law parameters are already known except $\theta$, reconstruction is also a one-parameter problem. If readout attenuation a is too small, synchronization is expensive, the witness is unknown, or prediction context is unavailable, the proposed economic benefit can vanish or reverse.

These are access and cost comparisons. They do not follow from renaming a generic pair of sites as an Obelisk cell. Adaptive sensing results also depend strongly on the permitted kernel and energy/noise constraints; [Arias-Castro–Candès–Davenport](https://arxiv.org/pdf/1111.4646) is a primary example in a different linear-Gaussian model, not a transferable bound for this parity instrument.

## 8. Transient acquisition and the actual deadline

Let a fixed-sign interaction with $|\theta|\ge\theta_{\min}$ be available during a known interval of length $\tau_{\rm sig}$. Suppose enough independent specimens/episodes can be captured during that interval, and the specified context and target law apply to them. Let q be the number of parallel episode channels and let $\tau_{\rm ep}$ include the time needed to acquire a coherent m-coordinate episode. Let $\tau_{\rm proc}$, $\tau_{\rm label}$ and $\tau_{\rm act}$ denote processing, necessary label waiting, and action latency.

A simple sufficient schedule is

$$
\lceil n/q\rceil\tau_{\rm ep}\le\tau_{\rm sig},
\qquad
t_0+\lceil n/q\rceil\tau_{\rm ep}
+\tau_{\rm proc}+\tau_{\rm label}+\tau_{\rm act}<t_{\rm dead}.
$$

This presumes the captured record remains predictive until the declared deadline. If the relation must be used on a later fresh episode, it must also persist or transfer to that episode; calibration of an expired regime proves no current usefulness. Frozen specimens can be read after the field signal vanishes only if retention preserves the necessary common-episode state.

With a previously calibrated target channel, unlabeled boundary products can detect the transient interaction without waiting for current Y labels. Without that channel, direct validation requires completed target labels or an explicitly available labeled cross-section. The time H cannot be wished away. Parallel observations help only to the extent their dependence model justifies the sample bound.

For a captured product, the null-versus-alternative KL per episode is $g(a\theta)$. With at most N informative captured episodes, any test meeting false-positive $\alpha$ and miss $\beta$ must satisfy

$$
N g(a\theta)\ge\operatorname{kl}(1-\beta,\alpha).
$$

This is data processing of transcript KL to the decision, as established in the preceding investigation. In particular, narrow lifetime alone proves neither detectability nor impossibility. A short burst with many sufficiently informative synchronized episodes can meet the theorem; a long-lived weak or aliased signal may fail.

If $\theta$ drifts or changes sign, $\overline W$ estimates an average, not the current interaction, and cancellation can occur. A guaranteed current prediction requires a declared drift bound or a shorter validated window. No such bound follows from cone geometry.

## 9. What part of the geometry did the theorem use?

| Feature | Necessary for these results? | Weaker substitute |
|---|---|---|
| Ordered boundary-height index | Needed to call the conditioning set the interval interior and identify its existing $\kappa_m$ address; not needed for product detection itself | Labeled sites plus a declared conditioning subset |
| Two-setpoint incidence | Supplies the endpoint address, but no data association | Any labeled pair with the same accessible context |
| 45° equal arms | Not used in any likelihood, sample bound, minimality proof or cost comparison | Arbitrary placement with identical access and cost |
| Meridional reflection | Not used; creates no observation kernel | No reflection required |
| Angular circle and rotating cut | Used in the half-circle aliasing and resolving-power theorems | Direct sign readout implements the positive construction more simply |
| Historical trace | Used only in the explicitly memory-conditioned future model; inaccessible trace can erase usefulness | A declared accessible context; set C constant for a memory-free example |

Neither physical departure, angular harmonic frequency, statistical interaction order, memory depth nor elapsed duration has been equated with another. In particular, the four-angle example's **second angular harmonic at each coordinate** carries an **m-variable statistical interaction** for arbitrary m.

## 10. Verification, sources and status

New deterministic checks were run independently of the previous report:

* Binary parity families with m=2,3,4,5 and $\theta=0,0.4,1$: every proper marginal is uniform and endpoint CMI equals $g(\theta)$.
* A three-height four-angle family at $\theta=0$ and $\theta=1$: all 512 combinations of eight representative orientations, including atomic endpoints, have identical synchronized one-cut response distributions. Two retained cuts decode every angular contrast exactly. Endpoint CMI at $\theta=1$ is $\log2$.
* The two antipodal measures: retained two-cut outcome supports are disjoint despite all fresh half-circle masses being identical.
* Unknown three-variable parity among six inputs: all 20 candidate correlations were checked over all 64 input vectors; only the matching witness is nonzero.
* The two-orthogonal-orientation design attains expected squared cosine $1/2$ for every tested phase; its all-phase identity is proved above.
* The finite-sample example yields n=429 and 1,716 individual cut readings.

These checks include exact support boundaries and atomic cuts; they supplement, not replace, the proofs. The no-go theorems cover all admissible orientations, not merely the tested grid.

This focused source review was conducted on 15 November 2026. The preceding investigation's hierarchy and statistical-experiment background were retained. New searches targeted hemispherical-transform null spaces, discrete-distribution minimax estimation, adaptive-sensing limits, and parity/statistical-query learning. The primary full texts of Han–Jiao–Weissman, Kearns, and Arias-Castro–Candès–Davenport were inspected in the relevant sections; Rubin's institutional abstract/publication record was accessible, but the full article was not relied upon. Blackwell's primary citation is retained from the preceding investigation; the simulation argument used here is proved explicitly. No exhaustive novelty search is claimed.

| Status | Result |
|---|---|
| Established machinery | Experiment equivalence, sufficient-statistic factorization, Fourier multipliers, parity orthogonality, Hoeffding bounds, KL/Fano and hypercube lower bounds |
| Complete conditional results proved here | Adaptive fresh-cut no-go; synchronized one-cut Fourier ceiling including atoms; m-coordinate and 2m-cut thresholds in declared classes; ordinary product observation and predictive-risk link; explicit sample and cost inequalities |
| Exact use of prior work | Identifying $g(\theta)$ as the endpoint order-m component in the already proved hierarchy |
| Potentially useful synthesis, novelty unestablished | Separating synchronization order from angular resolving power, with explicit predictive, noise and acquisition accounting |
| Still unproved for an actual system | Availability and price of a retained/synchronized relational sensor; correct law class and target channel; inexpensive discovery of arbitrary unknown interaction patterns |

## 11. Answer to the final question

The weakest operation is **not rotation alone** and not a universal two-setpoint reading. Within the declared coordinate-access class, it is the ability to associate enough variables from the **same episode** to span the relationship, and to resolve the relevant feature of each variable. For a pair relation, this can be a synchronized pair. For the order-m parity counterclass, fewer than m coordinates are provably useless. If the primitive is a half-circle cut on the four-angle alphabet, at least two retained cuts per coordinate are additionally necessary.

Once the interaction pattern is specified, its observed product is a minimal sufficient calibration statistic in the stated family. It is economically measurable under the explicit sample, noise, context and deadline conditions above; reconstructing an unrestricted nuisance joint law can then be vastly more expensive. This is a genuine statistical bridge from raw measurements to a future-consequential relationship, but its enabling assumption is **additional sensing and retention capability**.

The boundary-pair organization says where a relation is addressed. The observation kernel determines whether it can be seen. The present geometry does not close that gap, and a generic geometry with equivalent access closes it equally well.
