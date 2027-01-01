# 157 · An all-degree criterion and the population information lost by covariance

[150, scalar comparison and hypotheses](../../frontier24/rank/README.md) · [149, established interval](../../frontier24/interval/README.md) · [Controls](bias.csv) · [Exact source](certify.py) · [Independent replay](audit.py) · [Scalar formal checks](Harmonic.lean)

The degree-five test in 150 extends to **every degree**, arbitrary real symmetric operators, and arbitrary positive Gegenbauer parameter. We give its complete nullspace. At the Finster crossing the joint angular terms can vanish only on a marked spherical design in an actual four-space. For an arbitrary population in all fifteen directions, a sharper test uses the least signed density needed to reproduce two odd marked moments. When two measured quantities force a large enough deficit, this test requires a specific detectable polynomial bias. It does not establish the unrestricted price.

## 1. Sharp operator theorem

Let $T$ be real symmetric in finite dimension, $q_T(x)=x^T T x$, $m=x^T y$. For $\lambda>0$ define $K_n$ by
$$
 (1-2mz+q_T(x)q_T(y)z^2)^{-\lambda}=\sum_{n\ge0} z^n K_n(x,y).
$$
At $\lambda=1$, $K_n=(n+1)H_n$ in 150. The kernels are homogeneous of degree n in each argument.

**Theorem.** Every $K_n$ is positive semidefinite on the sphere if and only if
$$
 \boxed{\quad\|T\|_{\rm op}\le1,\qquad \operatorname{tr}(T^2)\le 2\lambda+2.\quad} \tag{1}
$$
Identify symmetric tensors of order n with polynomials by $a\mapsto \langle a,x^{\otimes n}\rangle$. Use their tensor metric, equivalently orthogonal monomials of squared length $\alpha!/n!$. If the trace inequality is strict, every kernel is positive definite on these tensor spaces. If it is tight, let $E=\ker(I-T^2)$. For $n\ge2$ the tensor nullspace consists exactly of
$$
 q_T(x)\,h(\Pi_E x),\qquad h\text{ homogeneous of degree }n-2. \tag{2}
$$
Constants are allowed at degree zero even on the zero space. Degrees 0 and 1 always have zero nullity. Thus having **only** strictly fractional axes at saturation incurs a single null direction at degree two and none at any other degree.

**Necessity.** Pure powers of sphere vectors span the symmetric tensors by polynomial uniqueness. On an eigenaxis with eigenvalue t, the diagonal generating function is $(1-2z+t^2 z^2)^{-\lambda}$. If $|t|>1$, it has a nonreal root singularity of the denominator at radius $1/|t|$. Nonnegative coefficients would give $|f(z)|\le f(|z|)$ inside that disk. The right side stays bounded approaching the radius while the left side diverges on a ray to the singularity. Also $K_2=\lambda[(2\lambda+2)m^2-q_T(x)q_T(y)]$. Put signed masses $t_i$ on the eigenaxes. The resulting quadratic form is $\lambda s(2\lambda+2-s)$ with $s=\sum t_i^2$. This proves necessity. For positive T the obstruction already uses positive masses.

### Reduction to strictly positive eigenvalues

Orthogonally diagonalize. The substitution of $i x_j$ and $-i y_j$ on the negative axes preserves m and replaces $q_{|T|}$ by $q_T$ on each side. This is unitary congruence on complexified tensor spaces and transforms (2) as stated. Separate the zero axes, whose inner product is $m_0$. Expanding the generating function in $2m_0 z$ gives the mutually orthogonal blocks
$$
 \frac{(\lambda)_k}{k!}(2m_0)^k K_{n-k}^{\lambda+k}(x_+,y_+)
$$
for k zero-axis factors. Here and below $(a)_k$ denotes a rising factorial and $x_+$ retains the nonzero axes. For $k>0$ the trace inequality on the remaining axes is strict. If all axes are zero the result is immediate. Hence take $0<t_i\le1$.

### Radial projection

