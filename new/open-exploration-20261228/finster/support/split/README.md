# 17 · Collective contact rigidity at the ten and sixteen point laws

[Frame and plane dictionary](../../structure/planes/README.md) · [26-ray theorem](../../structure/probes/README.md) · [W insertion bounds](../../structure/higher/README.md) · [Exact computations](check.py) · [Rank and curvature data](contacts.csv) · [Replay](check.log) · [Lean](Contact.lean) · [Axioms](lean.log)

At $\kappa=7/172$ both W and D are **strict local minima modulo unitary conjugation**, including arbitrary mass redistribution, different radii, different traces, splitting either eigenvalue pair, and replacing each atom by an arbitrary cloud. Here local means the normalized points lie close to the indicated support. We also allow weakly small admixtures anywhere on the balanced spectra. This does not establish a global minimum. A proof for a neighborhood of the support cannot exclude an unrelated configuration.

The mechanism uses shared variables across **all** contacts. Each contact tests a two-dimensional compression on which two perturbations must cancel. On either graph these linear tests leave exactly thirty directions. Fifteen are changes of basis. Five are translations and ten involve genuine spectral splitting. A smooth lower bound has strictly positive second variation on the last fifteen, including after optimizing the masses. This avoids differentiating individual roots a second time. The estimates below give quadratic growth at the crossing. At D’s local threshold the translation coefficient vanishes and a fourth-order term suffices.

### Precise statements

Write $X=4x$ for a trace-one operator x. Use normalized trace $\tau=\operatorname{tr}/4$, and $r$ for the four root moduli of $XY$ with uniform multiplicity. Our units are
$$
 \lambda=\frac{4\kappa}{1+4\kappa},\qquad
 C(X,Y)=(1-\lambda)E r^2-(1-2\lambda)(E r)^2
 = (1-\lambda)\operatorname{Var}r+\lambda(E r)^2 .
$$
The integrated cost is $64(S+\kappa T)/(1+4\kappa)$. Use the five Clifford generators of the two-pair lift. In $\mathbb R^5$ use the vectors $v_i=\pm\sqrt2 e_j$ for W, or the even parity signs divided by $\sqrt2$ for D. Take equal weights on $X_i=I+\Gamma(v_i)$. Write $a=|v_i|^2$, $q=a-1$, and join pairs with $|v_i-v_j|=2$. Put $e=k/N$ for the ordered edge probability, including diagonal draws in the denominator.

| Law | N | a | degree k | cost $C_*$ | proven strict local interval in $\lambda$ |
|---|---:|---:|---:|---:|---|
| W | 10 | 2 | 8 | $4/5+\lambda$ | $[0,3/5)$ |
| D | 16 | $5/2$ | 10 | $5/8+9\lambda/4$ | $[0,(2+\sqrt{10})/18]$ |

**Theorem 1.** In the respective interval there is a $\delta>0$ such that a probability law of positive-trace admissible x with mean trace one, whose normalized shapes $4x/\operatorname{tr}x$ lie within $\delta$ of this finite support, costs at least $C_*$. Equality requires the stated law up to one unitary. The result holds with no a priori bounds on the masses or trace factors. At and above the W upper endpoint there are strictly improving nearby configurations. Above the D upper endpoint there are strictly improving nearby configurations. The D endpoint is included via the fourth-order analysis in §6.

**Theorem 2.** For $5/36\le\lambda\le1/7$ (physical $5/124\le\kappa\le1/24$), D's cross cost against any balanced shape $Y=I+\sqrt b V$, $b\ge1$, V a traceless Hermitian involution, is at least $C_D$, with equality exactly on D. This includes any relative orientation. The analogous W result here follows from [Report 08](../../structure/higher/README.md). [Report 16](../codes/README.md) gives a stronger sharp interval for D by a different argument. Section 5 provides an independent low-degree check for the band around the crossing. At the crossing $\lambda=7/50$, the local conclusion of Theorem 1 persists for weakly small perturbations if every remote shape is balanced. A remote unbalanced shape that breaks the insertion test must lie in a compact region separated from both the balanced shapes and the reference support. We give a size bound below.

## 1. The one-sided derivative on a contact graph

Near these points set $g(X)=\sqrt{\det X}$ and $L(X,Y)=\tau((XY)^2)$. For a pair, $D_{XY}=g(X)g(Y)$ is the squared geometric mean of r. Always $C\ge\lambda D_{XY}$ by AM–GM. Along an edge all four roots equal q at the base. Uniformly near such a pair,
$$
 (E r)^2-D_{XY}=(1+o(1))\operatorname{Var}r,\quad
 E r^2-D_{XY}=(2+o(1))\operatorname{Var}r,\quad
 C-\lambda D_{XY}=(1+o(1))\operatorname{Var}r .
