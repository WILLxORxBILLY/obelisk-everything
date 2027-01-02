# 167 · Exact atomicity, an algebraic optimizer and a sharp obstruction to its continuation

[Contact rigidity, 17](../../support/split/README.md) · [Uniform insertion derivatives, 156a](../../advance25/slope/Localization.md) · [Budget expansion, 159](../../advance25/birth/README.md) · [Entire support, 160](../../advance25/birth/Support.md) · [Symmetric problem, 163](../../advance25/symmetry/README.md) · [Certificates](verify.sh) · [Sharp finite endpoint](Endpoint.md)

## 1. What is forced

**Theorem.** For the original mean trace problem C1, on some nonempty right interval of $9/80$, the exact minimizing probability is unique modulo simultaneous unitary conjugation and has **exactly twenty-six atoms**. The support and weights, the budget and the minimized action admit the following elementary algebraic parameterization. In particular the budget curve is real analytic from the right. This upgrades the second-order result of 159 and the shrinking neighborhoods in 160 to exact equality. The proof uses all of 160's localization for arbitrary measures.

Use trace-four coordinates $X=4x$. Put $f=(1,1,1,0,0)$ and start with pairs $(z,m)$ of the following two kinds.

* The ten words have $z=\pm e_j$ and $m=1$.
* The sixteen selected cube signs have $z\in\{\pm1\}^5$, $z\cdot f>0$ and $m=3$.

For each label i let $\ell_i=z_i\cdot f$. Take positive t sufficiently small. Set
$$
 u_i=z_i+\frac{4t^2\ell_i-2tm_i}{1-6t^2}f,\quad
 b_i=\frac{(1+6t^2)m_i-4t\ell_i}{1-6t^2},\quad
 X_i=I+\Gamma(\sqrt2 u_i),\quad x_i=b_i^2,\quad R_i=1+x_i.
$$
Here $x_i$ in indexed formulas is a scalar. The physical operator at label i is $X_i/4$. The five Clifford generators are as in 17. Sum over all 26 individual labels, including multiplicities. Define
$$
 K=\sum_i R_i^{-1},\qquad M=\sum_i x_i,\qquad
 r=\sqrt{-K'/M'},\qquad a_i=\frac{R_i^{-1}-r}{K-26r}.
$$
Primes denote differentiation in t. Then $a_i$ is the exact mass at i. Put
$$
 A=\sum_i a_i x_i,\quad P=\sum_i a_i^2 R_i,\quad
 B(t)=\frac{A^2+4P}{16},\qquad \boxed{J(B(t))=P/16.}
$$
The actual right branch satisfies
$$
 -J'(B(t))=\frac{\lambda}{4(1-\lambda)},\qquad
 \lambda=\frac{4r}{26-K-rM}.
$$
At zero, $B=9/80,\ B'=201/125,\ r=1/10,\ r'=-13/150,\ \lambda=1/10,\ \lambda'=-5149/3000$. All functions here extend analytically across zero as functions, allowing signed weights for that algebraic extension only. The inverse parameter is analytic since $B'(0)>0$. The first-order mass check is

| $(\ell,m)$ | Multiplicity | $a_i(0)$ | $a_i'(0)$ |
|---|---:|---:|---:|
| $(1,1)$ | 3 | $1/10$ | $241/750$ |
| $(-1,1)$ | 3 | $1/10$ | $-509/750$ |
| $(0,1)$ | 4 | $1/10$ | $-67/375$ |
| $(3,3)$ | 4 | 0 | $121/600$ |
| $(1,3)$ | 12 | 0 | $49/600$ |

Thus p, the new mass, satisfies $p'(0)=134/75$. This recovers the fractions $121/1072$ and $49/1072$ and the common displacement of 159. It also recovers $J''(9/80+)=2(128725/781488)$ independently from the branch formula.

## 2. What is supplied

Use the C1 probability, independent product sampling, spin dimension two, complex dimension four and S,T of [155](../../advance25/global/README.md). All Hermitian spectra, traces and dependence of shape on orientation are allowed under its assumptions. Dependence on a fixed underlying atomic probability space is subject to the realizability qualification of [152](../../frontier24/primary/README.md). The geometric price, the matrix representation and the probability law are supplied. The noncompact orthogonal transformation below preserves a contact equation. It is **not a claim of physical relativity**, a turn operation or external liveness. All notation in the proof is adjacent mathematics. [The native selection test](../../advance25/Reuse.md) concerns the labels and their reuse, with a specified input mapping.

