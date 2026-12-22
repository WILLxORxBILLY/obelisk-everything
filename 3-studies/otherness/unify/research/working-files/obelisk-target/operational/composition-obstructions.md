# REP-001 — Countermodels and the scope of composition

**Checkpoint date:** 11 December 2026.  
**Assigned scope:** obstructions and composition for the candidate operational assumptions in `representation-research-1/target-contract.md`.

## 0. Baseline and claim boundary

This note tests the four candidate REP assumptions: a common center with pure complements; decomposition of every state along one complementary pure diameter; affine binary tests calibrated to one and zero on the corresponding pure pair; and reciprocity of pure transition probabilities. It also tests proposed consequences of adding repeatable positive instruments, and the meaning of independent parallel composition.

The subsequent orientation `upload/ORIENTATION(2).md` identifies a newer, kernel-checked `obelisk-v6` baseline and requires consulting its closed-route command before selecting another target. That baseline comparison is being handled separately. **No comparison map from the countermodels below to the current Obelisk primitives has been established here. Nothing in this note refutes a named theorem in that repository, identifies a current repository gap, or claims a new research target.** This is a checkpoint of the already assigned REP hypothesis tests, pending the baseline review.

The conclusions are mathematical and conditional:

| Proposed implication | Exact result in this note |
|---|---|
| Common pure complements, calibrated reciprocal tests, and repeatable instruments force a ball | False without the diameter-decomposition assumption: the cube is a countermodel. |
| Common pure complements, diameter decompositions, and repeatable calibrated tests force a ball | False without reciprocity: the two-dimensional fourth-power norm ball is a countermodel. |
| Local state ownership and full-state Markov evolution alone force a binary sufficient boundary state | False for the explicit three-state local control model below. This concerns the weak causal interpretation stated in §4. |
| Rank-two ball systems are closed under independent parallel products with their local readouts retained | Impossible: two distinguishable local binary preparations yield four distinguishable product preparations. |
| Local ball states, probabilities, instruments, reversible controls, and local tomography fix one composite | False: two explicitly constructed convex tensor composites retain those local data and differ on allowed joint states. |
| Failure of rank-two closure prevents product protocols from being represented | False: product preparations, their mixtures, and all declared finite local protocols have an exact product representation. |

No empirical experiment, numerical search, benchmark, historical-priority claim, or external classification theorem is used. Every countermodel and composition claim below is proved directly.

## 1. Operational conventions and exact instruments

Let a normalized state body be a finite-dimensional compact convex set \(\Omega\). States are identified if all declared accessible protocol probabilities agree. A binary effect is an affine map \(e:\Omega\to[0,1]\). A measurement with finitely many outcomes is a family of nonnegative affine effects \((e_i)\) summing to one.

In an affine coordinate system, homogenize the state body as

\[
K_\Omega=\{(t,tx):t\ge0,\ x\in\Omega\},\qquad
u(t,z)=t.
\]

At \(t=0\) this formula includes only the zero vector. An affine effect \(e(x)=\alpha+\ell(x)\) extends linearly to

\[
\widehat e(t,z)=\alpha t+\ell(z).
\]

A finite instrument is a family of positive linear maps \(\mathcal I_i:K_\Omega\to K_\Omega\) with \(\sum_i u\mathcal I_i=u\). The outcome probability is \(u\mathcal I_i(1,x)\); division by that probability gives the conditional normalized state. Zero-probability branches need no conditional state assignment.

Here, **calibrated** or **sharp in the sense of target item 3** means precisely \(e_p(p)=1\), \(e_p(\bar p)=0\), with \(0\le e_p\le1\). It does not additionally mean that the effect is extreme in the full affine-effect interval, or that an instrument preserves every other compatible effect. Those would be additional hypotheses.

### A generic repeatable instrument

For any calibrated pair \((p,\bar p)\), define

\[
\mathcal I_{p,+}(z)=\widehat e_p(z)(1,p),\qquad
\mathcal I_{p,-}(z)=(u-\widehat e_p)(z)(1,\bar p).
\tag{1}
\]

These maps are positive because both scalar coefficients are nonnegative. Their outcome probabilities sum to \(u(z)\). Calibration gives

\[
\mathcal I_{p,+}^{\,2}=\mathcal I_{p,+},\quad
\mathcal I_{p,-}^{\,2}=\mathcal I_{p,-},\quad
\mathcal I_{p,+}\mathcal I_{p,-}
=\mathcal I_{p,-}\mathcal I_{p,+}=0.
\tag{2}
\]

Thus immediate repetition returns the same outcome with certainty. The nonselective channel need not be the identity. The construction is a measurement followed by preparation of the calibrated pure state.

