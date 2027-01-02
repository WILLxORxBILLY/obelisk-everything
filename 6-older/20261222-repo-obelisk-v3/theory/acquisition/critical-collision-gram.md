---
title: A mean-preserving collision comparison for the critical phase Gram
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-inward-loss.md
  - theory/acquisition/critical-anchored-gauge.md
  - engine/coherent_bridge/verify_critical_collision_gram.py
---

# A mean-preserving collision comparison for the critical phase Gram

At $\eta=2\sqrt2$, the saved degree-four Hermitian selector for the physical cap is PSD on **both complete two-level collision faces with arbitrary occupied energies**. For distinct normalized levels $y_1<y_2<y_3$ it is also PSD whenever $\min(y_2-y_1,y_3-y_2)\le10^{-9}$, uniformly over negative masses. The result applies to all phases of the zero-spare positive port in finite dimension. In the critical gauge and overlap domain $1/2\le s\le2/3$, the saved transfer and low-gauge theorem give $\mathcal P\le0$ on this region. The previous high-gauge interval, midpoint theorem, anchored theorem and collar retain their scopes.

The anchor's matrix certificate also extends to the whole $(-1,y,1)$ surface with $-1\le y\le1$, including middle energies beyond the physical overlap cut in the earlier anchored proof. On $0\le y\le1$ the same positive-factor reductions and rational charts certify the five leading minors with counts $(2,2,2,2,6)$. Reflection and conjugation cover $y<0$. This supplies the entire full-diameter boundary for the matrix problem itself.

The uniform $10^{-9}$ gap cutoff adds coverage for the matrix selector. In the physical overlap domain those triples were already covered by the older collision comparison. Indeed $g\ge99/100$ would force the extremes outside $[-49/50,49/50]$ and the middle into $[-\sqrt3/2,\sqrt3/2]$, giving two gaps greater than $1/10$. Thus at a gap of at most $10^{-9}$ one has $1-g^2>199/10000$, and moving the middle level to the nearer extreme falls inside the earlier $(1-g^2)/25000$ allowance. The new argument provides a uniform direct PSD conclusion at and inside both collision faces.

## The collision certificate

For the left collision take levels $(a,a,b)$ with $-1\le a\le b\le1$. Rotate the duplicate eigenspace to put $v$ along one axis, and use raw coordinates $v_0=(1,0,k)$, $u_0=(k,(1+k^2)Z,-1)$. The phase of the unoccupied negative axis can be changed independently at the collision. Thus the selector is diagonal in the monomials $1,Z,\ldots,Z^4$. Reflection and conjugation give the right collision from the left one, preserving the physical cap and inducing congruence on the homogeneous degree-four monomials.

The exact checker builds the physical cubic and the gauge cap with common positive denominator
$$
 (1+2(b-a)^2)^3\left[(9-4a^2+4a^4)(9-4b^2+4b^4)\right]^2.
$$
It matches the existing rational-energy selector under specialization. The resulting diagonal numerators are polynomials in $a,b,x=k^2$. The check cancels only exact positive factors and uses two mass charts, $x=1+j$ and $x=1/(1+j)$ with $j\ge0$. The ordered energy chart is
$$
 a=\frac{-1+r-t}{1+r+t},\qquad b=\frac{1+r-t}{1+r+t},\qquad r,t\ge0.
$$
It covers $a<b$ since $r=(a+1)/(b-a)$ and $t=(1-b)/(b-a)$. Composing and clearing denominators gives coefficient counts $(1328,1330,765,600,455)$ on each mass chart. All listed coefficients are positive. The missing corner constant of the first polynomial vanishes at $r=t=j=0$. Its linear $r,t$ coefficients and quadratic $j$ coefficient are positive. The other four have positive constants.

