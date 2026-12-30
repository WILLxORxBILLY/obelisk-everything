# 36 · A common spinor closes the balanced interval in every orientation

[Weighted rooted identity, Report 33](../radial/README.md) · [Plane representation](../../structure/planes/README.md) · [Angular pair and harmonic lift](../../support/codes/README.md) · [Common-shell rigidity](../../support/triples/README.md) · [Mean-row lemma](Bootstrap.md) · [Verifier](check.py) · [Independent replay](replay.py) · [Lean](Spin.lean)

**Theorem.** At $\kappa=7/172$, every admissible probability law with mean trace one whose positive trace points, after normalization to trace one, have form
$$
 (I+\sqrt a\,H(X))/4,\quad X\in\operatorname{Gr}^+_2(\mathbb R^6),\qquad 2\le a\le5/2
$$
satisfies
$$
 L=64(S+\kappa T)/(1+4\kappa)\ \ge\ 47/50.
$$
Equality holds precisely for W or D, up to a common unitary. Radius, trace and plane may be arbitrarily dependent. There is **no meeting, span, or finite-support hypothesis**. This removes the geometric restriction in [Report 33](../radial/README.md). Together with the [balanced upper switch](../../structure/bridge/README.md) it gives W throughout $[7/172,1/6]$ on this class. Outside the radius band or with split spectra the crossing remains open in general.

The mechanism is to test the entire measure against one common vector. This converts every plane into a real unit vector in eight dimensions, preserving all incident products. A rooted three-point inequality applies there, while the positive harmonic kernels still live on the original planes. The two angular laws in this argument have different second moments, $1/5$ and $1/3$. We charge the discrepancy and the variance created by a common test vector to the actual nonlinear pair cost. The test vector is integrated out in the proof. It introduces no dynamics, instrument, or new rule of the algebra.

## 1. Normalize and take one common lift

Use trace one first. Write $i=1-2/a\in[0,1/5]$, and use the probability $\nu=a\mu/\mathbb E_\mu a$. Draw $(X,i),(Y,j)$ independently from $\nu$. With the notation in Report 33, set
$$
 m=\langle X,Y\rangle,\quad \delta=|X\wedge Y|,\quad
 q_i=\sqrt{(1+i)/2},\quad t_i=\sqrt{(1-i)/2},\quad
 q=q_i q_j,\quad l=q-t_i t_j,\quad b=q+t_i t_j,
$$
$$
 G=(20+20ij-27(i+j))/100,\qquad a_\pm=\max(q,|t_i t_j+m\pm\delta|).