$$
Indeed expand $\log(r/E r)$ about one in each slot. The remainder is bounded by a constant times the largest absolute relative deviation times the mean squared relative deviation. These statements include equal moduli by continuity.

Let $X_i$ vary by $hR_i+o(h)$ with $h\downarrow0$, $R_i$ traceless Hermitian. On $i\sim j$ put
$$
 n=(v_i-v_j)/2,\quad P=(I-\Gamma(n))/2,\quad
 A_{ij}=P(R_i+q X_j^{-1}R_j X_j^{-1})P\big|_{\mathrm{ran}P}.
$$
We use ordinary trace on this two-plane. Write $z$ for an eigenvalue of the product. The pencil $X_i-zX_j^{-1}$ at $z=q$ is $2I+2\Gamma(n)$, with complementary block $4I$. Also $PX_j^{-1}P=0$ and $P(X_j^{-1})^2P=P/q$ since $X_j^{-1}=(\Gamma(v_j)-I)/q$ and $n\cdot v_j=-1$. At $z=q+\sqrt h\,y$ the Schur complement on P is
$$
 h\left(A_{ij}-\frac{y^2}{4q} I_2+o(1)\right).
$$
All four scaled roots therefore tend as a multiset to $\pm\sqrt{4q\,\rho}$ for the two eigenvalues $\rho$ of $A_{ij}$. Indeed after dividing the determinant by $h^2$ we have a quartic converging on bounded sets to a degree-four polynomial with nonzero leading term. Coefficient and multiset continuity include repeated and zero roots. Real parts give the leading changes of the moduli, in opposite pairs. Hence the edge excess $C-\lambda D_{XY}$ is
$$
 2qh\operatorname{tr}(A_{ij})_++o(h)
$$
where the trace sums the positive eigenvalues. The reverse orientation gives a unitarily equivalent compression by swapping the two factors, or one can average both directed tests.

At a nonedge off the diagonal, W gives $-I$, and D gives two distinct conjugate roots each with multiplicity two. The latter matrix obeys the quadratic from the Clifford relation and is diagonalizable. Thus all root shifts are $O(h)$ by conjugating to a diagonal matrix and applying the resolvent bound. Their excess is $O(h^2)$. Near any self pair the roots are positive real. To see reality, the product is self-adjoint in the Hermitian form given by the right factor. Its two base eigenspaces for $(1\pm\sqrt a)^2$ are definite with opposite signs in that form. A sequence of nonreal eigenvalues would have normalized null eigenvectors limiting to a null eigenvector in one of these definite spaces. Thus the self pair cost in a neighborhood is the smooth expression
$$
 (1-\lambda)L(X,Y)-(1-2\lambda)\tau(XY)^2.
$$

Decompose $R_i=\Gamma(u_i)+Z_i$ with $Z_i$ in the ten-dimensional bivector space spanned by $i\Gamma_j\Gamma_l$ for $j<l$. Write $r_i'=v_i\cdot u_i$, and $\bar r'$ for its uniform mean. Then $g'(X_i)=2r_i'$ along this path. The self excess $C(X_i,X_i)-\lambda g(X_i)^2$ is $4a$ with derivative $8r_i'$, by the smooth formula (the bivector has zero trace against any polynomial in $X_i$). Also
$$
 \operatorname{tr}A_{ij}=-(v_i-v_j)\cdot(u_i-u_j),\qquad
 E_{\rm edge}\operatorname{tr}A_{ij}=-4\bar r'/a .
$$
Indeed with $J=\Gamma((v_i+v_j)/(2\sqrt q))$ the compression equals $P(R_i+J R_j J)P$. J is a unitary interchanging P and its complement, proving also the reversal claim. The neighbors have mean $(1-2/a)v_i$ by symmetry and edge length.

Let $p_i=1/N+h w_i+o(h)$ with $\sum w_i=0$. Put
$$
 \alpha=2\lambda q+4/N,\quad \beta=4\lambda q+16/N,\qquad
 \theta=\frac{a\alpha}{4qe}.
$$
The total derivative is
$$
 2\alpha\bar r'+2qe E_{\rm edge}\operatorname{tr}(A_{ij})_+
 = 2qe E_{\rm edge}\left[\operatorname{tr}(A_{ij})_+-\theta\operatorname{tr}A_{ij}\right].