In the orthonormal phase basis, let $p$ be the negative mass aggregated at $a$, and let $h=2+a-b$. The raw substitution $Z=\sqrt p\,z$, followed by multiplying the raw polynomial by $p^7$, gives the normalized selector for $v=(\sqrt p,0,\sqrt{1-p})$. The checker compares the cleared polynomials coefficientwise against the denominators times the following lower bounds. Here $2p-1$ has modulus $j/(2+j)$ in either mass chart.
$$
 \boxed{\qquad \Lambda_0\ge\frac{h+(2p-1)^2}{125},\qquad
   \Lambda_i\ge\frac1{100}\quad (1\le i\le4).\qquad}
$$
These bounds extend to $a=b$ and $p\in\{0,1\}$ by continuity in the normalized frame. On the critical endpoint collision the constant mode vanishes exactly at $p=1/2$. Its two first derivatives for inward motions of the occupied endpoints each exceed $1/2000$ for every $p\in[0,1]$, by exact Sturm counts. At the balanced pair their common value is $556/54675$.

## The shared splitting scale

For an ordered left cluster write
$$
 \ell=y_2-y_1,\quad a=\lambda y_1+(1-\lambda)y_2,
 \quad b=y_3,\quad h=2+a-b,\quad q=\sqrt{\lambda(1-\lambda)}\,\ell .
$$
Here $p$ is the total left negative mass and $\lambda$ is its fraction at $y_1$. Use the real orthonormal vectors
$$
 L=(\sqrt\lambda,\sqrt{1-\lambda},0),\quad
 U=(-\sqrt{1-\lambda},\sqrt\lambda,0),\quad E=(0,0,1),
$$
$$
 v=\sqrt p,L+\sqrt{1-p}\,E,\quad
 e_0=\sqrt{1-p}\,L-\sqrt p,E,\quad e_1=U.
$$
Use the raw positive port $e_0+z e_1$. The same fixed ports at $(a,a,b)$ give the exact diagonal comparator above. Set $\delta_i=y_i-a$ for the two left levels and $\delta_3=0$. Then
$$
 \lambda\delta_1+(1-\lambda)\delta_2=0,\quad
 \lambda|\delta_1|+(1-\lambda)|\delta_2|=2q^2/\ell,\quad
 q^2\le \ell(a+1)\le\ell h.
$$
The last estimate uses $a+1\ge(1-\lambda)\ell$. At $\ell=0$ all formulas are taken in their exact collision form.

Write $G$ for the actual normalized selector and $B=G_{1:4,1:4}$ for its lower block. Define the coefficient norm of a polynomial in $z,\bar z$ as the sum of absolute coefficients. This norm bounds the operator norm of the corresponding matrix in the monomial basis. The split obeys
$$
 \|G-\operatorname{diag}(\Lambda)\|\le8000\ell,\qquad
 |G_{00}-\Lambda_0|\le4000q^2,
$$
$$
 |G_{01}|\le136q,\quad |G_{02}|\le608q^2,\quad
 |G_{03}|\le2944q^3,\quad G_{04}=0.
$$
In fact $G_{0j}=q^j V_j$ for $j=1,2,3$ with $V_j$ a bounded divided-difference expression. This factorization retains the dependence of the three entries on the same split. At $q=0$ the first row off the diagonal is exactly zero and $G_{00}=\Lambda_0$.

### Coefficient and remainder bounds

Let $Q=1+z\bar z$. In the normalized chart the unlifted physical form is a sum of paths with three and four vertices. Each kernel edge has six phase choices from the two raw port projectors, and $Q/3$ multiplies the shorter paths. Each vertex pairs two of the unit vectors $v,e_0,e_1$. The sum of their pointwise absolute products is at most one by Cauchy–Schwarz. The edge and overlap factors have modulus at most one. Their first derivative bounds are two per touched vertex, and there are at most two factors touching a vertex. Thus the change in the physical coefficient norm is at most $4\ell(216\cdot4+24\cdot3)$ before the outer $Q$ lift. These bounds use the actual fixed interval and its kernels.

For the cap use the one-vertex phase polynomials $m=-u^*Yv$, $\Gamma=\sum\sigma_0(y_i)\bar u_i v_i$, and $U_m=m\bar m$, with the raw $u=e_0+z e_1$. Also let $D_d=4sQ/3-\sum L(y_i)|u_i|^2$, $A_d=-8U_m/9+\Re(\bar m\Gamma)$ and $B_d=15Q^2-10QU_m+3U_m^2$. The unlifted cap is
$$
 Q^2D_d+B_d A_d/8+(Q-U_m)^3/20.
