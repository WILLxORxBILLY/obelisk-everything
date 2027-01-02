# 183 · A split transfer through the moving contact and all 222 rays

[Previous split proof 179](../../coherence27/ports/README.md) · [Six stars 175](../../coherence27/balanced/README.md) · [Continuous comparison 82](../../survivors/union/README.md) · [Common spinor 36](../../boundary/lift/README.md) · [Certificate](ledger.csv) · [Second reader](verify.py) · [Lean](Transfer.lean)

## 1. Transfer theorem

Use the mean trace and independent draws of 179, working on its probability of trace-four shapes tilted by squared positive trace. Write
$$
 X=I+RU+Z,\qquad 1.4\le R\le1.6,\qquad
 0\le p\le .1,\quad 0\le q\le p/250.
$$
U is the traceless Hermitian sign involution. Z is block diagonal on its two eigenspaces, with eigenvalues $\pm p$ on the positive plane and $\pm q$ on the negative plane. Assume
$$
 E[Z\mid U,R,p,q]=0.
$$
For instance one may give the two opposite internal splits equal conditional probabilities. No rotational uniformity, choice of handedness, finite support, sign fairness or independent assignment of plane, split sizes and radius within a draw is needed. The split cone is a restriction, particularly on the negative block.

Use partner variables $Y,T,U',Z',p',q'$. Set $\tau=\operatorname{tr}/4,\ m=\tau(UU')$ and $z$ equal to the squared wedge of the corresponding unit simple bivectors in [07](../../structure/planes/README.md). Write
$$
 V=\tau(Z^2)=(p^2+q^2)/2,\quad v=V+V',\quad r^2=1+\sqrt{\det X},\quad t^2=1+\sqrt{\det Y},
$$
$$
 H(R,T,m)=(1+RTm)^2-(R^2-1)(T^2-1),\quad g=(r^2-1)(t^2-1).
$$
The effective radius r is taken positive. Write C for the normalized independent pair price at $7/172$ of 179, and $\bar C$ for its conditional expectation given both sets of plane and spectral marks. Then, on the **entire** angular domain,
$$
 \boxed{\bar C\ge .14g+\left[(1+v/4)H(r,t,m)+.99r^2t^2 z+\beta v\right]_+ .} \tag{1}
$$
Here $\beta=.001$ everywhere, improvable to $.03$ for $m\ge-.6$ and $.18$ for $m\ge-.1$. Thus $\bar C\ge .14g+[H(r,t,m)+.98r^2t^2z]_+$ since $v<.0102$. This latter estimate is strict for $v>0$ if the argument of the positive part is nonnegative.

**Crossing consequences.** Each of the following alternative conditions proves the target $S+(7/172)T\ge47/2752$ with equality only at W or D.

1. All orientations lie in the **222 signed directions** of 175 in a common basis. All six stars, all weights, both parities, nonorthogonal directions and mixed spectral marks are allowed. Equality consists exactly of the same 18 laws as in 175.
2. Arbitrary, even continuous, nonorthogonal planes obey [82 §1](../../survivors/union/README.md) in the **effective** marks. Given $r,t,|m|,z$, the conditional probability of positive m is at most $5/8$ for $.2<|m|<.9$ and at least $3/8$ for $.6<|m|<1$. Indeed the proof of 82 uses just the weaker coefficient .96 in place of .98. Its radial reserve applies.
3. Both effective squared radii are in $[2,5/2]$ almost surely. For almost every pair with $v>0$, either $z=0$ or both $H(r,t,m\pm\sqrt z)\le0$. There is **no polarization test** here. By [16](../../support/codes/README.md) the balanced pair cost at effective radii is exactly $.14g+[H(r,t,m)]_+$ in the first case and $.14g$ in the second. Unsplit pairs already have their true balanced cost. Apply 36 to the effective population. This includes split supports meeting an entire continuous family of balanced partners, even with unrestricted angles within a common star.

In case 2 equality excludes splitting even on a diffuse population. At every split-bearing mark the effective same-point hinge is $4r^2>0$. By continuity each support mark therefore has an open neighborhood of positive probability of partners where (1) pays strictly more than the .96 comparison. Integrate on both draws. Thus equality requires zero split almost surely, when the original 82 equality theorem applies directly.

## 2. The product invariant

Put $W=R^2-1$, $\delta=(R-1)p+(R+1)q$. Let M and Q be the mean and mean squared modulus of the four roots of $XY$. By [79 §3](../../realization/competitors/README.md) and [82 §3](../../survivors/union/README.md),
$$
 C=.5Q-.36(2M^2-Q),\qquad Q\ge\tau(XYXY),\qquad
 2M^2-Q\le(W+pq)(W'+p'q')+\delta\delta'.
$$
The determinant floor $.14g$ is immediate by AM–GM and variance positivity. The zero-split contribution of the trace bound is
$$
 F(R,T)+R^2T^2 z,\qquad F(R,T)=.14 WW'+H(R,T,m).
$$

Independence and the conditional zero means delete every term containing a single Z or a single $Z'$. For the quadratic terms, $Y_0=I+TU'$ has diagonal blocks $(1\pm Tm)I_2+T N_\pm$ in U coordinates, where $N_\pm$ are traceless with square $zI_2$ by [07](../../structure/planes/README.md). The squared Frobenius norm of its off-diagonal block is $2T^2(1-m^2-z)$. In $\tau(ZY_0 ZY_0)$ the linear terms in $N_\pm$ vanish by block-scalar squares. Bound the quadratic terms by trace Cauchy and the cross term by $pq$ times half the squared off-diagonal norm. This gives
$$
 \tau(ZY_0 ZY_0)\ge V[(1+Tm)^2-T^2 z]-2T m q^2-pqT^2(1-m^2).
$$
In the half trace, the loss from $T m q^2$ is at most $\rho^2 (1+T)^2 V/2$ for $\rho=1/250$, by $q^2\le 2\rho^2 V$. Finally $|\tau(ZZ'ZZ')|\le\tau(Z^2 Z'^2)\le2VV'$ by operator norm. Use $2\delta\delta'\le (T/R)\delta^2+(R/T)\delta'^2$ and $pq\le2\rho V$. The result is
$$
 \bar C\ge F(R,T)+.99r^2t^2 z
 +\sum_{\rm orders} V\left[A(R,T,m)-\rho^2(1+T)^2/2\right]
 -(1+1.44\rho^2)VV',
$$
where
$$
 A=\tfrac12(1+Tm)^2-\rho T^2(1-m^2)-.72\rho(T^2-1)
 -.36(T/R)(R-1+\rho(R+1))^2 .
$$
Indeed $R^2T^2-(VT^2+V'R^2)/2\ge.99R^2T^2$. Here and below the two orders are added, not averaged.

## 3. Paying for the radius shift

Set $K=(R-1)/(R+1)$ and $D=\partial_{R^2}F=T^2m^2+Tm/R-.86(T^2-1)$. The key three polynomial checks are
$$
 A+K D-H(R,T,m)/4\ >\ \beta+.006. \tag{2}
$$
Multiply by $R(R+1)$ to obtain multidegree at most $(4,2,2)$. On the square $[1.4,1.6]^2$ crossed with $[-1,-.6],[-.6,1],[-.1,1]$ respectively use the stated three values of $\beta$. All 135 tensor Bernstein coefficients of the strict differences are positive. The minimum per chart is recorded in [check.log](check.log).

For $V>0$ put $b=(R^2-r^2)/V$. It differs from K by less than .0004. Indeed with $s=(p/(1+R))^2,\ u=(q/(R-1))^2$, we have
$$
 b=\frac{2W(s+u-su)}{(p^2+q^2)(1+\sqrt{(1-s)(1-u)})}.
$$
This is at least $K/(1+\rho^2)$ and at most $2(K+6\rho^2)/1.999$ since $1-s-u>.999^2$. Thus $b<.24$, $V<.0051$, $R^2-r^2<.0012$, $r>1.39$. At $V=0$ take $b=K$.

Along the straight segment in squared radii between effective and raw marks, each squared coordinate stays above 1.93. Each partial derivative of H has magnitude at most 2.72 and $|D|<2.5$ by $T/R<1.16$. D differs from its raw value by at most $.0012+1.16\cdot.0012/1.93<.002$ using the derivatives of $T/R$. Consequently $F(R,T)-F(r,t)$ differs from $\sum V K D$ by at most $(.0004\cdot2.5+.24\cdot.002)v$. In replacing $H(R,T,m)$ by $H(r,t,m)$ in (2), the extra cost is bounded by $2.72\cdot2\cdot.0012v/4$. The total error coefficient, including the unabsorbed terms in §2, is at most
$$
 .0004\cdot2.5+.24\cdot.002+2.72\cdot2\cdot.0012/4
 +2.6^2\rho^2/2+(1+1.44\rho^2)\cdot.0051/2<.006 .
$$
Together with the determinant floor this proves (1).

## 4. The six stars

On each projected pair use exactly the signed matching of [175 §2](../../coherence27/balanced/README.md). If $z=0$ the projected cosine equals m and (1) dominates the projected price. For all other pairs, the projected cosine c has the following law.

| Pair | m | z | c with weights out of six |
|---|---:|---:|---|
| disjoint axes | 0 | 1 | $1,-1,0$ with $1,1,4$ |
| axis missing the star center and corner in that star | 0 | $3/5$ | $\pm1/\sqrt5$ with $3,3$ |
| two corners, odd residual Hamming distance | $\pm1/5$ | $12/25$ | $m\pm2/5$ with $3,3$ |
| two corners, residual Hamming distance two | $\pm1/5$ | $16/25$ | $m+4/5,m-4/5,m$ with $1,1,4$ |

For example a signed residual swap contributes zero on equal sign products and $\pm2/5$ on different products. An odd distance gives one differing pair. At distance two the random matching gives two differing pairs with probability $2/3$, then their signs are independent. We use all twelve signed matchings.

On $[1.39,1.6]^2$ every row satisfies
$$
 H(r,t,m)+.98r^2t^2 z>\tfrac12+\mathbb E_{\rm transport}[H(r,t,c)]_+.
$$
For the positive irrational c use .448 and for the negative one use $-.447$, since throughout the bracket $[-.448,-.447]$ the hinge vanishes by direct substitution of bounds. For each subset of c values replace the selected terms by H and all others by zero. Their maximum is the sum of positive parts. The remaining 36 bidegree-two charts have all 324 Bernstein coefficients positive. Thus 175's projected price proof applies directly, including its equality argument, since nonzero wedge pays a strict reserve.

If equality occurs in any of the three applications and the projected law is W or D, a label carrying splitting of positive probability must interact with its own label with positive probability independently. There the active hinge is positive and $z=0$, so (1) pays strictly more. Therefore splitting vanishes. Restore constant physical trace one at equality by the usual homogeneity and Jensen argument.

[Generator](check.py) builds the rational ledger. [Independent reader](verify.py) evaluates every polynomial on an unisolvent grid, checks all 459 coefficients and bounds the perturbation constants with rational arithmetic. [Lean](Transfer.lean) verifies the wedge, clipping and mixed charge reductions. Run [verify.sh](verify.sh) for those checks and a missing-entry control. Discovery used numerical probes to choose the split cone and hinge multiplier, neither enters acceptance. At fixed dimension each chart costs constant work. Testing a supplied discrete n-site population by direct pair checks costs quadratic arithmetic work, separate from obtaining its joint spectral and conditional data. This is an analytical comparison of declared independent populations, without an enacted sampling rule.