$$
For the stated open upper ranges $0<\theta<1$. The derivative vanishes exactly if **every** $A_{ij}=0$. It bounds a positive multiple of the norm of the linear contact map $\mathcal A(R)=(A_{ij})_{i\sim j}$. The argument holds along any sequence with convergent scaled displacements, a fact used below.

## 2. The full null space and the exact rank certificate

The following perturbations span the kernel on both graphs.

1. Simultaneous unitary conjugation has dimension fifteen since the Clifford generators span the vector space generated by the support differences and generate the full matrix algebra.
2. The common translation $R_i=\Gamma(d)$ has dimension five. The two scalar compressions are opposite.
3. For any Hermitian bivector B use
   $$
     R_i=qB-X_i B X_i.
   $$
   These are traceless bivectors by Clifford multiplication. They solve the compression equation since $PX_i=qPX_j^{-1}$ and $X_iP=qX_j^{-1}P$. With $U_i=\Gamma(v_i)/\sqrt a$, their component commuting with $U_i$ is $-2X_i B_{\parallel i}$, where $B_{\parallel i}=(B+U_i B U_i)/2$. Its vanishing on every vertex would imply $B=0$. In fact the mean of $\|B_{\parallel i}\|^2$ equals $3\|B\|^2/5$ in normalized trace norm $\|B\|^2=\tau(B^2)$, by isotropy and the count of three commuting coordinate generators per basis bivector. Rotations by conjugation have zero commuting component, and the vector and bivector grades are orthogonal. A translation cannot be a rotation since the mean of a conjugation tangent is zero. This proves independence and shows why testing balanced spectra alone misses ten null directions.

For completeness the linear map has these certified ranks.

| Law | undirected edges | vector rank | bivector rank | total rank | rank on any one vertex |
|---|---:|---:|---:|---:|---:|
| W | 40 | 35 | 85 | 120 | 15 |
| D | 80 | 65 | 145 | 210 | 15 |

The last two total ranks are $15N-30$. The [exact checker](check.py) forms the entire compressed 4-by-4 matrix for each edge, keeping all sixteen complex entries as rows. Its columns are the fifteen Hermitian basis directions on each vertex. Entries belong to $\mathbb Z[i,\sqrt2,1/6]$. The map to $\mathbb F_{10009}$ sends $i\mapsto3303$, $\sqrt2\mapsto4419$. Both equations and primality are checked. Elimination finds the indicated number of pivots, so the corresponding minors cannot vanish in characteristic zero. Complex column independence implies real independence. The thirty explicit solutions give the matching upper bound. For the separate ranks there are ten vector rotations and five bivector rotations, as seen by commutation with bivector and vector generators respectively. The use of modular reduction is solely for the finite rank calculation.

## 3. A smooth lower bound and exact second variations

Keep the exact smooth cost on self pairs. Use $\lambda D_{XY}$ on all other pairs, adding on edges only
$$
 \tfrac12\theta(L-D_{XY}).
$$
This is a valid **smooth** lower bound near the tuple because $L\le E r^2$, $0<\theta<1$ and the two uniform expansions in §1 apply. It agrees at the base. Its first derivative vanishes on the probability simplex and trace hyperplanes. Indeed $(L-D_{XY})'/2=2q\operatorname{tr}A_{ij}$ by direct differentiation. For the bivector terms the trace of products with one perturbation reduces to a vector or scalar since $X_iX_jX_i$ is scalar plus vector. For vector terms use $L=2(1+v_i\cdot v_j)^2-(|v_i|^2-1)(|v_j|^2-1)$. The averaged derivative cancels by the definition of $\theta$. The lower bound is invariant under simultaneous conjugation, so its Hessian annihilates the entire orbit tangent, including cross terms.

We evaluate the coefficient of $h^2$ on the remaining null directions and arbitrary weight velocities. The B part has no mixed term with d or with w. For weights all first variations involving B alone vanish on each individual pair. For d the even sign changes of coordinates distinguish single indices from all unordered pairs. They also kill cross terms between distinct pairs, and even permutations act transitively on pairs. These signed rotations preserve either graph and are implemented by [unitaries](../../structure/planes/README.md). Thus only one basis bivector needs to be tested.