If the two certain-outcome faces are the singletons \(\{p\}\) and \(\{\bar p\}\), every repeatable instrument with these effects has (1) as its boundary update: a nonzero conditional output must lie in the appropriate singleton face. Consequently, even **uniqueness of a repeatable boundary update** does not itself imply a ball; both countermodels below have singleton certain-outcome faces.

The countermodels permit the displayed instruments, the specified reversible controls, preparations and their probabilistic mixtures, and finite adaptive compositions of these operations. An adaptive protocol chooses its next primitive from the classical history. For any fixed branch, its probability is

\[
u\mathcal I_{a_n}\cdots\mathcal I_{a_1}(1,x),
\tag{3}
\]

with any intervening controls included in the composition. These are affine functions of the initial state. The current normalized operational state and next chosen control determine the next transition law; this is a controlled Markov description. A controller that retains additional history is a separate component of the complete controlled system.

## 2. Removing diameter spectrality: a reciprocal cube

Fix an integer \(d\ge2\) and let

\[
\Omega_\square=[-1,1]^d,\qquad c=0.
\]

Its pure states are exactly the sign vectors \(v\in\{-1,+1\}^d\). Give each pure state its complement \(\bar v=-v\), and define

\[
e_v(x)=\frac{1+v\cdot x/d}{2}.
\tag{4}
\]

**Proposition 2.1.** This model has common central pure complements, calibrated tests, reciprocal pure transitions, positive repeatable instruments, and an operationally faithful state body. It fails the complementary-diameter decomposition assumption and is not affinely a ball.

**Proof.** The scalar \(v\cdot x/d\) is the average of numbers in \([-1,1]\); hence (4) lies in \([0,1]\). Moreover,

\[
e_v(v)=1,\qquad e_v(-v)=0,\qquad
e_v(w)=\frac{1+v\cdot w/d}{2}=e_w(v).
\]

Equality at one requires all \(v_jx_j=1\), so the certain-one face is the singleton \(v\). The certain-zero face is similarly \(-v\). Equation (1) therefore supplies repeatable positive instruments, and any repeatable instrument with the same calibrated effect has this same conditional update.

The sign vectors span \(\mathbb R^d\): differences of sign vectors isolate every coordinate direction. Thus equality of all the probabilities \(e_v(x)\) implies equality of \(x\). The operational quotient is the entire cube, rather than a smaller unobserved quotient.

A mixture of one pure complementary pair has the form

\[
\lambda v+(1-\lambda)(-v)=(2\lambda-1)v.
\]

All coordinate absolute values of this vector are equal. The state \((1,0,\ldots,0)\) belongs to the cube and does not have this form. Thus binary decomposition along a pure diameter fails. The cube also has boundary line segments and only finitely many extreme points. An ellipsoid in dimension at least two is strictly convex and has infinitely many extreme points. Invertible affine maps preserve these properties, so the cube is not affinely a ball. \(\square\)

Declare signed coordinate permutations as reversible controls. They preserve the cube, its pure complement pairs, the family (4), and the instruments (1), with settings relabeled accordingly.

There is even a finite underlying controlled Markov implementation. The internal state is a sign vertex \(V\). To test setting \(v\), draw the outcome with probability (4) evaluated at \(V\), then reset the internal state to the corresponding \(v\) or \(-v\). A preparation is a distribution on sign vertices; its operational state is the mean \(x=\mathbb E V\). Different vertex distributions with the same mean have identical probabilities for all declared protocols: the first test depends only on that mean and resets the state, while reversible controls transform the mean linearly. This implementation accesses only its own internal state and its supplied control input.

**Sharpness scope.** For \(d\ge2\), (4) is not an extreme effect of the unrestricted affine-effect interval:

\[
e_v(x)=\frac1d\sum_{j=1}^d\frac{1+v_jx_j}{2}.
\]

It meets the exact calibration and repeatability requirements stated in the target. It is not offered as a counterexample to a different theorem that also requires extremality of each effect or a stronger disturbance condition. The cube nevertheless has information capacity exactly two, by §5. Capacity two does not repair the missing diameter-decomposition assumption.

## 3. Removing reciprocity: the fourth-power disk

Let

\[
\Omega_4=\{x\in\mathbb R^2:x_1^4+x_2^4\le1\},\qquad
\|x\|_4=(|x_1|^4+|x_2|^4)^{1/4}.
\]

Strict convexity implies that the pure states are exactly the boundary \(\|p\|_4=1\). Set \(c=0\), \(\bar p=-p\), and

\[
e_p(x)=\frac{1+p_1^3x_1+p_2^3x_2}{2}.
\tag{5}
\]

**Proposition 3.1.** This model has common central pure complements, complementary-diameter decompositions of every state, calibrated affine tests with singleton certain-outcome faces, and positive repeatable instruments. Its transition probabilities are not reciprocal, and its state body is not an ellipsoid.