Use the scaled kernel of 17,
$$
 C_\lambda=(1-\lambda)E r_j^2-(1-2\lambda)(E r_j)^2,\quad
 \lambda=4\kappa/(1+4\kappa),
$$
where the inner expectations are over the four product root moduli in trace-four units. The integral is $64(S+\kappa T)/(1+4\kappa)$. For balanced sites $I+\Gamma(v_i)$ put $H_{ij}=1+v_i\cdot v_j$, $D_{ij}=(|v_i|^2-1)(|v_j|^2-1)$. One has $C_\lambda=\lambda D_{ij}+[H_{ij}^2-D_{ij}]_+$, $16T=\max(D_{ij},H_{ij}^2)$, and $64 S=[H_{ij}^2-D_{ij}]_+$ pairwise.

## 3. Minimum repair of the infinitesimal construction

### Preserve the contacts exactly

Use the form $v\cdot w-bc$ on pairs $(v,b),(w,c)$. The formula for $(\sqrt2u_i,b_i)$ is the common Lorentz boost with spatial direction f, hyperbolic cosine $(1+6t^2)/(1-6t^2)$ and hyperbolic sine $-2\sqrt6\,t/(1-6t^2)$. Direct multiplication gives
$$
 2u_i\cdot u_j-b_i b_j=2z_i\cdot z_j-m_i m_j .
$$
In particular $|v_i|^2-1=b_i^2$ for $v_i=\sqrt2 u_i$. The 40 unordered orthogonal word contacts and the 80 matching word-cube contacts all retain $H_{ij}=b_i b_j$. On opposite words $H_{ij}=b_i b_j-2$ and $b_i b_j>1$ for small nonzero t, since
$$
 b_i b_j-1=(24-16\ell_i^2)t^2/(1-6t^2)^2 .
$$
All other off-diagonal pairs have $|H_{ij}|< b_i b_j$ at zero and hence persist. There are no opposite selected cube sites. Thus the integrated scaled cost on this branch is exactly
$$
 F=4P+\lambda A^2
$$
and the stated prices follow. These calculations also hold for all sufficiently close boosts at a fixed small positive t by the strict inequalities. At t zero we will only use the smooth extension of F.

### Stationarity as a constrained smooth problem

Treat $\lambda$ as fixed at its value for the parameter under consideration. Write $Z=K-26r$. The equations
$$
 4a_iR_i+\lambda A x_i=4(1-r)/Z,\qquad
 \lambda A=4r/Z
$$
make all mass derivatives equal. At fixed weights the derivative in the boost direction varying t vanishes, since
$$
 \sum_i(4a_i^2+2\lambda A a_i)x_i'
 =\frac4{Z^2}\sum_i(R_i^{-2}-r^2)x_i'
 =-\frac4{Z^2}(K'+r^2 M')=0 .
$$
All other simultaneous infinitesimal boosts have zero derivative too. In fact a boost with velocity d changes $v_i$ by $b_i d$ and $b_i$ by $v_i\cdot d$. The objective gradient as a function of d is invariant under permutations of the first three coordinates and signed permutations of the last two. The resulting invariant linear form is proportional to $f\cdot d$, and varying t already tests this line. Common spatial rotations preserve every term. Hence these fifteen motions are stationary. The usual chain rule along the branch, holding $\lambda$ fixed at the evaluation point, gives the asserted derivative of J once optimality is proved.

### Smooth comparison with positive slack in every contact

For general nearby trace-four shapes write $D=\sqrt{\det X\det Y}$, $L=\tau((XY)^2)$, $\tau=\operatorname{tr}/4$. Define a smooth lower function for each labeled pair.

* Keep the exact smooth expression $(1-\lambda)L-(1-2\lambda)\tau(XY)^2$ on self rows. The two definite spectral groups stay separated as in 17 §1, also at cube sites.
* On other pairs use $\lambda D$. On the 120 contacts only, add $\theta_{ij}(L-D)/2$ with symmetric coefficients chosen strictly inside $(0,1)$.

These functions agree with the price on the candidate. The lower bound is uniform for t small if $\theta$ stays in a fixed compact subinterval of $(0,1)$. This follows from $L\le E r_j^2$ and the near-equal-modulus expansions of 17 §1. Noncontacts need only AM–GM and nonnegativity of the variance. In particular we do not assume a uniform strict margin for opposite words as $t\downarrow0$.

