# From a finite interval to the actual occupation odds

All statements use the exact matrices in [Theorem](THEOREM.md). Put $h=1/n$, $f(s)=(1+e^{-\pi s})^{-1}$, and take any fixed $A>0$. For each eigenvalue $t$ of $J_n$, let $c_n(t)$ be the $P_n$ eigenvalue on that same line. We prove for each fixed $r\ge0$, uniformly at the physical nodes $|t|\le A\log n$,
$$
\frac{1}{\pi}\log\frac{c_n(t)}{1-c_n(t)}
=t+\sum_{l=1}^r n^{-2l}Y_{2l}(t)+
O_{A,r}\left(n^{-2r-2}(1+|t|)^{D_r}\right). \tag{1}
$$
One may use $D_r=\deg Y_{2r+2}$ (or any larger degree). The constants are independent of the node. This is a central, logarithmically growing window. There is no assertion about a power series converging at fixed $n$ or a uniform log expansion at $t$ proportional to $n$.

The key step is a family of finitely supported tests that cancel the two Fermi endpoints to arbitrarily high order. They permit moving the spectral parameter through imaginary translates, where a naive use of an infinite eigenvector sum would diverge.

## 1. A half-line calculation

On indices $j\ge0$ write $J$ for the Jacobi array with off-diagonal $a_j=j$ and $D_{jj}=j+1/2$. Use coefficient generating functions. Then
$$
J=(1+z^2)\partial_z+z,\quad D=z\partial_z+1/2,\quad
J(h)=J-hV,\quad V=(DJ+JD)/2 .
$$
The upper left block of $J(1/n)$ is exactly $J_n$ and its outgoing bond is zero. The solution of $JE_s=sE_s$ with first coefficient one is
$$
E_s(z)=\frac{\exp(s\arctan z)}{\sqrt{1+z^2}}
=(1+iz)^{-1/2-is/2}(1-iz)^{-1/2+is/2}.
$$
Branch choices are fixed at zero. Write $e_j(s)=[z^j]E_s$. For real $s$ the semi-infinite sine matrix $P_+=(p_{j-k})_{j,k\ge0}$ satisfies
$$
(P_+ e(s))_0=\frac12+\frac1\pi\int_0^1
\frac{\sin(s\operatorname{artanh} u)}{u\sqrt{1-u^2}}du
=\frac12+\frac1\pi\int_0^\infty\frac{\sin(sx)}{\sinh x}dx=f(s).
$$
This follows by integrating the odd part at $iu$ term by term. For the last integral expand $1/\sinh x$ into odd exponentials and use the logarithmic derivative of the Euler product $\cosh(\pi s/2)=\prod_{k\ge0}(1+s^2/(2k+1)^2)$. Absolute integrability after multiplication by $\sin(sx)$ justifies interchange. This is the source of the $\pi$.

Here are the coefficient details. On compact subsets of the complex $s$ plane,
$e_j(s)=O((1+j)^{(|\Im s|-1)/2})$ with the exponent replaced by a compact upper bound if needed. To see it, near each of the two singular points expand the regular factor to sufficiently high order, subtract the corresponding finite sums of powers of $1\pm iz$, then use integration by parts on the remaining circle function. Taking enough terms gives any fixed number of continuous derivatives. Each power $(1-z/z_0)^{-\alpha}$ has coefficients $z_0^{-j}(\alpha)_j/j!=O((1+j)^{\Re\alpha-1})$ by the gamma ratio, including terminating cases by continuity on compact sets. In particular the real sum above converges absolutely. The entrywise commutator vanishes by the same sine identity as on the finite interval. Commuting through a partial sum produces boundary terms bounded by $O(j|p_{j-k}|\,|e_{j\pm1}|)=O(j^{-1/2})$ at each fixed row $k$. Thus $P_+ e(s)=f(s)e(s)$ for real $s$, by uniqueness of the first-order initial recurrence induced by the left endpoint.

## 2. The test that makes continuation legal

