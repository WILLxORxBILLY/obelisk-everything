---
title: The Critical Witness Remainder and a Twenty-Dimensional Test
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/prescribed-witness-spectrum.md
  - engine/coherent_bridge/verify_critical_witness_remainder.py
  - engine/coherent_bridge/verify_critical_equality_scale.py
  - engine/coherent_bridge/certify_witness_coherences.py
---

# The critical witness remainder and a twenty-dimensional test

Throughout, $h=\sqrt2$, $a=1/3$, $K(x,y)=1/(1+i(x-y))$, $c(x)=(2+ix)/(3-x^2+2ix)$, $w=c(G)v$, $s=\|w\|^2$, and $F=w^*X^2(X+I/3)w$. Write $N=\|(Q-I/3)(Q-4I/3)e\|^2$ in the notation of the [spectral identity](prescribed-witness-spectrum.md). Then
$$
 N-\tfrac8{27}(\tfrac23-s)=-2F .
$$
All results below apply to arbitrary spacings and finite multiplicities. They prove the desired remainder inequality for $s\le1/2$, throughout a dimension-independent strip immediately below $s=2/3$, and in a uniform neighborhood of the balanced endpoint pair. They also give a sufficient finite test for the outstanding case. The finite test itself is open.

## The endpoint defect

Choose the irrelevant phase of $u$ so that $u^*Gv$ is real and nonpositive. Put $L=(v+u)/\sqrt2$, $R=(v-u)/\sqrt2$, and $p_j=(L_j,R_j)^T$ in a level basis. The $2$-by-$2$ positive matrix measure $M=\sum_j p_jp_j^*\delta_{x_j}$ has total mass $I_2$ and $\operatorname{Im}\int x\,dM_{12}=0$. The reference $M_0$ has effects $\operatorname{diag}(1,0)$ at $-h$ and $\operatorname{diag}(0,1)$ at $h$. Write $b=2-x^2$, $\omega=(1+2ih)/3$ and put
$$
 W(x)=\begin{pmatrix}
 |K(x,h)|^2-1/9 & b/[3(1-b+2ih)]\\
 b/[3(1-b-2ih)] & |K(x,-h)|^2-1/9
 \end{pmatrix},\qquad D=\sum_j p_j^*W(x_j)p_j .
$$
The diagonal entries are nonnegative and
$$
 \det W(x)=\frac{8b x^2}{81((1-b)^2+8)}.
$$
The only kernels are the left and right coordinate axes at the corresponding endpoints and the line through $(\omega,1)^T$ at zero. In particular $D\ge0$. If $D=0$, the off-diagonal entry of the total measure forces the mass at zero to vanish, and $M=M_0$.

### Explicit bin bounds

Write the same matrix in the normalized coordinate $y=x/\sqrt2$, and let $Q_c$ be the projection orthogonal to $e_c=(\omega,1)^T/\sqrt2$. On the right bin $1/2\le y\le1$,
$$
 W(y)\ \succeq\ \frac{1-y}{64}\,I+\operatorname{diag}\Bigl(\frac1{24},0\Bigr).
$$
The left bin is the conjugate swap of this bound. On the middle bin $|y|\le1/2$,
$$
 W(y)\ \succeq\ \frac{y^2}{64}\,I+\frac1{32}Q_c.
$$
Both differences are positive semidefinite, and the only zeros of their determinants on those bins are the known kernels $y=1$ and $y=0$. Consequently the right bin contributes at most $64D$ to $\int(1-y)\,d(\operatorname{Tr}M)$ and at most $24D$ to the left-port mass, while the middle bin contributes at most $64D$ to $\int y^2\,d(\operatorname{Tr}M)$ and at most $32D$ to the mass perpendicular to $e_c$.

On the whole normalized interval, $|c(y)|^2<1$, $|c'(y)|^2<4$ and $\operatorname{Tr}W(y)<9/10$. Let $B$ be the product of the nine Blaschke factors at $-1,0,1,\pm1/6,\pm1/2,\pm5/6$. Then $|B(y)|\le|y-1|/12$ on $[1/2,1]$ and $|B(y)|\le|y|/100$ on $[0,1/2]$. These comparisons do not move the certified gauge interval.

