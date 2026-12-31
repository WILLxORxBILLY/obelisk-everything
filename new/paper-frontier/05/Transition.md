# B3 · A sharp transition in the actual background polynomial

This independently reproduces [04 X4](../04/Spectrum.md), which answers the degree-distribution part of [X3](../03/Cells.md) as verified here by the same two-sided Wick calculation as [B2](Simplex.md). No conjectural circuit bound enters. With the notation there, $b_{nj}=b_j$, $R_j=w_j$ and $h_c=f_c$ by differentiation and the value at zero. The additional [X5 result](../04/Transfer.md) has a spectral hypothesis for the sharp transition. Take the same $n$ by $n$ allowed rectangle, $Z=PXP$, $T$ its zero extension and $F=\mathrm{per}_{2n}(J+\tau T)$. Put $|\tau|=c\sqrt n$, $c>0$. Write $R_j$ for the RMS of degree $j$ divided by $(2n)!$. The cosine of the best degree-at-most-$k$ polynomial approximation (closed linear subspace, normalized test) is
$$\left(\sum_{j=0}^k R_j^2\bigg/\sum_{j=0}^n R_j^2\right)^{1/2}.$$
Indeed common phase gives orthogonality, also against lower total degree tests allowing conjugates. Truncation attains it.

## Exact finite answer

For $l=n-j$, $Y$ a unit-rate gamma variable of shape $l+1$,
$$R_j=\frac{(n)_j}{(2n)_j}\frac{|\tau|^j}{\sqrt{j!}} b_{nj},
\qquad b_{nj}=\mathbb E (1-Y/n)^j
=\sum_{s=0}^j {j\choose s}(-1/n)^s(l+s)!/l!.$$
To see this, form the symmetrized unit vector of the sum of all distinct ordered $j$-tuples, i.e. normalized uniform coefficients on tuples with no repeats. Its overlap with its projection by $P^{\otimes j}$ is the sum for one fixed tuple against all distinct tuples. Choosing $s$ constant entries leaves $(l+s)!/l!$ choices. This proves nonnegativity and the gamma formula. The sum of all $j$-matchings is the matrix element of $X^{\otimes j}$ between the two such unit vectors times $\binom nj$. Wick gives $j!$ times the product of their squared norms after projection since both are symmetric. Multiply by $(2n-j)!|\tau|^j$ as in X3. This includes $b_{n1}=0$ and $b_{nn}=\mathrm{per}(P)$.

## Critical value and coexistence

Set $y=\sqrt x$ and
$$m(x)=\frac{(1-x)(1+\sqrt x)}{2-x},\qquad
h_c(x)=x\log c+\int_0^x\log m(u)\,du.$$
There is exactly one $x_*\in(0,1)$ solving $h_{1/m(x_*)}(x_*)=0$. Put $c_*=1/m(x_*)$. Numerically $x_*\simeq0.363902$, $c_*\simeq1.604301$. Indeed the derivative of $m(y^2)$ in $y$ has numerator $2-2y-5y^2+y^4$, strictly decreasing through zero. Thus $\log m$ crosses its running average just once, downwards. Equivalently $c_*<2$ is where the interior maximum first ties $h_c(0)=0$.

Write $A(c)=(1-(c/2)^4)^{-1/2}$ for $c<2$. For the squared relative norm $S_n=\sum R_j^2$ we obtain

* For fixed $c<c_*$, $S_n\to A(c)$. The cosine of the constant tends to $(1-(c/2)^4)^{1/4}$. Every diverging degree budget achieves cosine tending to one.
* For $c=c_*e^{z/n}$ with fixed real $z$,
$$S_n\to A(c_*)+e^{2zx_*}
\frac{2-x_*}{4(1-x_*)(1+\sqrt{x_*})\sqrt{2x_*|h_{c_*}''(x_*)|}}.$$
Any diverging sublinear budget captures just the first term in squared relative norm.
* For fixed $c>c_*$ the unique global maximum is at the larger root $x_c$ of $cm(x)=1$ (the sole interior root when $c\ge2$). Then $\log S_n=2nh_c(x_c)+O(1)$. Every degree budget below $(x_c-\epsilon)n$ has exponentially small cosine for fixed $\epsilon>0$. A budget above $(x_c+\epsilon)n$ misses exponentially little squared mass.

## Proof of the asymptotics

At fixed $j$, $\sqrt n(1-Y/n)$ converges in moments to a standard normal by the gamma moment generating function (expand its log at zero). Thus $R_{2k}^2\to\binom{2k}k(c/2)^{4k}/4^k$ and odd terms vanish. The series gives $A$.

For $x=j/n$ in a compact subinterval of $(0,1)$ the integral for $b$ has prefactor $n^{l+1}/l!$ and exponent $n f_x(t)$, where
$$f_x(t)=-t+(1-x)\log t+x\log|1-t|.$$
The two maxima are $1\mp y$ on the two sides of 1. The left exceeds the right by $2y+(1-y^2)\log((1-y)/(1+y))>0$ by differentiation from zero. At the left maximum $-f''=2/(1-y)$. Taylor expansion there and Stirling give uniformly
$$b_{nj}\sim\frac{\exp(n[y-x-(1-x)\log(1+y)+x\log y])}{\sqrt{2(1+y)}}.$$
Indeed the third derivative is uniformly bounded in a fixed neighbourhood of the maximum, the complement up to $t=4$ has a uniform exponential gap and beyond 4 the slope is at most $-1/2$. Combining the factorials gives
$$R_j^2\sim \frac{2-x}{4(1-x)(1+y)\sqrt{2\pi nx}}\exp(2nh_c(x)).$$
One may verify the exponent by differentiation and continuity at zero. Summing at an interior maximum $a$ supplies the factor $\sqrt{\pi n/|h''_c(a)|}$ by a Gaussian Riemann sum on $(j-na)/\sqrt n$. Taylor's formula bounds the tails in this neighbourhood by a Gaussian. In the window the extra factor is exactly $e^{2zj/n}$.

To justify the endpoints, the same exponential upper bound with a polynomial prefactor holds everywhere by taking suprema up to 4, integrating the decreasing tail and using log factorials with uniform $O(\log(n+1))$ errors, including $0!=1$. For $x\le1/2$ on both intervals up to 4 the second derivative is at most $-1/32$. The integral is therefore at most a constant times $e^{n\max f}/\sqrt n$, even as the peaks approach each other. Stirling bounds give $R_j^2\le C e^{2nh_c(x)}/\sqrt{j+1}$ there. For $c$ near or below $c_*$ choose a small fixed interval at zero with $h_c(x)\le-\eta x$ for some $\eta>0$. This gives summable domination and completes the proof.

This closes an amplitude question for Gaussian **degree**. Degree proportional to size is not a circuit lower bound. [Xu](../03/Xu.md) controls much more expressive tests at the larger amplitude in X3. Neither argument prices the preparation of this signed input law.