Let $b_{2l}=\binom Ml$ for $0\le l\le M$ and zero elsewhere. Write $w=P_+ b$. Since $\sin((j-2l)\pi/2)=(-1)^l\sin(j\pi/2)$, the alternating sum of $1/(j-2l)$ cancels its first $M$ powers in the expansion at infinity. Thus
$$
|w_j|\le C_M(1+j)^{-M-1}.
$$
The finite product
$$
B_M(s)=\sum_j b_j e_j(s)
=[z^{2M}](1+z^2)^M E_s(z)
=\frac{\prod_{l=1}^M(s^2+(2l-1)^2)}{(2M)!}
$$
follows by the leading coefficient and the $2M$ roots: at those imaginary odd integers the generating product is a polynomial of degree $2M-1$. In particular $B_M(t)\ge B_M(0)>0$ for real $t$.

The identity
$$
\sum_{j=0}^\infty w_j e_j(s)= f(s) B_M(s) \tag{2}
$$
extends holomorphically to $|\Im s|<2M+1$. The left side converges normally there by the coefficient estimate, and every pole on the right within this strip is canceled. The identity theorem applies. This is a scalar test with a controlled domain, not a claim that the untested half-line eigenvector is summable at imaginary translates.

## 3. A finite calculation at each order

With $x=\arctan z$, conjugating by $\cos x$ makes $J$ into $\partial_x$ and $D$ into $(\sin(2x)\partial_x+\cos(2x))/2$. Therefore
$$
V E_s=\sum_{d=\pm1}\frac{-id}{4}(s+id)^2 E_{s+2id}.
$$
Seek a formal solution at **fixed real** $t$,
$$
F=\sum_{k\in\mathbb Z}g_k E_{y+2ik},\qquad
g_0=1,\quad g_k=O(h^{|k|}),\quad y=t+O(h).
$$
Define $(V_y g)_k=\sum_{d=\pm1}(-id/4)(y+i(2k-d))^2g_{k-d}$. Use the recursions
$$
y=t+h(V_y g)_0,\qquad
2ik g_k=h(V_y g)_k-(y-t)g_k\quad(k\ne0). \tag{3}
$$
The new coefficient is determined by lower ones since $y-t$ has zero constant and $g_k(0)=0$ for $k\ne0$. This solves $(J(h)-t)F=0$ coefficientwise. Only finitely many shifts occur at each order. Conjugation pairs opposite shifts. Changing $h$ to $-h$ multiplies $g_k$ by $(-1)^k$ and leaves $y$ unchanged. Replacing $t$ by $-t$ replaces $y$ by $-y$ and $g_k$ by $g_{-k}$. Thus $y=t+\sum h^{2l}Y_{2l}(t)$ with real odd polynomials. The return paths of length two give
$$
Y_2=\frac{(t+i)^4-(t-i)^4}{32i}=(t^3-t)/4 .
$$
[ladder.py](ladder.py) computes successive coefficients exactly. The physical recurrence starts at one. Divide $F$ by its coefficient at $z=0$, namely $\sum g_k=1+O(h)$. By uniqueness the resulting formal coefficients $U_{j,l}$ are the Taylor coefficients in $h$ of the actual left-normalized recurrence at each fixed $j$.

Use (2) term by term to order $L$ with $M>L+5$. Derivatives in $s$ are legal by normal convergence on smaller strips. Because $f(y+2ik)=f(y)$, **all** terms have the same multiplier after testing. If $U_l=(U_{j,l})_{j\ge0}$, then
$$
\sum_{l=0}^L h^l\,w^T U_l
=\left[f(y)\sum_{l=0}^L h^l b^T U_l\right]_{\le L}. \tag{4}
$$
Brackets denote formal truncation. Nothing here replaces a finite eigenvalue by a continuous spectral label without an estimate.

## 4. Uniform control at the actual finite nodes

