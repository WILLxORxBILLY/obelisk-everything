# 115 · Two-site exchange, simultaneous saturation and a finite signature test

[Compact sign, 72](../../consistency/charge/README.md) · [First lists, 91](../../population/correspondence/README.md) · [Inverse, 103](../../matching/inverse/README.md) · [Minorants, 108](../../oneside/minorant/README.md) · [Determinant, 110](../../oneside/determinant/README.md)

Two issues arise in trying to search determinant-selected lists. A pair of replacement sites can have a signed negative direction of the wrong sign pattern. Also, the four product roots move between real and complex strata, including through defective matrices. We give a two-site test accounting for the first issue and an all-edge reduction removing the second. For the **first defeating size** a single fixed degree algebraic optimization suffices, with no root-type cases, inverses, or positive definiteness tests in the optimization. There is an explicit decision procedure by two signatures, although the dimensions make the general procedure very expensive. This leaves the unrestricted crossing open. No uniform bound on first size is assumed.

## 1. The missing interaction in a simultaneous replacement

Use precisely [110 §1](../../oneside/determinant/README.md) at $7/172$. Write $\tau=\operatorname{tr}/4$, $K=C-(47/50)(\tau X)^2(\tau Y)^2$ and $H(X)=K(X,X)$. Take nonzero Hermitian sites with at most two strictly positive and two strictly negative eigenvalues and nonnegative trace. Normalize **each** by $H=1$, so the value table k has diagonal one. This is legitimate by positive diagonal congruence, then undoing the congruence in the probability weights. If any law strictly wins there is a first size $n\ge11$ by [23](../../joint/rank/README.md) and 72. Throughout this section take a list at this size maximizing $-\det k$ among strict wins. There is such a list by 110.

Erase **any two** labels. The remaining table P is positive definite. Indeed it is PSD by 91, and any null vector extended by zero would still have zero quadratic in each of the two one-label extensions, both PSD. Thus it would annihilate the entire table, which is invertible. Set
$$
 \Delta=(-\det k)/\det P>0.
$$
Test any two admissible replacement shapes Y and Z in the same normalization. Let u,v be their columns against the retained labels. Put
$$
 U=-P^{-1}u,\quad V=-P^{-1}v,\quad
 a=1-u^\top P^{-1}u,\quad c=1-v^\top P^{-1}v,\quad
 b=K(Y,Z)-u^\top P^{-1}v .
$$
The exact joint test uses two open intervals in $r>0$,
$$
 I=\{r: U+rV>0\text{ entrywise}\},\qquad
 J=\{r:a+2br+cr^2<0\}.
$$
Here J is understood as a set until we have deduced $a,c\ge0$. Necessarily either $I\cap J$ is empty or
$$
 \boxed{a,c\ge0,\qquad J\subset I,\qquad
 -\sqrt{ac+\Delta}\le b<-\sqrt{ac}.}
$$
Moreover the second alternative with nonempty J is **exactly** the case of a strict independent win by the replacement table. For the original erased pair the left barrier is attained. This gives a two-site lower price against the same P, including the interaction of the two new rows. For instance when $a,c>0$ and $U+\sqrt{a/c}\,V>0$ one always has $K(Y,Z)\ge u^\top P^{-1}v-\sqrt{ac+\Delta}$. A product of one-site tests does not include this joint reading.

To prove the test, scale positive masses on Y,Z to $1,r$. The full quadratic on remaining weights w is
$$
 \|w-U-rV\|_P^2+a+2br+cr^2.
$$
Any strict win is interior by first size. Slide w to the unconstrained minimizer along a segment. It cannot reach any nonnegative boundary with the value still negative. Thus a win is equivalent to nonempty intersection. If it occurs the new table has PSD proper blocks by 91, so $a,c\ge0$ and J is one interval. Its points cannot leave I from within, by the same boundary argument and continuity. The Schur determinant identity gives $b^2-ac\le\Delta$ by selection. At $a=0$ or $c=0$ the interval argument still applies without division by either. The test avoids mistaking a signed Schur direction for a legal law.

### A mixed curvature test on each smooth face

At the original erased pair write $f=\sqrt{ac+\Delta}>0$. On any two independently allowed two-sided paths $Y(s),Z(t)$ through it, strict defeat persists locally by continuity, using the original weights. Thus
$$
 g(s,t)=b(s,t)+\sqrt{a(s)c(t)+\Delta}