$$
Each coefficient norm of $m,\Gamma$ is at most two, and their changes have bounds $2\ell,16\ell$. The coefficient norms of $D_d,A_d,B_d$ have bounds $7,8,188$, and their changes have bounds $27\ell,44\ell,352\ell$. This follows by multiplying the one-vertex sums. The needed scalar bounds are $|L|,|\sigma_0|\le1$ and $|L'|\le4$, $|\sigma_0'|\le8$. For example $Q_y=9-4y^2+4y^4\ge8$, $|Q_y'|\le8$, $|Q_y''|\le40$, and the numerators of $L$ and $\sigma_0$ divided by nine have moduli at most $4/3$ and $8$. The same rational differentiation gives $|L''|\le50$, $|\sigma_0''|\le100$. Telescoping the cap products bounds its change by $1600\ell$. Multiplication of the physical and cap bounds by the outer $Q$, with the cap weighted by $2\kappa=22/2700$, gives the claimed $8000\ell$.

For the constant mode all vertex pairs use only $v,e_0$, which are both proportional to $L$ on the left. Each first variation in the levels averages to zero by the choice of $a$. Along the split segment the second derivative of a path has bound $100\ell$ times the sum of its vertex displacements. Indeed if $w_f$ is the sum of displacements touching factor $f$, then $|f'|\le2w_f$, $|f''|\le5w_f^2$, and $\sum_f w_f\le2\sum_i|\delta_i|$ over the vertices in that path. The product rule gives the displayed bound even if the same level appears at several distinct vertices. Put $d_w=2q^2/\ell$. Vertex summation bounds the physical second derivative by $100(8\cdot4+(4/3)\cdot3)\ell d_w$. For the cap at the constant mode, the second derivative bound is $800\ell d_w$. One way to check it is to bound $|D_d''|,|A_d''|,|B_d''|$ by $74,136,112$ times $\ell d_w$, and $|A_d'|,|B_d'|$ by $11d_w,32d_w$. These follow from $|m'|\le d_w$, $|\Gamma'|\le8d_w$, $m''=0$, and $d_w\le2\ell$. Altogether the second derivative is at most $4000\ell d_w$. Taylor's remainder halves this bound, giving $4000q^2$.

For the first row set $\bar z=0$ and mark each factor of $z$. Each mark places exactly one $e_1$ at one vertex, paired with either $v$ or $e_0$. The two left weights of this marked pair have opposite signs and equal modulus, at most $\sqrt{\lambda(1-\lambda)}$. Summing a marked vertex is exactly a divided difference times $q$. Different marks are summed in separate vertices, even when they later have the same level index. In a physical path each marked level derivative touches at most two factors. The mixed edge derivative in distinct arguments is bounded by four, so the bound after $j$ marks is $4^j$ per path. There are three choices on each edge when $\bar z=0$, so the physical coefficient bound is $(27+9/3)4^j q^j$. The cap is a product of one-vertex sums, and $8^j$ bounds the marked derivatives. Before marking its weighted sum of absolute path coefficients is at most $2\kappa(4\cdot7+188\cdot8/8+6^3/20)<2$. The outer $Q$ is one on this row. This proves the three bounds explicitly, and the unlifted holomorphic degree is at most three.

### Closing the split collar

If $\ell\le10^{-9}$, the lower block satisfies $B\succeq I/200$. The sum of squares of the three first-row bounds is at most $137^2 q^2$ in this range, since $q\le\ell/2$. The Schur complement therefore obeys
$$
 G_{00}-G_{0,1:4}B^{-1}G_{1:4,0}
 \ge \frac{(2p-1)^2}{125}+\frac h{125}
       -(4000+200\cdot137^2)q^2
 \ge\frac{(2p-1)^2}{125}+\frac h{250}.