$$
The two product cosines are $m\pm\delta\in[-1,1]$. The exact [pair formula](../../support/codes/README.md#1-units-and-the-actual-pair), with its cost coefficient $4\kappa/(1+4\kappa)=7/50$, gives
$$
 \frac{L-47/50}{(\mathbb E_\mu a)^2}=\mathbb E_{\nu^2}(J-G),
 \qquad J=\tfrac12(a_+^2+a_-^2)-q^2+.18(a_+-a_-)^2.
$$
All terminating decimals are exact. As a function of either clipped magnitude, J is increasing on $[1/2,3/2]^2$, since $1.36/2-.36(3/2)>0$. This box contains both magnitudes. In particular lower clipping past the negative threshold never invalidates a bound obtained by replacing the smaller input with q.

Suppose a law attains nonpositive mean excess. Minimize $\mathbb E(J-G)$ over all laws on the compact product of the mark interval and the plane space. The pair function is continuous, so the minimum is attained. For a minimizing law, its row potential $\overline{J-G}$ is constant on its support and nonpositive, by first variation toward a point and integration. Here a bar averages the second draw conditional on the first. The minimization is on the **actual** cost.

Let $\psi$ be uniform on the complex unit sphere in four dimensions, independent of the law and common to a whole sampled configuration. Map X to $H(X)\psi$ in real dimension eight. Its norm is one. For each pair its real inner product is
$$
 x=m_\psi=m+\delta\xi,\qquad
 \xi\text{ has density }3(1-\xi^2)/4\text{ on }[-1,1].
$$
Indeed the half anticommutator has eigenvalues $m\pm\delta$ of multiplicity two by the [plane formula](../../structure/planes/README.md). The mass on one eigenspace of a uniform complex vector has density $6s(1-s)$ by grouping two pairs of uniform simplex coordinates. Use $\xi=2s-1$. The point mass case $\delta=0$ uses the same formula. Write a tilde for expectation over $\psi$. Thus $\widetilde x=m$, $\operatorname{Var}_\psi x=\delta^2/5$. Different pairs need no independence over the spinor.

Use
$$
 p(x)=(x-l)_+,\quad n(x)=(l-x)_+,\quad
 g(x)=(x+b)p(x),\quad w(x)=(2-b-x)p(x).
$$
Then $g+w=2p$, $0\le w\le g$, and $\widetilde g\le J$ by convexity and the two endpoint costs. The [mean-row lemma](Bootstrap.md) applies since the mean endpoint g is bounded by J. With $h_\psi=\overline{x}$ it gives
$$
 \mathbb E_{X,i,\psi} h_\psi^2\le (4/9)\mathbb E m. \tag{1}
$$
The bound uses a **uniform** auxiliary scalar on $[-1,1]$ for harmonic positivity, separate from the actual spinor density.

## 2. Reroot before averaging the spinor

Use $s_i=(q_i+t_i)/\sqrt2$, $d_i=(q_i-t_i)/\sqrt2$, $f_i=s_i+9d_i/2\ge1$, $U_i=f_i^{-3}$, $\alpha_{ij}=f_i/f_j$. The following coefficients are those of [Report 33, §2](../radial/README.md#2-a-weighted-rooted-inequality).
$$
 P_i=(10+10i^2-27i)/100,\quad A_i=.2-3P_i/2,\quad H_i=i+3P_i/2,
$$
$$
 K_i=A_i+iH_i+(1-i)P_i/2,\qquad D_i=A_i^2-iH_i^2-(1-i)P_i^2/4.
$$
For clarity the full row estimate used here is
$$
 0\ge\mathbb E_{X,i}\big[\overline{L_{ij}(x)}
   - B_i(\bar l-i+3(\bar p-P_i)/2)^2 - J_i(\bar p-P_i)^2-.18 h_\psi^2\big], \tag{2}
$$
$$
 L_{ij}(x)=U_i[-D_i-2\alpha_{ij}(A_i x+H_i l)n(x)-K_i p(x)],
 \quad B_i=\frac{1}{9f_i-50/9},\quad J_i=\frac{U_i(1-i)}4.
$$
This holds at **each** spinor. To see why the dimension causes no loss, take the weighted mean of the image leaf vectors with weights $\alpha_{ij}n(x)$. Its squared projection onto the image root is at most the squared norm. Expand the norm on two independent leaves conditional on the root and spinor, bound their product by $l_{jk}+p(x_{jk})$, and apply $2uv\le u^2+v^2$ to the weights in the latter term. The identity $U_i\alpha_{ij}^2=U_j\alpha_{ji}$ permits exchange of root and first leaf. This gives (2) of Report 33 with $x$ throughout, using only unit vectors. Its affine expansion and the bound by a single squared increment there are unchanged. The only change to the final square estimate is
$$
 (a-h)^2/(9f_i)\le B_i a^2+.18h^2.
$$
No sign of the row potential is required at fixed spinor.

Set $r=(G-2P_i)/2$, $y=l-i+3r/2$, $e=\bar G-\overline{\widetilde g}\ge0$ and define
$$
 O_{ij}=B_i y^2+J_i r^2,\quad X_{ij}=3B_i y/2+J_i r,\quad
 Y_{ij}=G(9B_i/16+J_i/4),\quad R_i=9B_i/4+J_i.
$$
The verifier proves $X_{ij}+Y_{ij}<A=.054$ and $-X_{ij}+Y_{ij}<B=.046$ in both orders. Average the two negative squares of (2) over the spinor. For the squares of the means we have
$$
 \overline{\widetilde p}-P_i=\bar r+(\overline{\widetilde w}-e)/2,\qquad
 \overline{\widetilde w}+e\le\bar G .
$$
The [convexity argument of Report 33, §3](../radial/README.md#3-removing-the-row-errors) bounds the sum of the two positively weighted mean squares by $\bar O+A\overline{\widetilde w}+Be$. Explicitly, replace $\overline{\widetilde w}-e$ by a random choice of $G,-G,0$ with probabilities $\overline{\widetilde w}/\bar G,e/\bar G$ and the remainder, using the same probabilities at every leaf. Jensen's inequality and expansion give the bound. The extra sum of variances is
$$
 R_i\operatorname{Var}_\psi \bar p\ \le\ R_i\overline{\operatorname{Var}_\psi p},
$$
by Jensen on the centered functions. For the functions $k_i>B$ below, row stationarity gives
$$
 -Be\ge k_i\overline{\widetilde g-G}+(k_i-B)\overline{J-\widetilde g}
$$
because the right side differs from the left by $(k_i-B)\overline{J-G}\le0$. Combine with (1), so that $.18\,\mathbb E h_\psi^2\le.08\,\mathbb E m$.

## 3. The two angular laws

Let $\operatorname{sym}$ average both orders of a pair. Write
$$
 D=\operatorname{sym}(U_iD_i+O_{ij}),\quad E=\operatorname{sym}(U_i\alpha_{ij}A_i),\quad
 F=\operatorname{sym}(U_i\alpha_{ij}(A_i+H_i)),\quad K=\operatorname{sym}(U_iK_i),
$$
$$
 R=\operatorname{sym} R_i,\quad t=\operatorname{sym} k_i,\quad \gamma=t-B,\quad
 C=.08+c_i c_j,\quad H=h_i h_j,\quad Z=z_i z_j.
$$
Here $c_i,h_i,z_i,k_i$ are the four scalar functions of §6, with $h_i$ unrelated to $h_\psi$. Define the two-piece quadratic
$$
 \Phi(x)=-D-tG-Cx-2(E x+(F-E)l)n(x)-K p(x)+t g(x)-A w(x)
$$
and the comparison cubic
$$
 V(m)=\Phi(m)-H(m^2-.2)-Z(m^3-3m/7).
$$
From (2) and the preceding charges we have
$$
 0\ge\mathbb E_{\nu^2}
 [c_i c_j m+\widetilde\Phi+\gamma(J-\widetilde g)-R\operatorname{Var}_\psi p].
$$
It suffices to prove the following pointwise inequality, strict unless $i=j=0$ or $i=j=1/5$.
$$
 V(m)+\widetilde\Phi-\Phi(m)+\gamma(J-\widetilde g)-R\operatorname{Var}_\psi p
 \ \ge\ \delta^2(H/3+m Z). \tag{3}
$$
Indeed the remaining terms on the right after substituting are the three positive semidefinite kernels
$$
 c_i c_j m,\qquad H(m^2+\delta^2/3-.2),\qquad Z(m^3+m\delta^2-3m/7)
$$
by the [harmonic lift](../../support/codes/README.md#3-harmonic-lift-in-every-degree). The factor $1/3$ uses the uniform law on the interval. Directly replacing it by the spinor variance $1/5$ would lose the positivity argument.

The verifier proves $V\ge0$ in §6. Write $\Phi_-,\Phi_+$ for the polynomial continuations from below and above l. Their quadratic coefficients are $2E,t+A$ and
$$
 \Phi_+(x)-\Phi_-(x)=(x-l)[P+Q(x-l)],\quad
 P=t(l+b)-K-A(2-b-l)-2F l>0,\quad Q=t+A-2E>0.
$$
Set $T=1+l$, $c=H/3+l Z-2E/5$ and $f=5(l+b)\gamma/16$.

## 4. Lower half, including both clipping boundaries

Suppose $m=l-\rho$, $0\le\rho\le T$. Since $\Phi\ge\Phi_-$, the spinor gain in the quadratic is at least $2E\delta^2/5$. Let $v=(\delta-\rho)_+$. Then $a_+\ge q+v$ and $p(x)\le v\xi_+$. Using $\mathbb E\xi_+=3/16$ and $\mathbb E\xi_+^2=1/10$ gives
$$
 J\ge (l+b)v/2+.68 v^2,\quad \widetilde g\le 3(l+b)v/16+v^2/10,\quad
 \operatorname{Var}_\psi p\le v^2/10.
$$
Thus (3) follows if
$$
 V(l-\rho)-(c-\rho Z)\delta^2+fv+(.58\gamma-R/10)v^2\ge0. \tag{4}
$$
In addition to $V\ge0$ the verifier proves
$$
 V(l-\rho)\ge(c-\rho Z)\min(\rho,T-\rho)^2. \tag{5}
$$
This settles $v=0$, since $\delta\le1+m=T-\rho$. For $v>0$ we have $2\rho+v\le T$. Subtract (5) from (4) and divide the remaining expression by v. It suffices that
$$
 f-(2\rho+v)(c-\rho Z)+(.58\gamma-R/10)v\ge0.
$$
At fixed $\rho$ this is affine in v. At zero it is positive by $2Z f-c^2>0$. At $v=T-2\rho$ it is affine in $\rho$, with endpoint values $f-T(c+R/10-.58\gamma)>0$ and $f-T(c-ZT/2)>0$. All three checks are in the certificate.

## 5. Upper half

For $m\ge l+\delta$ the two magnitudes are both in the upper branch. Thus
$$
 \widetilde\Phi-\Phi(m)=(t+A)\delta^2/5,\quad
 J-\widetilde g=1.52\delta^2,\quad \operatorname{Var}_\psi p=\delta^2/5 .
$$
Use $V\ge0$ and the certified inequality $(t+A-R)/5+1.52\gamma>H/3+Z$.

It remains to take $m=l+u\delta$ with $\delta>0$, $0\le u\le1$. Integrating the negative tail gives
$$
 N=\mathbb E(-u-\xi)_+=(1-u)^3(3+u)/16,\qquad
 N_2=\mathbb E(-u-\xi)_+^2=(1-u)^4(4+u)/40.
$$
In particular $N\le3(1-u)/16$, $N_2\le(1-u)^2/10$, also immediate by bounding $(-u-\xi)_+\le(1-u)(-\xi)_+$. Since $p/\delta=(u+\xi)_+$,
$$
 \widetilde g=(l+b)\delta(u+N)+\delta^2(u^2+1/5-N_2),\quad
 \operatorname{Var}_\psi p\le\delta^2(1/5-N_2-2uN).
$$
The lower bound $J\ge q\delta(1+u)+.68\delta^2(1+u)^2$ gives
$$
 \gamma(J-\widetilde g)\ge f(1-u)\delta+\gamma(.48+1.36u-.32u^2)\delta^2 .
$$
The hinge identity gives $\Phi(x)\ge\Phi_+(x)-Q n(x)^2$, hence
$$
 \widetilde\Phi-\Phi(m)\ge[(t+A)/5-Q(1-u)^2/10]\delta^2.
$$
Use $\delta\le(1-l)/(1+u)$ and $m\le(l+u)/(1+u)$. After division by $\delta^2$ and multiplication by $1+u$, (3) follows from $V\ge0$ and positivity of
$$
 (1+u)\left[\frac{t+A}5-\frac{Q(1-u)^2}{10}+\frac{f(1-u^2)}{1-l}
 +\gamma(.48+1.36u-.32u^2)-R(1/5-N_2-2uN)-H/3\right]-(l+u)Z. \tag{6}
$$
All seven degree-six Bernstein coefficients are strictly positive on the closed mark square.

## 6. Exact certificate

Use the interpolation convention of [Report 33, §4](../radial/README.md#4-replaying-the-closed-square). For $x=5i$ evaluate $(1-x)a+x b+x(1-x)(c+d x+e x^2)/100000$. Set $w_0=.21560$, $Z_0=.05730$, $u_*=U_{1/5}$ and
$$
 Z_1=(8-6u_*)7/384,\quad H_1=u_*/4+Z_1,\quad
 k_*=(16H_1-8/5+(60/7-4/5)Z_1)/10.
$$

| Function | a | b | c | d | e |
|---|---:|---:|---:|---:|---:|
| $c_i$ | $\sqrt{w_0-.18-4Z_0/7}$ | 0 | −1000 | 0 | 0 |
| $h_i$ | $\sqrt{w_0}$ | $\sqrt{H_1}$ | 2299 | −892 | 517 |
| $z_i$ | $\sqrt{Z_0}$ | $\sqrt{Z_1}$ | 1467 | −1329 | 674 |
| $k_i$ | $w_0$ | $k_*$ | −738 | −751 | 638 |

Write $V_0=V(l)$ and $V(l-\rho)=V_0+\rho(V_1+V_2\rho+Z\rho^2)$. The checks for $V\ge0$ are the ones in Report 33 with the new constants. Explicitly, test $Z>0$, $V_0,V(1),V(-1)\ge0$ and $V'_+(l)>0$. On the upper interval the derivative is concave, so a minimum occurs at an endpoint. On the lower interval either branch 3 tests $4Z(V_1+V_0/T)>V_2^2$ away from its contact, or branch 4 tests $V_2+2ZT<0$. In the latter case the quadratic $V_1+V_0/T+V_2\rho+Z\rho^2$ decreases to $V(-1)/T$.

For (5) on $[0,T/2]$ repeat this quadratic test with $(V_2,Z,T)$ replaced by $(V_2-c,2Z,T/2)$, branches 15 and 16. Its right endpoint uses (5) at $T/2$. On $[T/2,T]$ the left minus right of (5) is a cubic. Test the four Bernstein coefficients on each quarter interval using the endpoint values and the endpoint derivatives multiplied by $T/12$. These are positive except at the allowed endpoint. For (6) the primary code tests the coefficients multiplied by 6000, using the four column identities in [Lean](Spin.lean). The replay computes them separately by interpolation in the scalar u.

The only exact zeros needed in the enclosure argument are $V_0,V(1),V(-1)$ at the W corner and $V_0,V(1)$ and the first discriminant at the D corner. At W they follow from the identity in Spin.lean. At D the lower cubic is $Z_1\rho(\rho-4/5)^2$ and $V(1)=0$ by [Radial.lean](../radial/Radial.lean). All other inequalities used are strict. In particular (3) is strict for any pair of marks except possibly at one of these two diagonal corners.

[check.py](check.py) uses 96-bit Arb enclosures for central values and interval partial derivatives over each closed dyadic box in $(5i,5j)$. Subtract the half-width times the sum of the absolute derivative bounds, or use inward derivative bounds for the exact corner zeros. The [ledger](mesh.csv) records bounds in actual marks, both branches and a lower enclosure of the smallest test, rounded down in units $10^{-13}$. At a corner this includes inward derivatives in place of the vanishing tests. It is not a bound on the final variational slack. [replay.py](replay.py) checks the dyadic cover and proves signs anew with integer intervals scaled by $10^{24}$, directed division and integer square roots. It uses the supplied branch choices and ignores the reported margins for sign certification. Both reject disabled assertions. There are 5,203 accepted cells, 260 extra quarterings on replay, and no unproved cases. The Lean controls prove scalar identities and inequalities only. The integral argument and the closed-square checks are separate.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Spin.lean
~~~

Use python-flint 0.9 for the primary check, and Lean 4.36 with matching Mathlib. To regenerate the ledger add --write to the primary check. [Primary log](check.log) · [Independent log](replay.log) · [Lean axiom report](lean.log).

## 7. Rigidity and arbitrary traces

Taking expectations in (3) now forces the pair of marks to belong almost surely to the two diagonal corners. Independence requires one constant contact mark. The [common-shell theorem](../../support/triples/README.md) gives minimum zero excess and exactly W or D respectively. This rules out a negative minimum. Every equality law is therefore a minimizer and satisfies the same argument. Undoing the radius weight at a constant mark leaves the law unchanged.

For general traces restrict to positive trace, divide each such operator by its trace and weight by its trace squared. The total weight is at least one by the mean trace assumption, strictly unless the trace is one almost surely. Nonnegativity of omitted pair costs and homogeneity give the bound multiplied by the square of this total weight. If infinite, apply this argument with a finite positive trace cutoff and let the cutoff increase. Thus equality forces trace one almost surely and the same common-unitary classification.