Write $u_j(h,t)$ for the left solution $u_0=1,u_{-1}=0$,
$$
u_k=\frac{t}{k(1-kh)}u_{k-1}
-\frac{(k-1)(1-(k-1)h)}{k(1-kh)}u_{k-2}.
$$
We give details of a deliberately loose bound. There are absolute $C,c$ such that
$$
\sup_{|h|\le1/(2j)} |u_j(h,t)|\le C(j+1)^2 e^{c|t|},\qquad j\ge1,\quad t\in\mathbb R. \tag{5}
$$
For the first $\lceil 2|t|\rceil+2$ steps (or through $j$ if earlier) the product of the matrix norms is at most $\prod(4+2|t|/k)\le C e^{c|t|}$. For instance replace $2|t|$ by its ceiling and bound the resulting binomial coefficient by a power of two. For later steps use the norm on $\mathbb C^2$ squared
$|x|^2+|y|^2-(t/k)\Re(x\bar y)$. Its matrix has eigenvalues in $[3/4,5/4]$. The transfer $(x,y)\mapsto((t/k)x-y,x)$ is isometric in it. The actual matrix differs only in its first row, by at most $2|t||h|$ in the first entry and $1/k+2|h|$ in the second. Converting norms costs at most $\sqrt{5/3}<2$ on this **difference**. Consecutive norms differ by a factor at most $1+C|t|/k^2$. Multiplication yields at most $C(j+1)^2 e^{C(1+|t|)j|h|}$, proving (5). In particular the exponential constant is independent of the truncation order.

Cauchy gives $|U_{j,l}|\le C(j+1)^2(2j)^l e^{c|t|}$ for $j\ge1$. Up to $j\le n/4$ the Taylor error through order $L$ at $h=1/n$ is at most $2C(j+1)^2 e^{c|t|}(2j/n)^{L+1}$. At an actual eigenvalue the right half is controlled without continuing through a small terminal denominator: reflection symmetry and simplicity give $u_{n-1-j}=\pm u_j$. Thus (5) bounds the entire vector by $C(n+1)^2 e^{c|t|}$. Splitting the $w$ sum at $n/4$ gives
$$
\left|\sum_{j<n}w_j u_j-\sum_{l=0}^L n^{-l} w^T U_l\right|
\le C_{L,M} e^{c|t|}\big(n^{-L-1}+n^{2-M}\big). \tag{6}
$$
Indeed the near sum uses $\sum |w_j|(1+j)^{L+3}<\infty$ and the actual and Taylor tails each cost $O(e^{c|t|}n^{2-M})$. The $b$ version needs just the near part for $n>8M$.

Now $w^T u=c_n(t)b^T u$ with $u$ extended by zero, since $b$ fits inside and $P_n$ commutes with $J_n$. For fixed $M$, the first $2M+1$ entries are rational functions of $h$ with polynomial dependence on $t$. Thus $b^T u=B_M(t)+O_M((1+|t|)^{2M}/n)$, bounded away from zero in our window for large $n$. By (4)–(6), for $y_L$ the truncation through order $L$,
$$
|c_n(t)-f(y_L)|\le C_{L,M}n^{-L-1}\left(e^{c|t|}+(1+|t|)^{D(L,M)}\right). \tag{7}
$$
The polynomial term accounts for untruncating a finite product and Taylor expanding the real logistic, all of whose fixed-order derivatives are bounded. Take $L$ large enough that $L+1> 2r+4+(c+\pi)A$ and $M>L+5$. Since $y_L=t+o(1)$ uniformly there, the smaller of the two logistic weights is bounded below by a constant times $n^{-\pi A}$. Inverting the logistic therefore gives an error $o(n^{-2r-2})$. Dropping terms past order $2r$ gives (1), since the first omitted term has degree $D_r$ and every further power of $1/n$ absorbs each fixed polynomial in $\log n$.

This proof has no assumption of a continuum boost spectrum or a formal expansion matching exact nodes. It uses precisely the integer bond polynomial, the sea projection, the two Fourier endpoints and the physical reflection condition. Constants in (5)–(7) are not optimized for small matrices. The separate finite tests in [Thermodynamics](THERMODYNAMICS.md) avoid invoking their asymptotic size.
