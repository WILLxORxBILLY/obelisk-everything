---
title: Joint port compatibility in the critical quartic
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-quartic-certificate.md
  - engine/coherent_bridge/critical_quartic_completion.py
  - engine/coherent_bridge/critical_quartic_smt.py
---

# Joint port compatibility in the critical quartic

At $\eta=2\sqrt2$ use the [nine filters and moment normalization](critical-quartic-certificate.md). Write $\kappa=11/2700$. The unrestricted sign is open. The input revisions are tagged `critical-witness-source-0f477db521ee` and `critical-quartic-progress-227cf2ece0b8`.

## The joint domain

Use both $[S_{i+j}+S_{i+j+1}]_{i,j=0}^9\succeq0$ and $[S_{i+j}-S_{i+j+1}]_{i,j=0}^9\succeq0$, $S(|P|^2)=I_2$, $Y=S(y|P|^2)$ with $\Im Y_{12}=0$, $Y_{11}\le Y_{22}$, and $1/2\le s\le2/3$. All Gram blocks use these same moments. With the unit vector $q$ representing $g$ in the nine filters and $w=Vq$, the identities are
$$
 l=Cq,\quad m=Bq,\quad p=Al-Cm=U^*X_9w,\quad n=C^*l-Bm=V^*X_9w .
$$
Thus $\|p\|\le\sqrt s$ since $U^*$ and $X_9$ are contractions. The old maximization in $k$ attains $k=p$ inside its closed norm bound, including at equality. The [joint executable](../../engine/coherent_bridge/critical_quartic_smt.py) forms $l,m,p,n$ as polynomial expressions in the common moments and tests
$$
 \mathcal P=\|p\|^2-\|n\|^2+\Re(l^*p-m^*n)/3+\kappa D>0 .
$$
It uses no outer vector search. Exact Gram factorizations of the two pencils include singular matrices.

## A directional exclusion

Let $x=\|l\|$, $s=q^*Bq$, and $t=\|m\|^2/s$. Then $s\le t\le1$. The common Gram representation gives $C^*C=V^*UU^*V\preceq B$. In particular
$$
 \|C(m-tq)\|^2\le M_3-M_2^2/s,\qquad M_j=q^*B^jq .
$$
Here $t=M_2/s$ minimizes the scalar projection error in the $B$ seminorm. Put $p_0=-C(m-tq)$ and $n_0=-Bm$. Then $p=p_0+(A-tI)l$ and $n=n_0+C^*l$. All four operators $A,B,C,A-tI$ are contractions, and $\|p_0\|,\|Bm\|\le1$. Hence
$$
 \|p\|^2\le M_3-M_2^2/s+2x+x^2,\qquad
 -\|n\|^2\le-M_4+2x .
$$
Also $\Re(l^*p-m^*n)=l^*Al-2\Re(l^*Cm)+M_3\le M_3+x^2+2x$. The scalar inequality $(4/3)\lambda^3-\lambda^4\le(4/9)\lambda^2$ follows by completing the square. Combining yields
$$
 \boxed{\mathcal P\le s t(4/9-t)+\tfrac{14}3 x+\tfrac43 x^2+\kappa D.}
$$
Since $s,t\ge1/2$ and $D\le37/18$, $x\le1/1000$ gives $\mathcal P\le-51419/60750000$. This bound uses the whole overlap interval, allows singular $B$, and adds a direction-specific exclusion to the established $\|C\|_{\rm op}\le1/26$ bound.

## Eliminating the positive marginal

Let $y_i$ be the normalized positions with negative-port mass $b_i>0$ and let $z_i=u_i^*v_i$. Keep $\sum b_i=1$, $\sum z_i=0$, $\sum y_i z_i$ real nonpositive, and $1/2\le\sum b_i|c(hy_i)|^2\le2/3$. The smallest possible positive-port mass on each of these axes is $a_i^0=|z_i|^2/b_i$. The remaining positive mass is an arbitrary nonnegative measure of total mass $r=1-\sum a_i^0\ge0$. Indeed choose $v_i=\sqrt{b_i}$ and $u_i=\bar z_i/\sqrt{b_i}$ and place the remaining norm on perpendicular axes, including at occupied levels. Locations with $b_i=0$ carry only remaining positive mass. This parametrization enforces port orthogonality before optimizing.

Let $f(y)$ be the column of conjugate filter values and $T_y=f(y)f(y)^*$. Then $B=\sum b_i T_{y_i}$, $C=\sum z_i T_{y_i}$ and $A_0=\sum a_i^0 T_{y_i}$. Put $p_0=A_0l-Cm$ for this paragraph. For a unit residual mass at $y$ let $d_u(y)=(W_{11}+W_{22}-2\Re W_{12})(hy)/2$. Write $D_0$ for the defect integral on the initial axes. For $r>0$ write the remaining mass as $r\nu$, $\nu$ a probability measure. Only $p$ and $D$ vary, affinely in $\nu$. Convexity of the squared norm gives
$$
 \sup_\nu\mathcal P=\max_{|y|\le1}\left[
 \mathcal P_0+2r\Re((p_0+l/6)^*T_yl)
 +r^2\|T_yl\|^2+\kappa r d_u(y)\right] .
