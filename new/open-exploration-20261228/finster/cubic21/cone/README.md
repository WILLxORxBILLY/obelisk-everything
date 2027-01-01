# 131 · A common cubic and inverse test on the full marked ellipsoid

[Inverse conditions, 114](../../partners/cavity/README.md) · [Moment geometry, 128](../moment/README.md) · [Global lower polynomial, 129](../iid/README.md) · [Sparse laws, 127](../round/README.md) · [Finite tests, 132](../stop/README.md)

**Theorem.** A first strict defeat must pass the angular dispersion bound of 129 on a whole ellipsoid of perturbations of each inverse column. We can eliminate that ellipsoid exactly. The resulting constraint is **linear on the unlisted partners**, uses a sharp cubic reading, and can be tested in the 41/44-shape reduction without paying a separate atom per reading. It remains strict on a zero inverse diagonal. The proof uses the actual independently resampled price at every point of the ellipsoid.

## 1. Turning a cubic into a collection of linear readings

Use the compact K from 72 and coordinates of [129](../iid/README.md). Denote one shape by z, its angular unit by U and put $\omega=1-(\tau z)^2$. All Euclidean norms on the traceless real 15-space use $\tau=\operatorname{tr}/4$. Choose **any** three-dimensional linear space P in that space, put $D=\|(1-\Pi_P)U\|^2$ and define
$$
 L(z)=\sqrt{119/12}\,\omega\,\|f_2(x)\|D.
$$
For any linear or vector probe g use $g(v)=\int g\,dv$ for a law v, without normalizing. Form a vector of linear features
$$
 F_0(z)=\omega\left(1/\sqrt{1000}, f_0(x), f_1(x)\otimes U,
       (1-31D) f_2(x)/\sqrt{93}\right).
$$
Choose any orthonormal coordinate system of the four-dimensional radial factor $f_3$. In each component j put $c_j=f_{3,j}(x)$. Take either of the following two additions to the squared feature bound for that component.

* Use the full harmonic tensor $F_j(z)=\omega c_j\,\mathcal H_3(U)$, whose inner product on unit vectors is $m^3-3m/17$. Explicitly subtract the three insertions of $U\otimes I$ divided by 17 from $U^{\otimes3}$. Alternatively project to the splitting feature $\omega c_j\sqrt{17/56}(\delta(U)-6U/17)$ by 128. These two charges are nested.
* To keep the **sharp population constraint** of 122, use $F_j(v)_+$ for a scalar linear reading
$$
 F_j(z)=\sqrt{17/14}\,\omega\big[(a-3/17)c_j\,e\cdot U-b|c_j|\big].
$$
Here e is any unit vector and $(a,b)=(3/4,1/4)$ or $(3s^2,2s^3)$ with $1/2\le s\le1$.

For the second option, the affine functions $as'-b$ support the lower convex envelope of the scalar cube on $[-1,1]$. Weight by $\omega|c_j|$ and reflect the auxiliary angular vector when $c_j<0$. The excess in 122 above the harmonic trace term is exactly the supremum of $F_j(v)_+^2$ over these choices. Indeed after dividing by the new mass, the optimal e points along the reflected mean and the best affine reading equals the convex envelope at its length. This is a sharp scalar consequence of the common population. It does not require the reflected spectrum to be a legal comparison matrix.

Write $\mathcal F(v)$ for the stack, with positive parts taken only on the designated scalar readings. The proof in 129, keeping the completed square instead of dropping it, gives for **all nonzero nonnegative v**
$$
 \boxed{\qquad I(v)> \|\mathcal F(v)\|^2-L(v)^2.\qquad} \tag{1}
$$
All spectral splits and dependences within one shape are permitted. A signed v is not asserted to satisfy (1).

For any coefficient vector $\theta$ with $\|\theta\|\le1$, nonnegative on the designated scalar slots, define the **linear** observable
$$
 h(z)=L(z)-\theta\cdot F(z),\qquad \beta=1-\|\theta\|^2,
$$
where F uses raw readings before clipping. Then
$$
 I(v)\le0\quad\Longrightarrow\quad h(v)>\sqrt{\beta}\sqrt{-I(v)}. \tag{2}
$$
This follows by Cauchy in the direct sum with one additional coordinate. Conversely taking the supremum in that Cauchy expression recovers the norm in (1) with $-I(v)$ added under its square root. The same family works for a global minimizing law of nonpositive price, including any additional equality law. One specialization takes $\theta$ supported only on the constant coordinate. Another takes just a single cubic component with coefficient one. They impose different linear inequalities and can be used together.

## 2. Exact elimination of all marked mass perturbations

