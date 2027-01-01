# 144 · Full splitting on involution frames and a flow certificate

[Price and true population](../../support/mixed/README.md) · [Balanced theorem](../../support/triples/README.md) · [Reciprocal product, 116](../../partners/physical/README.md) · [Joint force, 141](../../contact22/force/README.md) · [Polynomial certificate](charts.csv) · [Lean](Pauli.lean)

**Stronger theorem.** [144B](Width.md) extends this result to the full traceless-radius condition $R^2+(p^2+q^2)/2\ge5/2$ using a bound on concentration across the same row.

## Theorem

On trace-four Hermitian shapes X put $\tau=\operatorname{tr}/4$, $g_X=\sqrt{\det X}$, and denote the four eigenvalue moduli of XY with multiplicities by $r_i$. At $\kappa=7/172$ use
$$
 C(X,Y)=.215\sum r_i^2-.045(\sum r_i)^2,\qquad
 F(X,Y)=C(X,Y)-.14g_Xg_Y\ge0.
$$
The last inequality follows from variance and AM–GM. The target on independent draws is $L=E C\ge .94$.

Take **any** X with spectrum $1+R\pm p,1-R\pm q$, $R^2\ge5/2,\ R>0,\ 0\le p\le1+R,\ 0\le q\le R-1$. Conjugate X by all sixteen two-qubit Pauli matrices (tensor products of $I,\sigma_x,\sigma_y,\sigma_z$). Use **arbitrary** probabilities including zeros. Then $L\ge.94$. Equality requires $p=q=0,R^2=5/2$ and the uniform demicube D up to common unitary. That case is realized. For the balanced radii below this threshold the common-radius result already applies. For split spectra below the threshold a separate sufficient inequality appears below.

In fact the theorem holds for any sixteen slots admitting symmetric transports $P_{ij}=P_{ji}$, Hermitian unitary, $P_{ii}=I$, $X_j=P_{ij}X_iP_{ij}$, with each row an orthonormal basis for Hermitian matrices under $\tau$. Indeed for Pauli conjugation take the product of the two labels up to phase, choosing the same Hermitian representative in either order. Each row lists the complete basis. For the example use $X=I+(\Gamma_1+\cdots+\Gamma_5)/\sqrt2$ where the five generators are $XI,YI,ZX,ZY,ZZ$ in Pauli notation. They anticommute, square to the identity and have scalar ordered product. The sixteen conjugations give all even signs since the first four generate the full matrix algebra and hence only the identity label commutes with them all. This proves attainment using the known D price.

The spectral restriction is on the **difference of the two block means** $2R$. The actual squared traceless norm is $R^2+(p^2+q^2)/2$. A general carrier need not admit these transports. Section 4 gives a flow version including arbitrary spectra and no symmetry premise. The positive-trace weighting of Report 15 can be used before the test, with physical equality requiring trace one.

## 1. A defect of a square root of the product

Let $P=P_{ij}$, $X=X_i$, $g=g_X=g_{X_j}$. For $i\ne j$, $\tau P=0$ implies $\det P=1$. Put $Z=XP$, so $Z^2=X_iX_j$. Define
$$
 D_{ij}=\tau((\operatorname{adj}X-gX)P)^2
       =[\tau(\operatorname{adj}Z-gZ)]^2,
$$
where in **both** expressions the scalar trace is squared. These numbers are symmetric by conjugation. We will prove
$$
 \boxed{D_{ij}\le F_{ij}\sqrt{g^2+\tfrac23 F_{ij}}.} \tag{1}
$$
Taking the trace after forming the square root product captures information different from the reciprocal defect of the full product. All adjugate identities hold by continuity at singular matrices.

The characteristic polynomial of Z is real by reversal of the two factors. Group conjugate roots together and pair like-signed real roots, padding odd groups with zeros. The determinant is nonnegative. Write the two products as $A\ge B\ge0$, with $AB=g^2$, the two means of squared moduli as $u=A+x,v=B+y$ with $x,y\ge0$, and the two signed sums as $s_1,s_2$. Thus $|s_1|\le2\sqrt{A+x/2}$ and similarly for the second. This follows from the real-root square formula or the conjugate-pair bound. Now
$$
 4\tau(\operatorname{adj}Z-g Z)=(B-g)s_1+(A-g)s_2.