**Translations and weights.** Use the exact vector formulas on $v_i+hd$. Put $r_i'=v_i\cdot d$. The baseline is $\lambda(\sum p_i(|v_i+hd|^2-1))^2$, and the self excess is $4\sum p_i^2|v_i+hd|^2$. On each edge $(L-D_{XY})/2$ has second coefficient $(r_i'-r_j')^2$, with mean $4|d|^2/5$ by edge isotropy. Adding gives
$$
 \alpha(1+a/(5q))|d|^2+\beta\sum_i w_i r_i'+4a\sum_i w_i^2
 =
 4a\sum_i(w_i+\beta r_i'/(8a))^2+T|d|^2
$$
where $T=\alpha(1+a/(5q))-N\beta^2/80$ uses $\sum_i(r_i')^2=Na|d|^2/5$. In particular $T_W=2(3+15\lambda-25\lambda^2)/25$ and $T_D=2(1+12\lambda-54\lambda^2)/15$.

**Split directions.** Here are the exact trace computations for $B=i\Gamma_1\Gamma_2$ of norm one. Set $R_i=qB-X_i B X_i$, $v_i^{(2)}=-q\tau((X_i^{-1}R_i)^2)$, the second coefficient of $g(X_i+hR_i)$ since $\tau(X_i^{-1}R_i)=0$. Define
$$
 L_{ij}^{(2)}=\tau((R_iX_j+X_iR_j)^2+2X_iX_j R_iR_j),\quad
 m_i=2(1+a)\tau(R_i^2).
$$
Let $V$ be the mean of $v_i^{(2)}$, $S_0$ the mean of $L_{ii}^{(2)}-m_i$, $S_1$ the mean of $-L_{ii}^{(2)}+2m_i-2qv_i^{(2)}$, and H the edge mean of $(L_{ij}^{(2)}-q(v_i^{(2)}+v_j^{(2)}))/2$. Direct multiplication in $\mathbb Q(i,\sqrt2)$ in [check.py](check.py) visits every directed edge and gives

| law | V | $S_0$ | $S_1$ | H |
|---|---:|---:|---:|---:|
| W | $-4/5$ | 208 | $-768/5$ | 0 |
| D | 0 | 276 | $-192$ | 0 |

Thus the coefficient on B is $U\|B\|^2$ with $U=2\lambda q V+(S_0+\lambda S_1)/N+e\theta H$. At $\lambda=7/50$ the two exact pairs $(T,U)$ are $(461/1250,11516/625)$ and $(2027/9375,1557/100)$. Both stay positive throughout the stated intervals. The coefficients use the parameter B in the displayed null direction and are not eigenvalues in the metric on tuples.

## 4. From atoms to arbitrary measures

First work with normalized shapes. Write $z=(p-\mathbf1/N,Y-X)$ for a nearby tuple including its weights. Write $\Pi$ for orthogonal projection onto the unitary orbit tangent using the sum of squared trace norms. Write $\Delta$ for integrated cost minus $C_*$. There are constants $c,K>0$ such that on small tuples
$$
 \Delta + K\|\Pi z\|^2\ \ge\ c(\|z\|^2+\|\mathcal A z\|).
 \tag{1}
$$
Here $\mathcal A$ ignores weight components. To prove this, first use only $\|z\|^2$ on the right. Any sequence with $z\to0$ and bounded above quotient by $\|z\|^2$ has unit limiting directions along subsequences in $\ker\mathcal A$ by the first derivative. The coefficient of the smooth lower bound with a positive orbit penalty has a strictly positive minimum on that compact unit kernel by §3. This proves the quadratic estimate by contradiction. For the linear term, at each edge the difference between the true cost and the smooth bound is at least a positive constant times
$$
 |L-D_{XY}|
$$
by §1 and $0<\theta<1$, but trace alone need not see all compressed matrices. We therefore supply a separate estimate controlling the full compression.

Let $\delta=\|z\|$ and consider an edge with perturbed shapes $Y_i,Y_j$. The four roots have shifts $\zeta_\ell$ from q. We claim that
$$
 \|A_{ij}(Y-X)\|\le C_1\bigl(\delta^2+\operatorname{Var}r+
                    |L-D_{XY}|\bigr).
 \tag{2}
$$
If false along a sequence, put $s=\|A_{ij}(Y-X)\|$ so $\delta^2=o(s)$ and pass to a limit of $A_{ij}/s$ of norm one. In the Schur argument at $q+\sqrt s\,y$, the compressed first-order term is exactly $A_{ij}$, while the other perturbation errors are $O(\delta^2+\delta\sqrt s)+o(s)=o(s)$ on bounded y. Thus $\operatorname{Var}r/s$ tends to $2q$ times the sum of the positive eigenvalues of the limiting compression. Also $(L-D_{XY})/s$ tends to $4q$ times its trace by smoothness. Both cannot be zero for a nonzero Hermitian compression. This proves (2). The edge difference controls $\operatorname{Var}r$ as well by the strict slack $1-\theta$. All edge weights stay bounded below and other differences are nonnegative. The smooth lower bound itself differs from $C_*$ by $O(\delta^2)$. Combining (2) with the quadratic estimate proves (1), decreasing c as necessary.

For a small cloud around each vertex, let $p_i$ be its mass and take **one independent sample per vertex** according to the conditional laws. We may assume all masses close to $1/N$. Indeed if the widths tend to zero but masses stay away from uniform, compactness of the simplex and continuity give a limiting cost $\lambda q^2+4a\sum_i p_i^2>C_*$. Apply a common conjugation minimizing the sum of squared distances of the conditional means to the labeled base tuple. Their mean displacement then has zero tangent projection by stationarity. This alignment keeps all clouds small since the original tuple was close.

Write $V_{\rm cloud}$ for the sum of variances of the samples in trace norm. Now $E\|\Pi z\|^2\le V_{\rm cloud}$. The expectation of the atomic cost differs from the cloud cost by at most $C_2 V_{\rm cloud}$. Only equal-label terms differ, and the self pair function has bounded second derivatives. Taylor expansion about the two conditional means cancels the constant and linear terms. Finally,
$$
 V_{\rm cloud}\le C_3\delta_0 E\|\mathcal A z\|
$$
when every cloud diameter is at most $\delta_0$. Indeed replace sample i alone by an independent copy. The one-vertex map is injective by the last column of the rank certificate. Thus the distance between the two samples is bounded by a constant times the sum of the norms of the two contact images. Multiply by the diameter, average and sum over i. Taking sufficiently small diameters absorbs both errors in (1), giving a strictly positive quadratic lower bound in the aligned tuple distance unless the cloud law is exactly the labeled base. No independence within a pair of equal labels has been silently assumed in this step.

For arbitrary positive traces $t=\operatorname{tr}x$ reweight the normalized shape law by $t^2/M$ where $M=E t^2\ge1$. The original integrated cost is $M^2$ times the new one. If $M=\infty$ one cluster has infinite weighted mass and its self pairs have cost bounded away from zero in normalized units, giving infinite cost by nonnegativity. For finite M equality requires $t=1$ almost surely. This proves Theorem 1's positive assertion away from the D endpoint.

**Endpoint tests.** On W the uniform radius change $a=2-t$, $0<t<1$, gives change $(6/5-2\lambda)t+(\lambda-4/5)t^2$, negative at and above $3/5$. For D choose $d\ne0$, $r_i'=v_i\cdot d$, $w_i=-\beta r_i'/(8a)$ and use the actual vectors
$$
 v_i(h)=v_i+hd+h^2r_i'd/(2q),\qquad p_i(h)=1/N+h w_i .
$$
The signed edge excess $(L-D_{XY})/2$ now vanishes through second order since the added acceleration contributes $-(r_i'-r_j')^2$. The actual balanced edge excess is its positive part. The other distinct D pairs remain strictly inside the zero-excess region. Consequently the gap from the smooth lower bound is $o(h^2)$ and the true second coefficient is $T_D|d|^2$. This is negative above the claimed endpoint. All weights and radii are admissible for sufficiently small h.

## 5. The entire balanced insertion problem for D on a band

Only here use $Q=\sqrt{(3/2)(b-1)}$ and $z=\sqrt{(5/2)b}$. Write the D directions as $d_i=v_i/\sqrt a$ and set $V=\Gamma(v)+Z$ with $Z$ bivector, $h_0=\|Z\|^2=1-|v|^2$. As in [Report 08](../../structure/higher/README.md), $\Gamma(d_i)$ and V decompose into two blocks with half-anticommutator c on each. Put $y=zc$, $f(y)=[(1+y)^2-Q^2]_+$ and $l=\max(Q,|1+y|)$. The product has half trace $1+y$ and determinant $Q^2$ on that block. Including zero and repeated roots, the pair cost is
$$
 \lambda Q^2+E_{\rm block}f(y)+(1-2\lambda)\operatorname{Var}_{\rm block} l .
$$
Thus it suffices to bound the mean of f by $A=5/8+\lambda(9/4-Q^2)$ from below. The first and third moments of y vanish. They are normalized traces of odd powers of a matrix linear in $d_i$, and sign products of odd degree at most three vanish on D. The same applies to $m_i=E_{\rm block}y=z d_i\cdot v$. With $V_0=z^2/5=(3+2Q^2)/6$,
$$
 E y^2=V_0(1+2h_0),\qquad E m_i^2=V_0(1-h_0).
$$
Indeed the squared norm of the half-anticommutator with $\Gamma_j$ counts precisely the squared coefficients in the commuting subspace. Each vector basis element commutes with one generator and each bivector with three.

For $Q\le1$, discarding clipping gives $Ef\ge3/2-2Q^2/3>A$. For $Q\ge13/5$, $A<0$ even at $\lambda=5/36$. In between let
$$
 F=(4-Q)V_0-\tfrac94(Q-1),\qquad G(M)=\frac{(M+3/2)^2}{M+Q+1}.
$$
For $y\le M$, $M\ge0$,
$$
 G(M) f(y)\ge (y+3/2)^2(y+1-Q).
$$
This is immediate below $Q-1$, and above that point the ratio $(y+Q+1)/(y+3/2)^2$ decreases strictly. The expected polynomial equals $(4-Q)E y^2-9(Q-1)/4$ by the odd moments.

* For $Q=3/2+t$, $0\le t\le11/10$, use $M=5/2+9t/8\ge z$ since $M^2-z^2=t(120-77t)/192$. The lower bound is $Ef\ge F/G(M)$. At the hardest value $\lambda=5/36$,
  $$
   F-A G(M)=\frac{t(1344+10243t-1122t^2-2454t^3)}{576(17t+40)} .
  $$
  The bracket is positive by $t\le11/10$. At zero equality requires $h_0=0$ and $y\in\{-3/2,1/2,5/2\}$ by strictness of the ratio. Since $Ef=5/8>0$, the value $5/2$ occurs, forcing $V=\Gamma(d_i)$ for some i.
* For $Q=3/2-t$, $0<t\le1/2$, use $B=5/2-9t/10\ge z$ since $B^2-z^2=t(150-257t)/300$. Set $M=5/2-3t/2$. If every $m_i\le M$, apply the bound once to y with cap B and twice to m with cap M. Convexity gives $Ef(y)\ge Ef(m)$. The terms in $h_0$ cancel, so $Ef(y)\ge3F/(G(B)+2G(M))$. At the hardest value $\lambda=1/7$,
  $$
   F-A(G(B)+2G(M))/3=
   \frac{t(1440+85118t-41355t^2-15600t^3+7256t^4)}
        {1680(2-t)(50-19t)}>0 .
  $$
  Otherwise some $m_i>M$. Its ten neighbors have mean $m_i/5$, so Jensen and nonnegativity give $Ef\ge(f(M)+10 f(M/5))/16$. Both values are on the positive branch. The difference from A at $1/7$ is $t(930-779t)/2240>0$.

This proves the balanced assertion for D. For W the present band is strictly inside the interval of [Report 08](../../structure/higher/README.md). Equality at an interior multiplier requires equality at both endpoints. The lower test has only the W contacts and the additional upper-radius possibility whose size strictly exceeds W, leaving just W. A trace-t atom inserted while restoring mean trace by a common rescaling has half derivative $t^2(g_{\rm cross}-C_*)+(t-1)^2 C_*$, directly from the mixture formula.

### Excluding escape and small remote admixtures

For a general normalized shape $Y=I+\Gamma(u)+Z$, put $b=|u|^2+\|Z\|^2$. Use $C\ge\lambda E r^2$ for $0<\lambda\le1/2$, and bound $E r^2$ by the convex combination of $L$ and $\tau(XY)^2$ with weights $1/5,4/5$. Both are lower bounds by the triangle inequality and Cauchy. Against either reference law the average L is
$$
 1+a+(1-3a/5)|u|^2+(1+a/5)\|Z\|^2
$$
by the same commuting counts. The average squared trace is $1+a|u|^2/5$. Hence
$$
 g_{\rm cross}(Y)\ge\lambda(1+a/5)(1+b/5).
$$
An improving insertion at $7/50$ requires $b<5(C_*/(\lambda(1+a/5))-1)$, namely $930/49$ for W and $365/21$ for D. The bound is coercive uniformly for laws close to the reference with bounded support near the reference points, since the quadratic coefficients vary continuously. The single-vertex compression test also gives strict insertion locally for arbitrary split probes. Indeed vary just one point in the fixed-mass tuple. The strictly positive linear derivative off zero from §1 and injectivity in §2 transfer to the cross cost because the diagonal smooth pair has the same derivative as twice its single argument derivative. Compactness of the unit directions makes this strict in a punctured neighborhood.

Now take normalized shape laws tending weakly to either reference, with all shapes outside fixed small support balls balanced. Normalize the near and remote sublaws separately. The near laws converge weakly to the reference, satisfy Theorem 1, and have bounded support. Their cross cost against every remote balanced shape is at least $C_*+\eta$ for some uniform $\eta>0$ for all sufficiently late laws. This follows from the coercive estimate at infinity and compactness, continuity and strict insertion on the remaining closed set of remote shapes. For remote mass $\epsilon$ the total cost exceeds the reference by at least $2\epsilon(1-\epsilon)\eta-\epsilon^2 C_*$ using nonnegativity, which is positive for small nonzero $\epsilon$. This is a weak neighborhood statement for **normalized shape laws**. For varying positive traces the relevant neighborhood is for the $t^2$-reweighted law, with the same factor $M^2$ as above when finite. The compact size bound, strict local insertion and strict balanced insertion separate the unresolved one-atom region from the balanced set. They do not address all remote split probes.

## 6. Closing the D endpoint via moving contact stresses

At $\lambda_*=(2+\sqrt{10})/18$, the quadratic translation coefficient is zero after adjusting the masses. We prove strict local minimality even at this endpoint. This section uses a five-parameter family of actual configurations preserving every edge, and a separate estimate in directions transverse to the family.

### A family of exact contacts and its fourth-order price

For $s=h d$ with $|d|=1$ and h small, put $z_i=d\cdot v_i$ and
$$
 r_i=\sqrt q\sqrt{1+h^2}+h z_i,\qquad
 u_i=v_i+\left[(\sqrt{1+h^2}-1)z_i+\sqrt q\,h\right]d .
$$
These depend smoothly on s through zero, and a direct multiplication gives $r_i r_j-u_i\cdot u_j=q-v_i\cdot v_j$. In particular $|u_i|^2=1+r_i^2=:a_i$, all $r_i>0$, and $1+u_i\cdot u_j=r_i r_j$ on edges. This is the ordinary Lorentz boost on the auxiliary coordinates $(\sqrt q,v_i)$. It is just a parameterization. The other distinct pairs remain strictly inside the zero-excess region. Thus on $Y_i(s)=I+\Gamma(u_i)$ the whole price is
$$
 4\sum_i a_i p_i^2+\lambda_*\left(\sum_i (a_i-1)p_i\right)^2 .
$$
The minimizing weights $p(s)$ of sum one are smooth and strictly positive by positive definiteness and uniform weights at zero. Let $H=\sum 1/a_i$ and $U=\sum a_i$. Inverting the diagonal matrix plus rank one above and summing its inverse entries gives the reciprocal minimum
$$
 1/F(s)=\frac{H(4+\lambda_* U)-\lambda_* N^2}
 {4(4+\lambda_*(U-2N+H))}.
$$
Write $m=E z_i^4\ge(E z_i^2)^2=1/4$. The first and third moments vanish. Expanding each reciprocal at $a=5/2$ gives
$$
 U=40+32h^2,\qquad
 H=32/5-256h^2/125+32(135-44m)h^4/3125+O(h^5).
$$
In $C_*[H(4+\lambda_* U)-\lambda_* N^2]-4(4+\lambda_*(U-2N+H))$ the constant and quadratic terms vanish. The fourth coefficient is
$$
 \frac{944}{375}-\frac{32\sqrt{10}}{125}
 -\frac{4928+1408\sqrt{10}}{1125}\,m
 \ \le\ -64(2\sqrt{10}-5)/225 <0.
$$
The remainder is uniform by compactness of d and the positive denominators. It follows that $F(s)\ge C_*+c|s|^4$ near zero for some $c>0$.

### Why no transverse motion can undo the fourth-order gain

Use the shape tangent space $T_s$ of the boosted family and all simultaneous conjugates, at $Y(s)$. It has dimension twenty near zero by the independent five translation and fifteen orbit velocities at zero. Work with labels fixed, using orthogonal projection $\Pi_s$ onto this space in the shapes alone. We need a comparison whose first derivative is zero transverse to $T_s$ for **each** nearby s.

Use the smooth lower bound of §3 with one coefficient $\theta_{ij}(s)$ per undirected edge, near its value $\theta$ at zero. These are coefficients of $(L-D_{XY})/2$ on that edge. The bound touches at $(p(s),Y(s))$ and has zero derivative in the weights there by optimality. Its shape derivatives there are all vector-grade, as above, regardless of the coefficients. The vector-grade part of $T_s$ has dimension fifteen (boost derivatives and rotations within the original five-space). The other five tangents are bivector-grade, from the remaining unitary rotations. At zero the gradients of the edge terms on vector velocities have rank 65 by the vector column of the rank calculation, since there the compressed matrices are scalar and the gradient is a nonzero multiple of their trace. They annihilate the fifteen vector tangents. Projecting onto the 65-dimensional vector normal space therefore still gives full rank, and a fixed choice of 65 independent gradients remains sufficient for small s. Here the weights multiplying an edge are positive. By solving this linear system we can cancel the vector normal gradient with smooth changes of coefficients tending to zero. This uses an ordinary smooth local basis of the normal space, obtained by projecting an initial basis. All coefficients stay strictly between zero and one. Call the resulting smooth minorant $B_s$, holding these coefficients fixed when differentiating the tuple. Its derivative at the boosted tuple depends only on $\Pi_s z$.

The estimate for general nearby displacement z, including mass changes of sum zero from $p(s)$, is now
$$
 C_{\rm total}-F(s)-dB_s(z)+K\|\Pi_s z\|^2
 \ge c(\|z\|^2+\|\mathcal A_s z\|) .
 \tag{3}
$$
Here $\mathcal A_s$ is the moving linear compression at each edge, formed using $P$ for $Y_i(s)-r_i r_jY_j(s)^{-1}$ and $r_i r_j$ instead of q. To justify uniformity, this pencil at contact equals $(1+r_i/r_j)(I+\Gamma(n))$ with $n=(u_i-(r_i/r_j)u_j)/(1+r_i/r_j)$ unit and $n\cdot u_j=-1$. Consequently $P Y_j^{-1}P=0$ and $P Y_j^{-2}P=P/r_j^2$. The Schur complement proof of (2) is unchanged except the $y^2$ coefficient has magnitude $1/(2(1+r_i/r_j)r_j^2)$ since the complementary block is $2(1+r_i/r_j)I$, hence the coefficient is bounded above and below away from zero. More explicitly, to test uniformity as $s\to0$, take any sequence for which the compression norm dominates the squared displacement and the two quantities in (2). After scaling, the pencil and smooth trace derivatives tend to the same limits used in (2). The errors divided by the compression norm tend to zero, giving the identical contradiction. The one-vertex injectivity is uniform by continuity and full rank at zero.

For the quadratic part of (3) suppose a sequence with $s\to0$ and $z\to0$ could violate a sufficiently small positive lower coefficient. The smooth Taylor expansion and the edge excess bounds force each $\operatorname{Var}r+|L-D_{XY}|=O(\|z\|^2)$ on that sequence. The uniform estimate (2) puts every limiting unit direction in $\ker\mathcal A_0$. The second coefficient of $B_0$ plus the tangent penalty is strictly positive there. Indeed §3 gives a sum of the weight square and the positive split term when $T=0$, and the new projection also sees translations. Compactness yields a contradiction, proving the uniform quadratic bound. The linear term now follows by the same absorption as in §4. This argument uses only the limit at the reference, so it requires no rank assumption on the full moving compression map beyond the stated single-vertex and vector-normal ranks.

For clouds, align the conditional means to the nearest boosted tuple with arbitrary simultaneous conjugation. Such a local nearest point exists in the interior for small clouds. The map from boost parameters and local unitary orbit coordinates is a smooth immersion at zero by the independent tangents, so a small closed coordinate ball has boundary separated from the reference. After undoing the unitary the mean shape displacement is perpendicular to $T_s$. The derivative in (3) therefore vanishes in expectation, and the expectation of the tangent penalty is bounded by K times the total variance. Apply the same independent sampling and diameter absorption as in §4, with uniform constants. The resulting cost is at least $F(s)$ with equality only on the fitted atomic tuple. Its fourth-order bound forces $s=0$ for equality with D. This proves strict local minimality at $\lambda_*$ for arbitrary nearby shapes and all traces and weights as in Theorem 1.

### Replay and scope

Run `python3 -B check.py` in this directory with NumPy and SymPy, then `lean -j1 Contact.lean` with Lean and Mathlib 4.36. The former computes exact compression ranks and curvature, writes [contacts.csv](contacts.csv), factors the insertion remainders and verifies the fourth-order coefficient. Intermediate products in the modular matrix computation fit signed 64-bit integers (at most four contracted factors of size below 10009 per matrix term, with reductions between products). The latter proves scalar implications including the cubic comparison, cancellation, coefficients, signs and W inward test. The matrix perturbation, measure and compactness arguments are written proofs. The native frame identification remains the one checked in [Report 07](../../structure/planes/README.md). The objective, admissible class and cost of the measures are supplied. No dynamical selection rule follows from the contact graph.