We choose the coefficients to make the entire smooth integrated lower function stationary for arbitrary masses on the simplex and arbitrary traceless shape perturbations, even those splitting both eigenvalue pairs. Bivector derivatives vanish on every individual balanced pair by trace orthogonality, since a sandwich $XYX$ of two balanced factors belongs to the scalar plus vector span, as does $X^{-1}$. The mass derivatives were checked above. On vector sites the added function is $\theta_{ij}(H_{ij}^2-D_{ij})$. At a contact its gradient before multiplying by $\theta_{ij}$ is a nonzero multiple of the gradient of $H_{ij}-b_i b_j$, with $b_i=\sqrt{|v_i|^2-1}$.

First solve for the five cross coefficients at each cube label by setting its vector gradient to zero after dividing by twice its positive mass. The five gradients in the cube variable are independent at zero by 156a §2 (the vectors $n_i$ span), so remain independent for small t. The unique solution tends to $1/2$ on all five edges, by the zero probe derivative of the cross minorant in 159 §2. Division here only removes a common factor in a derivative of a weighted pair sum, so the divided equation is smooth at zero.

Next solve for the 40 word edge coefficients. The word constraint Jacobian has rank 35 at zero by 17 §2. It keeps that rank near zero on the branch since the 15 independent simultaneous boosts and rotations are in the kernel. The residual word gradient after the cube equations annihilates this kernel, since each such motion extends to the full tuple, where the integrated derivative vanishes. The factors $2a_i a_j$ on word edges stay bounded below. Thus the required residual is in the range of the transposed weighted Jacobian. At zero the constant choice $3/8$ already works by 17 §3. Starting with $3/8$ on all edges at t, solve for a vanishing correction on a fixed independent set of 35 columns by a nonsingular minor. This proves existence and continuous convergence of the required interior coefficients.

### Uniform transverse estimate at the moving contact

Fix an edge, with X the word site on a cross edge. Set $m=b_i,n=b_j,v=v_i,w=v_j,q=mn$ and
$$
 G=X^{-1},\qquad N=(mw-nv)/(m+n),\qquad P_0=(I-\Gamma(N))/2.
$$
Then $|N|=1$, $v\cdot N=-1$, $G=(\Gamma(v)-I)/m^2$, and
$$
 Y-qG=2(m+n)(I-P_0)/m,\qquad P_0 G P_0=0,\qquad P_0 G^2 P_0=P_0/m^2 .
$$
For traceless Hermitian displacements U,V define
$$
 \mathcal A_{ij}(U,V)=P_0(V+qGUG)P_0 .
$$
Let E be the price minus its smooth lower function at the perturbed pair. Uniformly as $t\to0$,
$$
 E\ge0,\qquad \|\mathcal A_{ij}(U,V)\|\le C\big(E+\|U\|^2+\|V\|^2\big). \tag{1}
$$
For the second estimate suppose it fails. Along a violating sequence write $s=\|\mathcal A_{ij}\|>0$. The squared displacements are $o(s)$ and $E=o(s)$. Pass to a limit of the norm-one compression $\mathcal A_{ij}/s$. For a root $q+\sqrt s\,z$ form the pencil $Y+V-(q+\sqrt s\,z)(X+U)^{-1}$. The Schur complement on $P_0$ divided by s tends to the limiting compression minus $z^2/(2m(m+n))$ times the identity there, with limiting m,n. Indeed all omitted terms are $o(s)$ before division since $\|U\|+\|V\|=o(\sqrt s)$, and the complementary block tends to an invertible scalar. Polynomial convergence of determinants, including repeated roots as in 156a, gives the four limiting scaled shifts $\pm\sqrt{2m(m+n)\alpha}$ for the two eigenvalues $\alpha$ of the limiting compression.

Thus $\operatorname{Var}(r_j)/s$ tends to $m(m+n)\sum\alpha_+$. Also $(L-D)/(2s)$ tends to $m(m+n)\sum\alpha$. To check the latter, write $\zeta_j$ for the complex shifts. Their mean is $o(\sqrt s)$ by the trace formula. Expanding the square root of the product about $q>0$ gives $D=q^2+2q E_j\zeta_j-E_j\zeta_j^2+2(E_j\zeta_j)^2+o(s)$ with $E_j$ uniform. Subtract from $L=q^2+2q E_j\zeta_j+E_j\zeta_j^2$. Consequently $E/s$ tends to $m(m+n)\sum(\alpha_+-\theta\alpha)>0$ for the limiting interior $\theta$, a contradiction. This proves (1) including mixed splitting directions.