$$
When $A=0$ the result follows directly. Otherwise divide the eigenvalues of Z by $\sqrt A$, scaling both sides of (1) by the same factor. Reuse symbols after scaling, so $A=1,B=t^2,g=t$, $0\le t\le1$. Young's inequality gives
$$
 D_{ij}\le d=(1-t)^2\big((1+l)t^2(1+x/2)+(1+1/l)(t^2+y/2)\big)/4 .
$$
Here $l=2$ up to $t=1/2$, and $l=1$ thereafter. From the four squared moduli,
$$
 F=.86[u^2+v^2-(1+B^2)/2]-.18(u+v)^2-.14B .
$$
The polynomial $(B+2F/3)F^2-d^2$ has nonnegative chart coefficients. Replace $(x,y)$ by $(x+y,y)$ or $(x,x+y)$. For t use the two stated intervals. For the new y take $[0,1/4],[1/4,1/2],[1/2,3/4],[3/4,\infty)$. Map a bounded interval $[a,b]$ by $(a+bz)/(1+z)$ and clear its denominator to degree 12 for t and 6 for y. Use a translation on the last ray. This covers all endpoints by continuity. The remaining x has degree at most six. [Expansion](check.py) verifies every sign and [interpolation](replay.py) reconstructs the coefficients independently on $13\cdot7\cdot7$ nodes for each chart. This proves (1) without a simplicity assumption.

## 2. The signed readings force enough total payment

Write $a=1+R,b=R-1$, $P_0=a^2-p^2,N=b^2-q^2$, $g=\sqrt{P_0 N}$. Let $f=F(X,X)$ and $H=16(.94-.14g^2)-f$. By Parseval every row gives the same
$$
 D=\sum_{j\ne i}D_{ij}
  =\tau((\operatorname{adj}X-gX)^2)-[\tau(\operatorname{adj}X-gX)]^2
  =\frac{p^2(N+g)^2+q^2(P_0+g)^2}{2}
    +\frac{(aN+bP_0-2Rg)^2}4 .
$$
The last term in parentheses factors as $(\sqrt{P_0}-\sqrt N)(b\sqrt{P_0}-a\sqrt N)$. Here the first trace in the variance is of a matrix square. For any such spectrum with $H\ge0$ the sufficient strict test is
$$
 H<f,\qquad D>H\sqrt{g^2+2H/3}. \tag{2}
$$
Indeed choose $h>H$ close enough for the same strict inequalities. By (1)
$$
 F_{ij}\ge hD_{ij}/D\quad(i\ne j).
$$
This follows directly if $F_{ij}\ge h$, and otherwise from (1) with h used under the radical. Thus the lower matrix for F with diagonal f and those off-diagonals has row sums $f+h$ and is positive definite by diagonal dominance. More precisely, for weights w,
$$
 L\ge .14g^2+(f+h)/16+(f-h)\sum_i(w_i-1/16)^2 .
$$
Subtract the uniform vector and use $2xy\ge-x^2-y^2$ on each edge. This exceeds the target. When $H<0$ the diagonal alone suffices. The argument permits sublists by using zero weights. For a general sixteen-slot system with common spectrum it suffices to have a **symmetric row-one matrix** on distinct involution edges bounded entrywise by $D_{ij}/(h\sqrt{g^2+2h/3})$. Unavailable edges carry zero. This follows by the identical proof with that matrix times h. Parseval supplies such a flow automatically under the theorem's assumptions.

## 3. Proof of the whole spectral range

Expansion gives
$$
 f=4R^2+(2R^2+2+4.88R)p^2+(2R^2+2-4.88R)q^2+(p^2-q^2)^2/4 .
$$
For $R\ge2$ the diagonal alone gives strictness. Otherwise $f>9$ since the q coefficient exceeds $-.8$ and $q\le1$. Consequently $H<f$. Put
$$
 E=(5/2-R^2)(4+2.24(R^2+1/2)),\quad
 A=9.36R+.24(R^2+1),\quad B=9.36R-.24(R^2+1).
$$
Then
$$
 H=H_0-Bp^2-p^4/4-1.74p^2q^2,\qquad
 H_0=E+Aq^2-q^4/4.
$$
Here $B\ge4A/5$ by concavity of their difference on $[3/2,2]$. If $q=0$ only the unsplit boundary with $R^2=5/2$ can have $H\ge0$. Its classification is the [common balanced radius theorem](../../support/README.md), with D as the sole orbit there.