**Proof.** The dual exponent to four is \(4/3\), and

\[
\|(p_1^3,p_2^3)\|_{4/3}
=\bigl(|p_1|^4+|p_2|^4\bigr)^{3/4}=1.
\]

Hölder's inequality gives \(|p_1^3x_1+p_2^3x_2|\le\|x\|_4\le1\). Thus (5) is a valid effect. Direct substitution gives \(e_p(p)=1\), \(e_p(-p)=0\). Strict convexity, or the equality condition in Hölder's inequality, makes these two certain-outcome faces singletons.

For \(x\ne0\), put \(r=\|x\|_4\) and \(p=x/r\). Then

\[
x=\frac{1+r}{2}p+\frac{1-r}{2}(-p).
\tag{6}
\]

The center has the same decomposition with equal weights for any pure pair. Hence every state has the required binary diameter decomposition. Equation (1) supplies repeatable instruments.

Let \(p=(1,0)\) and \(q=(a,a)\), with \(a=2^{-1/4}\). Both are pure, but

\[
e_p(q)=\frac{1+a}{2},\qquad
e_q(p)=\frac{1+a^3}{2}.
\tag{7}
\]

Since \(0<a<1\), these probabilities differ.

Finally, if \(\Omega_4\) were an affine ellipsoid, its central symmetry would force the affine map to send its center to the ellipsoid center. Its gauge would therefore be induced by a positive-definite quadratic form and obey the parallelogram identity. In fact, for coordinate vectors \(e_1,e_2\),

\[
\|e_1+e_2\|_4^2+\|e_1-e_2\|_4^2=2\sqrt2
\ne4=2\|e_1\|_4^2+2\|e_2\|_4^2.
\tag{8}
\]

This rules out every affine ellipsoid representation of the state body. \(\square\)

The center statement used here is elementary: two different centers of a bounded centrally symmetric body would yield a nonzero translation preserving that body by composing their central reflections. Iterating that translation contradicts boundedness.

These calibrated tests are forced, rather than an unlucky choice on the same body. Any affine effect satisfying the two endpoint calibrations has constant part \(1/2\). Its linear part is a supporting functional at \(p\). The smooth constraint \(x_1^4+x_2^4=1\) has nonzero gradient \(4(p_1^3,p_2^3)\), so a supporting functional is proportional to \((p_1^3,p_2^3)\); calibration fixes the factor. Thus (5) is the unique calibrated test for \(p\). In particular, it is extreme among affine effects: any convex decomposition into effects preserves the two endpoint values, forcing every component to be that same test.

Signed coordinate permutations are declared reversible controls. The tests for \(p=(1,0)\) and \(p=(0,1)\) already separate points, so the operational quotient retains both coordinates. The generic reset construction gives a controlled Markov instrument process. Accordingly, repeatability, unique calibrated effects, and unique repeatable boundary updates do not restore the omitted reciprocity axiom.

## 4. A minimal finite boundary-control countermodel to a weaker Markov implication

The following model addresses a weaker architectural implication, independently of the REP axioms. Here **local ownership** means that an agent's output and next internal state depend only on its own current state, its supplied port action, and local fresh randomness. No direct read of another agent's internal state is allowed. This is the weak causal sense used by the local implementation in the frozen stochastic note. A stronger notion of sovereignty would need a separate comparison.

Take one internal state

\[
X\in\{0,1,2\}.
\]

Allowed preparations are arbitrary distributions \(\mu\in\Delta_2\). The supplied port action selects one of the following operations:

| Action | Boundary output | Internal update |
|---|---|---|
| Hold | Fixed acknowledgment | \(X\mapsto X\) |
| Cycle | Fixed acknowledgment | \(X\mapsto X+1\pmod3\) |
| Prepare \(j\) | Fixed acknowledgment | \(X\mapsto j\) |
| Test \(j\) | \(b=\mathbf1_{X=j}\) | \(X\mapsto X\) |

The binary test instruments on unnormalized distributions are

\[
(\mathcal J_{j,1}\mu)_s=\mathbf1_{s=j}\mu_s,\qquad
(\mathcal J_{j,0}\mu)_s=\mathbf1_{s\ne j}\mu_s.
\tag{9}
\]

They are positive, repeatable, and sum to the identity channel. Cycle is a permutation channel; preparation is the linear map \(\mu\mapsto(\sum_s\mu_s)\delta_j\). Hence every operation has an exact positive linear instrument representation. The coordinate tests have probabilities \(\mu_j\), so they distinguish all distributions; the faithful operational state body is the triangle \(\Delta_2\).

For each supplied action \(a\), the joint conditional law of output and next state is a fixed kernel \(K_a(x;y,b)\). Consequently