$$
This proves PSD, with equality of the Schur bound allowed at the balanced critical collision. The right gap uses reflection and conjugation. All calculations preserve the endpoint phases, the projective phase at infinity by homogeneous coordinates, and the zero-mass limits. For any individual comparator, the simpler sufficient condition $8000\ell\le\min_i\Lambda_i$ also gives PSD and can allow more ingress.

## Exact obstructions to extending the same estimates

The full lower-block bound $B\succeq I/100$ does not extend away from the face. At $y=(-999/1000,-1/100,999/1000)$ and raw negative ratios $(1,2/3,21/20)$, the checker proves the full Gram is positive definite and $\det(B-I/100)<0$ in the left-cluster basis. On the feasible phase circle point $g/\sqrt V=3/4$, phase $-1/2$, it separately encloses $\mathcal P\approx-0.00936493107$, $F_9\approx-0.00989854177$, and $F\approx-0.00989854191$.

The linear comparator slack is also not the right scale throughout the interior. Take endpoint-anchored levels $(-1,y,1)$ and negative ratios $(1,b,1)$ with $b\downarrow0$. The upper row has its $j$th holomorphic coefficient of order $b^j$, because each of its $j$ marked vertices has one middle-direction factor paired with a vector that is $O(b)$ on the middle axis, or has an $O(b)$ middle-direction factor on an outer axis. The tail is diagonal and positive definite at $b=0$ for every fixed $y\in[-1,1]$. Exact coefficient extraction in the anchored checker gives the first Schur term
$$
 \frac{G_{00}-G_{0,1:4}B^{-1}G_{1:4,0}}{b^2}
 \longrightarrow
 \frac{278y^2(1-y^2)}{6075(2y^4+y^2+6)}.
$$
This leading coefficient is unchanged in the normalized left-cluster basis, because the Schur complement is the determinant ratio and at $b=0$ the two normalized frames agree up to a sign on the second axis. At $y=0$, the exact next coefficient follows from fraction-free expansion of the full determinant in $b$ and the nonzero tail determinant at $b=0$. Here $h=b^2/(1+b^2)$ and
$$
 \frac{G_{00}-G_{0,1:4}B^{-1}G_{1:4,0}}{h^2}
 \longrightarrow \frac{4281961}{328268700}.
$$
Consequently no positive uniform multiple of the collision comparator's linear $h$ bound can lower-bound the Schur margin up to this equality limit. The audited midpoint and high-gauge physical coverage of this limit is unchanged. The calculation concerns the stronger matrix selector and determines an actual cancellation within it.

Beyond the new region the sufficient-quartic sign is still open on the prior surviving zero-spare domain. The direct matrix route requires positivity of the actual block $B$ and, when it is invertible, its exact comparison
$$
 \Lambda_0+q^2\bigl(U_0-(V_1,qV_2,q^2V_3,0) B^{-1}
                             (V_1,qV_2,q^2V_3,0)^*\bigr)\ge0,
 \qquad U_0=(G_{00}-\Lambda_0)/q^2.
$$
For a singular PSD $B$, the off-diagonal column must be in its range and the inverse in the test is replaced by the pseudoinverse. At $q=0$, use the exact zero row and the collision constant, retaining the lower block itself. The $V_j$ and $U_0$ are divided differences of the same physical cap. Independent bounds on their magnitudes lose the cancellation above.

Numerical optimization of the raw quartic, relative quartic, and normalized Gram on the general spectral domain found no negative candidate. The checker replays the two exact-input physical search points at 192 bits and certifies $\mathcal P,F_9,F<0$ separately at each. These tests do not establish a uniform sign on the complement.

Replay using `.venv/bin/python engine/coherent_bridge/verify_critical_collision_gram.py`. Add `--full-anchor` to repeat the five full-anchor leading-minor checks. The previous inward-loss and anchored checkers are bound by SHA-256. The local checker has SHA-256 `e29b89ba352c9e08bbce2af12dc5a2ffe783d06537f1ebae18fcab62430e5883`. The collision, splitting, tangent, and physical-input replays passed, and the full-anchor loop passed independently with the five reported counts. No commit or tag was made.