Assume $q>0,H\ge0$, and set $v=p^2/q^2$. Since $H_0\le A q^2$, $H\le H_0(1-4v/5)$ and $v\le5/4$. Write $t=\sqrt N/b\in[0,1)$ and $u=\sqrt{P_0}/a\ge1-p^2/a^2$. A subscript 0 means $p=0$ at fixed R and t. In the scalar term in D the ratio of unsquared factors satisfies
$$
 \frac{au-bt}{a-bt}\frac{u-t}{1-t}
 \ge(1-av/18)(1-2v/9)\ge1-7v/18 .
$$
Indeed $p^2/a^2=v(1-t^2)b^2/a^2\le v(1-t^2)/9$, $a-bt\ge2$ and $a\le3$. Both factors stay positive. For the q term $(P_0+g)/(a^2+ab t)\ge1-v/9$. Dropping the nonnegative p term therefore gives
$$
 D\ge D_0(1-7v/18)^2\ge D_0(1-4v/5).
$$
The last inequality is strict when $v>0$. Also $g\le ab t=g_0$. So it suffices to prove (2) at $p=0$.

For fixed t, $H_0$ decreases with R. In fact, with $k=1-t^2$, the derivative of $A b^2k-b^4k^2/4$ in R is increasing in k on $[0,1]$ since $A>b^2$. At $k=1$ the entire derivative is negative, by the strictly negative nonconstant coefficients of $H_0$ in $R-3/2$ there. Meanwhile
$$
 D_0=a^2b^2[(1-t^2)(a+bt)^2/2+(1-t)^2(a-bt)^2/4]
$$
and both $D_0$ and $D_0/(ab)$ increase with R. After dividing the squared inequality by $(ab)^2$ the right side is $H_0^2(t^2+2H_0/(3a^2b^2))$, decreasing while $H_0\ge0$. It remains to prove the estimate at $R=\sqrt{5/2}$.

At this radius the polynomial
$$
 [D_0^2-(g_0^2+2H_0/3)H_0^2]/(1-t)^2
$$
has degree ten over $\mathbb Q(\sqrt{10})$. Substitute the four successive quarter intervals in t by the same bounded charts, clearing to degree ten. Each of the 44 coefficients exceeds 20 by rational bounds on $\sqrt{10}$ using the adjacent $10^{-20}$ grid points. The second reader recovers the same strict signs by exact interpolation directly from the four eigenvalues and their complementary triple products. This proves the strict bound for all $t<1$ including singular $t=0$.

## 4. A mixed-spectrum cut test without symmetry

On any finite list (any number of slots), allow distinct $g_i$ and $f_i=F_{ii}$. Choose a strictly positive probability x, put $G=g\cdot x$, and fix a proposed lower bound c. Define
$$
 t_i=x_i(c-.14g_iG-f_i x_i),\qquad
 U_{ij}=x_i x_j F_{ij}\ (i\ne j),\quad U_{ii}=0.
$$
If $0\le t_i\le f_i x_i^2$ and for every two index subsets S,T
$$
 t(S)+t(T)-t(\mathrm{all})\le\sum_{i\in S,j\in T} U_{ij},
$$
then **all iid weights** on this list cost at least c. Max-flow min-cut on two copies of the sites with margins t and capacities U gives a transport saturating all margins. Average with its transpose to obtain symmetric W. Keep the true diagonal of F and minorize the off-diagonals by $W_{ij}/(x_i x_j)$. The resulting matrix is PSD after congruence by the diagonal of x by diagonal dominance, hence PSD before congruence too. Adding $.14gg^\top$ gives a lower matrix taking x to $c\mathbf1$. Subtract x from the actual probability vector to prove the claim. With strict diagonal dominance equality requires weights x and saturation of all comparisons on their support. The cuts are necessary and sufficient for this flow construction at the specified x and c. Their failure alone has no implication for the true price.

[Check output](check.log) · [Independent output](replay.log) · [Lean scalar steps](Pauli.lean) · [Dependencies](lean.log). The pair estimate, Parseval payment and spectral range use the actual independent-product functional. The discrete choice of a Pauli conjugation, the Hermitian realization and a probability distribution over conjugations are separate inputs. This does not prove the unrestricted crossing.