\[
\Pr(X_{t+1}=y,B_t=b\mid\text{complete past},X_t=x,A_t=a)
=K_a(x;y,b).
\tag{10}
\]

This is exactly full-state controlled Markov behavior. Independent agents can each carry such a state and use only their own supplied actions; the model's ownership condition remains true. No common state access is needed for the counterexample.

### Binary readouts do not bound preparation capacity by two

Prepare \(\delta_0,\delta_1\), or \(\delta_2\). Test zero, and if its answer is zero, test one. The terminal record distinguishes the three preparations with certainty. Thus even though every primitive readout is binary, the allowed protocol has a three-outcome perfectly distinguishing measurement. Three internal states are the smallest finite cardinality capable of this counterexample.

The complete operational state cannot be faithfully replaced by a ball of capacity two while preserving these preparations and protocol probabilities. A mere count of displayed symbols would miss the obstruction.

### A full-state Markov process can have a non-Markov binary boundary

Initialize \(X_0\) uniformly and repeat the allowed protocol Test 2 followed by Cycle. Let \(X_t\) denote the state at the beginning of each round. The complete round state is a stationary deterministic Markov chain, with non-disturbing binary boundary record

\[
B_t=\mathbf1_{X_t=2}.
\]

The full chain retains three different predictive classes: its three transition rows are different. Its minimal deterministic predictive state has entropy \(\log_2 3\) under this stationary law.

The boundary record repeats the pattern \(0,0,1\), with a random initial phase. It is not first-order Markov. Specifically,

\[
\begin{aligned}
\Pr(B_{t+1}=1\mid B_t=0,B_{t-1}=1)&=0,\\
\Pr(B_{t+1}=1\mid B_t=0,B_{t-1}=0)&=1.
\end{aligned}
\tag{11}
\]

Equivalently, the internal states zero and one have the same present boundary label zero but different next-boundary laws. This is the missing universal boundary-sufficiency property. With at most two internal states, every nonconstant deterministic binary readout is injective and cannot produce this particular coarse-graining defect; the three-state example is minimal in that precise sense.

This construction does not meet the common-center REP hypothesis, and it is not meant to. It refutes only a universal implication from the weak ownership and full-state Markov conditions in (10). It does not challenge the frozen operator theorem, whose premises explicitly include proper sharp observables, projective updates, and universal sufficiency across all states in a source sector.

## 5. Capacity of a centrally symmetric state body

Call \(s_1,\ldots,s_N\) perfectly distinguishable if an allowed affine measurement \((f_1,\ldots,f_N)\) has \(f_i(s_j)=\delta_{ij}\). Pure states are not required for the upper bound below.

**Lemma 5.1.** A centrally symmetric compact convex state body has affine-measurement capacity at most two. If a calibrated complementary pair is available, its capacity is exactly two.

**Proof.** Write its center as \(c\). If \(f_i(s_i)=1\), positivity at the reflected state \(2c-s_i\) gives

\[
f_i(c)=\frac{f_i(s_i)+f_i(2c-s_i)}2\ge\frac12.
\]

For a distinguishing measurement, \(\sum_i f_i(c)=1\), so \(N\le2\). The test \((e_p,1-e_p)\) distinguishes an available calibrated pair and achieves two. \(\square\)

This applies to every nontrivial ball and to both countermodel bodies. It also applies to the full REP class: diameter decompositions about the same center ensure that reflection about the center preserves every state. The statement remains true for a restricted measurement set, because restriction cannot increase capacity.

The proof shows why capacity two is weaker than a ball characterization. Central symmetry already bounds capacity. The cube in §2 supplies calibrated reciprocal pure tests and capacity two while failing diameter spectrality.

## 6. Shared-context gluing and independent products are different problems

Shared-context gluing asks whether several collections of preparations, tests, and controls describing **one system** can be mapped consistently into one representation, with their overlaps identified. It need not supply independent inputs, separate local memories, or a jointly readable pair of records. The frozen `boundary-composition-theorems.md`, §§1–2, addresses such shared-port compatibility in an operator setting.

Independent parallel composition has additional operational content. For systems \(A\) and \(B\), it must at least provide:

1. A preparation \(s\boxtimes t\) for each independently selectable local pair \((s,t)\).
2. A joint local readout for each pair of local tests, with product probabilities on independent preparations.
3. Retention of both readout labels, possibly by two successive local queries and a classical record.

No particular tensor cone or Hilbert space is assumed by these requirements.

**Theorem 6.1 — Capacity obstruction.** If \(A\) has \(r\) distinguishable preparations and \(B\) has \(s\), every independent composite preserving the three requirements above has capacity at least \(rs\). In particular, a product of two distinguishable binary systems has capacity at least four and cannot be represented as a rank-two ball while retaining those operations and probabilities.

