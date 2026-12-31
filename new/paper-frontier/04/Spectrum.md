# X4 · Exact spectrum and the threshold

Fix the [X3 rectangle](../03/Cells.md). Take $N\ge2$, $P=I-J_N/N$, $X$ iid circular complex Gaussian with $E|X_{ab}|^2=1$, and $Z=PXP$. Embed $Z$ into the first $N$ rows and last $N$ columns of a zero $2N$ square $T$. All perturbations are on allowed cells and preserve both endpoint totals. Write $(n)_j=n!/(n-j)!$ and $\sigma_j$ for the sum over all order-$j$ subpermanents. Set $c=|\tau|/\sqrt N$. We analyze **absolute uncentered** Gaussian cosine against
$$F=\frac{\mathrm{Per}(J_{2N}+\tau T)}{(2N)!}
=\sum_{j=0}^N\frac{\tau^j}{(2N)_j}\sigma_j(Z).$$
The identity counts completions of a partial matching. Centering the output would remove precisely the degree-zero witness. Logs are natural.

## Exact finite formula

Let $A_j=\sigma_j(P)$ and $b_j=A_j/\binom Nj$. Then
$$b_j=\sum_{k=0}^j\binom jk(-1/N)^k\frac{(N-j+k)!}{(N-j)!},
\qquad w_j=\frac{\sqrt{j!}\,A_j(c\sqrt N)^j}{(2N)_j},
\qquad \|F\|^2=\sum_j w_j^2.$$
In particular $\|\sigma_j(Z)\|^2=j!A_j^2$ and the retained **squared** fraction is $b_j^2$. This fraction can be exponentially small in the interior even though $b_N\to1/2$.

For each fixed row set use the identity entries in $j-k$ rows and arbitrary remaining distinct columns for the other $k$. This gives the sum. The holomorphic Gaussian norm of the elementary symmetric function $e_j(Pz)$ squared is $A_j$ by Wick and $P^2=P$, so $A_j\ge0$. In the matrix computation write $\sigma_j$ as $1/j!$ times the sum over ordered distinct row and column lists. For each of the $j!$ Wick pairings the two sums factor, each contributing $j!A_j$ since the covariance is $P\otimes P$. Different degrees are orthogonal by phase. Checks include $A_0=1$, $A_1=0$, $A_2=(N-1)/2$.

**Stable exact computation.** Set $q_j=N^j b_j$. Then
$$ q_0=1,\qquad q_1=0,\qquad q_{j+1}=2j q_j+j(N-j+1)q_{j-1}\quad (1\le j<N).$$
To see this take $b_j/j!=[t^j]e^t(1+t/N)^{j-N-1}$ by the finite sum. In the coefficient residue substitute $z=t/(1+t/N)$. The resulting series for $b_j/j!$ is $\exp(z/(1-z/N))(1-z/N)^N$. Its logarithmic derivative is $(z/N)/(1-z/N)^2$. Compare coefficients and rescale. This gives positive integer arithmetic after the missing linear term, avoiding cancellation at every size.


## Exponential rate

Write $u=j/N$, $s=\sqrt u$ and $H=(1-u)(1+s)$. Uniformly on closed subintervals of $0<u<1$,
$$w_j=(1+o(1))N^{-1/4} D(u)e^{N f_c(u)},\qquad
D(u)^2=\frac{2-u}{4(1+s)(1-u)\sqrt{2\pi u}},$$
$$ f_c(u)=s-u/2+u\log c-(1-u)\log H+(2-u)\log(2-u)-2\log 2 .$$
Use continuous endpoint values for $c>0$. In particular $f_c(0)=0$ and $f_c(1)=1/2+\log(c/4)$.

Indeed,
$$ b_j=\frac{N^{N-j+1}}{(N-j)!}\int_0^\infty e^{-Nx}x^{N-j}(1-x)^j\,dx.$$
The two maxima of $h=-x+(1-u)\log x+u\log|1-x|$ on the separate intervals are at $1\mp s$. The left wins by $2s+(1-s^2)\log((1-s)/(1+s))$, positive by differentiating from zero. The left curvature magnitude is $2/(1-s)$. Laplace expansion gives
$$b_j\sim\frac{\exp N[s-u-(1-u)\log(1+s)+u\log s]}{\sqrt{2(1+s)}}.$$
Here and below $\exp N[\cdot]$ means $\exp(N[\cdot])$. Stirling gives the displayed rate and prefactor. The Laplace error is uniform on interior compacts by Taylor expansion near the strictly separated maximum and exponential decay elsewhere.

For clarity about the endpoints, for any fixed $\eta>0$ uniformly on $u\ge\eta$,
$$\log A_j=N[s-u-u\log s-(1-u)\log H]+O_\eta(\log N).$$
On $[0,4]$ bound each integral by length times maximum. Beyond four $h'\le-2/3$. For a lower bound integrate on $[1-s,1-s+1/N]$ where the $x^{N-j}$ factor only increases and the other two factors lose at most a constant. The right saddle is uniformly smaller exponentially. This includes $j=N$ with $0^0=1$. Stirling with logarithmic error suffices. On $0<u\le\eta<1$, the upper bound improves to $w_j\le C_\eta j^{-1/4}e^{Nf_c(u)}$. Indeed $-h''\ge(1-\eta)/16$ on each part of $(0,4)$ and integrating the Gaussian envelope gives $O(N^{-1/2})$ times the maximum. Use Stirling bounds with constant multiplicative errors. These estimates prevent an uncounted intermediate scale.

