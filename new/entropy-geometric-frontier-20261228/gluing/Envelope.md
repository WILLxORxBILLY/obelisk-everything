# How much entropy and how many dimensions can a return prefix hide?

[Report](README.md) · [Exact calculations](envelope.py) · [Certificates](atlas/envelope.json) · [Log](envelope.log)

## A. The prefix theorem

Let $\mu$ be the law of the conditional sign mean $x$ on $[-1,1]$. Its support merges equal means. Data are $c_j=\langle e,Q^j e\rangle=\int T_j(x)\,d\mu$ through $j=n$, with $c_0=1$ and $T_j(\cos t)=\cos jt$. Equivalently know all ordinary moments through $n$. Exact laws of conditionally independent signs with one shared name also give these data. Minimize over weighted laws with arbitrary splitting. Fixed names, integer atoms and trajectories impose further restrictions.

Put $g(x)=h_2((1+x)/2)$ and $H=\int g\,d\mu$. Every interior atom needs two real signed dimensions and an endpoint needs one. Their sum $R$ is the cyclic dimension by [report 21](../descent/README.md), infinite for infinite support. Let
$$
 K_n=(c_{|i-j|})_{0\le i,j\le n}.
$$

**Feasibility is exactly $K_n\succeq0$.** The least signed dimension is $\operatorname{rank}K_n$. If singular, the law is unique and has this dimension. Otherwise the following stronger statements hold.

1. Exactly two laws cost $n+1$, the boundary choices of $c_{n+1}$.
2. Every feasible entropy can be attained with dimension at most $n+2$. Except for the entropy values of those two laws, **exactly** $n+2$ dimensions are necessary.
3. At odd $n$, those two minimum carriers attain the two ends of the entropy interval. At even $n$ optimize two curves of one scalar.

For a finite true law the first zero determinant occurs at $n=R$. Without a support bound there is no earlier identification. At every smaller budget even entropy can vary.

## B. Completion of one missing inner product

Split each $x$ equally at angles $\pm\arccos x$. Then $K_n$ is the Gram matrix of $1,z,\ldots,z^n$ on the circle. Conversely realize the real Gram matrix by spanning unit vectors $v_0,\ldots,v_n$. The shift sending $v_i$ with $i<n$ to $v_{i+1}$ is well defined and isometric on their span by Toeplitz equality. Extend to an orthogonal map by matching orthonormal bases of the complements. Spectral resolution at $v_0$ gives a reflection-symmetric circle measure. Every direction lies in the orbit span so there are exactly $\operatorname{rank}K_n$ distinct spectral points. Folding by real part gives the required law and the signed blocks of the main text realize it.

If singular, a nonzero polynomial relation of degree at most $n$ holds in the circle space of every representing law. Its roots are finite and the weights are unique by Vandermonde inversion. If positive definite the complements each have dimension one. The two orthogonal extensions give different next inner products. Indeed project $v_0,v_{n+1}$ off $v_1,\ldots,v_n$. The residual inner product ranges between plus and minus their common positive squared norm. Both ends are realized in dimension $n+1$, and each intermediate choice gives $K_{n+1}>0$. This works also at $n=0$ with an empty middle span.

At odd $n=2k-1$ the minimum supports have respectively $k$ interior atoms and $k-1$ interior atoms with both endpoints. At even $n=2k$ each has $k$ interior atoms and one endpoint, with opposite endpoints for the two choices. Indeed the determinants of the two extensions have opposite signs. Conjugate pairs contribute one, and only the negative endpoint contributes minus one.


## C. Why the entropy bounds are exact

At odd $n$ interpolate $g$ by a polynomial of degree at most $2k-1$ at each minimum support, matching the derivative also at every interior atom. The nodal polynomials are
$$
 \prod_{j=1}^{k}(x-x_j)^2,\qquad
 (x^2-1)\prod_{j=1}^{k-1}(x-y_j)^2 .
