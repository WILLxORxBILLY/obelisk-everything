# 191 · A quadratic angular price at the double contact

[Balanced reference proof 36](../../boundary/lift/README.md) · [Mean-row bound](../../boundary/lift/Bootstrap.md) · [Root expansion and scalar bound 33](../../boundary/radial/README.md) · [Earlier angular test 186A](../../frontier28/spin/Angular.md) · [Harmonic lift 16](../../support/codes/README.md) · [Rigidity 14](../../support/triples/README.md)

## Theorem

Use the marked oriented unit simple bivectors of Report 36 in $\mathbb R^6$. Draw two independently from a common Borel probability, with arbitrary dependence within a draw. Their marks are $i,j\in[0,1/5]$, their inner product is $m$ and their wedge norm is $d$. Thus $|m|+d\le1$. Put

$$
 q=\sqrt{(1+i)(1+j)}/2,\qquad
 l=q-\sqrt{(1-i)(1-j)}/2,\quad b=2q-l,\quad
 G=.2+.2ij-.27(i+j).
$$

Let $a=m-l$, $p=a_+$, $g=(m+b)p$, $w=(2-b-m)p$, $h=.999d$. Write the old endpoint price as

$$
 j_h=\begin{cases}0&a\le-h,\\
 q(a+h)+.68(a+h)^2&-h\le a\le h,\\
 g+1.72h^2&a\ge h.
 \end{cases}
$$

Define the reduced price

$$
 J^\sharp=\begin{cases}
 \min\{j_h,[g+(.42+.55m_+)d^2-.001|a|(1-m)]_+\}&a\ge-.001,\\
 j_h&a<-.001 .
 \end{cases}
$$

**If almost every pair with $a<-.001$ has $d\le3/8$, then $\mathbb E(J^\sharp-G)\ge0$. Equality occurs just at the W or D law up to one common unitary.** In particular the double contact $a=0$ needs only quadratic payment at *every* wedge norm. For W marks the new payment there is $.42d^2$, compared with $.4995d+.68(.999d)^2$ before. The old proof lifts to a common spinor and creates a linear activation. This proof keeps the original bivectors throughout the three-point inequality. A new certificate pays the remaining angular second and third harmonic terms.

Here is also a continuous bound for **every** marked law. Use $H,Z,t,V$ defined below, $A=.054$, $B=.046$, $\gamma=t-B$ and

$$
 c_m=H/3+mZ,\qquad R=c_m d^2-V(m),\qquad
 F_*=G-.052+.552m+.833(m^2+d^2/3-.2)+.556(m^3+md^2-3m/7).
$$
$$
 J=\max\{.99g,F_*,g+R/\gamma,g+R/(t+A)\}.
$$

Then $\mathbb E(J-G)\ge0$ without a wedge cutoff. In the stated range $J\le J^\sharp$. One may always use $\max(J,J^\sharp)$ and retain that expectation bound. This is a certificate on the angular variables. A transfer to an actual spectral law still requires a lower comparison to the supplied independent-product cost, with normalizations as in 36. In particular $J\le j_h$ has not been proved for the whole lower hemisphere.

## 1. Population proof with signed error

Minimize the continuous $\mathbb E(J-G)$ on the compact marked space. The product-probability map is weakly continuous. A minimizer of nonpositive value exists since W has zero by direct substitution. Write a bar for integration over one independent leaf holding the root fixed. First variation towards every atom gives $\overline{J-G}\le0$ almost surely by equality with the minimum on the support.

By $J\ge F_*$, nonnegativity of the degree-one and degree-three harmonic expectations implies
$$
 \mathbb E(m^2+d^2/3-.2)\le .052/.833.
$$
The projection estimate in [36a](../../boundary/lift/Bootstrap.md) gives
$$
 \mathbb E\bar m^2\le (.2+\sqrt{(.8+4/27)\,52/833})\mathbb E m
 <(4/9)\mathbb E m
