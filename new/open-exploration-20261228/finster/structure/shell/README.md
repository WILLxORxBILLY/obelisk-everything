# 11 · A second rigid angular minimizer and an exact limit on pair certificates

[Six-plane invariant](../planes/README.md) · [16-point competitor](../probes/README.md) · [Exact inequalities](check.py) · [Coefficients](bernstein.csv) · [Scalar proof](Angles.lean) · [Axioms](lean.log)

Work on $\mathbb C^4$ with a common squared radius $a\ge1$ and **arbitrary** orientations $X=(I+\sqrt a U)/4$, U a traceless Hermitian involution. A shell means a single value of a. Keep the [Report 08](../higher/README.md) units $s=64S,t=16T,\alpha=4\kappa$. All claims on a shell extend to arbitrary scalar multiples of its points with mean trace one. Indeed the positive quadratic reweighting by squared trace gives a probability on normalizations after division by the second moment of trace. The objective acquires that moment squared, at least one. Truncate before taking limits if necessary.

1. For $1/16\le\kappa\le1/6$, the ten words win against **every common shell**, even without restricting the planes. Only W wins until the upper tie, when all centered isotropic Clifford projection laws also win.
2. At $a=5/2$, the **unique** optimum for $0\le\kappa\le1/6$ is the 16-point even sign configuration D up to unitary conjugation. This includes measures outside its original Clifford span.
3. The constant $1/16$ in the first assertion is sharp **for the method**. Below it no lower proof of the form “target constant plus a continuous positive semidefinite kernel below the cost” can succeed, even with a different kernel on each shell, arbitrary harmonic degree and no computational restrictions. This obstruction does not manufacture an admissible law.

## The angular minorant

In the two-plane blocks let the cosines be $m\pm d$ with $d\ge0$, $|m|+d\le1$. Write $D_0=(a-1)^2$, $u_\pm=\max(a-1,|1+a(m\pm d)|)$. By the [product formula](../higher/README.md),
$$
 s+\alpha t=\alpha D_0+(1+\alpha)(\operatorname{mean}u^2-D_0)+(1-\alpha)\operatorname{Var}u
$$
on this pair. Here mean and variance use both blocks with weight one half. From the trace formula for the symmetric powers of UV the following three quantities have nonnegative integral against a law times itself,
$$
 m,\quad m^2+d^2/3-1/5,\quad m^3+md^2-3m/8 .
$$
Indeed they are the trace Gram kernels of the first, centered second and third symmetric powers of U, divided respectively by 4,12,32. For the third, use $\operatorname{tr}((UV)^j)$ for $j=1,2,3$ equal respectively to $4m,8(m^2+d^2)-4,16m^3+48md^2-12m$.

For $1\le a\le2$ remove the maximum in the squared term and drop the variance. This gives the integrated lower bound
$$
 (1+\alpha)(1+a^2/5)-(a-1)^2 .
$$
On the interval of multipliers in assertion 1 this is strictly concave in a, with endpoint values at P and W. Equality at P and W is characterized in [the projection proof](../../range/README.md) and [the orbit proof](../../kernel/README.md).

For $a\ge2$ put $l=1-2/a$. It suffices first to treat $0\le l\le2/5$ and $0\le\alpha\le2/3$. Then $u_\pm=a-1+a(m\pm d-l)_+$. After subtracting $\alpha D_0$ and dividing by $(1+\alpha)a^2$ the pair expression becomes
$$
 J=\tfrac12[f(m+d)+f(m-d)]+\tfrac{\rho}4[(m+d-l)_+-(m-d-l)_+]^2,
\quad f(x)=(1+x)(x-l)_+,\quad\rho=\tfrac{1-\alpha}{1+\alpha}\ge1/5.
$$
Take $u=2l-1$ for $l\le1/5$ and $u=-3/5$ thereafter. With $B=-2u-l,K=2/(1-u)^2$,
$$
 \boxed{J\ \ge\ K[(m-u)^2(m-l)+(m+B/3)d^2].}
$$
The [exact rational checks](check.log) give $K\le25/32,\ l+B/3\le2/3,\ K(1+B/3)\le25/24,\ 2K(l+B/3)\le25/24$. To check each rational inequality, use the Bernstein coefficients of numerator and denominator separately on the two intervals. The [table](bernstein.csv) includes all coefficients. No rounding enters.

* If $m\ge l$, removing clipping from f and retaining the variance gives at least $(1+m)(m-l)+(21/20)d^2$. Use $21/20>25/24$ and
$$
 (1+m)(1-u)^2-2(m-u)^2=(1-m)(2m+1-2u-u^2)\ge0.
