# 202 · The sharp cone with the determinant floor restored

[197](../../recovery29/dual/Cone.md) · [Diagonal theorem 198](../stationary/README.md) · [Generator](prove.py) · [Exact ledger](ledger.txt) · [Independent reader](replay.py)

## 1. Theorem

Use the definitions and trace reduction of [196](../../recovery29/dual/README.md) and 198, with no stationarity, compactness, pointwise radius cap or orientation hypotheses. Put
$$ g=\sqrt{\det X},\quad G=Eg,\qquad R_c=\sqrt{10/3},\quad T_c=(R_c+1)/(B(R_c-1))=1.151656305\ldots.$$
Use $h=H$ or any reduction satisfying 198 (4) simultaneously. Set $N^2=\max(U^2+h^2,2x^2-g^2)$. If $Ex\le1$ and
$$ N^2\le x^2+T_c(R-1)^2P^2\quad\text{a.s.},\tag{1}$$
then
$$ L\ge .94 +\frac7{15}(B/2-1-.1)(1-Ex). $$
Only W up to unitary attains $.94$. In physical variables use the trace factor of 196 and require trace one for equality. With $h=H$, $g^2=U^2-H^2$ gives $N^2=U^2+H^2$, so (1) strictly enlarges the $1.002397\ldots$ cone with the same mean hypothesis. For example $n\le .036(R-1)p/(R+1)$ suffices by $1+4(.036)+2(.036)^2<T_c$. Retain the max when spending the diagonal since g uses actual eigenvalues.

## 2. Coupled dual