$$
has a local minimum zero. When these functions are twice continuously differentiable locally, every pair of speeds must satisfy
$$
 \left[ K_{st}-u_s^\top P^{-1}v_t+
           \frac{ac+2\Delta}{4f^3}a_s c_t\right]^2
 \le
 \left[b_{ss}+\frac{c a_{ss}}{2f}-\frac{c^2 a_s^2}{4f^3}\right]
 \left[b_{tt}+\frac{a c_{tt}}{2f}-\frac{a^2 c_t^2}{4f^3}\right].
$$
Both factors are nonnegative. This follows by differentiating g at the erased pair and using the PSD Hessian. In particular if varying Y preserves its entire old row through second order, $K_{st}=0$ for **every** such variation of the other site Z. A row invisible to this order can still be disqualified by a first derivative of the other site's gradient. The interval test remains valid without the differentiability assumption.

For unitary motions this has a concrete consequence. Suppose the flow $Y(s)=e^{sA}Ye^{-sA}$, A skew-Hermitian, preserves its old row through second order. Write $D_Z(B)$ for the derivative of $K(Y,e^{tB}Ze^{-tB})$ at zero and assume the preceding smoothness hypotheses along these paths, including every partner column and the joint orbit. If $[A,Z]=0$, unitary invariance gives
$$
 K(Y(s),e^{tB}Ze^{-tB})=K(Y,e^{t e^{-sA}Be^{sA}}Z e^{-t e^{-sA}Be^{sA}}).
$$
Hence $D_Z([A,B])=0$ for every skew-Hermitian B. The skew-Hermitian matrix representing this gradient under the real Frobenius inner product must commute with A. This excludes a proposed smooth selected list if even one such motion rotates a partner gradient. For defective or nonsmooth contacts no orbit Hessian is assumed.

## 2. A simultaneous saturation principle

A useful simplification is to **allow upper errors** on any set of off-diagonal readings at once. Suppose a real symmetric A with diagonal one dominates a true table entrywise on the same first-size list and has a negative independent quadratic. Then the entire segment from A down to k has that property and copositive proper faces. At every point M of the segment, [91](../../population/correspondence/README.md) gives $\det M<0$ and $M^{-1}_{ij}<0$ for $i\ne j$. Thus
$$
 \partial_{M_{ij}}(-\det M)=2(-\det M)(M^{-1})_{ij}<0
$$
when both symmetric entries vary. Every nonzero upper error strictly loses determinant objective. This is a selection statement, with the same strict sign on all simultaneously altered edges, even for singular proper blocks.

Consequently if a compact algebraic relaxation contains an exact record for every true first-size defeat, and its records with positive objective are such dominating defeats scored by $-\det A$, then **every positive maximizer reads every physical edge exactly**. The full off-diagonal inverse sign is essential. A generic signed negative eigenvector offers no such guarantee.

## 3. One compact quartic system on the entire spectrum

Here is an explicit implementation in equations. All variables are real, all coefficients rational. Write $e_j$ for characteristic coefficients with the elementary symmetric sign convention.

* Each site uses 40 variables. Take 16 real entries of Hermitian X, four scalars $\alpha,\beta,\gamma,\eta$ specifying eigenvalues $\alpha^2,\beta^2,-\gamma^2,-\eta^2$, three more $a=\alpha\beta,b=\gamma\eta,g=ab$, and $t$ with $t^2=\tau X$. Equate the four characteristic coefficients to the prescribed ones, writing $e_3=b^2(\alpha^2+\beta^2)-a^2(\gamma^2+\eta^2)$ and $e_4=g^2$. Add the 16 entries of $Y=\operatorname{adj}X$ by cubic equations. Impose
$$
 H=.86\tau(X^4)-.72(\tau(X^2))^2-.94(\tau X)^4=1 .
$$
* Each unordered edge uses nine variables $s,t,b,d,r,u,e,f,A_{ij}$ local to this edge. Factor the product characteristic polynomial as $(z^2-sz+b^2)(z^2-tz+d^2)$ by imposing
$$
 e_1(X_iX_j)=s+t,\qquad e_2(X_iX_j)=b^2+d^2+st,
 \qquad\operatorname{tr}(Y_iY_j)=sd^2+tb^2,\qquad bd=g_i g_j.
$$
The third equation follows by the adjugate product identity including at singular matrices. The coefficients are real by conjugation and the equality of the characteristic polynomials of AB and BA. Each nonreal pair is conjugate, and real roots can be paired by equal sign, padding with zero where necessary. Indeed without zeros the number of negative roots is even by the nonnegative determinant. With zeros, each odd sign count can be paired with one zero by parity. Choose signs of b,d to give the required product. All factorings allowed by these equations have the same multiset of four roots.
* Encode the sum of moduli within the first quadratic by
$$
 2r^2=s^2+4b^2+e^2,\qquad e^4=(s^2-4b^2)^2,