$$
* If $m<l$ and $m+B/3\le0$ the minorant is nonpositive. Otherwise set $r=l-m$. For $d\le r$ use
$$
 (m-u)^2-(m+B/3)r=2(m-(2u+l-B/3)/4)^2+(l-u)^2/9>0 .
$$
For $d>r$ the derivative of the f contribution with respect to d is $(1+l)/2+d-r$. The minorant derivative is at most $K(l+B/3)^2/2+(25/24)(d-r)$ since $(m+B/3)r\le(l+B/3)^2/4$. This is strictly smaller by the preceding bounds and $d-r\le1$. The extra variance is nonnegative.

Equality at $l=1/5$ requires $d=0$ and $m\in\{u,l,1\}$, by these strict inequalities and $u+B/3<0$.

The minorant divided by K is a combination of the three Gram expressions with coefficients $u^2+2ul+3/8,B,1$ (all strictly positive), plus $B/5-u^2l$. Thus
$$
 s+\alpha t\ge (1+\alpha)F+\alpha D_0,\quad F=a^2K(B/5-u^2l).
$$
For $\alpha=1/4$ subtract the W value and multiply by four. The result of this subtraction on the lower bound is
$$
 5F+D_0-5=
 \begin{cases}
 4l^2(2-5l-l^2)/(1-l)^4,&0\le l\le1/5,\\
 (-16l^2+13l-1)/(4(1-l)^2),&1/5\le l\le2/5.
 \end{cases}
$$
This is positive for $l>0$, and the slope $F+D_0$ is at least $9/5$ on both intervals. Beyond $2/5$ use $s+\alpha t\ge\alpha D_0$ and $D_0\ge49/9>5$. This proves assertion 1. This argument does not average shell minima across different radii. Cross terms would need their own bound.

## Rigidity at the second radius

At $a=5/2$ the bound has $F=5/8,\ D_0=9/4$. Take five anticommuting axes and unit directions $(\pm1,\ldots,\pm1)/\sqrt5$ with an even number of minus signs. Each row of inner products contains one 1, ten $1/5$ and five $-3/5$, all with $d=0$. The uniform law attains $(s,t)=(5/8,23/8)$ or $(S,T)=(5/512,23/128)$.

At equality the angular gap vanishes throughout the support by continuity. In [Report 07](../planes/README.md) notation $\epsilon=q=0$ because the second Gram expression vanishes on average and $d^2=z=0$ pairwise. Hence we are in a single star with centered isotropic directions in five dimensions. The distinct inner products are separated from 1, so the support is finite by compactness. For each row the probabilities on $1,1/5,-3/5$ sum to one, have first moment zero and second moment $1/5$. Solving gives $(1,10,5)/16$, proving uniformity on sixteen points.

Fix a point v. Its five negative neighbors have mutual inner products $1/5$, since three points with mutual product $-3/5$ have a negative squared sum norm. Their Gram matrix is $(4I+J)/5$, so they are a basis and their sum is $-3v$ by taking inner products. Any of the other ten vectors has product $1/5$ with v, hence product $-3/5$ with exactly two neighbors by summing its products against the basis. The ten choices determine ten unique vectors and all are needed. This proves congruence. Every orientation-preserving change of the five directions extends to a rotation in six dimensions fixing the center vector. For determinant −1, one must first compose with a coordinate transposition preserving the even sign set, since rotations stabilizing the center line induce SO(5) on that star. The resulting congruence is implemented by unitary conjugation as in Report 07.

## An obstruction at every harmonic degree

Here is a sharp limitation on extending the repaired [kernel proof](../../kernel/README.md). Restrict to unit directions in a fixed Clifford five-space at a common radius $a=2/(1-l)$, $0<l\le1/1000$. Take a **test distribution of inner products**, with masses x,y,z at $1,-v,l$ respectively, where
$$
 v=\frac{1+l}{1+5l},\quad
 x=\frac{1-5l^2}{10(1-l)(1+3l)},\quad
 y=\frac{(1+5l)^3}{10(1+3l)(1+2l+5l^2)},\quad
 z=\frac4{5(1-l)(1+2l+5l^2)}.
$$
These are positive and the first four moments starting at degree zero are $1,0,1/5,0$. We claim every continuous positive semidefinite kernel has nonnegative expectation under the rotationally invariant pair with these inner products. The marginals are uniform. Independence is **not** assumed for this test.