For positive numbers $b_i$ with $B=\sum b_i\le L+1$ and $L>0$, set $X_+=\sum X_i$ and define
$$
 R_n^{L,b}(X,Y)=\sum_{k=0}^n
 \frac{(-1)^k (L)_{2n-k}}{k!}(X_+Y_+)^k
 \sum_{|\alpha|=n-k}\frac{X^\alpha Y^\alpha}{\alpha!\prod_i(b_i)_{\alpha_i}} .
$$
Give the monomials $X^\alpha$ squared length $\alpha!\prod_i (b_i)_{\alpha_i}$ in an auxiliary inner product. Multiplication M by $X_+$ has adjoint $D=\sum_i(X_i\partial_i^2+b_i\partial_i)$. The commutator $DM-MD$ is $B+2j$ on degree j.

If $B=L+1$, the displayed kernel represents $(L)_{2n}$ times orthogonal projection onto $\ker D$. Indeed its operator is $\sum_k a_k M^kD^k$ with $a_k=(-1)^k(L)_{2n-k}/k!$. It is self-adjoint and acts as $a_0 I$ on $\ker D$. Applying D on the left gives adjacent coefficients
$$
 a_k+a_{k+1}(k+1)[B+2(n-k-1)+k]=0 ,
$$
where the commutator was summed over the $k+1$ multiplications. Its nullspace in this metric is the space of polynomials divisible by $X_+$. If $B<L+1$, append a variable with parameter $b_*=L+1-B$ and restrict the extra coordinates to zero. The restricted kernel has zero nullity since a polynomial independent of the new variable cannot be divisible by $X_++X_*$. This proves strict positivity in the auxiliary metric.

### A positive change of coefficients

For $a\in\{1/2,3/2\}$, $0<u\le1$, put $b=au$, $s=a-b$ and $F_b(z)=\sum_{k\ge0}z^k/[k!(b)_k]$. We need the formal identity
$$
 F_a(z/u)=\sum_{n\ge0}d_n z^n F_{b+2n}(z),\qquad
 d_0=1,\quad d_1=0. \tag{3}
$$
If $u=1$ all further coefficients vanish. Otherwise **every** $d_n$ for $n\ge2$ is positive. To see this, triangular inversion gives
$$
 d_n=\sum_{j=0}^n\frac{(-1)^{n-j}u^{-j}}
 {j!(a)_j(n-j)!(b+n+j-1)_{n-j}}.
$$
Indeed, multiplying the inverse by the original triangle at row n, column $k<n$ leaves, after clearing $(b+2k)_{2(n-k)-1}(n-k)!$, the alternating binomial difference of $(b+j+k)_{n-k-1}$ over $k\le j\le n$. It vanishes because the degree is below $n-k$. Diagonal entries are one.

For $n\ge1$ multiply by $u^n(a)_n(b+n-1)_n$ to obtain
$$
 \sum_{j=0}^n T_j,\qquad
 T_j=\binom{n-s-1}{n-j}\binom{n+a-1}j(1-u)^j.
$$
Here generalized binomials use falling factorials. Expanding $(1-u)^j$, the coefficient of $u^h$ is
$(-1)^h\binom{n+a-1}h\binom{2n+b-2-h}{n-h}$
by the binomial convolution, exactly the scaled inverse at $j=n-h$.

For $n\ge2$, if $0<s<1$ only $T_0$ is negative and $T_1/|T_0|=n(n+a-1)/a>1$. If $s=1$, the first two terms vanish and the others are positive. If $1<s<2$, only $T_1$ is negative and
$$
 T_2/|T_1|=\frac{(n-1)(n+a-2)(1-u)}{2(s-1)}\ge\frac{s}{2(s-1)}>1 .
$$
These are all cases. Formula (3) follows, including $d_1=0$ by direct calculation.

### Assembly and proof of the nullspace