### The joint Hessian at zero

Let $\mathcal F_t$ denote the smooth integrated lower function on labeled tuples with their masses. Treat positions and weights as independent coordinates. At zero its quadratic Taylor coefficient restricted to word displacements in the kernel of the word edge compression has the following form. Write c for the 16 cube weight velocities, $m_*=\sum c_\epsilon$, and write the 10 word weight velocities as $w_i-m_*/10$ with $\sum w_i=0$. By 17 §2 the word displacements modulo simultaneous conjugation are
$$
 U_i=\Gamma(d)+B-X_i B X_i
$$
with B a Hermitian bivector. The coefficient is
$$
 \begin{aligned}
 Q={}&8\sum_{i\text{ word}}(w_i+v_i\cdot d/8)^2+
 \tfrac{2388}{125}\|B\|^2+\tfrac{17}{50}|d|^2\\
 &+\tfrac65 d\cdot Y+\tfrac{36}{5}m_*^2+40\sum_\epsilon c_\epsilon^2,\qquad
 Y=\sqrt2\sum_\epsilon c_\epsilon\epsilon .
 \end{aligned} \tag{2}
$$
There is **no opposite-pair bonus** in this Hessian. We use the smooth lower function even at t zero. Indeed the first line is exactly 17 §3 at its parameter $1/10$ for the conditional word tuple. Its first derivative vanishes. The cross derivative for a single cube site is $(3/5)\sqrt2\epsilon\cdot d$ as in 159 §2. It annihilates changes of conditional word weight and cube shape. The cube matrix of prices is $81/10+40{\bf1}_{\epsilon=\epsilon'}$. The constant word and cross averages at zero are $9/10$, giving the remaining $36m_*^2/5$. This expansion is polynomial in weight velocities, even when some c are negative. No division by $m_*$ is required. Terms involving a cube displacement vanish at this order, because each such site has zero mass at zero and zero averaged cross shape derivative. The simultaneous conjugation directions vanish in the Hessian including mixed terms by stationarity and invariance.

The sixteen signs contain exactly one from each antipodal pair, so $\sum\epsilon\epsilon^t=16I$ and $|Y|^2\le32\sum c_\epsilon^2$. Completing the square in d costs at most $(18/17)|Y|^2$. Therefore the remaining coefficient on $\sum c_\epsilon^2$ is at least $104/17>0$. The joint Hessian is strictly positive in word displacements and all weight velocities on the indicated kernel after removing the orbit tangent. This is where using the support selected by 159 matters. Replacing the 16 rows by all 32 would double the frame bound.

### Uniform strictness against clouds, with no minimum atom size assumption

We prove the result by contradiction along any sequence $t\downarrow0$ of candidate budgets admitting a different optimizer. Existence, trace one and exact spending for all actual optimizers follow from 159–160. By those results, after subsequences, relabeling and unitaries, each optimizer consists of 26 clouds about the candidate sites with all diameters and maximal displacements tending to zero. The 10 word masses are bounded below and the 16 cube masses are bounded above and below by positive constants times t. In fact the excess budget is asymptotic to $(201/125)t$, with limiting conditional fractions as in 159. We need no further rate. Choose a final common conjugation minimizing the sum of squared distances of the ten word conditional means to the ten labeled candidate words. This gives zero orbit projection for the tuple of their mean displacements at t. All displacements still tend uniformly to zero, because any limit of the adjusting conjugations fixes every word and hence their generated matrix algebra.

Let $\Delta$ denote the vector of actual masses minus candidate masses. Sample one displacement U at each label from its conditional law, independently across labels. Let $\delta_0$ be the maximum displacement, and set
$$
 a^2=|\Delta|^2+\sum_{i\text{ word}}E\|U_i\|^2,\qquad
 b^2=\sum_{j\text{ cube}} E\|U_j\|^2,\qquad
 I=\sum_{ww} E\|\mathcal A_{ij}\|+t\sum_{wc} E\|\mathcal A_{ij}\|
$$
where the sums use only contact edges. Use $V_w$ for the sum of word variances. Write $E_*$ for the integrated nonnegative difference between actual kernel and the smooth lower functions. All estimates below are uniform along the sequence.

1. By (1) with the actual positive weights,
$$
 I\le K_1(E_*+a^2+t b^2).
$$
Resampling one word at a time and using the injective one-vertex word compression of 17 gives $V_w\le K_2\delta_0 I$. Indeed the difference of two independent copies at one label is bounded by the norm of its one-vertex contact image, up to a uniform constant by continuity of a positive singular value. The triangle inequality gives an expectation bounded by the incident contact sum. Multiply by the diameter before averaging to bound its square. On each cube label j, injectivity of its five-row compression at zero (156a) similarly gives pointwise
$$
 \|U_j\|\le K_3\left(\sum_{i\sim j}\|\mathcal A_{ij}\|+\sum_{i\sim j}\|U_i\|\right).
$$
Squaring, using $\|\mathcal A_{ij}\|=O(\delta_0)$ on the first sum and averaging gives
$$
 t b^2\le K_4(\delta_0 I+t a^2).
 \tag{3}
$$
Hence $I=O(E_*+a^2)$ and $V_w+t b^2=o(E_*+a^2)$. Crucially, no unweighted bound on all 16 cube variances has been extracted from their vanishing masses.

2. Let $Q_t$ be the quadratic Taylor coefficient of $\mathcal F_t$ at the candidate, evaluated on the mean word displacements, all mass differences and **zero** cube displacements. The actual integrated price difference from the candidate is
$$
 E_*+Q_t+o(E_*+a^2).
 \tag{4}
$$
Here are the error estimates. Replacing the conditional laws in the smooth comparison by point masses at the conditional means costs $O(V_w+t b^2)$ by bounded second derivatives, including on equal-label pairs with two independent draws. Moving the cube means back to the candidate then costs $O(t a b+t b^2)$, since the first derivative at each cube is zero at the candidate even after dividing by its mass. More explicitly, change the cube positions along straight segments at the **actual** weights. Each gradient divided by its own weight is twice the sum of the other weights (including that label) times single-argument derivatives, so it changes by $O(a+b)$ from its zero value at the candidate. The actual mass is $O(t)$, and $2tab\le t a^2+t b^2$. With only word shapes and all weights left, uniform bounded third derivatives yield $O(a^3)$ remainder and the linear term vanishes. These estimates prove (4).

3. The price difference is nonpositive by optimality at the same budget. Since $Q_t=O(a^2)$, (4) forces $E_*=O(a^2)$. If $a=0$, (3) and the first estimate force $b=0$ for all late such terms. Otherwise divide the mean word displacements and mass differences by a and pass to a limit. It has unit norm since $V_w=o(a^2)$. It has zero orbit component and lies in the word contact kernel by $I=O(a^2)$, linearity and continuity. By (2), $Q_t/a^2$ tends to a strictly positive value, contradicting (4). Thus **all clouds collapse to their exact candidate sites and the masses are the candidate masses**.

This rules out every violating sequence and proves a right interval of unique global constrained optimality. All signed choices are conjugate by 159. It also explains why a strictly local Hessian on a single 26-point configuration with fixed positive weights would not have been sufficient. The transverse estimate, the weight stationarity and (3) are needed to take the singular limit.

## 4. The next irreducible reduction

The theorem gives no explicit positive lower width for the global interval. [The finite continuation test](Endpoint.md) gives a rigorously isolated **upper** obstruction and the exact first loss among laws on a specified moving 42-site family. It does not exclude an earlier population on other sites. The multiplier above is a constrained budget derivative. Its limit $1/36$ is strictly below $7/172$, and no unrestricted global price comparison at the latter value follows.

The algebraic optimizer uses a fixed number of field operations and one square root in the given rational parameter, with constant numbers of sites and pair evaluations. Its value at a fixed algebraic budget can be specified by polynomial elimination and root isolation on the monotone branch. This is a fixed-dimensional local formula, with no uniform complexity implication for arbitrary dimensions or unsupplied data. [Lean checks](Rigid.lean) cover scalar boost, weight, curvature and threshold identities. The matrix compression, compactness and arbitrary-measure steps are written proofs relying on the identified earlier results. [Replay](verify.sh) also checks exact finite signs and ranks.
