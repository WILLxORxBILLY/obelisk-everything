# 198 · Spend the diagonal before projecting the row dual

[Definitions and trace reduction 196](../../recovery29/dual/README.md) · [Old cone 197](../../recovery29/dual/Cone.md) · [Matrix dual 42](../../triple/caps/README.md) · [Exact algebra](check.py) · [Lean core](Payments.lean)

Use the same iid trace-four law, $\beta=7/50$, $B=104/35$,
$x=R^2-1$, $P^2=p^2+n^2$, $A=x+P^2/2$, $U=x+pn$, $H=(R-1)p+(R+1)n$, $J=(R+1)p+(R-1)n$. Put
$$
 d_0=(\sqrt2-1)^2,\qquad T_s=1/(Bd_0)=1.96148989\ldots.
$$

## Result

Initially use $h=H$. Section 2 allows **smaller** $0\le h\le H$ on atoms. On either class below the crossing price $L=E C$ is at least $.94$ and only W attains equality up to common unitary.

1. **Pointwise radius cap.** $R^2\le2$ and
$$ U^2+h^2\le x^2+T_s(R-1)^2 P^2 .\tag{1}$$
2. **Unbounded radii.** $Ex\le1$ and
$$ h^2+p^2n^2\le (R-1)^2(T_sP^2-2pn/d_0). \tag{2}$$
For this second result assume constant conditional mean price $r(X)=E_Y C(X,Y)$ on the support. More generally $\operatorname{Cov}(r,f^2)\le0$ for the explicit f below suffices. No such restriction is used in class 1 or [202](../floor/README.md).

All orientations, internal vectors, conditional distributions and radial tails with finite price are allowed subject to the displayed conditions. Stationarity is necessary in the unconstrained weight minimum, which need not preserve $Ex\le1$. The two tests are distinct. In (2) the mixed term is charged using $d_0$ in place of $d=(R-1)/(R+1)$. This matters on high radii. At $R=\sqrt2$ the tests coincide. The constant is sharp for the projected scalar row argument without diagonal payments in both classes.

## 2. A joint diagonal budget

For bounded nonnegative f, set $s=Ef$, $X_0=Efx$, $Y=EfP^2$. Write $\operatorname{tf}$ for traceless part on the symmetric tensors. By 42, with $D_{ij}=C_{ij}-\operatorname{tr}\operatorname{Sym}^2(X_i X_j)/12+(52/75)(U_iU_j+H_iH_j)$, we have $D\ge0$ and $D_{ii}=104J_i^2/75$. The exact identity is
$$
\begin{aligned}
30 E r f^2={}&(6s+X_0+Y/2)^2-20.8[(EfU)^2+(EfH)^2]\\
 &+\tfrac52\|\operatorname{tf} E f\operatorname{Sym}^2 X\|_F^2
 +30E f_i f_j D_{ij}+15E C_{ij}(f_i-f_j)^2 .
\end{aligned} \tag{3}
$$
All pair expectations use independent roots of **one** distribution. Keep the actual diagonal of D. With $a_i=\mu_i f_i$ on distinct atoms the reduction $H\mapsto h$ is valid if
$$
 (EfH)^2-(Efh)^2\le 2\sum a_i^2 J_i^2. \tag{4}
$$
For finite splitting support the exact simultaneous test, deleting sites with $H=0$, is
$$
 \sum u_i^2-\frac{(\sum u_i v_i)^2}{1+\sum v_i^2}\le1,\quad
 u_i=H_i/(\sqrt2 J_i),\quad v_i=h_i/(\sqrt2 J_i).
$$
Indeed $uu^t-vv^t$ has nonnegative entries. Its maximum Rayleigh quotient is attained on a nonnegative vector by entrywise absolute values. The desired matrix inequality is $uu^t\le I+vv^t$, equivalent to the display by inversion. In particular one may always take
$$ h=H\sqrt{1-q},\qquad q=\min(1,2/\sum (H_i/J_i)^2). $$
Use $q=1$ on an empty sum. The same test on every finite subset works for countable splitting atoms by passage to the limit. With diffuse splitting mass use the unreduced $h=H$ unless (4) is separately checked including the entire diffuse contribution. A diffuse balanced component is harmless.

## 3. Pointwise cap