**Proof.** Choose preparations \(a_i,b_j\) and distinguishing measurements \(f_k,g_\ell\). Their joint local measurement has effects \(h_{k\ell}\) satisfying

\[
h_{k\ell}(a_i\boxtimes b_j)
=f_k(a_i)g_\ell(b_j)
=\delta_{ki}\delta_{\ell j}.
\tag{12}
\]

Thus all \(rs\) product preparations are distinguishable. For \(r=s=2\), a probability-preserving representation into any ball would produce four distinguishable states there, contradicting Lemma 5.1. \(\square\)

The obstruction concerns four distinguishable **input preparations**, not merely four output labels. A single ball can support measurements with many random outcomes and protocols with many possible histories; that fact does not give it four perfectly distinguishable initial states.

Consequently, a universal class in which every complete composite remains a rank-two ball cannot simultaneously retain independent product preparations and their joint local readouts. One may still use a ball for each local boundary, or for a specified quotient of a larger composite. A quotient that merges the four product preparations necessarily discards some declared joint-readout information. None of these statements identifies an entire agent or its controller memory with one local boundary bit.

### The quantifier in a compatibility obstruction

Nonunique compatible completion data permit different realizations. They do not imply that every particular realization is nonround. For example, if two proper sharp ports have no certified cross relation, the doubled Pauli pair

\[
U_1=Z\oplus Z,\qquad U_2=X\oplus X
\]

has the round positivity section \(t\ge\sqrt{x^2+y^2}\). On the same four-dimensional carrier and with the same individual port spectra, another admissible realization is

\[
U'_1=Z\oplus Z,\qquad U'_2=X\oplus Z.
\]

Now the cross anticommutator divided by two is \(0\oplus I\), and positivity is

\[
t\ge\max\{\sqrt{x^2+y^2},|x+y|\}.
\tag{12a}
\]

The squared contrast norm in (12a) has value four at \((1,1)\), two at \((1,-1)\), and one at each coordinate vector. Its parallelogram sum is six instead of four, so this second realization is nonround. The two scalar Gram completions used in its blocks are respectively the identity matrix and the all-ones matrix. Selecting either completion alone has a round realization on its represented contrast quotient. For the all-ones matrix, \(U_1=U_2\) and the coefficient direction \((1,-1)\) is quotiented out. Their direct sum witnesses that the incomplete data do not force every realization to be round.

For a general theorem formulated using a set of PSD Gram completions, feasibility must be stated: an empty completion set cannot be treated as unique, while a statement about every realization would then be vacuous. A converse obtained by direct-summing distinct completion realizations also quantifies over unrestricted finite carrier dimensions. It need not provide a countermodel within a separately fixed carrier budget. These are logical qualifications of the compatibility statement, distinct from the independent-product capacity bound.

## 7. Local ball data do not determine one composite

Here is an explicit finite-dimensional construction that retains even **all positive local instruments and the full local orthogonal group**. It avoids any appeal to a tensor-product classification theorem.

Fix \(d\ge2\). Each local system has the ball \(B_d\), the cone

\[
K_d=\{(t,x):t\ge\|x\|_2\},\qquad u(t,x)=t,
\]

all affine effects in \([0,1]\), all positive local instruments whose branches sum to a normalization-preserving map, and reversible controls \((t,x)\mapsto(t,Rx)\), \(R\in O(d)\). The calibrated pure tests and repeatable instruments are

\[
e_{n,s}(x)=\frac{1+s\,n\cdot x}{2},\qquad
\mathcal I_{n,s}(t,x)=\frac{t+s\,n\cdot x}{2}(1,sn),
\quad \|n\|=1.
\tag{13}
\]

Both candidate composite models use the same vector space

\[
V=(\mathbb R\oplus\mathbb R^d)\otimes
(\mathbb R\oplus\mathbb R^d).
\]

Write a normalized vector in this space as \(W=(1,a,b,T)\), where \(a,b\in\mathbb R^d\) and \(T\) is a real \(d\times d\) matrix. A product state is

\[
(1,x)\otimes(1,y)=(1,x,y,xy^T).
\tag{14}
\]

### 7.1 Two state cones on the same vector space

Define

\[
\begin{aligned}
K_{\min}&=\operatorname{cone}\{z_A\otimes z_B:
z_A,z_B\in K_d\},\\
K_{\max}&=\{W:(f\otimes g)(W)\ge0
\text{ for every positive local functional }f,g\}.
\end{aligned}
\tag{15}
\]

Normalize both by \((u\otimes u)(W)=1\). The first normalized body is the convex hull of product states. The second is the body positive on all product effects. These are the constructions conventionally called minimal and maximal tensor cones; their properties needed here are proved below.