Use parity $\epsilon\in\{0,1\}^d$, $e=|\epsilon|$ in each monomial. Both sides have the same parity. Fix total degree $N=e+2n$. Put
$$
 X_i=t_i x_i^2,\qquad Y_i=t_i y_i^2,\qquad
 a_i=1/2+\epsilon_i,\quad u_i=t_i^2,\quad b_i=a_i u_i,\quad L=\lambda+e.
$$
Expand the generating function. The parity block divided by $2^e(\lambda)_e x^\epsilon y^\epsilon$ is
$$
 \sum_{k+|\alpha|=n}
 \frac{(-1)^k(L)_{2n-k}}{k!}
 (X_+Y_+)^k\prod_i\frac{(X_iY_i/u_i)^{\alpha_i}}{\alpha_i!(a_i)_{\alpha_i}} .
$$
This follows from $(2h+\epsilon_i)!=4^h h!(a_i)_h$. Applying (3) to each variable gives the positive sum
$$
 \sum_{|j|\le n}\Big(\prod_i d_{i,j_i}\Big)(L)_{2|j|}
 X^jY^j R_{n-|j|}^{L+2|j|,b+2j}(X,Y).
$$
Indeed $2n-k=2|j|+2(n-|j|)-k$ and $\sum b_i\le L+1$ by (1). This proves positivity. The $j=0$ term alone gives strict positivity unless the trace is tight and every index with $\epsilon_i=1$ belongs to E.

It remains to identify the nullspace on such a block. Let $F(x)=\sum c_\alpha x^{2\alpha+\epsilon}$ represent a null tensor. The functional pairing it with $x^\epsilon X^\alpha$ has value proportional to $c_\alpha(2\alpha+\epsilon)!\prod t_i^{\alpha_i}$. Thus the $j=0$ test says that
$$
 W(X)=\sum_{|\alpha|=n} c_\alpha
 \frac{(2\alpha+\epsilon)!\prod_i t_i^{\alpha_i}}
 {\alpha!\prod_i(b_i)_{\alpha_i}} X^\alpha
$$
is divisible by $X_+$. For any $t_i<1$, suppose the largest exponent of $X_i$ appearing in W is $k\ge2$. The term $j=k e_i$ in the positive sum has positive coefficient. Pairing with it uses only coefficients with $\alpha_i\ge k$ and removes k copies of $X_i$, changing weights by nonzero factors. The resulting nonzero polynomial in the shifted auxiliary metric is independent of $X_i$. It cannot be divisible by $X_+$, a contradiction. Every fractional axis therefore appears with exponent at most one in W. Since $W=X_+ h$, h can depend only on the unit axes (compare the highest power in each fractional variable).

On these remaining monomials the displayed weight is $4^n$ times $\prod_{t_i<1} t_i^{-\alpha_i}$, because fractional-axis exponents are zero or one and their parity is even. Hence $W(t_i x_i^2)=4^n\sum c_\alpha x^{2\alpha}$ and (2) follows. Conversely such polynomials pass the $j=0$ null test, and every nonzero shift with positive coefficient requires a fractional exponent of at least two, which is absent. This completes the proof.

## 2. What simultaneous angular equality requires

Apply the theorem to [150 §§1–3](../../frontier24/rank/README.md). The input is an arbitrary Borel probability law of admissible Hermitian matrices on $\mathbb C^4$ with at most two strictly positive and two strictly negative eigenvalues, integrable trace of mean one, and finite price. The trace reduction weights positive-trace points by squared trace and divides each by its trace before multiplying by four. Normalize this shape measure $\mu$ to mass one. The [trace reduction](../../consistency/charge/README.md) gives an original price at least the resulting shape price in common units $L=64(S+\kappa T_{\rm size})/(1+4\kappa)$, here $\kappa=7/172$. Use $X=I+Z$, $a=\operatorname{tr}(Z^2)/4$, $u=E_\mu a$, $U=Z/\sqrt a$, $d\nu=a\,d\mu/u$. Then U lies on the real unit sphere in the traceless Hermitian space with inner product $\operatorname{tr}(UV)/4$. Mark each direction by the six-vector
$$
 z=(1,b,b^2,b^3,g,bg),\quad b=2/\sqrt a-1,\quad g=\sqrt{\det(X/\sqrt a)}.