$$
and analogously use $u,t,d,f$ for the second. Then $|r|=\max(|s|,2|b|)$, valid on both sides of the discriminant and at zero. The squared-modulus sum within this quadratic is $r^2-2b^2$. Set
$$
 A_{ij}=.215(r^2+u^2-2b^2-2d^2)-.045(r+u)^2-.94(\tau X_i)^2(\tau X_j)^2.
$$
Its excess over the true reading is $.09(|ru|-ru)\ge0$. Equal signs achieve exactness. Symmetrize and set the diagonal one. Thus the independent signs need no chamber choice.
* Add $n+1$ scalars $w_i,l$ with $p_i=w_i^2$, $\sum p_i=1$, $Ap=-l^2\mathbf1$. Add a partial lower triangular factor L with n rows and $n-2$ columns and a final symmetric two by two block $J=\left(\begin{smallmatrix}x&y\\y&z\end{smallmatrix}\right)$ with
$$
 A=LL^\top+(0\oplus J).
$$
Constrain x,z to be squares using two more variables. Add $n-2$ variables $h_j=h_{j-1}L_{jj}^2$ starting at constant $h_0=1$. The cubic objective is $h=h_{n-2}(y^2-xz)=-\det A$ by triangular factorization, even when L has zero pivots.

If $h>0$, invertibility forces $l\ne0$ and this p witnesses an actual strict defeat since $k\le A$. Conversely at first size a true strict defeat admits these records. Choose its interior minimizing probability, apply Cholesky to the first $n-2$ block from §1, and use PSD of both one-site extensions for $x,z\ge0$. Thus the first n with a positive record is precisely the first winning size, and by §2 every maximizer there attains all the conditions of 110 and §1.

The equations have degree at most four. With $m=\binom n2$ the variable count before adding a sphere slack is
$$
 40n+9m+n+1+n(n+1)/2+2+n-2=5n^2+38n+1.
$$
For compactness put $d=\tau(X^2)$. By 110, $H\ge 2.5(\tau X)^4$ and $H\ge .14d^2-.94(\tau X)^4$, hence $H\ge .1d^2$. Thus $\|X\|_{op}<4$, $\|Y\|_{op}<64$ and product roots have modulus at most 16. All quadratic factor variables have absolute value at most 64 and $|A_{ij}|<2000$ from the modulus bounds ($|r|,|u|\le32$). L has row norms at most one, so $|y|<2002$. The probability, recurrence and square constraints now bound all variables by $10^5$. Include one extra variable and the sphere equation $\sum v_i^2=(10^6 N)^2$ on all $N=5n^2+38n+2$ variables, preserving all records.

## 4. A finite test with two trace signatures

Let P now denote the sum of squared residuals of all equations including the sphere, of degree at most eight. For an infinitesimal positive $t$ put
$$
 D=9^N,\qquad \epsilon=t^{D+1},\qquad
 G=\epsilon h-P-\epsilon^2\sum v_i^{10},\qquad q=G-\epsilon t.
$$
In $\mathbb Q(t)[v]$ reduce modulo the derivatives of G. Their total-degree leading monomials $v_i^9$ are relatively prime, hence the derivatives form a Gröbner basis by the product criterion. The quotient has exactly D standard monomials. Write $M_a$ for multiplication by a and $T_b$ for the symmetric form $(x,y)\mapsto\operatorname{Tr}M_{bxy}$. Take signatures using signs at sufficiently small positive t, by congruence elimination over rational functions. Then
$$
 \boxed{\text{a record with }h>0\text{ exists}\quad\Longleftrightarrow\quad
 \operatorname{sig}T_q+\operatorname{sig}T_{q^2}>0.}
$$
This test uses no presumed rational lower gap and needs no regularity condition on the original system.

**Proof.** Over a real closure the signature of $T_b$ is the sum of signs of b at distinct real critical points. Indeed the finite algebra decomposes into local factors. Nilpotents vanish in the trace pairing since their products remain nilpotent. On a real residue factor the reduced pairing is multiplication by the value of b times the positive length. A complex conjugate factor gives the real trace of a complex product times the length, with one positive and one negative direction if the value is nonzero. Thus the sum of the two signatures counts twice the points with $q>0$.

If a positive record exists, evaluating G there gives $G>\epsilon t$. A maximum over all v exists because the even highest powers dominate. It is critical. This argument for arbitrarily small positive real t applies also in a real closure by the transfer principle for real closed fields.