For local unit settings \(n,m\), the product binary outcome probabilities on \(W\) are

\[
p_{s,t}(n,m\mid W)
=\frac14\left(1+s\,n\cdot a+t\,m\cdot b
+st\,n^T Tm\right),\quad s,t\in\{\pm1\}.
\tag{16}
\]

The \(K_{\max}\) condition is equivalent to nonnegativity of (16) for all settings and signs. To see sufficiency, a positive local functional \(f(t,x)=\alpha t+v\cdot x\) has \(\alpha\ge\|v\|\), and is a nonnegative combination of the two boundary functionals \(t\pm n\cdot x\) for a suitable \(n\). Products of such functionals are therefore positive combinations of the tests in (16).

The four numbers in (16) sum to one. Their marginals imply \(\|a\|,\|b\|\le1\), and their correlation implies \(|n^TTm|\le1\), hence \(\|T\|_{\mathrm{op}}\le1\). The normalized maximal body is thus closed and bounded, and is compact. Its only vector with normalization zero is zero: the analogous four nonnegative unnormalized expressions sum to zero and hence all vanish, forcing all coordinates to vanish. The minimal body is compact as the convex hull of the compact set of product states. It is contained in the maximal body, since a positive product functional is nonnegative on each product state.

Both models contain the same independent preparations (14). Product effects separate all their vectors: local marginals determine \(a,b\), and product correlations in coordinate directions determine every entry of \(T\). Thus both are locally tomographic in the explicit sense that their joint local measurement probabilities determine the composite state. There is no hidden quotient in this construction.

### 7.2 The inclusion is strict

Consider

\[
W_*=(1,0,0,I_d).
\tag{17}
\]

Its probabilities are \(p_{s,t}=(1+st\,n\cdot m)/4\ge0\), so \(W_*\in K_{\max}\) with unit normalization. If it were a mixture of product states, its correlation matrix would have the form

\[
I_d=\sum_k\lambda_k x_k y_k^T,
\quad\lambda_k\ge0,\quad\sum_k\lambda_k=1,
\quad\|x_k\|,\|y_k\|\le1.
\]

Taking traces gives the contradiction

\[
d=\sum_k\lambda_k\,x_k\cdot y_k
\le\sum_k\lambda_k=1.
\tag{18}
\]

Thus the two compact faithful state bodies differ for every \(d\ge2\), already in finite dimension. The difference is detectable using the finite collection of coordinate product correlations in (18).

### 7.3 All declared local instruments remain valid in both models

Let \(M,N\) be positive local branch maps. On a product generator,

\[
(M\otimes N)(z_A\otimes z_B)=Mz_A\otimes Nz_B\in K_{\min}.
\]

Therefore \(M\otimes N\) preserves \(K_{\min}\). For \(W\in K_{\max}\) and positive local functionals \(f,g\),

\[
(f\otimes g)((M\otimes N)W)
=(M^*f\otimes N^*g)(W)\ge0,
\]

because \(M^*f,N^*g\) are positive. Thus it also preserves \(K_{\max}\). For local instruments, summing the outcome branches preserves \(u\otimes u\), so their product maps form a valid joint instrument. This includes (13), all declared local positive instruments, and every pair of orthogonal controls.

The same calculation gives absence of signaling by a local normalization-preserving operation. If \(\sum_i uM_i=u\), then

\[
\sum_i(u\otimes g)((M_i\otimes\mathrm{id})W)
=(u\otimes g)(W).
\tag{19}
\]

Declare the composite operations to be these local instruments, their simultaneous or sequential products, classical randomization, discarding, and adaptive classical control. This is an exact operation set closed on either positive state cone, with normalized states obtained after conditioning on nonzero branch weights. Product tests already separate all states, so no unrestricted global effect postulate is required. Both models have the same local preparations, all local affine probabilities, all local positive instruments, full local \(O(d)\) symmetry, product probabilities, and local tomography. Equation (19) proves no signaling by local nonselective operations. If the declared controller communicates one party's outcomes to the other, that classical communication can convey information; preservation of the resulting adaptive joint law does not assert absence of signaling for the communication protocol. The two models have different joint state sets.

These models meet the REP assumptions **locally**. Neither is claimed to meet the rank-two REP axioms globally; Theorem 6.1 forbids that for the retained independent-product operations. The example establishes nonuniqueness of composites, not a rank-two product theorem.

## 8. A familiar quantum specialization, with the local-control scope stated

For three-dimensional local balls, one can also compare separable and unrestricted two-qubit density states. This version uses a different declared local operation set from §7: local completely positive quantum instruments and unitary conjugations. Both compared models use that same local set.

Write

