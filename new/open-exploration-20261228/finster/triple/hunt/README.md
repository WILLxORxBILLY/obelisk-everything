# 40 · A common real spinor excludes a full six-dimensional family

[Angular pair formula and the earlier rank-four certificate](../../support/codes/README.md) · [Indefinite product pairing](../../geometry/README.md#products-in-indefinite-signature) · [Earlier split estimate](../../joint/tube/README.md) · [New exact ledger](boxes.csv) · [Independent replay](replay.py)

## Result

At $\kappa=7/172$ use $L=64(S+\kappa T)/(1+4\kappa)$. W and D give $47/50$. Multiply physical trace-one shapes by four, write $\tau=\operatorname{tr}/4$ and parameterize each by

$$
X=I+R U+E,\qquad \operatorname{eig}(X)=(1+R\pm p,1-R\pm q),\quad
R\ge1,\quad 0\le p\le R+1,\quad 0\le q\le R-1 .
$$

Here $U$ is $+I$ on the positive group, $-I$ on the negative group, with a measurable choice of padding on zero slots. Thus $[U,E]=0$, $\tau E=\tau EU=0$ and $\tau E^2=e^2=(p^2+q^2)/2$. Put
$$
 a=R^2,\quad A=\mathbb E a,\quad G=\mathbb E\sqrt{\det X},\quad
 B=\mathbb E\min(213e^2,4a).
$$
The law is arbitrary. In particular the separation, eigenvalue splitting, eigenbasis and masses can all depend on each other.

**Theorem.** If the projected involutions U are simultaneously real in some unitary basis, then
$$
 \begin{aligned}
 L&\ge 1+A^2/400 &&\text{for balanced spectra } (e=0),\\
 L&\ge 24/25+A^2/2000 - 2AB - \tfrac7{50}\big((A-1)^2-G^2\big)
    &&\text{for all spectra}. \tag{1}
 \end{aligned}
$$
There is no radius band, no lower bound on either eigenvalue gap and **no reality condition on E**. For example $2AB\le426A\mathbb E e^2$. The second inequality excludes a law whenever the two losses sum to less than $1/50+A^2/2000$. A rational example below has all points split and projected planes spanning the full six-dimensional carrier. Both estimates have quantitative extensions to arbitrary complex orientations. The result excludes families at the crossing. The unrestricted price question remains open.

For general physical trace t with mean one, restrict to $t>0$, form $X=4X_{\rm physical}/t$ and weight by $t^2/\mathbb E t_+^2$. Multiply all price lower bounds for the weighted probability by $(\mathbb E t_+^2)^2\ge1$. This follows from pair homogeneity and the nonnegative price. For finite $A$ all the terms in (1) exist. Equivalently one may restrict to any bounded measurable sublaw, normalize, and multiply by its squared total trace-square mass. This gives a test even if the unrestricted moments diverge. For balanced real projections the positive constant in the first bound and monotone exhaustion give infinite price if the trace-square mass or its a-moment diverges.

A separate [second-moment obstruction](#6-a-second-obstruction-for-arbitrary-split-sizes-and-complex-orientations) handles arbitrarily large splittings without the reality hypothesis. It excludes every centered isotropic Hermitian law and gives an effective-rank bound.

## 1. One spinor shared by the entire support

Choose any complex orthonormal basis, use its real span $\mathbb R^4$ and draw one uniform real unit vector $\psi$. Regard $v_U=U\psi$ as a real unit vector in $\mathbb C^4=\mathbb R^8$. If U is real then $v_U\in S^3$. For a second involution V let
$$
 D=(UV+VU)/2,\qquad m=\tau D,\qquad (D-mI)^2=d^2 I,\qquad |m|+d\le1 .
$$
These are the two-cosine identities from the [block decomposition](../../structure/higher/README.md). Then
$$
 c_\psi=v_U\cdot v_V=\psi^*D\psi,\quad
 \mathbb E_\psi c_\psi=m,\qquad m-d\le c_\psi\le m+d .
$$
For fixed $\psi$ the same map sends the whole law to vectors. In particular two iid draws are still iid conditional on $\psi$. This simultaneous property is essential when taking harmonic Gram squares. It imposes no sampling rule on Obelisk. The auxiliary random variable disappears after integration.

For balanced spectra the pair formula from [Report 16 §1](../../support/codes/README.md#1-units-and-the-actual-pair) and convexity give
$$
 C(X,Y)\ge ab\left[\tfrac7{50}(1-x^2)(1-y^2)+\mathbb E_\psi\big[(xy+c_\psi)^2-(1-x^2)(1-y^2)\big]_+\right],
 \quad x=1/R,\quad y=1/R',\quad b=(R')^2.
$$
For real U apply the spherical certificate in Report 16 §4 directly to the $S^3$ images. The positive harmonic terms integrate to squared norms with weights $aF(x)$. This gives the first line of (1).

**A more general rank test.** For each $\psi$ choose a real four-plane $P_\psi$ in $\mathbb R^8$, writing $P_\psi$ also for its orthogonal projection, and set
$$
 \eta=\mathbb E_\psi\mathbb E_X a\|(I-P_\psi)v_U\|^2 .
$$
The minimum is the mean sum of the last four eigenvalues of $\mathbb E_X a v_U v_U^{\mathsf T}$, by orthogonal diagonalization. The choice can be made measurably, or one can approximate the minimum by a countable dense sequence of planes. This statistic can be computed from the weighted second moment of U. Taking the constant real four-plane gives the simpler upper bound $\eta\le\mathbb E_X a\|\operatorname{Im} U\|_{\rm F}^2/4$, with the ordinary Frobenius norm and entrywise imaginary part.

For **arbitrary complex U**, subtract $12A\eta$ in the first line of (1) and $16A\eta$ in the second. Indeed replace each image by its normalized projection to $P_\psi$ with any measurable unit choice at zero. If the two perpendicular lengths are s and t, the cosine changes by at most
$$
 1-\sqrt{1-s^2}\sqrt{1-t^2}+st\le\tfrac32(s^2+t^2).
$$
The balanced clip is 4-Lipschitz. The second estimate uses a different polynomial, proved below. All results hold in **each** unitary basis.

The zero-defect criterion is sharp in rank. It permits all real involutions, a family spanning nine real dimensions. Replacing four by five would admit W and D. In fact for any unit spinor, the five anticommuting Hermitian generators send it to five real orthonormal vectors. The two isotropic laws have image covariance $A/5$ times that rank-five projector, giving $\eta=A/5$ exactly. Both attain $47/50$.

## 2. An all-radius perturbation bound with a single positive part

This step applies to arbitrary Hermitian shapes. Divide X by R and Y by $R'$, obtaining $P=xI+U+J$, $N=yI+V+K$, with $J=E/R$, $\epsilon^2=\tau J^2=e^2/a$ and corresponding $K,\epsilon'$ for Y. Put
$$
 w=1-x^2,\quad w'=1-y^2,\quad g=\sqrt{\det P},\quad g'=\sqrt{\det N},\quad
 H=(xy+m)^2-ww'.
$$
Let M and Q be the mean and mean square of the four root moduli of PN. In these units $C(X,Y)/(ab)=.86 Q-.72M^2=Q/2-.36(2M^2-Q)$. We claim
$$
 \frac{C(X,Y)}{ab}\ge .14gg'+[H+.9d^2]_+
       -\min(213\epsilon^2,4)-\min(213(\epsilon')^2,4). \tag{2}
$$
All terminating decimals denote exact rationals. In particular no approximate root calculation enters (2).

First $Q\ge M^2\ge gg'$ by AM–GM. For the second bound write $h=p/R$, $k=q/R$, $\delta=(1-x)h+(1+x)k$. The [pairing lemma](../../geometry/README.md#products-in-indefinite-signature) gives two products of paired root moduli between $(w+hk\pm\delta)(w'+h'k'\pm\delta')$ with product equal to that of the endpoints. Their half sum is thus bounded by the half sum of the endpoints, also when one endpoint is zero. Subtracting the square of the difference of the two pair sums divided by eight gives $2M^2-Q$. Therefore
$$
 2M^2-Q\le (w+hk)(w'+h'k')+\delta\delta'\le ww'+\tfrac{11}2(\epsilon^2+(\epsilon')^2).
$$
Indeed $hk\le\min(w,\epsilon^2)$, $hk h'k'\le(hk+h'k')/2$ and $\delta^2\le8\epsilon^2$.

Next use $Q\ge\tau((PN)^2)$. Set $P_0=xI+U$, $N_0=yI+V$. The constant term in $\tau((PN)^2)/2-.36ww'$ is $.14ww'+H+d^2$. The first-order term from J is $\tau(JN_0P_0N_0)$. As in [Report 25 §2](../../joint/tube/README.md#2-paying-for-splitting-using-the-exterior-product), the U-diagonal parts of V and VUV are $DU$ and $(2D^2-I)U$. Dropping multiples of U and I against J leaves
$$
 \tau\big(J[(2xy+4m)(D-mI)U+2y(D-mI)]\big).
$$
The two matrix directions are orthogonal of normalized Hilbert–Schmidt length d because $(D-mI)^2=d^2 I$ and $\tau U=0$. This bounds the magnitude by $\sqrt{40}\, d\epsilon$. Adding the partner gives a loss at most $.1d^2+200(\epsilon^2+(\epsilon')^2)$.

The second-order terms in the half trace are bounded by $2(\epsilon^2+(\epsilon')^2+4\epsilon\epsilon')$ by the operator norm bounds $\|P_0\|,\|N_0\|\le2$ and normalized trace Cauchy–Schwarz on the two varied slots. The cubic terms are at most $4(\epsilon^2+(\epsilon')^2)$, using two identical varied slots in Hilbert–Schmidt norm and operator norm $\|J\|,\|K\|\le2$ on the other. The quartic term is bounded by $\epsilon^2+(\epsilon')^2$ by using either pair of identical slots. Their total is bounded by $11(\epsilon^2+(\epsilon')^2)$. Since $11+.36(11/2)+200<213$ and $ww'\ge gg'$, combining with the AM–GM bound proves (2) before capping the losses. The clip is bounded above by $(1+|m|)^2+.9(1-|m|)^2\le4$, so if any loss exceeds four the AM–GM bound suffices. No division by $R-1$, angular separation or root gap is used.

## 3. The distribution of the compressed cosine

For real U and V, $c_\psi$ is uniform on $[m-d,m+d]$ by the two rank-two eigenspaces of D. For complex U and V, its distribution is a **mixture of centered uniform intervals of half-width at most d**. Here is the proof, including degeneracies.

Write $D-mI=B_0+i B_1$ in the chosen basis with real symmetric $B_0$ and real skew $B_1$. Then $B_0^2-B_1^2=d^2I$ and $B_0B_1+B_1B_0=0$. For any eigenvalue of $B_0$ strictly inside $(-d,d)$, $B_1$ maps its eigenspace isomorphically onto the opposite eigenspace since its square there is a strictly negative scalar. At zero the space is even dimensional. The endpoints have equal multiplicities by trace zero when $d>0$. At $d=0$ the matrix vanishes. Hence in all cases the real symmetric form can be orthogonally put in blocks $\left(\begin{smallmatrix}0&T\\T&0\end{smallmatrix}\right)$ with T diagonal and $\|T\|\le d$.

Write $\psi=(\sqrt u\,r,\sqrt{1-u}\,s)$ in these coordinates. Here u is uniform on $[0,1]$ and the two independent circle vectors r,s are uniform, independently of u, by normalizing four iid real Gaussians. Then
$$
 c_\psi-m=2\sqrt{u(1-u)}\,r^{\mathsf T}Ts .
$$
Conditional on s, this is uniform on $[-\|Ts\|,\|Ts\|]$ because $(2\sqrt{u(1-u)}\,r,2u-1)$ is uniform on the two-sphere. Point intervals are included. This argument identifies pair expectations. Independent realizations of the intervals for different edges would lose the common image Gram constraint.

## 4. Exact certificate for the weaker clip

Write $P_j(c)=U_j(c)/(j+1)$ for the normalized second-kind Chebyshev zonal harmonics on $S^3$. Define
$$
 K(x,y,c)=\frac1{1000}\sum k F(x)F(y)P_j(c)
$$
with the following rows.

| j | k | F(x) |
|---:|---:|---|
| 1 | 1657 | $x^2$ |
| 1 | 378 | $x^2(x-2)$ |
| 1 | 169 | $x-1/4$ |
| 2 | 3590 | $x^2(x-3/2)$ |
| 2 | 3964 | $x^2(x-1)$ |
| 3 | 14446 | $x^2(x-1)$ |
| 3 | 1230 | $x(x-19/20)$ |
| 4 | 121 | $x^3-3/4$ |

**Certified box inequality.** For $0\le x,y\le1$, $|m|+s\le1$, $s\ge0$, and Z uniform on $[-1,1]$,
$$
 .14ww'+[H+.9s^2]_+\ge .96x^2y^2+1/2000+\mathbb E_Z K(x,y,m+sZ). \tag{3}
$$
To check this write $m=\pm r$, $s^2=(1-r)^2t$, $r,t\in[0,1]$. Subtract the right side and replace the positive part by $\lambda(H+.9s^2)$ with $0\le\lambda\le1$. The resulting polynomial has multidegree $(3,3,4,2)$ in $(x,y,r,t)$. The first bit of each [ledger](boxes.csv) address chooses minus or plus. Later bits halve the box in cyclic order $x,y,r,x,y,r,t$, zero for the lower half. The second field is the rational $\lambda$. [check.py](check.py) constructs the Bernstein coefficients via uniform moments and exact midpoint subdivision. [replay.py](replay.py) instead integrates a Taylor polynomial, checks prefix coverage of total weight one, substitutes the two dyadic endpoints homogeneously in each variable and checks every resulting coefficient. All 351,360 signs on 1,464 closed boxes pass, including zero widths of the interval, clipping boundaries and the compactification at infinite radius. The independent lower bound after downward integer division is recorded in [replay.log](replay.log).

Now average (3) using §3, noting $s\le d$. For images in $S^3$ the $abK$ term has nonnegative iid expectation for each $\psi$ by the harmonic addition formula. For images in $S^7$ retain the $j=1$ terms directly, since they are ordinary inner products in any dimension. Project as in §1 for $j\ge2$. The derivative bounds for $P_2,P_3,P_4$ are $8/3,5,8$, respectively, by their explicit polynomials. The five radial bounds for those rows are $1/2,4/27,4/27,1/4,3/4$. Consequently three times the corresponding Lipschitz constant is at most
$$
 3\big[(8/3)(3.59/4+3.964(4/27)^2)+5(14.446(4/27)^2+1.23/16)+8(.121)(3/4)^2\big]<16 .
$$
Thus the integrated angular loss is at most $16A\eta$. Combining (2) and (3), $\mathbb E abww'=(A-1)^2$, $\mathbb E abgg'=G^2$ and the split loss is $2AB$. This proves (1).

## 5. A full-carrier example and controls

In Pauli notation take four equal masses with
$$
 (U_i)=(ZI,IZ,ZZ,XI),\quad (V_i)=(IZ,ZI,IZ,IZ),\quad
 R_i=(1,6/5,3/2,2),\quad p_i=1/250,\quad q_i=(0,1/250,1/250,1/250).
$$
Set $E_i=((p_i+q_i)I+(p_i-q_i)U_i)V_i/2$. These include a singular endpoint and radii on both sides of the balanced band. The first three projected involutions commute and are pairwise trace orthogonal. Each pair thus has $m=0$, $d=1$, so the three two-planes are mutually orthogonal and fill $\mathbb R^6$. The fourth involution anticommutes with the first. This is outside the common-five-space test of Report 16. Here $A=869/400$, $\mathbb E e^2=7/500000$. The lower bound exceeds $47/50$ by more than $9390/10^6$. This example illustrates coverage and is expensive. The [direct spectral control](controls.py) separately checks the product prices by reducing to the two eigenspaces of IZ and enclosing real quadratic root moduli by integer square roots. It also checks the nine-dimensional real span and the Clifford rank-five obstruction.

The analytic assumptions concern the supplied price and the given law. A common spinor is a device for integrating a polynomial certificate, with no extra state, execution, or observation supplied to the primitive algebra. This argument does not characterize the minimum for laws with large split losses or large $\eta$.

## 6. A second obstruction for arbitrary split sizes and complex orientations

We now dispense with the real basis, projection and small-loss hypotheses. Put
$$
 Z=X-I,\quad W'=Y-I,\quad u=\mathbb E\tau(Z^2)\ge1,\quad
 J_*=\mathbb E\tau((XY)^2)-1-2u,\quad
 t_*=1+\sqrt{47/7},\quad c_*=\frac{1+2t_*-47/7}{t_*^2}.
$$
Here X and Y are iid trace-four shapes. The signed trace is real by Hermiticity and cyclicity. All these quantities are determined by the first and second matrix moments. In contrast to A, u includes the full square of the splitting.

**Theorem.** Every such law with $L\le47/50$ satisfies
$$
 \boxed{J_*<-c_*u^2,\quad 0.1138357<c_*<0.1138358.} \tag{4}
$$
In particular the centered isotropic second moment on the whole traceless Hermitian space is impossible for **any** spectra. The same holds for the centered isotropic second moment on the real symmetric traceless space. Even the effective rank of the full second moment has to be bounded away from fifteen.

**Proof.** Denote by $Q_*$ the expected mean squared root modulus of XY itself and by $V_*$ the expected variance of the four moduli. Then $L=.14 Q_*+.72 V_*$. Jensen on the four roots gives $Q_*\ge\mathbb E(\tau(XY))^2\ge 1+u^2/15$ by the second moment matrix on traceless Hermitian space. Indeed the expected square equals $1+2\|\mathbb E Z\|^2+\|\Sigma\|_{\rm HS}^2$, where the matrix norm on Z uses $\tau$ and $\Sigma=\mathbb E|Z\rangle\langle Z|$ in that norm. Its trace is u. Truncation first proves finiteness of u in every finite-price case by applying this inequality to bounded restrictions, multiplying by the squared mass. Thus $u\le\sqrt{600/7}<10$ under the price hypothesis. Also $Q_*\ge1+2u+J_*$ by the triangle inequality.

We will use three scalar price bounds.
$$
 L\ge .5Q_*-.72(u-1)^2,\qquad
 L\ge .32Q_*-.18(u-1)^2,\qquad
 L>.14Q_* . \tag{5}
$$
For the first, apply the product estimate of §2 in the original scaling. Each of $R^2-1+pq$ and $(R-1)p+(R+1)q$ is at most $R^2+e^2-1$. The first inequality is AM–GM and the second follows from
$$
 R^2+e^2-1-(R-1)p-(R+1)q
 =\tfrac12(p-R+1)^2+\tfrac12(q-R-1)^2-2\ge0
$$
because $q\le R-1$. Hence $\mathbb E(2M^2-Q)\le2(u-1)^2$ in trace-four units. For the second use the [four-root lemma of Report 19](../../support/rank/README.md#split-spectra-with-determinant-no-larger-than-the-word-value), $Q_*\le G^2+4V_*$, and $G\le u-1$. The third is strict because zero variance on almost every pair would force zero on every support pair by continuity. In particular $X^2$ would have scalar spectrum at each support point. This is impossible for trace four and inertia at most $(2,2)$.

If $J_*\ge-c_*u^2$ then $Q_*\ge f(u)=1+2u-c_*u^2$. For $1\le u\le2$ the first bound in (5) exceeds $47/50$ by concavity and the two endpoints, even using $1/8$ in place of $c_*$. On $[2,t_*]$ the second bound with $f(u)$ is concave, strictly above $47/50$ at 2 and exactly $47/50$ at $t_*$. On $[t_*,10]$ we have $f(u)\ge47/7$ by concavity and the two endpoints, contradicting the last strict bound in (5). This proves (4).

**Consequences for covariance.** Set $N=\mathbb E Z$ and $C_0=\mathbb E Z^2-uI$. Direct expansion gives
$$
 J_*=4\|N\|^2+4\tau(N C_0)+\mathbb E\tau(ZW'ZW').
$$
If $N=0$ and $\Sigma$ is isotropic on the 15-dimensional space, the last term is $-u^2/15$. On the 9-dimensional traceless real symmetric space it is $u^2/9$. Indeed summing $BAB$ over an orthonormal traceless Hermitian basis B gives $4\operatorname{tr}(A)I-A$, by entrywise completeness. For the real symmetric basis the sum is $2\operatorname{tr}(A)I+2A^{\mathsf T}-A$, by symmetrization. Apply these identities to the appropriate traceless A. This proves both exclusions. In particular Haar rotation of any distribution of spectra with independent rotations at the two endpoints is excluded, as are finite laws matching its first two moments. For the Haar case, conjugation invariance makes the traceless second moment a scalar. Indeed, any invariant quadratic form restricted to traceless diagonals is a permutation-invariant quadratic, hence proportional to the squared norm. Diagonalization proves the same identity everywhere. A common rotation of a fixed law preserves its original price and generally does not give this iid pair law.

**Quantitative anisotropy.** Let $\Omega=\Sigma-uI_{15}/15$. The effective rank $r=u^2/\|\Sigma\|_{\rm HS}^2$ satisfies
$$
 L\le47/50\quad\Longrightarrow\quad
 r<\frac1{1/15+(c_*-1/15)/8}<13.782 .
$$
If $N=0$ replace 8 by 4 and the upper bound by 12.746. These bounds concern the participation ratio. The algebraic span can still be full.

To see this let P be the tensor swap and
$$
 \Delta=\mathbb E Z\otimes Z-(u/15)(4P-I).
$$
By orthonormal expansion $\operatorname{tr}\Delta^2=16\|\Omega\|_{\rm HS}^2$, and $\operatorname{tr}\Delta=\operatorname{tr}(\Delta P)=0$. Here tensor traces are ordinary traces. Split $\Delta$ into its symmetric and alternating blocks, with squared Hilbert–Schmidt norms a and b. Then
$$
 \mathbb E\tau(ZW'ZW')=\tfrac14\operatorname{tr}\big((\mathbb E Z\otimes Z)^2 P\big)
 =-u^2/15+(a-b)/4 .
$$
For $N=0$ this already gives $J_*\ge-u^2/15-4\|\Omega\|_{\rm HS}^2$. In general completing the square costs at most $\|C_0\|^2$. For any traceless Hermitian A of unit normalized length, the two block traces of $\Delta (A\otimes I+I\otimes A)/2$ are $\pm2\tau(C_0 A)$, by inserting $(I\pm P)/2$ and applying the swap trace identity. The two squared Hilbert–Schmidt lengths of $(A\otimes I+I\otimes A)/2$ are 6 and 2, by squaring and inserting the same projectors. Taking A parallel to $C_0$ if nonzero gives $3a\ge2\|C_0\|^2$ and $b\ge2\|C_0\|^2$. Hence $(a-b)/4-\|C_0\|^2\ge-(a+b)/2$ and $J_*\ge-u^2/15-8\|\Omega\|_{\rm HS}^2$. Combining with (4) gives the stated rank bounds. W and D have $r=5$, $J_*=-3u^2/5$ by their anticommutators. Thus neither new test separates these two actual equality configurations.

**A heterogeneous finite family.** Split the traceless Pauli basis into the five commuting triples
$$
 (XI,IX,XX),\quad(YI,IY,YY),\quad(ZI,IZ,ZZ),\quad(XY,YZ,ZX),\quad(XZ,YX,ZY).
$$
Give the five common eigenbases equal weight. In each basis choose any spectral law and uniformly permute the four eigenvalues among the four lines. The laws can differ by basis. Require only the same expected $R^2+e^2=u$ in each. The conditional mean of Z vanishes. The covariance within a triple is $uI_3/3$, since the diagonal trace-zero space in that basis is the span of the triple and permutation invariance gives equal diagonal entries and equal off-diagonal entries in the four line coordinates. The triples partition an orthonormal basis. Thus $\Sigma=uI_{15}/15$ and every such law loses. For instance take respectively
$$
 (R,p,q)=(1,2,0),\ (\sqrt3,0,0),\ (3/2,\sqrt5/2,1/2),\ (\sqrt2,\sqrt2,0),\ (\sqrt{10}/2,\sqrt3/2,1/2).
$$
Here $u=3$ and the middle bound in (5) gives $L\ge166/125$. The [exact controls](controls.py) verify all five conditional covariances by permuting the eigenvalues, including multiplicities. This test admits substantial splitting with dependence on orientation.

## 7. Replay

Run in this directory with Python 3.12 and SymPy, and with Lean 4.36.0 and matching Mathlib on the module path.

    python3 -B check.py
    python3 -B replay.py
    python3 -B controls.py
    lean -j1 Spinor.lean

Regenerate the ledger deterministically with `python3 -B check.py --generate`. The [Lean file](Spinor.lean) verifies the scalar estimates for the discounted linear term, quadratic remainder, total constant, capping, projection, derivative budget, polynomial expansion, short-band price bound, concavity identity and rank loss. It does not formalize the spectral theory, integration or Bernstein ledger. See [check.log](check.log), [replay.log](replay.log), [controls.log](controls.log) and [lean.log](lean.log).