$$
Here $\mathcal P_0$ uses $p_0,D_0$ with $n,m,l$ fixed. Equality is attained by putting all remaining mass at the maximizing location. For $r=0$ the expression is constant. This calculation maximizes the **sufficient quartic itself**, with its transfer allowance included.

Multiplying the bracket by $-|P(y)|^4$ gives a real polynomial of degree at most 36, denoted by $H_{b,z}(y)$. **The exact missing joint inequality is $H_{b,z}\ge0$ on $[-1,1]$ for every admissible negative measure and coherence list above with at most twenty occupied negative locations.** The moment realization theorem reduces any violating moment list to dimension at most twenty before this maximization. Conversely a negative polynomial value constructs a finite feasible symbol by the axis construction, including a possible extra axis. Thus this obstruction is equivalent to the original joint quartic question. A positive quartic value would still require a separate evaluation of the physical witness.

## Exact checks and reproduction

The [completion checker](../../engine/coherent_bridge/critical_quartic_completion.py) builds this polynomial over the rationals and isolates all real roots on the closed interval. It also tests entire common coherence-amplitude intervals by exact degree-six Bernstein coefficients. For the [four occupied locations](../../engine/coherent_bridge/certificates/critical_joint_four.json) $(-1,-1/4,1/2,1)$ with $b_i=1/4$, it certifies **all** $z_i=t z_i^0$, $0\le t\le1$, and all positive-port completions, where
$$
 z^0=(13/100,1/25,-2/25,-9/100)+i\sqrt2(1/50,-1/25,1/50,0).
$$
Here $A,C,l$ change together and the remaining positive mass can occupy any levels. To reproduce, run
```sh
python engine/coherent_bridge/critical_quartic_completion.py engine/coherent_bridge/certificates/critical_joint_four.json --scale-coherences
python engine/coherent_bridge/critical_quartic_smt.py --restrict-cross --export-only --export critical-joint.smt2
```
The first command requires python-flint and SymPy, the second z3-solver. At $t=1$ the polynomial evaluation was checked against a direct rational level-kernel contraction at $y=-1,1/7,1$. The joint moment objective also reproduces $-29812/1476225$ on the previous three-level regression symbol. The new cuts leave both overlap endpoints in the decision problem.

## A negative marginal with every compatible positive port

There is also a sufficient joint test depending only on the negative-port distribution $\beta$. Put $g_y=c(hy)f(y)$, $m=\int g_y\,d\beta$ and
$$
 \Sigma=\int(g_y-m)(g_y-m)^*\,d\beta(y).
$$
These formulas give exactly the previous $m=Bq$ and $l=\sum_i z_i g_{y_i}$. Port orthogonality centers the latter sum for free. Since $\sum|z_i|^2/b_i\le1$, Cauchy–Schwarz against any test vector gives $ll^*\preceq\Sigma$. This uses the same negative marginal and the same realizable cross measure. In particular $\|l\|^2\le\sqrt{\operatorname{Tr}\Sigma^2}$. The scalar majorization $\lambda^2(\lambda+1/3)\le(8\lambda+4)/9$ on $[-1,1]$ has difference $(1-\lambda)(\lambda+2/3)^2$. Applied to the contraction $X_9$ and $w$, it bounds the joint expression above by
$$
 \mathcal P\le\tfrac89\big(\sqrt{\operatorname{Tr}\Sigma^2}-\|m\|^2+s/2\big)+407/48600 .
$$
Thus a negative right side certifies all compatible $A,C,l$, even with positive mass on new spectral levels.

For the same four locations $(-1,-1/4,1/2,1)$ take masses $(1/20,11/25,9/20,3/50)$. In fact every negative marginal $(1-e)\beta+e\nu$ with $0\le e\le1/10000$ and $\nu$ any probability distribution on $[-1,1]$ passes this test. Since $\|g_y\|\le1$, mixing changes $s$ by at most $e$, $m$ by at most $2e$, $\|m\|^2$ by at most $4e$, and $\Sigma$ in Hilbert–Schmidt norm by at most $2e+4e$. The last bound uses $\Sigma=\int g_y g_y^*\,d\beta-mm^*$. Consequently the parenthesis can increase by at most $21e/2$. For the reference masses the checker verifies in rationals that
$$
 t=\|m\|^2-s/2-(9/8)(407/48600)-21/20000>0,\qquad t^2>\operatorname{Tr}\Sigma^2 .
$$
The trace on the right is the double sum of $b_i b_j|(g_i-m)^*(g_j-m)|^2$. Run the completion checker with [these masses](../../engine/coherent_bridge/certificates/critical_joint_marginal.json) and `--all-coherences`. This is a certificate on an explicit joint region. The sign for arbitrary negative marginals and coherence lists in the polynomial obstruction above remains unresolved.

With z3-solver 5.4.1 the exported joint query with the cuts has SHA-256 `68a8618f51fc6adac49eb4077eac2c0d2d0b12fa4a28a15175f457c8b9a6aa33`. Generating this query does not require running a satisfiability search.