Conversely, any real critical branch with $G>\epsilon t$ is bounded. The sphere penalty alone grows quartically while h grows at most cubically. Hence $P\le\epsilon h$ forces a feasible limit. To see that h there is strictly positive, consider $G/\epsilon$ as a Puiseux series in $\epsilon$ over the reals. This use of real Puiseux series is valid by Newton–Puiseux in characteristic zero, with t the positive $(D+1)$st root. The critical equations and $G/\epsilon$ themselves are defined over $\mathbb Q(\epsilon)$, so this value satisfies the characteristic polynomial of its multiplication matrix of degree D over that field. Any nonzero root tending to zero has order at least $1/D$ in $\epsilon$. Indeed two different powers must tie at the smallest order, with coefficient orders integral and exponent difference at most D. But $G/\epsilon>\epsilon^{1/(D+1)}$ rules this out. Since $h\ge G/\epsilon$, its limit is positive. The same argument by comparing G at a maximizer with its value at each feasible record shows that limits of global maxima select actual maximum h when positive. This proves the test.

**Finite converse at a fixed polynomial trial.** For a rational polynomial B in [108 §3](../../oneside/minorant/README.md) of per-site degree d and certified rank bound R, test just R sites with zero masses allowed. The first-size rank argument there proves sufficiency. Use the compact normalization $\tau(X^2)=1$ of 72. Keep the eigenvalue equations of §3, omit adjugates, replace $g=ab$ by $g^2=a^2b^2$ and $g=j^2$ so the determinant root is nonnegative. Now use only 25 variables per shape plus one square weight, the unit total mass equation and a sphere slack. There are $26R+1$ variables and no edge variables. Use
$$
 h=-\sum_{i,j}w_i^2 w_j^2 B(X_i,g_i,X_j,g_j)
$$
of degree at most $2d+4$. In P use the $(2d+4)$th power of the sphere residual in place of its square, so P dominates h at infinity. Replace the exponent 10 of G by $4d+10$ and D by $(4d+9)^{26R+1}$. The same proof gives the exact universal population test by two specified signatures. The pointwise domination of B in 108 remains a separate obligation. A negative B value by itself does not settle the physical price.

The two procedures replace universal populations at a fixed rank or first size by concrete finite algebras. Even the physical dimension $9^{5n^2+38n+2}$ is prohibitive. This is a completeness and representation result. It supplies neither an executed general solve nor a bound on the first size in the unrestricted problem.

## 5. Exact physical controls

Keep nine of the W points in trace-four units, omitting one positive axis. Replace that axis by $I+\sqrt2 w\Gamma_1$ with $4/5\le w\le1$. Test four targets $T=.93,.94,.95,.96$, leaving the physical pair formula unchanged. By [16 §1](../../support/codes/README.md) the nine-point block is $P=8I+(.14-T)\mathbf1\mathbf1^\top$ and the new column v has eight entries b and one c with
$$
 b=.14(2w^2-1)+2-2w^2-T,\qquad c=.14(2w^2-1)+2(1-w)^2-T.
$$
The new diagonal is $H=8w^2+.14(2w^2-1)^2-T$. The block is PD with nonnegative inverse entries and $v<0$. Hence a negative independent quadratic exists exactly when $F=v^\top P^{-1}v-H>0$, by completion at positive weights. Set $w=(1+4r^2/5)/(1+r^2)$ and $f=(1+r^2)^4 F$. The endpoint at infinity is strictly negative by the leading coefficient. Here the objective f itself is coercive downwards, so take $G=\epsilon f-\epsilon^2r^{10}$ without a penalty P, $D=9$. The test executes exactly over $\mathbb Q(t)$ on the degree-nine quotient. Nondegeneracy of $T_q$ permits computing the second signature via $T_1$ by congruence. An independent rational replay recovers all coefficients from the determinants of the actual ten-site tables at five arguments and checks the critical point count by signs. At $.94$ the value at zero vanishes and the signature test rejects strict defeat. At $.95$ and $.96$ it detects strict defeat. These are controlled changes of threshold. They do not change the crossing claim.

[Checker](check.py) · [Output](check.log) · [Source data](contacts.csv) · [Independent verification](replay.py) · [Replay](replay.log). The general proofs above are analytic. Only the one-variable and synthetic controls were run.

As a separate algebraic negative control take the three by three matrix with diagonal one and off-diagonal $-w$, for $w=3/5$ then $11/20$. Both defeat by uniform weights. Raising all three edges lowers the determinant score from $64/125$ to $961/4000$. Conjugating by $\operatorname{diag}(-1,1,1)$ preserves that score and the entire Schur quadratic on the last two labels. It empties I for the retained first label. The flipped table is copositive by positivity of the first row and the PSD lower block. These are synthetic controls of §§1–2 only.