\[
\rho_x=\frac{I+x_1X+x_2Y+x_3Z}{2},\qquad \|x\|\le1,
\]

where \(X,Y,Z\) are the Pauli matrices. The identity \((x\cdot\sigma)^2=\|x\|^2I\) gives eigenvalues \((1\pm\|x\|)/2\), and

\[
\operatorname{Tr}(P_{n,s}\rho_x)=\frac{1+s\,n\cdot x}{2},
\qquad P_{n,s}=\frac{I+s\,n\cdot\sigma}{2}.
\]

Because \(P_{n,s}\) has rank one, its projective instrument is exactly the local repeatable preparation instrument:

\[
P_{n,s}\rho_xP_{n,s}
=\operatorname{Tr}(P_{n,s}\rho_x)P_{n,s}.
\tag{20}
\]

The two composite state bodies are

\[
\Omega_{\mathrm{sep}}
=\operatorname{conv}\{\rho_x\otimes\rho_y:\|x\|,\|y\|\le1\},
\qquad
\Omega_{\mathrm{q}}=\{\rho\succeq0:\operatorname{Tr}\rho=1\}.
\tag{21}
\]

Every local completely positive instrument branch preserves the positive cones over both bodies: it acts positively on each factor of a product state, and its tensor extension acts positively on arbitrary positive operators by its Kraus representation. A branch can decrease the trace; after dividing by a nonzero output trace, its conditional state belongs to the corresponding normalized body. A trace-preserving local channel preserves the normalized body directly. The local unitary controls, marginal states, product readouts, and repeatable instruments (20) agree exactly. Product Pauli readouts determine every coefficient in the Hermitian tensor basis, so both models are locally tomographic.

For a direct strict-inclusion witness, let \(\Phi=(|00\rangle+|11\rangle)/\sqrt2\). For any normalized product vector,

\[
|\langle\Phi|a\otimes b\rangle|^2
=\frac{|a_0b_0+a_1b_1|^2}{2}\le\frac12
\]

by Cauchy–Schwarz. Convexity gives

\[
\operatorname{Tr}(|\Phi\rangle\langle\Phi|\rho)\le\frac12
\quad\text{for every }\rho\in\Omega_{\mathrm{sep}},
\]

whereas the Bell state itself gives one. This witness is determined by local product probabilities because

\[
|\Phi\rangle\langle\Phi|
=\frac{I\otimes I+X\otimes X-Y\otimes Y+Z\otimes Z}{4}.
\tag{22}
\]

Thus even the same qubit local data and local quantum instruments do not decide whether this entangled joint preparation is available.

**Reversible-control qualification.** It would be incorrect to carry every local ball reflection into the unrestricted quantum composite as an independent physical operation. Matrix transposition is a reflection of the local Bloch ball, but transposing only the first factor of \(|\Phi\rangle\langle\Phi|\) gives half the swap operator, with eigenvalue \(-1/2\) on the antisymmetric vector. It is not positive. This is why (21) explicitly declares local unitary controls, rather than full local \(O(3)\). The construction in §7 supplies the stronger nonuniqueness example when full local orthogonal controls must be retained.

## 9. Positive composition result: exact product protocols survive

The no-go theorem concerns remaining inside the rank-two state class. It does not prevent exact representation of independent product protocols in a larger ordered space or operator carrier.

**Theorem 9.1 — Product-protocol preservation.** Suppose each local model has a faithful linear realization on its operational state cone, with represented effects and local instruments preserving all local probabilities and intertwining all declared branch maps. Then the tensor extension faithfully represents independent product preparations, their finite convex mixtures, and every finite protocol formed from the declared local instruments, local controls, and adaptive classical choice of later settings.

**Proof.** For a product initial state \(z_A\otimes z_B\) and a fixed joint history \(h\), let \(M_h\) and \(N_h\) denote the ordered local branch-map products selected along that history. Dependence of a local setting on earlier outcomes from either side is allowed. Branchwise,

\[
W_h=(M_hz_A)\otimes(N_hz_B),
\qquad
\Pr(h)=(u_A M_hz_A)(u_B N_hz_B).
\tag{23}
\]

At each stage, this identity follows from the product branch action and tensor evaluation. Hence it holds by induction over the finite history length. Intertwining of each local branch map gives intertwining of the branch products and their tensor products. Local probability preservation therefore gives the same value of (23) in the representation. For a mixture \(\sum_k\lambda_k z_{A,k}\otimes z_{B,k}\), linearity gives the weighted sum of those branch probabilities. Coarse-graining histories preserves equality by summation. The tensor product of two injective finite-dimensional linear realization maps is injective, so distinct vectors in the product-preparation span remain distinct. \(\square\)