On the three-atom symbol with effects $H(1-t,0,z-t\omega/2)$, $H(t,t,t\omega)$ and $H(0,1-t,-z-t\omega/2)$, the same degree-two and degree-three path functional is
$$
 \operatorname{Re} F=-\frac{4}{59049}\Big(
 t^2(1215+2250t-1151t^2)+tz^2(7776-2520t)+11664z^4\Big).
$$
For $0\le t\le1$ and every real $z$ the polynomial in parentheses is nonnegative, so this path functional is nonpositive on that rectangle. Positivity of the three effects is a separate constraint.

At the middle kernel, the second-order defect along the chart $(a,b,c,k)$ equals
$$
 \frac2{27}\Big(2b^2+8c^2+8\big(k-\sqrt2\,b/4\big)^2\Big),
$$
and the endpoint diagonal mismatch $a$ contributes $1/4+(4/9)a^2$. The rational comparison $(1/9-11/2700)/4+(20/243)(3/4)^2$ equals $263/3600$. The checker is `verify_critical_equality_scale.py`.

### Exact first variation

The resolvent source is $T=-LR^*-RL^*$. Expanding $w^*X^k w$ gives a multilinear path integral with $k+1$ copies of $M$. In particular $F$ is a polynomial functional of degree at most four. For every normalized port measure $M$,
$$
 \left.\frac{d}{dt}F((1-t)M_0+tM)\right|_{t=0}=-D/9.                 \tag{1}