Take $f=1$. Cauchy with weight x gives
$$
 (EU)^2+(Eh)^2\le Ex\,E[(U^2+h^2)/x]\le (Ex)^2+T_s Ex\, d_0\, Y
$$
with zero quotient at $x=0$. Since $7Ex\le6+Ex$, the mixed term in the positive square pays for this last term after multiplication by 20.8. Thus
$$30(L-.94)\ge(1-Ex)(27.6-19.8(1-Ex))+Y^2/4.$$

## 4. Unbounded test

Set $D_0=d_0/7$, $c=1-1/\sqrt2-D_0$ and
$$ f(x)=\frac{c}{1-2/(R+\sqrt2)-D_0}.$$
The reciprocal is positive increasing concave in x, so f is decreasing convex and $f(1)=1$. This choice makes the radial correction affine after weighting,
$$ f[(R-1)^2-D_0(6+x)]=c(x-1). $$
Hence $Z=Ef(R-1)^2\le D_0(6s+X_0)$. Let $k=Ef pn$. Cauchy with weight $(R-1)^2$ in (2) gives
$$
 (Efh)^2+k^2\le Z(T_s Y-2k/d_0).
$$
The bracket is nonnegative even at radius one since $n=0$ there. Since $X_0\le s$ by negative covariance, adding $2X_0 k$ shows
$$20.8[(EfU)^2+(Efh)^2-X_0^2]\le(6s+X_0)Y.$$
This step keeps $2X_0 k$ intact. Rotating the individual vectors to force first coordinate x could incorrectly decrease their mean norm.

It remains to charge the variance of f. Put $\Delta=1-X_0/s\in[0,1]$. The base excess after subtracting $28.2 E f^2$ is
$$s^2(27.6\Delta-19.8\Delta^2)-28.2\operatorname{Var}(f).$$
Convexity bounds each absolute secant slope from 1 by $f(0)-1<.825$. Consequently
$$\operatorname{Var}(f)\le.825 E(1-f)(x-1)-(s-1)^2\le.825s\Delta-(s-1)^2.$$
Jensen for $1/f$ under $f\,d\mu/s$ gives $1/s\le y=1/f(1-\Delta)\le1$. The function $.825\Delta z-(1-z)^2$ increases for $z\le1$. The exact polynomial certificate is
$$
(27.45-19.8\Delta)\Delta-28.2[.825\Delta y-(1-y)^2]\ge0 .
$$
Indeed set $a=\sqrt2$, $t=\sqrt{2-\Delta}$, $u=(t-1)/(a-1)$. Multiply by $c^2(t+a)^2/(a-t)$ for $\Delta>0$. The ascending coefficients in u exceed $(.673,-4.364,7.258,2.84,.38,.017)$ by direct quadratic-field comparisons. The lower quadratic has negative discriminant. At $\Delta=0$ the original expression vanishes.

Together this proves
$$30[(L-.94)Ef^2+\operatorname{Cov}(r,f^2)]\ge .15s^2\Delta+Y^2/4.$$
Equality at the target requires $P=0$ and $Ex=1$ (use $X_0/s\le Ex$). In both proofs the unweighted symmetric-square lower bound is now exact. [196 §5](../../recovery29/dual/README.md) transfers to the independently proved higher multiplier and forces W. Finite price justifies the moments by 196 §2.

## 5. Sharpness within the projection

Take constant $R=\sqrt2$, $p>0$ small and $n=\alpha d_0 p$. With $h=H$ the ratio $(U^2+H^2-x^2)/((R-1)^2P^2)$ tends to $(1+4\alpha+\alpha^2)/(1+\alpha^2 d_0^2)$. It starts at one and exceeds $T_s$ at $\alpha=1/3$. For any larger T choose the limit strictly between $T_s$ and T. Take the Haar conjugacy orbit for an actual diffuse constant-row law. Discard the three nonnegative terms in (3). Its best projected row bound divided by $30Ef^2$ occurs at constant f, by Cauchy and positivity of the coefficient for small p. Its difference from $.94$ is
$$ P^2(7-20.8d_0\rho)/30+P^4/120<0 $$
where $\rho$ is the actual ratio. Retaining the determinant floor in the row variance adds at most $.14g^2\operatorname{Var}(f)/Ef^2$, still optimized by constants. This is an obstruction to the projected estimate. No price saving follows for the actual orbit.