## Coexistence

Set $g(s)=(1-s^2)(1+s)/(2-s^2)$. Then $f'_c(u)=\log(cg(s))$. The sign of $g'$ is the sign of $s^3-s^2-4s+2$, strictly decreasing through zero on $[0,1]$. The unique nonzero transition solves
$$ f_{c_*}(u_*)=0,\qquad c_*=1/g(\sqrt{u_*}),\qquad g'(\sqrt{u_*})<0.$$
In fact $f_{1/g(s)}(s^2)$ has derivative $-s^2g'/g$, starts at zero and ends at infinity. At $c=2$ the rate already increases just right of zero, so $c_*<2$. Below $c_*$ only zero maximizes. Above it the unique maximum is the larger stationary solution. Numerically
$$ c_*=1.604301090316496,\qquad u_*=0.363901590753582.$$

For fixed $j=2m$, $N^m b_{2m}\to (2m-1)!!$, while $N^{j/2}b_j\to0$ for odd fixed $j$. Indeed the integral is the moment of $1-X'$ with $X'$ a sum of $N-j+1$ independent unit exponentials divided by $N$. The scaled moment generating functions converge locally analytically to $e^{t^2/2}$ by expanding the logarithm. Thus $w_{2m}^2\to\binom{2m}{m}(c/2)^{4m}/4^m$, summing to
$$L(c)=(1-(c/2)^4)^{-1/2}.$$
Fix a degree split $\eta$ strictly between $1/4$ and $u_*$, for example $0.30$. For $c\le c_*$ or in any bounded critical window the low sum $j<\eta N$ equals $L(c)+o(1)$ uniformly. Near zero the upper bound is summable geometrically because $c_*<2$. The remaining compact interval has strictly negative rate.

Write $t=N\log(c/c_*)$. For bounded $t$, with $\kappa=-f''_{c_*}(u_*)$,
$$\|F\|^2=L(c_*)+B e^{2u_* t}+o(1),\quad
 B=D(u_*)^2\sqrt{\pi/\kappa}=0.705638721842.$$
Indeed on $j\ge\eta N$ the squared terms at $t=0$ have the Gaussian envelope in $(j-Nu_*)/\sqrt N$ from Taylor expansion, with limiting exponent $-\kappa x^2$. Outside a fixed small neighborhood the polynomial factors lose to a strict exponential gap. Sum as a Riemann integral and multiply by $e^{2jt/N}$. Here $\kappa=0.443887602538$ and $L(c_*)=1.306349502920$. The high-degree fraction is logistic. Equal masses occur at $t=\log(L/B)/(2u_*)$, not at zero.

## Which hardness threshold?

For any sequence of amplitudes put $t=-\infty$ at zero. The following conclusions use a common, fixed absolute cosine convention.

* **Every function of the endpoint totals.** Its best cosine is exactly $1/\|F\|$, since observations are constant. This vanishes iff $t\to+\infty$. It is at most $\exp(-N^\epsilon)$ for some $\epsilon>0$ eventually iff $t\ge N^{\epsilon'}$ eventually for some $\epsilon'>0$. In the window the limiting value is $(L+B e^{2u_*t})^{-1/2}$, about $0.7050$ at zero.
* **All polynomials of degree below $\eta N$.** The optimal cosine is the square root of the low fraction, by projection. The two iff statements are identical. In the window its limit is $\sqrt{L/(L+B e^{2u_*t})}$, about $0.8058$ at zero. A truncation through $\lfloor\log N\rfloor$ attains this to $o(1)$ and achieves $1-o(1)$ when $t\to-\infty$. For a single polynomial-size circuit even any fixed truncation is available, giving arbitrary fixed accuracy below transition by taking the size exponent sufficiently large.
* **Sums in the [X5 class](Transfer.md).** Conditional on Xu, the same optimal asymptotics and iff statements hold for sufficiently small fixed positive count exponent, by applying X5 degree by degree and Cauchy. In detail the high contribution is at most $\sqrt{N+1}\,2^{-N^\delta}$ times the norm product. Low truncations use at most $\exp(O(\log^2 N))$ individual monomials in the projected entries, each costing $O(\log N)$ gates with affine leaves. Their collected coefficient tensors have the required symmetry.
* **Unrestricted Xu circuits.** All lower witnesses remain valid. The converse upper bound in the interior requires more work. [The unrestricted bound and obstruction](Transfer.md) specify the remaining gap. Norm concentration alone cannot certify hardness.

For the iff statements, at $t=0$ a fixed positive mass lies above any fixed $u_0$ between $\eta$ and $u_*$. For $t\ge0$ the low-to-high ratio therefore costs at most $C e^{-2(u_0-\eta)t}$ by monotone tilting. Conversely $\|F\|^2\le C e^{2\max(0,t)}$. For negative $t$ the high sum is at most $C e^{2\eta t}$. These comparisons also cover amplitudes diverging with $N$.