Take any smallest strictly defeating list. Use **unscaled compact K** throughout. By [91](../../population/correspondence/README.md), it is invertible, positive definite on zero-sum vectors, and every proper principal block is PSD. Every block omitting at least two sites is positive definite by the two-extension argument in [115](../../partners/exchange/README.md). Write $R=-K^{-1}$. For any nonzero $g\ge0$ let $\rho=Rg$ with any positive rescaling absorbed in g. This is a nonnegative measure with $I(\rho)=-g^\top Rg$. If g is supported on a single site this includes the possible zero diagonal. Other columns and mixtures use the **same** R.

Choose a marked block B omitting at least two sites, and let $X=K_{BB}$. Write
$$
 w_0=X^{-1}g_B,\qquad \Delta=g^\top Rg+g_B^\top X^{-1}g_B .
$$
For perturbations w supported on B,
$$
 I(\rho+w)=-\Delta+(w-w_0)^\top X(w-w_0).
$$
When $\Delta>0$ and the unmarked mass is nonzero, the **whole closed ellipsoid** on which this expression is nonpositive consists of nonnegative measures. To see it, the interior is connected and cannot meet a coordinate hyperplane by proper PSD. The original measure lies inside or on the boundary. In the boundary case $g^\top Rg=0$ forces a single column with zero inverse diagonal. With $\Delta>0$ that column's own site is marked. Adding a small positive weight there gives a strictly positive interior point. Take closures. Thus even the apparently signed variations inside this exact ellipsoid are legitimate.

Apply (2) throughout. The maximum of
$\sqrt{\beta}\sqrt{\Delta-u^\top Xu}-h_B^\top u$
on the ball is $\sqrt{\Delta(\beta+h_B^\top X^{-1}h_B)}$ by Cauchy after adjoining the last coordinate. It is attained, also at $\beta=0$. Compactness and strictness in (2) now give
$$
 \boxed{
 \sum_{j\notin B}\rho_j\big(h_j-h_B^\top X^{-1}K_{Bj}\big)
 >
 \sqrt{\Delta\,(\beta+h_B^\top X^{-1}h_B)} .} \tag{3}
$$
Here we used $K\rho=-g$ to eliminate even the marked masses. This is the exact elimination of (2) on this ellipsoid. For practical closed tests weakening $>$ to $\ge$ is safe. It is **not** obtained by asserting that the inverse coupling is iid.

For the column of [114](../../partners/cavity/README.md) take the first 15 pivots A and the next one i, $B=A\cup\{i\}$, $g=a e_i$, $\rho_i=b$ and $r^2=1/(X^{-1})_{ii}$. Then
$$
 \Delta=ab+a^2/r^2.
$$
The one-site tilt in [120](../../closure20/extend/README.md) used $ab+a^2/K_{ii}$. The full gain is at least as large, and strictly larger if the i row meets A nontrivially. The extra term $h_B^\top X^{-1}h_B$ in (3) comes from optimizing the probe and the price together. Writing $v_j$ for the relative residual lengths and $W=\sum_T\rho_jv_j$ of 114, at least one partner must satisfy
$$
 \frac{h_j-h_B^\top X^{-1}K_{Bj}}{v_j}>
 \frac{\sqrt{\Delta(\beta+h_B^\top X^{-1}h_B)}}{W}.
$$
These constraints are simultaneous before compression. Report 132 shows how to retain the simultaneous statement in expectation after compression.

## 3. An exact check on the whole inverse

For every h above,
$$
 Rh\ge0,\qquad h^\top R h>\beta .
$$
Indeed each column of R is nonzero and nonnegative of nonpositive price, hence $Rh>0$ entrywise by (2). To prove the second inequality use the minimizing probability p on the list with $Kp=-s\mathbf1$, $s>0$. All vectors of mass one and nonpositive price form the ellipsoid $p+u$ with zero-sum u and $u^\top K u\le s$. The same boundary argument shows nonnegativity. In the positive metric on the zero-sum space the dual squared length of h is $h^\top (pp^\top/s-R)h$ by [103](../../matching/inverse/README.md). Maximizing as above gives $h^\top p>\sqrt{s(\beta+h^\top (pp^\top/s-R)h)}$. Square and cancel. Thus the entire family is tested on the same inverse, and conversely this last inequality together with positive $h^\top p$ suffices for (2) on the negative cone.

A geometric consequence is that **every** one of these ellipsoid laws must put normalized squared angular distance greater than $1/110$ outside any chosen three-space. This goes beyond a test on the minimizing weights. In particular it tests all mixtures of the inverse columns, and their allowed mass redistributions, even when the cost approaches zero. It does not control the contribution of all angular dimensions above three.

[Scalar checks](Cone.lean) · [Dependencies](lean.log) · [Exact calibration](check.py) · [Independent reconstruction](replay.py) · [Data](columns.csv). The calibration uses the raised-target tables of 114 only to check the ellipsoid and its geometry. The physical inequality (1) is always at the original crossing.
