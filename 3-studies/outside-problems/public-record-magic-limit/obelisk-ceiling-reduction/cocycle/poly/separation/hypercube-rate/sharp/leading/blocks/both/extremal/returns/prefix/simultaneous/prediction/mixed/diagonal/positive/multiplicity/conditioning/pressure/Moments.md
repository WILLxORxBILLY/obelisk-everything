# How many exact power traces determine pressure?

For the record consisting of **all exact power traces through a given degree**, $\Theta(M\sqrt r)$ degrees suffice and are necessary in the following comparison class. We allow real symmetric matrices of dimension $2^M$ with paired spectrum in $[-1,1]$, a simple top eigenvalue 1, and even a prescribed normalized second moment $1/(Mr B^2)$ for any fixed $B\in[1/2,1]$. The upper bound applies directly to every signed cube. The lower examples are comparison spectra only. Cube integrality, locality and the Pauli algebra are not imposed on them.

## Upper bound by a weighted walk

Let $t=2Mr$, let $N$ be Poisson of mean $t$, and let $S$ be a fair simple walk after $N$ steps. Then
$$
 e^{t(x-1)}=\mathbb E T_{|S|}(x)
$$
for the Chebyshev polynomials $T_j(\cos\theta)=\cos j\theta$. Condition on $N$ and average the characteristic function at $\theta$. Since $|T_j|\le1$, truncating at $m$ costs at most $\Pr(|S|>m)$ uniformly. For $0\le h\le1$, the generating function is $\exp(t(\cosh h-1))\le\exp(th^2)$ by the series. Taking $h=m/(2t)$ for $m=\lceil3M\sqrt r\rceil$ gives trace error at most
$$
 2\exp(M\ln 2-m^2/(4t))\le 2e^{-(9/8-\ln2)M}.
$$
This is also enough for the log since the true trace is at least one. The truncation gives a signed linear combination of ordinary moments. It does not supply a stable algorithm from noisy power traces. The kernel checks uniform-to-trace error in `filterDeviation`. One can evaluate the truncated Chebyshev traces by the recurrence $T_{j+1}=2xT_j-T_{j-1}$. For the actual signing this reduces a degree $2Mr$ power problem to controlling a weighted trace at degree $O(M\sqrt r)$, with the comparison in [§4](Proof.md#4-direct-consequences-for-actual-weights).

## Lower bound with genuine integer multiplicities

Take $m=\lfloor M\sqrt r/20\rfloor$, $b=1-1/r$, $c=1-1/(16r)$, $D=2^M$. Let $n$ be the largest even integer at most $D/(100Mr)$ and $l$ the largest even integer at most $e^{M/4}$. Both spectra contain $\pm1$. For the first use $n$ bulk points
$$
 b\cos\theta_j,\qquad \theta_j=(j-1/2)\pi/n,\qquad 1\le j\le n.
$$
For the second use $l/2$ copies each of $\pm c$ and $n'=n-l$ bulk points in $[-b,b]$ constructed below. Fill the remaining $D-2-n$ positions in both with the same equally split $\pm a$ where
$$
 a^2=\frac{D/(Mr B^2)-2-nb^2/2}{D-2-n}.
$$
This is positive and tends to zero, by the range of $B$. The first grid has mean square $b^2/2$. Thus the second moment has the specified value once the grids match.

Use the basis $T_k(x/b)$ for $1\le k\le m$. Every nonconstant such moment sums to zero on the first grid by the finite trigonometric sum. Odd moments vanish by symmetry. Write $J$ for the even positive degrees through $m$ and $\phi_j=(j-1/2)\pi/n'$. Perturb the second grid to the points
$$
 b\cos(\phi_j+\sum_{h\in J}u_h\sin(h\phi_j)/h).
$$
The perturbation preserves reflection symmetry. Let $F_k(u)$ be the average of $T_k(x/b)$ over these points. Then $F(0)=0$ and $DF(0)=-I/2$ by discrete sine orthogonality, since $m<n'/2$. The target is
$$
 y_k=-\frac{l}{n'} T_k(c/b).
$$
Here $\operatorname{arcosh}(c/b)\le 2/\sqrt r$ for large $r$ by $\cosh x\ge1+x^2/2$. Hence $\|y\|_\infty\le\exp[(1/4+1/10-\ln2+o(1))M]$.

For completeness, on the sup norm ball of radius $R=4\|y\|_\infty$, every second partial of $F_k$ is bounded by $m^2$ everywhere. The induced sup norm of $DF(u)-DF(0)$ is at most $m^4 R$. Thus $u\mapsto -2y+2(F(u)+u/2)$ is eventually a contraction with Lipschitz constant below $1/2$ and maps the ball into itself. Its fixed point solves $F(u)=y$. This proves exact matching through degree $m$ with unit mass per eigenvalue, including the moment of degree zero. No rounding of quadrature weights is required.

For the first spectrum the shifted trace tends to one, since the bulk contributes at most $D e^{-2M}$. For the second it is at least $(l/2)e^{-M/8}$, with log at least $M/8-O(1)$. Thus exact moments to degree $m$ cannot determine even whether the necessary pressure scale holds in this comparison class. These examples concern raw spectral information. They give no energy advantage for the signed cube.