$$
Let $G_j$ be the [six verified matrices](../../frontier24/rank/grams.json) divided by $10^7$ and $f_j=G_j^{1/2}z$. Use iid copies $(U,z),(V,z')$ under $\nu$, with no independence assumption inside one marked site.

For $0\le T\le I$, $\operatorname{tr}T^2\le4$, define
$$
 A_j(T)=E\big[\langle f_j,f'_j\rangle H_j(U\cdot V,q_T(U)q_T(V))\big],
 \qquad A(T)=\sum_{j=1}^5 A_j(T).
$$
Here $H_j=K_j/(j+1)$ at $\lambda=1$. Every term is nonnegative. The independence between the two draws is essential to evaluate each as a tensor quadratic form on the corresponding marked moment.

**Equality theorem.** $A(T)=0$ if and only if T is a rank-four orthogonal projection, U lies in its range almost surely, and
$$
 E_\nu[z\otimes U^{\otimes j}]=E_\nu z\otimes E_{\rm unif}[V^{\otimes j}]
 \qquad (1\le j\le5) \tag{4}
$$
for uniform V on that range's sphere. This is the marked spherical design condition. No finiteness of support is required.

Indeed the matrices are positive definite, so the j-th term vanishes precisely if every coordinate tensor of $E_\nu[z\otimes U^{\otimes j}]$ belongs to (2). At degree two the constant mark forces trace saturation and $C=E_\nu UU^T=T/\operatorname{tr}T$, since C has trace one. At degree four let v be any fractional eigenaxis of T. Equation (2) evaluated at v forces $E(U\cdot v)^4=0$, contradicting $v^T C v>0$. Thus T is a projection, necessarily of rank four. C forces support in its range.

For each mark coordinate subtract its uniform target moments. They too belong to (2) in every positive degree by rotational invariance and symmetry. Starting with equal degree-zero moments, contract two indices of each difference. This gives the difference two degrees lower because the directions are unit. In polynomial form the contracted tensor is proportional to the Laplacian. A polynomial on the four-space divisible by $\|x\|^2$ and killed by the Laplacian is zero, since multiplication by $\|x\|^2$ is adjoint to the Laplacian in the factorial metric. Degree one has zero nullity. This proves (4) by induction and also its converse.

**Quantitative reserve.** The fourth term is computable without finding a square root of the feature Gram. For any symmetric fourth-order tensor h orthogonal to (2) let $P$ be the tensor operator of $H_4$, $P^+$ its inverse on the range, zero on the nullspace. For $h\ne0$,
$$
 A_4(T)\ge
 \frac{w^T G_4 w}{\langle h,P^+h\rangle},
 \qquad w=E_\nu [z\,\langle h,U^{\otimes4}\rangle].
$$
Apply Cauchy in the range of $P^{1/2}$ for each transformed feature. For $h(x)=\|(I-\Pi_E)x\|^4$ this is strictly positive for any population spanning more than four dimensions. Indeed the test uses only coordinates outside E, so is orthogonal to every polynomial in (2), while its expectation with the constant mark is positive. This conclusion also holds for strict trace inequality with trivial nullspace. It describes equality in the angular comparison, a different issue from equality of the actual Finster price.

## 3. A population test for an odd polynomial bias

Write $\nu_s$ for the symmetrization of the **marked** law by $(U,z)\mapsto(-U,z)$, solely as an integration device. This flips neither the input spectrum nor the dynamical history of any actual sample. The reflected marked point need not be an admissible site.

For $j=3,5$ define the least bound on a signed representative of the marked moment
$$
 \beta_j=\min\{\|h\|_{L^\infty(\nu_s)}:
 E_{\nu_s} h z\otimes U^{\otimes j}=E_\nu z\otimes U^{\otimes j}\}.
$$
An odd representative of norm at most one is $d\nu/d\nu_s-1$. The exact dual is
$$
 \boxed{\quad \beta_j=\max_P \frac{|E_\nu P(U,z)|}{E_\nu|P(U,z)|},\qquad
 P=\sum_l z_l p_l(U),\quad p_l\text{ homogeneous of degree }j .\quad} \tag{5}
$$
Use nonzero denominators. In the finite-dimensional space of these polynomials modulo null functions, integration against $\nu$ has this norm in $L^1(\nu_s)$ because $|P|$ is even. The maximum is attained by compactness of the unit sphere in the quotient. Hahn–Banach extends the functional with the same norm and $L^1$ duality supplies the desired representative. Taking its odd part preserves the constraints. This proves attainment on both sides and $0\le\beta_3\le\beta_5\le1$ by multiplication by $\|U\|^2$. The β values measure an actual signed imbalance in these observables, even if the raw law has no antipodal overlap.

Use $d=(0,0,1/3,1,11/5,13/3)$ from 150, $\beta_2=\beta_4=1$, and define
$$
 B(z)=\sqrt{\sum_{j=2}^5 d_j\beta_j^2 z^T G_j z},\qquad
 C_B=E_\nu B(z) UU^T,\qquad
 b(M)=\max_{0\le T\le I,\ \operatorname{tr}T^2\le4}\operatorname{tr}(TM).
$$
The optimal T uses the eigenvectors of M with eigenvalues $\min(1,c\lambda_i(M))$ as in 150, taking one on the range if the rank is at most four. For every feasible T we have the global bound
$$
 \boxed{\frac{L-.94}{u^2}>
 \frac1{125}+\|E_\nu f_0\|^2+A(T)
 -\left[(\operatorname{tr} C_B)^2-(\operatorname{tr} T C_B)^2\right].} \tag{6}
$$
In particular, take T maximizing $b(C_B)$. The subtracted quantity is at most $(29/50)(1-b(C)^2)$ after this optimization, by instead evaluating at the maximizer for C and using $B^2<29/50$ from 150. A second valid option is to choose separate contractions for each degree or scalar feature and repeat the same proof before summing. With a common mark z the prior separate-feature bound without its positive reserves reduces to the β = 1 test.

**Proof.** The computer-assisted scalar inequality [150 (3)](../../frontier24/rank/README.md) integrates to a strict lower bound of $1/125$ plus the terms computed with $H_j(m,1)$. Write $r=q_T(U)q_T(V)$, so $0\le r\le1$. The difference $H_j(m,1)-H_j(m,r)$ is a polynomial of degree at most j and parity j in each unit direction separately. It can be made homogeneous of degree j by multiplying each lower-degree monomial by a power of the squared norm. Its absolute value is at most $d_j(1-r)$ by the explicit polynomials in 150. The difference vanishes for $j\le1$.

For even j one may integrate each argument of this difference under $\nu_s$ without changing its contribution. For odd j replace each integration by $h_j d\nu_s$ using the matching moment in (5) and the linearity of each feature in z. This step matches the **joint** variables before taking absolute values. The total possible loss is at most
$$
 E_{\nu_s^2}(1-r)\sum_{j=2}^5 d_j\beta_j^2\|f_j\|\|f'_j\|
 \le E_{\nu_s^2}(1-r)B(z)B(z')
 =(\operatorname{tr} C_B)^2-(\operatorname{tr} T C_B)^2 .
$$
The final equality uses parity and the independent product. This proves (6). One may even replace $\beta_j$ inside B by $|h_j(U,z)|$ for any odd matching representatives, keeping the corresponding weighted covariance. It suffices to use the two independently minimizing norms for the results here.

**Converse for measurements.** Given proposed upper bounds $\eta_3,\eta_5$ on the two biases, replace β by η in B. If the resulting $(\operatorname{tr}C_B)^2-b(C_B)^2$ is at most $1/125+\|E f_0\|^2$, then every population at or below .94 with the measured even data must violate at least one proposed bound by a polynomial in (5). Indeed increasing the bounds can only increase the debit for each T by its nonnegative integral form, and hence also its minimum. This gives an explicit separation test with arbitrary radial, spectral and orientation dependence. Computing the full moment data costs more information than measuring the unmarked C alone.

## 4. What the test sees on actual Finster sites

**W and D.** Their normalized directions sit on five anticommuting axes, with covariance $I_5/5$ and a common mark within each law. The [word law W](../../geometry/README.md) uses both signs on each axis, so both biases vanish. The demicube D is uniform on five signs with product $+1$, divided by $\sqrt5$. Every nonconstant square-free monomial in fewer than five signs averages to zero by flipping one participating and one absent sign. Reducing powers modulo two gives $\beta_3=0$, while the product of all five coordinates gives $\beta_5=1$. This distinction uses the common frame. It supplies no source-identity claim.

**Fifteen-dimensional controls.** Use the fifteen Pauli edges of [07](../../structure/planes/README.md) ordered lexicographically from edge 01 to edge 45. They are orthogonal traceless involutions. Distinct edges anticommute precisely when incident. At a signed edge U take $X=I+\sqrt2 U$, so $a=u=2$ and $z=(1,b,b^2,b^3,1/2,b/2)$ with $b=\sqrt2-1$. Use total axis weights
$$
 v_i=\begin{cases}(1-d-10^{-4})/3&i=0,1,2,\\
 d/2&i=3,4,\\10^{-5}&5\le i\le14,\end{cases}
 \qquad 1/1000\le d\le9/100.
$$
On every axis choose positive sign with probability $(1+\rho)/2$, $0\le\rho\le1$. The symmetrized representative is $\pm\rho$ and the sum of the j-th coordinate powers attains (5), so $\beta_3=\beta_5=\rho$. The unmarked C is independent of ρ and
$$
 b(C)=\sum_{i<3}v_i+\sqrt{\sum_{i\ge3}v_i^2},
$$
because exactly three eigenvalues saturate in the optimizer. Write
$$
 c_e=z^T(G_2/3+11G_4/5)z,\qquad c_o=z^T(G_3+13G_5/3)z .
$$
Dropping the positive reserves in (6), the lower bound is
$$
 .94+4\big[1/125-(c_e+c_o\rho^2)(1-b(C)^2)\big].
$$
By contrast the actual independent product price is
$$
 L=.14+4(1+\rho^2)\sum_i v_i^2+4.72\sum_{i,j\ \rm disjoint}v_i v_j .
$$
The sum is ordered. On the same axis the equal-sign and opposite-sign costs are $8.14,.14$. On incident distinct edges the product has moduli one. On disjoint edges the simultaneous sign pairs are equiprobable because the two involutions and their product have zero trace. The moduli are then $3\pm2\sqrt2,1,1$, costing $4.86$. All these prices use the supplied functional and independent draws.

At $d=.04$ the prior radial bound is below .918. At $\rho=.5$ the new bound exceeds .94024. In particular **any** law at or below .94 with this same mark and covariance would require $\beta_5>1/2$ by (5)–(6), even without edge support. The exact [grid](bias.csv) uses $d=k/1000$ for $1\le k\le90$ and $\rho=j/20$ for $0\le j\le20$. It gives 824 exclusions out of 1,890 controls compared with 483 by the earlier radial version. The actual prices are all higher. The counts measure the tests on this grid only.

**A uniform cubic threshold with arbitrary dependence.** Write $z_*$ for the word-radius mark above. Without imposing a finite support, common spectrum, commutation table or pointwise bound on the perturbations, suppose
$$
 b(C)^2\ge .9765,\qquad E_\nu\|z-z_*\|^2\le10^{-6}.
$$
If $L\le.94$ then $\beta_3>17/20$. Thus some marked homogeneous cubic P has $|EP|>.85E|P|$. In the absence of such a cubic,
$$
 L-.94>u^2/5000 .
$$
This applies to all radii, splits and orientations consistent with the two stated moment bounds.

Indeed if $\beta_3\le17/20$ take $H=G_2/3+(17/20)^2 G_3+11G_4/5+13G_5/3$ to majorize $B^2$ by $z^THz$. The [exact check](certify.py) gives
$$
 \|H^{1/2}z_*\|<.701,\quad \sqrt{\operatorname{tr}H}<2.3,
 \quad \|G_0^{1/2}z_*\|>.0657,\quad \sqrt{\operatorname{tr}G_0}<.41 .
$$
Choose a maximizer T for C and let $D_B=E(1-r)BB'$. Put $B_* = .701$ and $e=2.3\|z-z_*\|$, so $B\le B_*+e$. Expanding this upper bound on both sites, Cauchy gives $E(1-r)e\le\sqrt{1-b(C)^2}\|e\|_2$ and independence gives $E(1-r)ee'\le\|e\|_2^2$. Consequently
$$
 D_B\le(B_*\sqrt{1-b(C)^2}+\|e\|_2)^2
 <(.701\cdot.1533+.0023)^2.
$$
Also $\|E f_0\|>.0657-.00041$ by the triangle inequality. Substitution in (6) proves the stated strict margin. The $d=.04$ control satisfies both hypotheses. This strengthens the previous fifth-degree conclusion, even allowing the fifth-degree bias to be one.

**A law with zero biases and no antipodal pair.** Keep the same d and covariance. In the nine coordinate planes
$$
 (0,1),(1,2),(0,2),(3,4),(5,6),(7,8),(9,10),(11,13),(12,14)
$$
use regular heptagons at angles $\pi/28+2\pi k/7$, $0\le k<7$. The numbers in parentheses index edges starting at zero. Each pair anticommutes, so every unit combination is still an involution and gives the same admissible spectrum. Use total mass $v_0$ per first-three plane and $2v_i$ on each remaining plane $(i,j)$. Every coordinate plane has covariance one half its orthogonal projector by summing second harmonics, recovering C exactly. There are no axis points, hence no antipodes between distinct planes. Each heptagon has no antipodal pair internally either. Every odd polynomial of degrees one, three or five on a circle involves only nonzero frequencies of absolute value at most five, so all these marked moments vanish by summing seventh roots of unity. At $d=.04$ even this mutually singular law and its reflection have the zero-bias lower bound above .94780. Total variation would lose the improvement.

## 5. Scope and replay

[certify.py](certify.py) checks 320 instances of the triangular formula, the nine planes and their covariance weights, and writes the exact price controls using rational arithmetic in $\mathbb Q(\sqrt2)$ and integer square-root bounds. Columns ending in lower and upper enclose the indicated algebraic quantity by rational endpoints. The L columns refer to sufficient lower bounds excluding the reserves of (6), and L_actual to the fully summed iid cost. [audit.py](audit.py) independently checks all rows via binary symplectic incidence and fresh enclosures.

The independent audit also constructs the generating coefficients **directly in ambient monomials** for the signed spectra in [audit.log](audit.log). For $T=\operatorname{diag}(w)/r$ it scales $K_n$ by $n!r^n$, using the two-term recurrence obtained by differentiating the generating function. Integer symmetric elimination checks positivity and nullities on 668 parity blocks, rejecting any negative pivot, nonzero row at a zero pivot, or nonexact division. A one-axis eigenvalue of $11/10$ despite small squared trace gives a negative diagonal at degree seven. The five-axis identity fails already at degree two. These are finite controls on the all-degree written proof. The results beyond degree five concern kernel positivity. The explicit Finster price bounds only need the existing scalar certificate through degree five.

Run here with assertions enabled, Python with SymPy, and the Lean environment of 150.
~~~sh
sh replay.sh
~~~
[Harmonic.lean](Harmonic.lean) verifies seven scalar steps with the [printed dependencies](lean.log). The all-degree decomposition, operator nullspaces, duality and measure arguments are written proofs. The population consequence also uses the independently certified scalar comparison of 150. The Pauli edge identification uses the established signed matrix lift. The new comparison on the marked sphere requires the declared geometric observables. No new Obelisk primitive is needed.