To prove it let $P_n$ denote the normalized zonal polynomial on the four-sphere, $C_n^{3/2}(t)/C_n^{3/2}(1)$. For completeness, conditional averaging over the latitude of inner product t acts on degree n spherical harmonics by $P_n(t)$. Average a homogeneous harmonic polynomial over rotations fixing the north pole. Invariance leaves only powers of the axial coordinate times powers of the transverse squared norm. The Laplace equation determines all coefficients successively from the axial value. A normalized example is the average of the harmonic power $(x_1+i\langle x_\perp,w\rangle)^n$ for w uniform on the unit three-sphere, giving
$$
 P_n(t)=\frac34\int_{-1}^1(t+i\sqrt{1-t^2}\,s)^n(1-s^2)\,ds .
$$
The normalization and Gegenbauer identification follow from the degree n zonal equation $(1-t^2)P_n''-4tP_n'+n(n+3)P_n=0$, or by expansion. The kernel $P_n(\langle X,Y\rangle)$ is positive semidefinite by summing products of an orthonormal harmonic basis and normalizing the diagonal. This uses the same uniqueness and invariance. Orthogonality of different degrees follows from distinct spherical Laplacian eigenvalues. Harmonic restrictions span a dense subspace by the decomposition of polynomials into harmonic parts times powers of the squared norm and polynomial approximation.

It suffices to prove $x+yP_n(-v)+zP_n(l)\ge0$ in every degree. Indeed this makes the latitude mixture a positive operator on scalar functions by the dense orthogonal decomposition (the averaging operator is a contraction). Apply this to each feature of a continuous Gram kernel. For infinite rank use the Hilbert space generated by its kernel sections, whose image of the compact sphere is compact by continuity. Finite-dimensional projections approximate those sections uniformly.

* Degree zero gives one. Degrees 1–3 give zero. For degrees 4 through 12, [check.py](check.py) verifies positivity by rational Bernstein coefficients, dividing by l for odd degrees. It uses $C_n^{3/2}(1)=\binom{n+2}2$.
* For even $n\ge14$, $P_n(-v)=P_n(v)\ge-1/2$ by testing the Gram kernel on three unit vectors of mutual product v. The integral gives $|P_n(l)|\le\mathbb E(s^2+10^{-6})^3<3/50$, since the modulus is at most one. The moments are $\mathbb E s^{2j}=3/((2j+1)(2j+3))$. The check verifies $x-y/2-3z/50>0$.
* For odd $n\ge13$ use $|P_n(v)|\le H_8=\mathbb E(v^2+(1-v^2)s^2)^4$. At zero $P_n(0)=0$. Subtract the two complex powers and telescope. The difference of their bases is at most $1.001l$ and their larger modulus raised to $n-1$ is at most $\exp(-0.49(n-1)(1-|s|))$ by $1-u\le e^{-u}$. Integrating the bound with $1-s^2\le2(1-|s|)$ gives
$$
 |P_n(l)|\le \frac{3.003n}{0.49^2(n-1)^2}l<6l/5 .
$$
The check verifies $(x-yH_8-6zl/5)/l>0$, with the removable singularity canceled. This covers infinitely many degrees with two exact tests.

For this test distribution only the mass x pays positive action, so its pair expectations are $s_*=4ax$, $t_*=(a-1)^2+s_*$. Any pointwise lower bound by the W value plus a continuous positive semidefinite kernel implies
$$
 \kappa\ge\frac{4/5-s_*}{4(t_*-9/5)}
 =\frac{1+3l^2}{4(4+15l-3l^2)}\longrightarrow\frac1{16}.
$$
The denominator on the left is positive for these l by substitution. The test cannot be independent samples of a law at small l. Indeed any such law must be finite by separation. Matching the first three moments forces zero mean and isotropy by the first two moments alone. Each row must then have the same masses x,y,z by solving the three equations on the indicated support. This would require exactly $1/x$ points, strictly between ten and eleven.

Thus a pairwise Gram proof down to the new crossing $7/172$ is impossible, even though the new [26-ray certificate](../probes/README.md) reaches it on its own domain. A proof below $1/16$ needs information beyond that relaxation, such as consistency of triples of points. The threshold is sharp for proving the W bound on each common shell separately, where the explicit minorants above provide such kernels.

## Replay

Run `python3 -B check.py` and `lean -j1 Angles.lean` with Mathlib 4.36.0. The former verifies the univariate algebra, the latter the scalar identities, interpolation inequalities and limiting estimate. The geometry, harmonic argument, classification and measure extensions are written proofs.