$$
when $\mathbb E m>0$, and zero otherwise. Indeed the bare row square is at most the averaged common-spinor row square by Jensen. Only this projection bound is needed from 36a.

Use the exact notation $s_i,d_i,f_i,U_i,\alpha_{ij},P_i,A_i,H_i,K_i,D_i,B_i,J_i,L_{ij}$ of [36 §2](../../boundary/lift/README.md#2-reroot-before-averaging-the-spinor). Its (2) applies with $x=m$ and $h_\psi=\bar m$. To recall its content, bound the squared projection of the $\alpha_{ij}(l-m)_+$-weighted leaf mean onto the root by its squared norm. On two independent leaves expand that norm, majorize their dot product by $l_{jk}+p_{jk}$, then use twice the product of the weights bounded by the sum of their squares on the last term. Reroot by $U_i\alpha_{ij}^2=U_j\alpha_{ji}$. Completing the squares as in 33 §2 and 36 gives
$$
 0\ge\mathbb E\big[\overline{L_{ij}(m)}
 -B_i(\bar l-i+3(\bar p-P_i)/2)^2-J_i(\bar p-P_i)^2-.18\bar m^2\big].
$$
This step needs no spinor distribution or pointwise lower bound by $g$.

Let $r=(G-2P_i)/2$, $y=l-i+3r/2$, $O=B_i y^2+J_i r^2$, $X=3B_i y/2+J_i r$, $Y=G(9B_i/16+J_i/4)$. Set $e=\bar G-\bar g$, possibly negative. Since $0\le w\le g$ and $J\ge.99g$,
$$
 \bar p-P_i=\bar r+(\bar w-e)/2,\qquad -\bar G\le\bar w-e\le (101/99)\bar G.
$$
The verifier proves $X+(101/99)Y<A$ and $-X+Y<B$ in both orders. Express $\bar w-e$ as a convex average of zero and one of $(101/99)G,-G$ averaged over the independent leaf. Jensen and expansion bound the two positive squares by
$$
 \bar O+A(\bar w-e)_++B(e-\bar w)_+
 \le\bar O+A\bar w+B e_++A e_-,
$$
where $e_-=(-e)_+$. Equality in this chain forces $\bar w=e=0$ by the two strict coefficient tests and the second inequality.

Write $D_+=\overline{(J-g)_+}$ and $D_-=\overline{(g-J)_+}$. For $k_i>B$, $D_+-D_-\le e$ gives
$$
 -B e_+-A e_-\ \ge\ -k_i e+(k_i-B)D_+-(k_i+A)D_- .
$$
Subtract the right side and use $k_i-B$ times the slack for $e\ge0$, plus $(A+B)D_-$. For $e\le0$ use $k_i+A$ times that slack plus $(A+B)D_+$. Thus a negative change of price costs more than a positive one earns. Equality with $e=0$ forces $D_+=D_-=0$.

Take $D,E,F,K,C,H,Z,t$ as in [36 §3](../../boundary/lift/README.md#3-the-two-angular-laws) with our new features below. In particular $C=.08+c_i c_j$, $H=h_i h_j$, $Z=z_i z_j$, and $t=(k_i+k_j)/2$. Write
$$
 V(m)=-D-tG-Cm-2(Em+(F-E)l)(l-m)_+-Kp+tg-Aw
      -H(m^2-.2)-Z(m^3-3m/7).
$$
Symmetrize the preceding bounds, using $.18\mathbb E\bar m^2\le.08\mathbb E m$. The result is
$$
 0\ge\mathbb E\left[c_i c_j m+H(m^2+d^2/3-.2)+Z(m^3+md^2-3m/7)
 -R+\min\{\gamma(J-g),(t+A)(J-g)\}\right].
$$
The first three expectations are nonnegative by [16 §3](../../support/codes/README.md#3-harmonic-lift-in-every-degree). The final difference is pointwise nonnegative by definition of $J$. Hence all slacks vanish, $e=\bar w=0$ and $J=g$ almost surely. The minimum is zero and any minimizer has $R=0$ almost surely.

## 2. Exact constants and closed-square tests

Use 36 §6 interpolation with denominator **1,000,000**. For $x=5i$ the formula is $(1-x)a+xb+x(1-x)(c+dx+ex^2)/10^6$. Put $W_0=.280626$, $Z_0=.090138$, $u=U_{1/5}$, $Z_1=.14$, $H_1=u/4+Z_1$, $C_1=96Z_1/175+.06u-.08$, $k_1=10(-.016+.16H_1+Z_1(3/35-.008))-2C_1$.

| feature | a | b | c | d | e |
|---|---:|---:|---:|---:|---:|
| $c_i$ | $\sqrt{W_0-.18-4Z_0/7}$ | $\sqrt{C_1}$ | 84763 | −162077 | 45890 |
| $h_i$ | $\sqrt{W_0}$ | $\sqrt{H_1}$ | 79119 | −119809 | 47016 |
| $z_i$ | $\sqrt{Z_0}$ | $\sqrt{Z_1}$ | 7818 | 63321 | −109985 |
| $k_i$ | $W_0$ | $k_1$ | 39973 | −83496 | 14446 |

Write $T=1+l$, $U=3/8$, $c=H/3+lZ$ and $V(l-\rho)=V_0+\rho(V_1+\rho(V_2+Z\rho))$. The following tests hold on the whole mark square in addition to the two signed row tests.
$$
 Z>0,\quad k_i>B,\quad t+A<1/2,\quad
 H/3<.42\gamma,\quad H/3+Z<.97\gamma,\quad c<.49\gamma.
$$
$$
 V_0,V(1),V(-1)\ge0,\quad V'_+(l)>.01,\quad -V'(1)>.01,\quad V_1>.05,\quad V_2>-.5.
$$

On $m\ge l$, the two inner Bernstein coefficients of the cubic are $V_0+(1-l)V'_+(l)/3$, $V(1)-(1-l)V'(1)/3$. Hence $V\ge .01(m-l)(1-m)/(1-l)$. For $m=l-\rho$, $0\le\rho\le T$, one has $V\ge0$ by the same branches 3 and 4 as 36. Specifically, either $4Z(V_1+V_0/T)>V_2^2$, or $V_2+2ZT<0$, so the quadratic $V_1+V_0/T+V_2\rho+Z\rho^2$ is positive or decreasing to $V(-1)/T$. The first test may be equality at D. Thus $V>0$ except possibly on the two diagonal mark corners.

For $0<\rho\le U$ we certify
$$
 V(l-\rho)>(1.003c-\rho Z)\rho^2.
$$
Apply the same quadratic test with $(V_2,Z,T)$ replaced by $(V_2-1.003c,2Z,U)$ and check strict positivity of this difference at $U$. For $U\le\rho<T$ we certify
$$
 V(l-\rho)>(c-\rho Z)\min(U,T-\rho)^2.
$$
Use the four Bernstein coefficients of the actual cubic difference on each quarter of $[U,T-U]$, then on $[T-U,T]$. The shared endpoints are checked once, with possible zero at $T$ alone. These finite tests cover the entire continuum. At W, $V_0,V(1),V(-1)$ vanish exactly. At D, $V_0,V(1)$ and the first discriminant vanish since the lower cubic is $Z_1\rho(\rho-4/5)^2$. Both corner identities are in [Angular.lean](Angular.lean).

## 3. Transfer and rigidity

For the scalar floor $F_*$ use the inequality in [33 §1](../../boundary/radial/README.md#1-one-common-five-space). It gives $F_*\le g-.012+(.833/3+.556m)d^2$. For the endpoint comparison apply that scalar inequality instead to the uniform average over $[m-h,m+h]$. Convexity of $g$ bounds its mean by the endpoint average, at most $j_h$. Replacing $h^2$ with $d^2$ costs at most $(.833/3+.556)(1-.999^2)<.012$. Thus $F_*\le j_h$. On $a\ge-.001$ the other price in the minimum also dominates $F_*$ by the direct scalar inequality, since $.42+.55m_+>.833/3+.556m$ and $.001|a|(1-m)\le.002$ there. Both prices dominate $.99g$ by $g\ge p$.

For $a\ge0$, $c_m\le\gamma(.42+.55m)$ by affine interpolation. The upper Bernstein estimate pays the negative increment $.001a(1-m)$ even at rate $t+A$. Also $j_h-g\ge1.18h^2$ for $d>0$ in this region. On $0\le a\le h$ this follows by concavity in $a$ and the endpoint values, using $q\ge1/2$ and $h\le1$. Hence $J\le J^\sharp$.

For $a=-\rho<0$, $c_m<.49\gamma$. When $\rho\le.001$, $V>.049\rho$ pays $.001\rho(1-m)$ and the proposed quadratic coefficient covers $c_m/\gamma$ by the same interpolation, or the $m=0$ bound for negative $m$. For comparison with $j_h$, first take $0<\rho\le U$. When $c_m\ge0$, the strengthened test gives $V>c_m\rho^2/.999^2$. For $h>\rho$ the extra debit divided by $\gamma$ is bounded by
$$
 \frac{.49}{.999^2}(h+\rho)(h-\rho) < q(h-\rho),
$$
since $h+\rho\le .999+.001$ if $\rho\le.001$, and $h+\rho\le2U$ otherwise by the wedge hypothesis. For $h\le\rho$ there is no extra debit. When $c_m<0$ simply use $V\ge0$. For $U\le\rho\le T$, use $d\le\min(U,T-\rho)$ and the last cubic test. This proves the claimed domination with all boundary cases.

For equality $J^\sharp=J=g$ and $R=w=0$ almost surely. If $m>l$ then $w=0$ implies $m=b=1$, so $d=0$. At $m=l$ both alternatives are strictly positive for $d>0$. Below $l$ the proof gives $R<0$ whenever $d>0$ and $j_h=0$. If instead the other price vanishes for $0<\rho\le.001$ then $(.42+.55m_+)d^2\le.001\rho(1-m)$ and $V>.049\rho$ again gives $R<0$. Consequently $d=0$ almost surely and $V=0$ forces a single endpoint mark by independence. Now $b=1$ and $g$ is the actual balanced cost after baseline subtraction. [Report 14](../../support/triples/README.md) gives precisely W and D. Both attain equality by their rows.

## 4. An endpoint obstruction to removing the cutoff by changing the coefficients

The restriction above is substantive. At W marks take $X=e_1\wedge e_2$ and $Y=-(e_1+e_3)\wedge(e_2+e_4)/2$. This gives $m=-1/2,d=1/2$, both clipped magnitudes at baseline, $J^\sharp=0$ but $V=.01135475$ and $R=.0007635>0$ for the certified features.

**No retuning of the three harmonic coefficient kernels alone can make the bare proof charge all angles, even using the actual balanced price with both clips.** More precisely, keep the rooted comparison $D,E,F,K,G$ of §1, including its square charge $O$. Allow an arbitrary symmetric $C$, arbitrary positive semidefinite coefficient kernels $H,Z$ on marks of any rank, and $t=(k_i+k_j)/2$ with arbitrary $k_i$. One may also change the coefficient of $w$ since it vanishes on the tests below. It is impossible to have
$$
 V(m)\ge (H/3+m Z)d^2
$$
on every pair where the true balanced angular price equals $g$. This is the necessary pointwise condition of the bare decomposition at those pairs. The obstruction uses W and D mark corners and two mixed pairs. It concerns this certificate, without any claim that a population realizes only those pairs.

**Endpoint constraints.** Use subscripts W and D on coefficient kernels for the two diagonal corners. At W marks the linear combination $V(1)+8V(0)+V(-1)$ vanishes identically. At D marks $V(1)+10V(.2)+5V(-.6)$ vanishes identically. Both follow by substitution, or averaging over their exact cosine rows. All these contact tests have $d=0$. Nonnegativity forces every value there to be zero. With $w_0=H_W$ the W tests give $k_W=w_0$ and
$$
 V(-\rho)=\rho\{w_0-.1-Z_W+(.1-w_0)\rho+Z_W\rho^2\}.
$$
The left derivative in $\rho$ at 1 must be nonpositive by the $d=0$ tests, hence $Z_W\le(w_0-.1)/2$. At D set $z=Z_D$, $u=U_{1/5}$. The lower cubic in $\rho=.2-m$ must have a double zero at $.8$ by nonnegativity, so it equals $z\rho(\rho-.8)^2$, also if $z=0$. Comparing coefficients gives
$$
 H_D=u/4+z,\qquad C_D=3u/50+96z/175,\qquad k_D=.28u+1.28z .
$$

**Mixed constraints.** Use marks $0,1/5$. Put $r=\sqrt{.3}$, $m=-\sqrt{.2}$, $l=m+r$, $L=-l/m>0$. Test the pairs with $(m',d')=(l,0)$ and $(m,r)$. The two cosines of the latter are $l,-b$. Thus both prices including negative clipping are zero, and $g=w=0$. The angles are attainable since $m'\pm d'$ lie in $[-1,1]$. For example if they are $\cos(\alpha\mp\beta)$ take $X=e_1\wedge e_2$ and $Y=(\cos\alpha\,e_1+\sin\alpha\,e_3)\wedge(\cos\beta\,e_2+\sin\beta\,e_4)$.

Add the second inequality times $L$ to the first. The unknown mixed $C$ cancels and one needs
$$
 0\le -(1+L)[D+.146(w_0+.28u+1.28z)/2]-2L(Em+(F-E)l)r+P H_{WD}+Q Z_{WD}
$$
where $P=.2-l^2-.1L>0$, $Q=l(.5-l^2)>0$. Here $D$ is the mixed symmetrized square charge, since the two endpoint $D_i$ vanish. Positivity of each two-by-two coefficient matrix gives, for $k=.884$, $t'=1.25$,
$$
 2H_{WD}\le k w_0+(u/4+z)/k,\qquad
 2Z_{WD}\le t'(w_0-.1)/2+z/t'.
$$
After these substitutions the upper bound on the right side is strictly below
$$
 -.0008-.00001 w_0-.00004 z < 0 .
$$
The [exact dual check](obstruction.py) evaluates the three coefficients twice by 128-bit Arb and by independent rational intervals with directed integer square roots. Both return upper bounds $(-826,-17,-47)\times 10^{-6}$ rounded toward zero. This proof permits unrestricted signs of all mixed coefficients. Additional population consistency, a different rooted inequality or a separate support argument is necessary to go beyond this obstruction.

## Replay

Run `sh verify.sh` here with Python, python-flint 0.9 and Lean 4.36 with matching Mathlib. [Log](verification.log) · [Arb verifier](cert.py) · [Independent integer verifier](replay.py) · [Accepted cells](mesh.csv).

The first proof uses 96-bit Arb enclosures at the center and partial derivative intervals on the full closed box in $5i,5j$. It subtracts half-width times the sum of absolute derivative bounds. For the six corner zeros it uses the inward derivative bounds and the corner identities. Each ledger row records the lower margin rounded down to units $10^{-13}$ and two branch choices. These are constituent tests, not variational margins. The second proof checks the exact dyadic cover, recomputes signs by integer intervals at scale $10^{24}$ with directed square roots and divisions, and derives the cubic Bernstein coefficients separately from power coefficients. It needs no stated ledger margins to infer signs. There are 10,402 accepted cells and 776 extra quarterings in the independent proof. The script rejects a duplicate box, tests the two different orders of contact and a signed debit, and checks Lean algebraic lemmas. The population and integral arguments are written proofs. The fixed-dimensional verification cost is linear in accepted and refined cells for the interval calculations, with the ledger retained for replay. No experimental acquisition or execution is inferred.
