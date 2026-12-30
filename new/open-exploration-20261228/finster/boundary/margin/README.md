# 37 · A strict radial margin and a tube for unrestricted split measures

[Spinor theorem](../lift/README.md) · [Mean row](../lift/Bootstrap.md) · [Closed cells](mesh.csv) · [Arb](check.py) · [Integer replay](replay.py) · [Pairing in indefinite signature](../../geometry/README.md#products-in-indefinite-signature) · [Lean](Gap.lean)

## Result

At $\kappa=7/172$ use the same trace-four shape coordinates, independent draws, price $L=64(S+\kappa T)/(1+4\kappa)$ and squared-positive-trace weighting as in [Report 35](../coupling/README.md). Allow **all spectra, radii, orientations and correlations**. Pad the two groups as $1+R\pm p,1-R\pm q$ with $R\ge1$, $0\le p\le R+1$, $0\le q\le R-1$. Put
$$
 r=\operatorname{clamp}(R,\sqrt2,\sqrt{5/2}),\qquad
 e=|R-r|+\max(p,q),\quad h=\min(e,1/16),\qquad A=\mathbb E r^2 .
$$
Here A is the clipped mean squared separation. These quantities depend only on the spectrum. Then
$$
 \boxed{\displaystyle
 L\ \ge\ \frac{47}{50}+\frac{(A-2)(5-2A)}{2500}-384\,\mathbb E h .} \tag{1}
$$
A strict improvement thus requires
$$
 \mathbb E h>\frac{(A-2)(5-2A)}{960000}.
$$
In particular, at $A=9/4$ any law with $\mathbb E h\le1/7680000$ cannot improve. This permits arbitrarily large split outliers of sufficiently small weighted mass, or splitting at **every** point. For example, if the rest is balanced in the band, outlier mass at most $1/480000$ suffices at that A. The numbers are sufficient and conservative. No single atom has to be close to either optimum.

For balanced laws in the band the penalty vanishes. Taking $A$ strictly between the endpoints gives a strictly positive excess **even when every individual mark is an endpoint**, provided both radii occur with positive mass. Away from the band this is a stability inequality. It is not a global sign for the excess. All terminating decimals are exact.

## 1. A stronger comparison from the same three draws

For balanced shapes $X_0=I+rU$ in the band, use [Report 36](../lift/README.md). Write $a=r^2$, $x=5i=5-10/a$, and $y=5j$ for the other mark. In place of the comparison target G throughout the proof use
$$
 G'=G+(x+y-2xy)/50000 .
$$
Keep the old $P_i$ and the other univariate coefficients exactly as given, **including on the diagonal**. $P_i$ is the center for expanding a square. There is no requirement that $2P_i=G'_{ii}$. More explicitly:

1. Minimize $\mathbb E(J-G')$ over all laws in the reweighted coordinates. If its minimum is nonpositive, every support row is nonpositive as before. In the mean-row bootstrap the upper bound $40/833$ becomes $.04002/.833$, since $0\le x+y-2xy\le1$. Still $1/5+\sqrt{(4/5+4/27)\cdot .04002/.833}<207/500$.
2. The fixed-spinor rooted inequality contains no G. Its row charges now use $(G'-2P_i)/2$, the corresponding y of Report 36 §2, and deficit $\overline{G'}-\overline{\widetilde g}$. The convex weights are legal since $G'>0$ and the row sign holds. The inequality for $-Be$ in that proof uses $J-G'$.
3. [Primary](check.py) and [independent](replay.py) programs repeat all the tests of Report 36 §§3–6 for this new target. In the second implementation the increment is $(i(1-5j)+j(1-5i))/10000$. The two exact corner identities are unchanged, since the increment vanishes there. All inward derivatives and the full box cover were verified again. The [ledger](mesh.csv) has 5,239 cells and zero open. The [primary log](check.log) gives a minimum test margin $360\cdot10^{-13}$ including the inward derivative tests. The [second log](replay.log) checks signs with 262 extra subdivisions. These are proof margins in the scalar subproblem.
4. The argument now forces one contact mark at a nonpositive minimum. The original common-shell theorem excludes a negative value there, proving $\mathbb E(J-G')\ge0$ universally.

The reweighted probability $\nu=a\mu/A$ has $\bar x=5-10/A$. By independence $\mathbb E_{\nu^2}(x+y-2xy)=2\bar x(1-\bar x)$. Restoring the factor $A^2$ gives the positive term in (1).

## 2. Stable paired roots at collisions

For each trace-four shape X, use its own ordered eigenbasis to replace both sign groups by their repeated means with clipped separation r. Call the result $X_0$ and use $Y_0$ for a second shape. Ties allow any measurable choice, e.g. project the standard basis into each eigenspace and apply Gram–Schmidt in order. Then $\|X-X_0\|_{\rm op}=e$. Write $s=e_X+e_Y$, $Z=XY$, $Z_0=X_0Y_0$, $u=(r_X^2-1)(r_Y^2-1)$. We claim
$$
 C(X,Y)\ge C(X_0,Y_0)-192\min(s,1/16).\tag{2}
$$

Let $r_X,r_Y$ be the two clipped parameters. Since $X_0=I+r_X U$ and $Y_0=I+r_Y V$ with traceless involutions U and V, the matrix
$$
 M_0=(Z_0+uZ_0^{-1})/2=I+r_X r_Y(UV+VU)/2
$$
is Hermitian. Its spectrum consists of two real numbers $a_1^0,a_2^0$ each counted twice, possibly coincident. These are the half sums of the two root pairs, each pair having product u, by the [two-block decomposition](../../support/codes/README.md#1-units-and-the-actual-pair). Write $b_i^0=u$, $w_i^0=\max(\sqrt u,|a_i^0|)\in[1,3.5]$.


For a general admissible product the [pairing theorem](../../geometry/README.md#products-in-indefinite-signature) gives two pairs of conjugate or like-sign real roots. Write $a_i$ for the real half sum and $b_i$ for the product of each pair. Their mean moduli are $w_i=\max(\sqrt{b_i},|a_i|)$ and mean squared moduli $2w_i^2-b_i$. Thus
$$
 C(X,Y)=f(w_1,w_2)-.86(b_1+b_2)/2,\qquad
 f(x,y)=(x^2+y^2)/2+.18(x-y)^2 .
$$
For $s\ge1/16$ use $C(X,Y)\ge0$ and $C(X_0,Y_0)\le3.5^2-.86<12$. Indeed f is increasing in both slots on $[1,3.5]^2$.

Assume $s\le1/16$. Both factors are now invertible with two strict signs of each kind. Each $b_i$ lies between the products of the four smaller and of the four larger magnitudes (one of each sign in each factor). Each magnitude differs from $r\pm1$ in the corresponding group by at most e. In each factor the product of the two chosen magnitudes therefore differs from $r^2-1$ by at most $(2r+e)e\le3.23e$. Hence
$$
 |b_i-u|\le (3/2)\cdot3.23s+3.23^2 e_Xe_Y\le5.1s,\qquad
 b_i\ge (1-3.23e_X)(1-3.23e_Y)\ge1-3.23/16>.89^2 .
$$
Also $\|Z-Z_0\|_{\rm op}\le(1+\sqrt{5/2})s+e_X e_Y\le2.6s$ and $\|uZ_0^{-1}\|_{\rm op}\le(1+\sqrt{5/2})^2<6.7$.

Choose the larger-modulus root $\lambda$ in the first actual pair, with any unit right eigenvector v. Then $|\lambda|\ge.89$, $2a_1=\lambda+b_1/\lambda$ and
$$
 2(M_0-a_1 I)v=
 (I-u Z_0^{-1}/\lambda)(Z_0-Z)v+(u-b_1)v/\lambda .
$$
The norm of the right side is at most $[(1+6.7/.89)2.6+5.1/.89]s<28s$ for $s>0$. The spectral theorem for **Hermitian** $M_0$ now permits relabeling the two reference pairs so $|a_1-a_1^0|\le14s$. Since $a_1+a_2=\operatorname{tr} Z/2$ and likewise for the reference, we also have $|a_2-a_2^0|\le(14+5.2)s\le20s$. The case $s=0$ is immediate. This avoids any assumption that the two block cosines are separated or that the actual product is diagonalizable.

Since $|\sqrt{b_i}-\sqrt u|\le5.1s$, the bounds $14s,20s$ transfer through the maximum to $|w_i-w_i^0|$. On the reference square the two derivatives of f lie between 0 and 4.4. By its convex tangent inequality,
$$
 C(X,Y)\ge C(X_0,Y_0)-[4.4(14+20)+.86\cdot5.1]s\ge C(X_0,Y_0)-192s .
$$
This proves (2). Averaging costs at most $384\mathbb E h$ because $\min(s,1/16)\le h_X+h_Y$. Apply §1 to the law of projected shapes. Finally the original physical price dominates the normalized one as in [Report 35 §4](../coupling/README.md#4-arbitrary-measures-and-ordered-flags). This proves (1) on the entire cone.

## Replay and scope

Run with Python 3.12 and python-flint for the first reader, and Lean 4.36 with Mathlib available.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Gap.lean
~~~

[Lean controls](Gap.lean) cover the mean change, bootstrap arithmetic, endpoint product, inverse inequality, convex tangent and final implication. [Axiom report](lean.log). The matrix pairing and integration are mathematical arguments. The cell comparison uses the two external readers. The positive margin comes from re-solving the weighted three-point problem, independent of the sizes of the derivative margins in the earlier ledger. Nothing requires a physical random projection, a new sampling rule, or a finite support.

For the atlas data let $p=2(A-2)$. Mixing complete W and D in one common star with D fraction p has price $47/50+2p(1-p)(73/50-47/50)$, since the cross cosine is equally likely to be either sign of $1/\sqrt5$. Keeping all ten signed W directions at squared radius A instead gives $.14(A-1)^2+4A/10$, since the eight transverse neighbors and the antipode are clipped. [Exact data](examples.csv) and [constant checks](data.py) compare both realized laws with (1).