Equation (23) is a branchwise identity. When settings depend on the other party's previous outcomes, it does not assert that the two complete record processes are unconditionally independent. Their classical coordination is part of the declared protocol.

This theorem requires no unique tensor cone. The product-preparation hull is preserved by local positive instruments, as proved in §7. It also requires no claim that every correlated vector in a larger cone has a positive operator realization: that is an additional problem. In particular, tensoring local operator realizations does not automatically make every state in the maximal cone of §7 a positive density operator. Product preparations and their mixtures are the stated positive guarantee.

The theorem extends to any finite number of factors by induction. This is the precise positive composition result available without adding a postulate choosing a larger joint state space and its global instruments.

## 10. What is and is not established by these tests

The countermodels isolate the roles of the candidate assumptions. The cube shows that reciprocal calibrated pure tests do not make a state body spectrally binary. The fourth-power disk shows that binary diameters and calibrated repeatable tests do not enforce reciprocity or a quadratic norm. Both examples have faithful accessible state coordinates and explicitly positive instruments; they do not rely on unused hidden state labels.

The three-state control example isolates a different logical issue: a complete controlled Markov state can contain more predictive classes than one displayed binary boundary, and a binary coarse-graining need not be Markov. It does not replace a concrete architecture comparison.

The composition conclusions are separate. Shared contexts may describe one compatible geometry. Independent factors retain a multiplicative distinguishability lower bound and therefore require a larger state class. Local data do not choose that larger class: the constructions in §7 have all the same declared local operations and different joint states. Nevertheless, all specified finite product protocols have an exact representation by §9.

The local REP hypotheses also do not select a contrast dimension. For every integer \(d\ge1\), the ordinary ball \(B_d\), complements \(-p\), and tests \((1+p\cdot x)/2\) satisfy them: Cauchy–Schwarz gives positivity, symmetry gives reciprocity, and radial decomposition gives binary spectrality. Thus a theorem from exactly those hypotheses cannot single out the three-dimensional Bloch ball, a particular complex matrix carrier, or a spacetime dimension. Extra assumptions would have to be identified and compared with the actual substrate.

Capacity two is not a statement that every state or boundary record has Shannon entropy one. The pure calibrated input gives a deterministic result for its own test; the center gives a fair result. Controller memory, stored records, internal realizations, and coordination resources remain separate unless an explicit identification is proved. This agrees with the scope restrictions already stated in the frozen notes.

## 11. Exact inputs, locators, and proof dependency

The following bytes were read or checked for this checkpoint. Section locators describe their role; the mathematical proofs above are self-contained.

| Input | Relevant scope | SHA-256 |
|---|---|---|
| `representation-research-1/target-contract.md` | Four candidate operational assumptions, ownership, acceptance and independent-product scope; version read before the newer-baseline review | `2dc2bd73dd18eabf15f9bb8bac76fc355d54cf4b6c4e6647e7d1f9433c3f3b5e` |
| `orthogonality-cone-cylinder.md` | §§1–2 and §§6–8: extra operational hypotheses, binary capacity, conditional cone interpretation | `6d52efda43014dce36dd98dec2567f8ac549a2b5be8cafb548a608d996e585dc` |
| `boundary-orthogonality-theorems.md` | §1: universal sufficiency versus complete-state Markovity; §4: projective-update scope and recorded setting | `28b3e18c6b09f3f0ddc719361e41f5199eb6787866e6fc526b2667fba8beae54` |
| `boundary-composition-theorems.md` | §§1–2: shared-port gluing is an operator compatibility problem | `bfc7954b46f27b761a4b8c4a2bb30cb2725d4d1abbb7356951fe05808f4c0f41` |
| `stochastic-boundary-information.md` | §§I.1–I.3, III.2, III.4–III.5: local updates, predictive state, boundary reduction, and restricted one-bit claims | `20425265e9e775923c6aa4e29eafeef3f0e60f5208eb6074942e1f897213248f` |
| `upload/ORIENTATION(2).md` | Current-baseline orientation and closed-route instruction; no repository theorem comparison completed in this note | `0ce205d05bee12683e3dc8b4982ff83a8ca99e14187d51f9feb731f85785b971` |
| `vanishing-calibration-global-control-research.zip` | Frozen predecessor archive; hash checked, no predecessor content altered | `aa121df9cf769185e9f89f522d857b5cbaf8876ee8e5650142e9e2a657fc964e` |

No published GPT tensor fact is used as a proof dependency: both cones, compactness, positivity, local tomography, strict inclusion, instrument closure, and the capacity obstruction are derived in this note. The Pauli specialization is verified by the displayed matrix identities. The note makes no historical-priority claim for these standard constructions or elementary arguments. Its final file digest is reported separately, avoiding a self-referential hash inside the hashed bytes.