$$
The remainder has the sign of the nodal polynomial times the sign of $g^{(2k)}$, strictly negative on the open interval for this derivative. Indeed $g''=-1/[(1-x^2)\ln2]$ and even derivatives of $1/(1-x^2)$ are positive. Repeated Rolle on the error minus a multiple of the nodal polynomial proves the sign including at an unused endpoint. Only continuity at simple endpoint nodes is needed. Hence the first law uniquely maximizes $H$ and the second uniquely minimizes it. Equality forces support on the interpolation nodes and the moments fix the weights.

At even $n$ range over the feasible next moment. In the open interval use the two unique laws at order $n+1$, denoting their entropies by $H_+,H_-$. At the ends they coincide by singular uniqueness. These functions are continuous by compactness and uniqueness. Indeed subsequential limits retain at most the prescribed number of nodes of each pattern. At an interior parameter a collision, lost mass or new endpoint would violate minimum dimension.

The upper curve is strictly concave and the lower strictly convex for $n\ge2$. Mixing distinct extremizers at different parameters is feasible. If still extremal, their union would fit the appropriate support pattern at order $n+1$. Such a union has at most $k+2\le 2k+1$ points, so the original moments already fix weights on it by Vandermonde, impossible. At $n=0$ the lower curve is zero and the upper is $g$. The sharp lower and upper values are $\min H_-$ and $\max H_+$.

At even $n$ the two graphs meet at the ends. Their union takes every entropy between the global extrema. Each law uses at most $n+2$ dimensions. At odd $n$ vary the next moment between the two extremizers. Follow one minimum law at that even order, for example the one containing the positive endpoint. Its entropy varies continuously by the same argument, joining the extremes at dimension at most $n+2$. A positive definite prefix always permits variation since an odd positive definite extension has distinct entropy limits.

## D. Exact solution of the missing literal upper envelope

Keep $d=6/7,\ U=4/147$. Set $M=1-U=143/147$ and $V=M-d^2=5/21$. Write $a=W/U$. The literal diagonal and fourth return prescribe
$$
 E x=d,\quad E x^2=M,\quad E x^3=dM,\quad E x^4=M-aU .
$$
The possible range is $d^2\le a\le M$. At $a=d^2$ the unique law is the H=13 posterior law, with mixed mean $d$ and both pure signs. At $a=M$ it has only the two mixed means $\pm\sqrt M$, with weights fixed by $d$. These follow by equality of the corresponding variances. For $d^2<a<M$ the entropy minimum is
$$
 H_{\min}=\frac{U}{1-a}g(\sqrt a).
$$
Give the mixed group total probability $U/(1-a)$ and means $\pm\sqrt a$ split to average $d$. Split the remaining pure signs to average $d$. This is feasible, has dimension six and gives the sharp lower bound by Jensen as in [21 E](../descent/Refresh.md). It establishes $K_4>0$.

**The missing upper bound has an exact one-root formula.** Put $t=(M-a)/V$, $B=Ut$, and let $x_i$ be the ordered three roots of
$$
 p_\tau(x)=(x-\tau)(x^2-M)-B(x-d).
$$
Use the unique weights $w_i=(M-(x_j+x_k)d+x_j x_k)/[(x_i-x_j)(x_i-x_k)]$ with $j,k$ the other two indices. Let
$$
 \ell=-1+t(1+d),\qquad r=1-t(1-d).