$$
Indeed realize the mixture by the orthonormal columns $\sqrt{1-t}(L_0,R_0)\oplus\sqrt t(L,R)$, where $L_0,R_0$ are the reference axes. In the [simultaneous perturbation formula](prescribed-witness-spectrum.md#simultaneous-perturbations-into-arbitrarily-many-levels) take $\epsilon^2=t/(1-t)$. Its matrix is $-W$. The reference has $\|Xw\|^2=(1/3)^2(2/3)$, so multiplying its Rayleigh derivative by that squared norm gives (1). This identifies the derivative on every admissible measure, including endpoint mass in an additional eigenspace direction.

## Uniform sign at small defect

**Theorem.** As $D\downarrow0$,
$$
 F=-D/9-20t^2/243+O(D^{5/4})
 \quad\text{and}\quad
 N=\tfrac8{27}(\tfrac23-s)+2D/9+40t^2/243+O(D^{5/4}),              \tag{2}
$$
where $t=O(\sqrt D)$ is the nonnegative midpoint polarization mass defined below. The constants are independent of the spacing, ports and dimension. In particular there is $D_*>0$ such that $F\le-D/18$ whenever $0\le D\le D_*$. The theorem includes finite families with levels coalescing at any of the three kernel locations as the ports change.

**Concentration.** Divide the interval into left, middle and right bins using the cuts $\pm h/2$, assigning each boundary to either adjacent bin. On each endpoint bin, $\lambda_{\min}W$ bounds a positive constant times the distance to that endpoint. On the middle bin it bounds a positive constant times $x^2$. This follows from the determinant, the bounded trace and compactness. Hence the first displacement moment on the two outer bins and the second displacement moment on the middle bin, with respect to $\operatorname{Tr}M$, are $O(D)$.

Collapse each bin to its center ($-h,0,h$, respectively). The wrong diagonal mass in each endpoint effect is $O(D)$ by the Lipschitz bound on $W(x)-W(\pm h)$ and the first displacement estimate. The off-diagonal entry in each endpoint effect is consequently $O(\sqrt D)$ by positivity. In the middle let $e_c=(\omega,1)^T/\sqrt2$, let $M_c$ be its total matrix mass, put $m_c=\operatorname{Tr}M_c$ and $t=e_c^*M_ce_c/2$. Its mass perpendicular to $e_c$ is $O(D)$. Indeed $W(0)$ is a positive multiple of the perpendicular projection, $\|W(x)-W(0)\|\le C|x|$, and $W(x)^2\le C W(x)$. Squaring the vector estimate and integrating proves the assertion. Positivity gives
$$
 M_c=2t e_ce_c^*+O(\sqrt{m_cD}+D).
$$
The off-diagonal entry $t\omega$ must cancel the off-diagonal masses on the other bins up to the displayed error. As $m_c\le2$, this first gives $t=O(\sqrt D)$, then $m_c=2t+O(D)=O(\sqrt D)$. The error is thus $O(D^{3/4})$. Collapsing the middle bin introduces at most $O(\sqrt{m_cD})=O(D^{3/4})$ against any unit Lipschitz test.

**The remaining tangent variables.** Use the maximum of the entrywise dual $C^1$ norms to measure a signed matrix measure. Write $H(a,b,k)=\bigl(\begin{smallmatrix}a&k\\\bar k&b\end{smallmatrix}\bigr)$. Then $M-M_0=V+O(D^{3/4})$ in that norm, where the three effects of $V$ are
$$
 H(-t,0,z-t\omega/2),\quad H(t,t,t\omega),\quad H(0,-t,-z-t\omega/2),\qquad z\in\mathbb R .
$$
Indeed the total measure fixes the sum of the endpoint off-diagonal entries, and the phase convention makes their imaginary parts equal up to $O(D^{3/4})$ after collapsing the bins. Take $z$ to be half the real part of their difference. The diagonal entries follow from total mass and the wrong-diagonal estimates. Thus $\|V\|=O(\sqrt D)$.

**Quadratic coefficient.** Let $F_2$ be the quadratic part of the expansion at $M_0$. Direct contraction gives
$$
                         F_2(V,V)=-20t^2/243.                        \tag{3}
$$
For an explicit verification use $J=\bigl(\begin{smallmatrix}0&-1\\-1&0\end{smallmatrix}\bigr)$ and $\mathbf1=(1,1)^T$. For a path $i_0,\ldots,i_k$ on $(-h,0,h)$ the scalar weight is $\bar c_{i_0}c_{i_k}\prod_{j=1}^k K(x_{i_{j-1}},x_{i_j})$. Multiply by
$$
 \mathbf1^T M_{i_0}^T J M_{i_1}^T \cdots J M_{i_k}^T\mathbf1
$$
and by $1/6$ for $k=2$, $1/2$ for $k=3$. Insert $V$ at each pair of vertices and $M_0$ at the rest and sum. The $X^2/3$ contribution is $10(19t^2+108z^2)/2187$ and the $X^3$ contribution is $-10(37t^2+108z^2)/2187$. Their sum gives coefficients $(-20/243,0,0)$ on $(t^2,tz,z^2)$. [Exact contraction and scalar checks](../../engine/coherent_bridge/verify_critical_witness_remainder.py)

The kernels in these path integrals are smooth on a fixed compact cube. A multilinear integral is bounded by a constant times the product of the dual $C^1$ norms, by successive integration using the mixed first derivatives in its distinct variables. Consequently replacing the two arguments of $F_2$ by $V$ costs $O(D^{5/4})$. Terms of orders three and four contribute $O(D^{3/2})$. Equation (1) supplies the full linear part, including the cost of displacing the inner levels. This proves (2).

## Small positive overlap deficits in every dimension

**Theorem.** There is an $\varepsilon>0$ independent of dimension such that $2/3-\varepsilon<s<2/3$ implies $F<0$, for arbitrary four-level spacing and for every other finite spectrum. This conclusion places no separate smallness assumption on $D$.

Suppose $F_n\ge0$ and $\delta_n=2/3-s_n\downarrow0$, with $\delta_n>0$. Then $N_n\le8\delta_n/27$. The polynomial identity
$$
 (Q-4I/3)^2=(Q-I/3)(Q-4I/3)-(Q-4I/3)
$$
and $\langle e,Qe\rangle=2s$ give $\|(Q-4I/3)e\|^2\le\sqrt{N}+2\delta$. In particular this first-order residual tends to zero as well.

Put $f_x=c(x)k_x$, write $m_v=\sum |v_j|^2 f_{x_j}$ and $m_u=\sum \bar u_j v_j f_{x_j}$. Resolving the first-order residual into its physical $v,u$ and orthogonal components gives
$$
 \|(Q-4I/3)e\|^2
 =4\|m_v-2g/3\|^2+2(s-\|m_v\|^2-\|m_u\|^2).
$$
Both terms are nonnegative. Take a subsequence on which the joint $2$-by-$2$ port measures in the $(v,u)$ basis converge weakly. Their time-vector means converge in norm, since $x\mapsto f_x$ is norm-continuous on a compact interval. The limiting negative-port measure solves $\int f_x\,d\mu_v=2g/3$. At these endpoints $2g/3=(f_{-h}+f_h)/2$. Equality on the time half-line determines all moments at zero of the compactly supported measure $c(x)\,d\mu_v$; polynomial approximation and the nonvanishing of $c$ therefore give exactly half the mass at each endpoint.

By positivity and orthogonality the limiting cross measure for $\bar u v$ is $z(\delta_{-h}-\delta_h)$. The second nonnegative term tends to zero, which gives
$$
 |z|^2\|f_{-h}-f_h\|^2
 =\tfrac12(\|f_{-h}\|^2+\|f_h\|^2)-\|(f_{-h}+f_h)/2\|^2
 =\tfrac14\|f_{-h}-f_h\|^2 .
$$
Thus $|z|=1/2$. Each endpoint must carry at least half of the positive-port mass by positivity of its $2$-by-$2$ effect. The phase convention gives $-2hz\le0$ real, hence $z=1/2$. In the $(L,R)$ coordinates the limiting measure is precisely $M_0$. Since $W$ is continuous, $D_n\to0$. Equation (2) now gives $F_n<0$, since $D_n=0$ would force $s_n=2/3$. This contradiction proves the theorem.

### Sharp quadratic law

In fact, writing $\delta=2/3-s$, the supremum over all finite symbols with this deficit satisfies
$$
                 \sup F=-\tfrac32\delta^2+o(\delta^2)\qquad(\delta\downarrow0).       \tag{9}
$$
Equivalently the infimum of the critical squared remainder is $8\delta/27+3\delta^2+o(\delta^2)$.

To see the attainable coefficient, place the three effects at $-h,0,h$. For $0<t<1/2$ take
$$
 M_c=tH(1,1,\omega),\qquad M_L=H(g_1,d_1,-t\omega/2),\qquad
 M_R=H(d_1,g_1,-t\omega/2),\qquad
 g_1,d_1=\frac{1-t\pm\sqrt{1-2t}}2 .
$$
Here $H(a,b,k)$ denotes the Hermitian matrix defined above. All three effects are positive of rank one, because $g_1d_1=t^2/4$, and they sum to $I$. Taking a vector square root of each effect gives orthonormal port columns. The gauge holds. The negative port has mass $4t/3$ in the middle and $|c|^2$ equals $4/9$ there and $2/3$ at the endpoints. Hence $\delta=8t/27$ exactly. Also $D=(16/9)d_1=(4/9)t^2+O(t^3)$. Substitution in (2) gives $F=-(3/2)\delta^2+o(\delta^2)$. Independently, using the three path matrices in (3) with the full effects above, and writing $q=\sqrt{1-2t}$, gives the exact family value
$$
 F=-\frac{8(1-q)^2(1+q)}{59049}
 \big(20q^5+56q^4-85q^3-247q^2+227q+515\big).
$$
Here $\delta=4(1-q^2)/27$, so the ratio $F/\delta^2$ tends to $-3/2$ as $q\uparrow1$.

For the converse it suffices to take arbitrary sequences with $F\ge-C\delta^2$ for a fixed $C>3/2$, since the displayed family is available at each sufficiently small deficit. The preceding compactness argument still applies: $N\le8\delta/27+2C\delta^2\to0$ forces $D\to0$. By (2), $D=O(\delta^2)$. Integrating $|c|^2$ against the negative port in the collapsed tangent representation yields
$$
 \delta=8t/27+O(D^{3/4}).
$$
Indeed the center has negative-port mass $(1+\operatorname{Re}\omega)t=4t/3$ to that accuracy and the test is constant on the two endpoints.

It remains to lower bound the cost at the endpoints of cancelling the midpoint coherence. Restrict the left endpoint bin to distance at most $D^{1/4}$ from $-h$. By the first displacement bound, the total discarded mass within the bin is $O(D^{3/4})$, also bounding the error in its off-diagonal entry. Within this smaller bin the scalar Schur complement $W_{22}-|W_{12}|^2/W_{11}$ is $8/9+O(D^{1/4})$, with its continuous endpoint value used at $-h$. This follows directly from $W_{11}$ vanishing linearly and $W_{12}=O(x+h)$. The cost there bounds this coefficient times the wrong diagonal mass, which in turn is at least the squared magnitude of the off-diagonal mass since the other diagonal mass is at most one. The right endpoint gives the same estimate with the two coordinates exchanged. Using $t,z=O(\sqrt D)$ gives
$$
 D\ \ge\ \tfrac89\big(|z-t\omega/2|^2+|-z-t\omega/2|^2\big)+o(D)
 \ \ge\ \tfrac49 t^2+o(D).
$$
Combining this with (2) gives $-F\ge (32/243)t^2+o(\delta^2)=(3/2)\delta^2+o(\delta^2)$, proving (9). The same supremum asymptotic holds if the two interior positions in a four-level symbol are free, since the three-level extremizing family embeds with one unused level. An arbitrarily small positive split of its central effect into two distinct levels approaches it by continuity; the negative-port mass can be adjusted continuously to keep the deficit fixed.

## The whole range of large overlap deficits

**Theorem.** If $s\le1/2$ then $F<0$.

Put $f_x=c(x)k_x$ in the scalar time Hilbert space, $\mu=\sum |v_j|^2\delta_{x_j}$, and $m=\int f_x\,d\mu$. Since $uu^*\le I-vv^*$ and the resolvent map $\Phi(T)_{ij}=K(x_i,x_j)T_{ij}$ is positive and unital,
$$
 w^*Xw\le s-2\|m\|^2.
$$
The scalar inequality $\lambda^2(\lambda+1/3)\le(8\lambda+4)/9$ for $\lambda\le1$ has difference $(1-\lambda)(\lambda+2/3)^2$. Since $X\le I$, it suffices to show $\|m\|^2>3s/4$.

Choose the fixed time vector $b_0=3(f_{1/4}+f_{-1/4})/8+g/6$. On $|x|\le\sqrt2$ it satisfies
$$
 2\operatorname{Re}\langle b_0,f_x\rangle-\|b_0\|^2
 >\tfrac34|c(x)|^2+\tfrac43(1/2-|c(x)|^2).
$$
Indeed the difference has positive denominator $185995044((16x^2+17)^2-64x^2)((x^2-1)^2+8)$ and numerator, with $z=x^2$,
$$
 2828190057-17720822425z+33726297437z^2+98128301408z^3-49738769152z^4.
$$
Its degree-four Bernstein coefficients are strictly positive on each of $[0,1/4]$, $[1/4,1/2]$, $[1/2,2]$, as verified by the exact checker. Integrate and use $\|m-b_0\|^2\ge0$ to conclude.

## A sufficient test in dimension twenty

**Theorem.** For each symbol at $s<2/3$ there is a symbol of dimension at most 20, with the same $s$, $D$, normalized ports and phase convention, such that
$$
                      |F-F'|\le (11/1350)D.                         \tag{4}
$$
Consequently $F'\le-(11/1350)D$ for every such symbol of dimension at most 20 with $1/2<s<2/3$ would prove the full critical witness inequality. The local theorem permits exclusion of $D\le D_*$ from this test. This is a sufficient margin test; (4) alone does not transfer the sign of an arbitrarily small positive excess.

**Kernel approximation.** In units of $h$ take the nine nodes $-1,0,1,\pm1/6,\pm1/2,\pm5/6$ in that order (with each pair in either order). For a node $z$ in physical units put $b_z(x)=i(x-z)/(1+i(x-z))$ and let $B$ be the product over all nine. Subtracting one factor gives
$$
 [1-b_z(x)\overline{b_z(y)}]K(x,y)=K(x,z)\overline{K(y,z)} .
$$
Telescoping gives the positive kernel $K_9=(1-B\bar B)K=\sum_{j=1}^9 a_j(x)\bar a_j(y)$, where $a_j$ is $K(x,z_j)$ times all preceding factors. The uniform estimate that makes the reduction relative to $D$ is
$$
                         |B(x)|^2 I_2\le W(x)/600.                   \tag{5}
$$
Indeed away from its kernels $\lambda_{\min}(W)\ge\det W/\operatorname{Tr}W$. Set $y=x^2/2$. The squared product of the first three factors times $\operatorname{Tr}W/\det W$ equals
$$
 \frac{81}{8}\frac{2-2y}{1+2y}
 \left(\frac{2(3+2y)}{(2y-1)^2+8}-\frac29\right).
$$
Each additional symmetric pair $\pm h b$ multiplies it by $4(y-b^2)^2/[1+4(y+b^2)+4(y-b^2)^2]$. The difference of $1/600$ and the resulting rational function has positive denominator and numerator with positive Bernstein coefficients on all four quarters of $[0,1]$. The checker uses exact rationals. The omitted kernel locations follow by continuity.

Write $X_9=K_9\circ T$. The discarded part is $B(G)X B(G)^*=\Phi(B(G)T B(G)^*)$. The operator norm of this difference is at most $\|B(G)u\|^2+\|B(G)v\|^2$, since the positive unital map is contractive on Hermitian inputs. By (5) that sum is at most $D/600$. Both $X$ and $X_9$ have operator norm at most one, the latter by positivity and $K_9(x,x)\le1$. Telescoping the second and third powers gives
$$
 |F-F_9|\le s(3+2/3)D/600\le (11/2700)D,\qquad
 F_9=w^*X_9^2(X_9+I/3)w.                                           \tag{6}
$$

**Exact compression of the rational functions.** Put $P(x)=\prod_j(1+i(x-z_j))$. Each $a_j$, the two endpoint kernels, and $c$ is a polynomial of degree at most eight divided by $P$. Let $V$ span the vectors $G^k P(G)^{-1}L,G^k P(G)^{-1}R$ for $0\le k\le9$, take $G'$ to be the orthogonal compression of $G$ to $V$, and keep $u,v$ in $V$. Indeed applying any polynomial of degree at most nine to either starting vector gives the same vector with $G'$ as with $G$, by induction on degree. Taking that polynomial to be $P$ recovers $L,R$. Thus all nine filtered port pairs, both endpoint-filtered pairs, and $w$ are preserved exactly. This preserves $X_9$ on $V$ and its range lies in $V$. It also preserves $D$, since $W_{12}=\omega\overline{K(x,h)}K(x,-h)-1/3$ and the diagonal entries are squared endpoint kernels minus $1/9$. The phase convention holds because $u^*G'v=u^*Gv$. The spectrum of $G'$ stays in $[-h,h]$; the reduced test uses the same fixed $h$, including when the compressed spectrum has smaller diameter. Apply (6) to both symbols to obtain (4).

At the critical diameter the remaining possible violations therefore have $1/2<s\le2/3-\varepsilon$ and $D$ bounded away from zero. The unrestricted four-level sign in that region and the twenty-dimensional margin test remain unresolved.

## A single polynomial optimization problem for the remaining sign

The nine-filter bound also gives a sufficient test with an explicit compact feasible set and a quartic objective. Use the normalized level $y=x/h$, let $P_h(y)=P(hy)$, and define the $2$-by-$2$ Hermitian moments
$$
 S_k=\int y^k |P_h(y)|^{-2}\,dM(hy)^T,\qquad 0\le k\le19,
$$
where the integral denotes the pushforward to normalized levels. For scalar polynomials put $S(f)=\sum_k f_k S_k$. The convention of transposing the port measure makes $S(\bar f g)_{ab}$ the inner product of the two numerator-filtered port vectors in channels $a,b$, each divided by $P_h$.

The support and normalization constraints are precisely the two affine matrix inequalities and one matrix equality
$$
 [S_{i+j}\pm S_{i+j+1}]_{0\le i,j\le9}\succeq0,\qquad S(|P_h|^2)=I_2.       \tag{7}
$$
For sufficiency, give the degree-nine two-component vector polynomials the Gram matrix $H=[S_{i+j}]$ and quotient by its null space. The Hermitian form with matrix $K=[S_{i+j+1}]$ defines a self-adjoint contraction $Y$ there because $-H\le K\le H$. On degrees below nine, $Y$ agrees with multiplication by $y$ in the quotient. Consequently the moments through degree 18 are Gram products of iterates of the constant columns, and the degree-19 moment uses one further insertion of $Y$. The spectral measure of $Y$ with the two columns multiplied by $P_h(Y)$ realizes the given moments and its ports are orthonormal by (7). This proves sufficiency including singular Gram matrices. In particular there is no spacing mesh in (7).

For each $j$ let $p_j(y)=P_h(y)a_j(hy)$ and $p_w(y)=P_h(y)c(hy)$. Form an $18$-by-$18$ Hermitian matrix $H_f$, an $18$-vector $b_f$, and a signature matrix $J_f$ by
$$
 (H_f)_{ja,kb}=S(\bar p_jp_k)_{ab},\qquad
 (b_f)_{ja}=\big[S(\bar p_jp_w)\mathbf1\big]_a/\sqrt2,\qquad
 J_f=I_9\otimes\begin{pmatrix}0&-1\\-1&0\end{pmatrix}.
$$
Then
$$
 F_9=b_f^*\big(J_f H_f J_f H_f J_f+J_f H_f J_f/3\big)b_f.          \tag{8}
$$
Indeed $H_f$ is the Gram matrix of the eighteen filtered port vectors and $b_f$ contains their inner products with $w$. The squared overlap is $s=\mathbf1^* S(|p_w|^2)\mathbf1/2$. The defect is $D=\sum_{ab}S(|P_h|^2 W_{ab}(h\,\cdot))_{ab}$, and each argument of $S$ here is polynomial. With $B_1=S(y|P_h|^2)$, the gauge constraints become $\operatorname{Im}(B_1)_{12}=0$ and $(B_1)_{11}\le (B_1)_{22}$.

It therefore suffices to certify the **single quartic upper bound** $F_9+(11/2700)D\le0$ under (7), the two gauge conditions, and $1/2\le s\le2/3$. The unknowns are twenty Hermitian $2$-by-$2$ matrices, or 80 real numbers. A feasible point violating this sufficient test would require checking its actual resolvent before it could serve as a counterexample.

The subproblem with arbitrary endpoints and at most two interior levels can also be selected exactly. Impose
$$
 \operatorname{rank}\,[\operatorname{Tr}(S_{i+j}-S_{i+j+2})]_{0\le i,j\le8}\le2 .
$$
This is the scalar moment Gram matrix of the positive trace measure weighted by $(1-y^2)/|P_h(y)|^2$. Three distinct interior support points would give three linearly independent columns in the degree-two Vandermonde matrix. Conversely, two interior support points give rank at most two. All eigenspace multiplicities and complex port orientations are retained.

## Separation from every three-level collapse

At the critical diameter, on $\{-h,h\theta,h\}$ for **every** $-1\le\theta\le1$ and all ports and multiplicities, one has the quantitative margin
$$
                            F\le-\delta^2/64.                        \tag{10}
$$
To verify it, specialize the [off-center phase matrices](off-center-witness.md) to $h^2=2$, keeping the movable location $\theta$. In the notation of that certificate, let $b$ be the unnormalized inner amplitude of $v$, $n_v=1+b^2+k^2$, $n_u$ the unnormalized positive-port squared norm, $b_x=2(1-\theta^2)$, and $D_\pm=1+2(1\pm\theta)^2$. The existing sign polynomial at that diameter is
$$
 -(81/2)(D_+D_-)^2 n_u^3 n_v^4 F,\qquad
 \delta=\frac{b^2 b_x(2b_x-1)}{3 n_v D_+D_-}.
$$
Consequently multiplying the sign polynomial by $128$ and subtracting $9n_u^3n_v^2 b^4 b_x^2(2b_x-1)^2$ certifies precisely (10). The checker constructs this subtraction at the level of the Hermitian phase matrices and verifies their leading principal minors on the original positive-coefficient charts. Missing mass projections follow by continuity. The margin is independent of the extra-axis placement, so the same exterior convexity argument applies.

This strengthens the spacing conclusion in every finite dimension. For normalized levels $y_j=x_j/h$ and unit-port masses $m_j=\|v_j\|^2$, $d_j=\|u_j\|^2$, define
$$
 E_3=\min_{-1\le\theta\le1}\sum_j(m_j+d_j)\operatorname{dist}(y_j,\{-1,\theta,1\}).
$$
Replace each level by a nearest element of the minimizing set and denote the resulting quantities by $F_0,\delta_0$. Then $|\delta-\delta_0|\le4E_3$ by $|c'|\le\sqrt2$, $|c|\le1$. Expanding each path in $w^*X^k w$, a changed overlap costs at most $\sqrt2 h$ times the displacement of its vertex. A changed kernel costs at most $h$ times the sum of the displacements of its endpoints. At the displaced vertex the weighted sum of absolute port products is at most $E_3$ by $2|u_jv_j|\le |u_j|^2+|v_j|^2$; all other vertex sums are at most one. Summing the $2^k$ choices of ports for $k=2,3$ gives $|F-F_0|\le(48+64\sqrt2)E_3<140E_3$ when $E_3>0$. This proves
$$
 F\le140E_3-\frac{(\delta-4E_3)_+^2}{64}\qquad (\delta>0).
$$
In particular every critical counterexample must satisfy **$E_3>\delta^2/35840$**. For a four-level spectrum this excludes collisions of either interior level with an endpoint or of the two interiors with each other, uniformly in all masses and phases at each fixed deficit. It also excludes sending the combined occupation $m_j+d_j$ of either interior level to zero while holding the deficit fixed. Together with the small-deficit theorem, this gives a dimension-independent positive lower bound on $E_3$ for any critical counterexample.

## A phase certificate at arbitrary specified spacings

For independently specified locations and port masses there is a smaller sufficient test. It uses a Hermitian matrix of order three on four levels and includes arbitrary multiplicities. Let $m_i=\|v_i\|^2$, $d_i=\|u_i\|^2$ and $z_i=u_i^*v_i$ for the projections on the levels. Then $\sum z_i=0$ and $|z_i|^2\le m_i d_i$. Below $K$ is the level kernel matrix, $L=K\operatorname{diag}(c)$, $b=Lm$, $P=\operatorname{diag}(d)L-\operatorname{diag}(b)$, $t=m\odot b$, and $\odot$ denotes entrywise multiplication. Put
$$
 A=P^*KP+\tfrac13\{L^*\operatorname{diag}(d)L-L^*\operatorname{diag}(b)-\operatorname{diag}(\bar b)L\},
 \qquad c_0=\tfrac13\sum_i m_i|b_i|^2 .
$$
For $Z=zz^*$ define $\mathcal L(Z)_i=\sum_j L_{ij} Z_{ji}$. Directly on each level $\phi_i=u_i(Lz)_i-v_i b_i$, so $u_i^*\phi_i=(Pz)_i$ and $v_i^*\phi_i=\mathcal L(Z)_i-t_i$. Consequently
$$
 F=c_0+\operatorname{Tr}(A Z)-\|\mathcal L(Z)-t\|_K^2,\qquad \|b\|_K^2=b^*Kb .
$$
This expression is concave in $Z$. Enlarge its domain to $Z\succeq0$, $Z\mathbf1=0$, $Z_{ii}\le m_i d_i$. For any vector $y$ and nonnegative numbers $e_i$, an upper bound valid for every complex phase follows if
$$
 \operatorname{diag}(e)-A+\operatorname{diag}(\overline{Ky})L
                 +L^*\operatorname{diag}(Ky)\succeq0\quad\text{on }\mathbf1^\perp.
$$
In that case the bound is
$$
 F\le c_0+2\operatorname{Re}(y^*Kt)+y^*Ky+\sum_i m_id_i e_i.
$$
This follows by dropping the nonnegative square $\|\mathcal L(Z)-t-y\|_K^2$. A numerical semidefinite solver can propose $y,e$; exact Schur complements and the exact sign of the last scalar certify the result independently of solver tolerances.

For example take normalized locations $(-1,-1/5,2/7,1)$, negative masses $(19,7,12,12)/50$ and positive masses $(29,6,9,6)/50$. This has $1/2<s<2/3$. The [phase certificate](../../engine/coherent_bridge/certify_witness_coherences.py) proves $F<-7/1000$ for all port phases at these masses. One exact certificate, writing $J=i\sqrt2$, is
$$
 512y=(-22-29J,-30+3J,-46+12J,-32+20J),\qquad 512e=(38,195,191,218).
$$
It gives the rational upper bound $-122062566568701267905641/16002415521972937728000000$. The script's docstring gives the search command; its `verify` function checks specified rational certificates without running an optimizer. The same verifier accepts other rational inputs. An inconclusive dual search yields no sign claim.