AM–GM gives $C\ge .14gg'$ since $Q\ge M^2\ge gg'$. For $0\le f\le1$ apply it to $(1-ff')C$. Use the symmetric square and 198 on $ff'C$ to obtain
$$
 L\ge [Ef(6+A)]^2/30-(7B/30)[(EfU)^2+(Efh)^2]+.14[G^2-(Efg)^2].\tag{2}
$$
Bound the negative norm by $EfN$. Take the tangent to the positive square at 7, multiply by $15/7$ and add $7/2$. Maximizing over f gives the lower bound
$$
 \min_{t,z\ge0}\left\{\frac{t^2}{2B}+\frac{z^2}{1.2}+.3G^2+E[6+A-tN-zg]_+\right\}.\tag{3}
$$
The compact selector proof of 196 §2 gives $t=BEfN$, $z=.6Efg$ at a maximizing f. Thus $0\le z\le.6$ since $g\le x$.

Put $m=B/2+t^2/(2B)$. Choose a common b by
$$ b=.05\ (0\le z\le.3),\quad b=.031\ (.3\le z\le.525),\quad b=.4(.6-z)\ (.525\le z\le.6). $$
Use either at joins. For $c=b(z+b/2)/.6\le.1$, completion gives $z^2/1.2+.3G^2\ge(z+b)G-c$. We prove
$$ [6+A-tN-zg]_+ +(z+b)g\ge6-(m-1-c)x.\tag{4} $$
Integrating gives at least $7-B/2+(m-1-c)(1-Ex)$ in (3), proving the claim. Equality at $.94$ requires $Ex=1$. The discarded $C-.14gg'$ is strictly positive at every diagonal by the AM–GM conditions since all four eigenvalue magnitudes cannot agree. Continuity on the support of any restriction $f\le1-\epsilon$ forces $f=1$. The tangent requires $E(6+A)=7$, so $P=0$ a.s. Transfer to W by 196 §5.

## 3. Analytic reduction

At $x=0$ (4) is immediate. Otherwise put
$$
 w=N/x\ge1,\quad \eta=g/x\ge\sqrt{(2-w^2)_+},\quad
 j=(w^2-1)/(2T_c),\quad y=P^2/(2x)\ge j(R+1)/(R-1).
$$
Dividing the difference in (4) by x gives
$$ \max\{m-tw+y+b\eta-c,\ m-1-6/x+(z+b)\eta-c\}. $$
If the second expression is negative then $6/x>u=m-1+\ell$, where $\ell=(z+b)\eta-c\in[-.1,.6]$. Hence $(R+1)/(R-1)>F(u)$ with
$$ F(u)=1+(u+\sqrt{u(u+6)})/3 .$$
It suffices to prove
$$ m-tw+b\eta-c+j F(u)\ge0. \tag{5} $$
Both contributions in $\eta$ are increasing. Use its lower endpoint. For $w\ge\sqrt2$ this is zero and u is independent of w. Since $u\ge .38+t^2/(2B)$ and $\sqrt{u(u+6)}-u>1.14$, we have
$$ F(u)\ge1.38+2u/3\ge t\sqrt{4(1.38+2(.38)/3)/(3B)}>tT_c/\sqrt2 $$
for $t>0$. Thus (5) increases on this ray, also at $t=0$.

For $1\le w\le\sqrt2$ fix $\ell$ and take the tangent of $F(u(t))$ at $t=B$. This composition is convex because
$$ F'+2u F''=\left[1+\frac{u^3+9u^2}{[u(u+6)]^{3/2}}\right]/3>0,\quad F''<0,\quad t^2/B\le2u.$$
The slope $a=F'(B-1+\ell)$ is between $.72$ and $.77$. The height is at least $BT_c+.77(\ell-.6)$ by $F(B-1+.6)=BT_c$ and the same derivative bound. Minimize the resulting quadratic in $t-B$ over the real line. The minimum using this height equals
$$
 \tfrac B2[(w-1)^2-(w-1-ja)^2]+b\eta-c+.77j(\ell-.6).
$$
Here $0\le w-1-ja\le w-1-.3124(w^2-1)$ and $.77/(2T_c)<.3344$. Thus a rational sufficient test is
$$
 \tfrac B2[(w-1)^2-(w-1-.3124(w^2-1))^2]+b\eta-c+.3344(w^2-1)(\ell-.6)\ge0 .\tag{6}
$$

## 4. Exact proof of (6)

Write $w=(1+2s-s^2)/(1+s^2)$, $\eta=(1-2s-s^2)/(1+s^2)$, $0\le s\le\sqrt2-1$. Clear $(1+s^2)^4$ and extend to $s\le.414214$. In the first two z ranges (6) is affine in z, so only the two endpoints for each b are needed. In the last range put $d=.6-z\in[0,.075]$. Use the strip $s\ge.075$ and split the remaining square into $d\le s$ and $d\ge s$. On each triangle scale the larger coordinate as $.075u$, and the smaller as $.075uv$ for $0\le u,v\le1$. This treats the zero exactly.

The [ledger](ledger.txt) gives the minimum Bernstein coefficient on every leaf. A path step u0 or u1 means the left or right half of the current u interval, likewise for v. All 13 minima are nonnegative. The degree is at most ten per coordinate. [prove.py](prove.py) expands the polynomial into the Bernstein basis then bisects by de Casteljau. [replay.py](replay.py) independently reconstructs all coefficients by rational interpolation of the original expression and checks full binary coverage. Nonnegativity follows from the Bernstein partition of unity. The irrational constant comparisons in §3 use $1.15165<T_c<1.15166$ and rational squaring, verified at the start of the generator.

## 5. Obstruction to increasing the threshold in (2) with h=H

For every $T>T_c$ take $R<R_c$ sufficiently close, $x=R^2-1$, $d=(R-1)/(R+1)$ and $n=\alpha d p$. Choose $\alpha\in(0,.1)$ so that
$$
 1/(Bd)<(1+4\alpha+\alpha^2)/(1+\alpha^2d^2)<T.
$$
This is possible by continuity at $R_c$. For small positive p retain these strict inequalities for $\rho=(U^2+H^2-x^2)/((R-1)^2P^2)$ and both sign constraints. Use two diagonal matrices, mass $1/x$ at this spectrum and the rest at $R=1,p=n=0$. The full scalar right side of (2) maximizes at low weight one. As a function of high weight it is quadratic. At zero splitting its derivative at high weight zero is positive and that at one is
$$\tfrac7{15}(1+6/x-B-.6)>0.$$
They remain positive for sufficiently small p. The best value minus $.94$ is therefore
$$ \tfrac{7P^2}{30x}(1-Bd\rho)+P^4/(120x^2)<0. $$
Yet the true low diagonal alone costs $4(1-1/x)^2\to64/49>.94$. This proves sharpness for (2) prior to diagonal spending. It identifies the precise scalar obstruction remaining after the determinant payment.