$$
There is a unique root $\tau_*$ in $(\max(0,\ell),dt)$ of
$$
 \sum_i \frac{g'(x_i)-2g(x_i)\sum_{j\ne i}(x_i-x_j)^{-1}}
                   {\prod_{j\ne i}(x_i-x_j)^2}=0 .
$$
The exact upper endpoint is $\sum w_i g(x_i)$ at this root. Both extrema cost **six** cyclic dimensions. Only two candidate entropy values cost five, obtained at $\tau=\ell,r$. At either degenerate end of the $a$ interval the unique cost is four. The optimization allows real probability splits. It does not assign a new observation to the raw packet.


### Proof

In the orthonormal basis $1,(x-d)/\sqrt V,(x^2-M)/\sqrt{VB}$, the three-node multiplication matrix is
$$
 J_\tau=\begin{pmatrix}d&\sqrt V&0\\\sqrt V&-d&\sqrt B\\0&\sqrt B&\tau\end{pmatrix}.
$$
The first four moments give all entries except the last. Conversely every such matrix has the prescribed moments through four at its first unit vector, with fifth moment increasing at slope $VB>0$ in $\tau$. Its characteristic polynomial is $p_\tau$. Both off-diagonals are nonzero, giving positive weights and strict interlacing with $\pm\sqrt M$ by evaluation of the polynomial. The outer roots stay within $[-1,1]$ precisely on $[\ell,r]$ by the endpoint signs. The endpoints give the two five-dimensional laws and the interior gives exactly the three-node upper curve. Lagrange interpolation yields the stated weights.

The derivative of the upper curve with respect to the fifth moment is the leading coefficient of the Hermite polynomial matching value and slope at all three nodes. Differentiating its expectation at fixed polynomial gives the same derivative as differentiating the true entropy sum because the values and first derivatives match. The displayed root equation is that coefficient, by squaring the Lagrange basis and correcting its derivative at each node.

For the location use the even series identity
$$
 1-g(x)=\frac1{\ln 2}\int_0^1(1-s)\frac{x^2}{1-s^2x^2}\,ds .
$$
The derivative of the first diagonal entry of the resolvent $(zI-J_\tau)^{-1}$ with respect to $\tau$ is $VB/p_\tau(z)^2$ by the corner cofactor. Thus for $z=1/s>1$ the sign of the integrand for the **entropy derivative** is that of
$$
 \frac1{p_\tau(-z)^2}-\frac1{p_\tau(z)^2},
 \quad\text{namely}\quad Bd-\tau(z^2-M).
$$
Here the sum of the polynomials is $2(Bd-\tau(z^2-M))$. Differentiation under the integral is valid locally inside the parameter interval by separation from the poles and the removable limit at zero. The derivative is negative at $dt$, and positive at zero if that point is interior. At the left endpoint a root leaves $-1$ at positive speed $(1-M)/p'_\ell(-1)$ with positive weight. Its infinite positive entropy derivative dominates all finite terms. Since $\ell<dt<r$ and the upper curve is strictly concave, this proves existence and uniqueness.

The [rational checker](envelope.py) isolates the maximum for the actual H=1 fourth turn and three further interior slices. It encloses the roots, their weights, logarithms and derivative signs, and uses tangent bounds from concavity. Numbers in the visualization are rounded.

## E. How fast does a longer record settle entropy?

The worst width for a degree-$n$ scalar prefix is $\Theta(n^{-2})$. This order is still sharp at the fixed literal moments above for each **fixed interior** $a$. For the upper estimate,
$$
 g(\cos\theta)=2-\frac1{\ln 2}
 -\frac1{\ln 2}\sum_{j\ge1}\frac{\cos(2j\theta)}{j(4j^2-1)}.
$$
Use $\ln(2|\sin(\theta/2)|)=-\sum_{j\ge1}\cos(j\theta)/j$ and its translate by $\pi$ in the entropy formula. The logarithm series follows by taking real parts of $-\ln(1-r e^{i\theta})$ as $r$ increases to one, with Dirichlet convergence off the singularity. The combined coefficients are absolutely summable and continuity covers the ends. Thus only even turns enter. Twice the tail sum beyond $n/2$ bounds the width, of order $n^{-2}$.

For a finite lower witness take $N=n+1$, angles $\theta_l=2\pi l/(16N)$, and signed density relative to uniform grid
$$
 F_N(2\theta)\cos(4N\theta),\qquad
 F_N(u)=\frac1N\left|\sum_{j=0}^{N-1}e^{iju}\right|^2.
$$
It has zero mass, variation norm at most one, and annihilates frequencies through $n$. Every cosine integral of this signed density is nonnegative by triangular Fourier coefficients and discrete orthogonality, including aliases. At frequencies $2j$ for $|j-2N|\le N/2$ it is at least $1/4$. Normalize its positive and negative parts separately, and fold onto the interval. The probabilities match through $n$, yet the entropy gap is at least $1/(216 N^2\ln 2)$ by keeping those terms alone. This loose constant uses $j\le3N$. For $n\ge4$ mix each law with the same corrective probability, keeping a fixed small fraction of the witness. Indeed $K_4$ of the interior target is positive definite and all incoming fourth-order matrices have norm at most five, so subtracting a fixed small multiple preserves positivity. Normalize and apply B. At a singular prefix the width collapses to zero. No lower-rate assertion is made on a fixed eight-address family.


## F. The sixth dimension buys a power of 169

The signed prefix can force a distinction far smaller than conventional numerical precision. Put $\epsilon=(a-d^2)/V=1-t$, so $r-\ell=2\epsilon$. Denote the upper curve as a function of $\tau$ by $G$. As $\epsilon\downarrow0$,
$$
 \tau_*-\ell\asymp\epsilon^{169},\qquad
 G(\tau_*)-\max(G(\ell),G(r))\asymp\epsilon^{169}.
$$
More precisely both ratios to the indicated power have positive finite limits. This result prices the gain in maximal conditional entropy from five to six real cyclic dimensions at fixed first four returns. It concerns the unrestricted weighted literal problem. The separate rational implementation budget for actual atoms is not included.

**Proof.** Write $h=\tau-\ell,\ k=r-\tau$. At $\epsilon=0$ the cubic is $(x-d)(x^2-1)$ with three simple roots. The outer roots can be written as
$$
 x_-=-1+h\,a_-(\epsilon,h),\qquad
 x_+=1-k\,a_+(\epsilon,h),
$$
with smooth factors tending to $U/[2(1+d)]$ and $U/[2(1-d)]$. This follows from the endpoint roots for $h=0$ or $k=0$ and implicit differentiation. The middle root stays inside. In the Hermite derivative formula isolate the two logarithms from $g'$ at the outer roots. Uniformly in $0<h<2\epsilon$ this gives
$$
 G'=A_-(\epsilon,h)\ln(1/h)-A_+(\epsilon,h)\ln(1/k)+C+o(1),
 \quad A_\pm=\frac{VB}{2\ln 2\,p_\tau'(x_\pm)^2}.
$$
All remaining terms converge continuously, since $g$ itself is continuous. The coefficients differ from their limits by $O(\epsilon)$ and
$$
 \lim A_+/\lim A_-=\left(\frac{1+d}{1-d}\right)^2=169 .
$$
At the optimizer $h_*\le\epsilon$ by D. Hence $\epsilon\le k_*\le2\epsilon$. The equation $G'=0$ gives $\ln(1/h_*)=169\ln(1/k_*)-C/A_-(0,0)+o(1)$, since $\epsilon|\ln\epsilon|\to0$. In particular $k_*\sim2\epsilon$ and the asserted ratio for $h_*$ follows. For $h=u h_*$, $0<u<1$, subtract the zero derivative at $h_*$. The resulting integrand tends to $A_-(0,0)\ln(1/u)$, bounded by a constant times $1+|\ln u|$ by the same expansion. Thus $G(\tau_*)-G(\ell)\sim A_-(0,0)h_*$. At $h=\epsilon$ the derivative tends to minus infinity, so the right endpoint loses more by concavity.

**H=1 certificate.** Here $\epsilon=9/2975,\ \ell=17733/20825$. The checker certifies the derivative positive at displacement $3\epsilon/2^{789}$ and negative at $2\epsilon/2^{788}$. Thus the optimal displacement lies between $2.78$ and $3.72$ times $10^{-240}$. The checker encloses both endpoint laws separately, with the exact pure row contributing zero entropy. The left endpoint wins. The larger of the two interior test values gives a lower bound for the maximum, and the tangent from the positive derivative test across the bracket gives an upper bound. Subtracting the left endpoint enclosure gives

$$
 1.096\times10^{-243} < G(\tau_*)-G(\ell) < 1.139\times10^{-243}
 \quad\text{bits}.
$$
All signs of inequalities follow by rational operations. For each log reduce by powers of two to $1\le y\le2$. With $u=(y-1)\!/(y+1)$ sum $2u^{2j+1}/(2j+1)$ through $j=m-1$ with directed rounding. The remaining tail is bounded by $3u^{2m+1}$. For H=1 the computation uses a grid of $10^{-320}$, 332 terms and 1,000 root bisections. The five-dimensional approximation and the six-dimensional optimum coincide to ordinary plotting accuracy.
