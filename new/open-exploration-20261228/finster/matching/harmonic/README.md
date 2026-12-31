# 106 · The sharp cost of convexifying a physical star

[Star price, 16](../../support/codes/README.md) · [Corrected harmonics, 14](../../support/triples/README.md) · [Moving endpoint, 86](../../survivors/tangent/README.md) · [Common-law dual, 105](../cone/README.md)

**Obstruction to an unrestricted price dual.** One negative scalar direction repairs the actual W–D table in 105. There is no bounded Hilbert correction, even of infinite dimension, which does the same for the exact price on all admissible matrices. The obstruction is present on the rotations of a **single** W point inside its Clifford star. We determine the optimal order of the necessary negative squared radius on that entire star, allowing arbitrary noninvariant features.

Use trace-four matrices $I+\sqrt2\,\Gamma(x)$ with $x\in S^4$. Their physical representatives have trace one. In normalized units the actual price is
$$
 F(x,y)=.14+4(t+t^2)_+,\quad t=x\cdot y .
$$
Since $-1\le t\le1$, the positive part is supported on $t>0$. Work with approximants
$$
 H(x,y)=\langle u(x),u(y)\rangle-\langle v(x),v(y)\rangle+f(x)+f(y)
$$
and budget $B=\sup_x\|v(x)\|^2$. Translations can be absorbed by f. For $0<\epsilon\le1/8$ the infimum budget subject to $\sup |F-H|\le\epsilon$ satisfies
$$
 \boxed{\quad \frac3{512\sqrt\epsilon}-4-\epsilon\ \le\ B_{\min}(\epsilon)
              \ \le\ \frac{3500}{\sqrt\epsilon} .\quad} \tag{1}
$$
The upper bound uses finite continuous features. The lower bound needs no measurability assumption on the feature maps. The order $\Theta(\epsilon^{-1/2})$ is also sharp for uniform error of the quadratic prices on all probabilities. Indeed point masses and half mixtures imply pairwise error at most three times the price error by polarization. Conversely integrate the pairwise bound. A continuous kernel convex on probabilities after adding the v Gram is conditionally PSD, hence of this form by centering at one point. This is a cost in feature size in the stated normalization. It is unrelated to the number of native turns.

## 1. Curvature budget from the kink

It suffices to prove the lower bound for continuous finite-dimensional features with arbitrarily small additional error. Take a finite fine cover of the sphere and a subordinate continuous partition of unity. Interpolate u,v,f with the same weights from the centers. The kernel is the corresponding double interpolation of H, so the error rises by at most the oscillation of F on these neighborhoods, and the v bound is preserved. This also proves the conclusion if all finite lists admit unrelated approximants at the same budget.

Center both features at their spherical means, absorbing the changes into f. Average the kernel over simultaneous rotations. The additive terms become constant, and the two PSD parts have normalized Gegenbauer expansions with nonnegative coefficients summing to their respective integrated centered squared lengths. This follows by the addition formula and the approximate identity argument of [86 §2](../../survivors/tangent/README.md). The degree zero coefficients of the centered parts vanish. Write their coefficient sums as U,V. Then $V\le B$, and
$$
 U-V=\int H(x,x)\,dx-\iint H(x,y)\,dx\,dy\le 8+2\epsilon
$$
using normalized surface measure. Thus the absolute sum of nonconstant coefficients is at most $8+2\epsilon+2B$.

For the normalized polynomials $P_n(1)=1$ we use the uniform bound
$$
 \left|(P_n(h)+P_n(-h))/2-P_n(0)\right|\le64 h^{3/2},\quad 0<h\le1/2 .
$$
To verify the constants, write $Z=t+i\sqrt{1-t^2}T$ with density $(2/\pi)\sqrt{1-T^2}$ on $[-1,1]$. Then $P_n(t)=E Z^n$ as in 86. For $|t|\le1/2$ and $n\ge1$,
$$
 E|Z|^n\le(4\sqrt2/\pi)\int_0^\infty u^{1/2}e^{-3nu/8}\,du
 \le 8 n^{-3/2}
$$
by $u=1-|T|$. The first two derivatives of Z have modulus at most two. For $n\ge4$ this gives
$$
 |P_n''|\le32n(n-1)(n-2)^{-3/2}+16n(n-1)^{-3/2}\le128\sqrt n.
$$
Use Taylor for $n\le1/h$ and the amplitude estimate otherwise. The smaller degrees follow directly from parity and $P_2=(5t^2-1)/4$.

The same symmetric difference of the physical price is $2h+2h^2$. Consequently
$$
 2h+2h^2-2\epsilon\le64h^{3/2}(8+2\epsilon+2B).
$$
Take $h=4\epsilon$ and pass to the interpolation limit at this fixed h. This proves the lower bound in (1). Setting error to zero and taking $h\downarrow0$ excludes any bounded exact correction.

## 2. Exact spectral ledger

Let $d_n=(n+1)(n+2)(2n+3)/6$ be the dimension of degree n spherical harmonics in five real coordinates. With probability surface measure the scalar eigenvalue of F at $n\ge4$ is
$$
 \lambda_n=-\frac{3P_n(0)}{l-4}-\frac{6P_n'(0)}{l(l-10)},\qquad l=n(n+3).
 \tag{2}
$$
Indeed by the addition formula take the mean of $F(t)P_n(t)$ with density $3(1-t^2)/4$. The constant vanishes. If $I_j=\int_0^1 t^j(1-t^2)P_n(t)\,dt$, integration of $((1-t^2)^2P_n')'=-l(1-t^2)P_n$ gives $l I_0=P_n'(0)$, $(l-4)I_1=-P_n(0)$, $(l-10)I_2=-2 I_0$. Use $\lambda_n=3(I_1+I_2)$. In particular every positive multiple of four gives a strictly negative eigenvalue. The normalized expansion coefficient is $d_n\lambda_n$.

The integral representation gives
$$
 P_{2j}(0)=(-1)^j\binom{2j}j/(4^j(j+1)),\quad
 P_{2j+1}'(0)=(2j+1)P_{2j}(0).
$$
By induction $\binom{2j}j/4^j\le1/\sqrt{j+1}$. Hence $|P_n(0)|\le3n^{-3/2}$ and $|P_n'(0)|\le3n^{-1/2}$. Since $n^3/3\le d_n\le n^3$ for $n\ge4$, (2) gives $|d_n\lambda_n|\le16/\sqrt n$. The [ledger](modes.csv) records signed coefficients, multiplicities and accumulated negative mass. The second reader integrates each polynomial exactly.

## 3. Finite upper construction

For $s=\epsilon/48$ smooth each argument of F independently over its uniform angular cap of radius s. Dot products move by at most $2s$ and F is 12-Lipschitz in t, so the error is at most $\epsilon/2$. The normalized cap operator has scalar coefficients $\mu_n$, $|\mu_n|\le1$ by contraction, and
$$
 \sum_n d_n\mu_n^2=\frac1{\Pr(\text{cap})}\le43s^{-4}
$$
by its squared Hilbert–Schmidt norm. Indeed the cap mass is $(3/4)\int_0^s\sin^3 t\,dt\ge3s^4/128$. The smoothed coefficients are $d_n\lambda_n\mu_n^2$. Through degree three the absolute sum is at most $50\cdot8.14=407$. Through $N=\lceil4/s\rceil$ add at most $32\sqrt N$. The tail after any $M\ge4$ is at most
$$
 48 M^{-7/2}\sum d_n\mu_n^2\le2064 M^{-7/2}s^{-4}.
$$
These bounds give absolute uniform convergence and total coefficient cost at most $500/\sqrt s$. Equality with the continuous smoothed kernel follows from the harmonic expansion in mean square and continuity. Truncate once the tail is at most $\epsilon/2$. Each $P_n$ is a unit-diagonal PSD kernel by the addition formula. Put the negative coefficients into v, all positive ones into u. This yields the stated finite approximation and (1).

## 4. Rank also diverges

Even allowing unbounded feature sizes, a finite negative dimension k costs error. Take an integer $N\ge8$ divisible by four and degrees divisible by four in $[N,2N]$. The negative eigenspace contributed has dimension $D\ge N^4/12$. Induction also gives $\binom{2j}j/4^j\ge1/(2\sqrt j)$ for $j\ge1$. By (2), $|\lambda_n|\ge1/(32N^{7/2})$ throughout that band. For example $|P_n(0)|\ge1/(4N^{3/2})$ and $l-4\le8N^2$ suffice. On the intersection with the nullspace of the negative feature integrals the approximant has nonnegative quadratic form, since all these harmonics annihilate the additive term. This intersection has dimension at least $D-k$. Sum squared diagonal matrix elements of the error over an orthonormal basis there and bound by its squared Hilbert–Schmidt norm to obtain
$$
 k\ge N^4/12-1024\epsilon^2 N^7 .
$$
Interpolation as above preserves the dimension bound. Taking N a sufficiently small constant times $\epsilon^{-2/3}$ rounded down to a multiple of four gives $k=\Omega(\epsilon^{-8/3})$.

The obstruction applies to the unrestricted family by restriction, rescaling both error and budget by the fixed compact factor $1/9$ on this star. It does not rule out a **one-sided** sharp minorant, a support-dependent dual such as 103, or a higher-order joint proof. The infimum of the physical price has not been changed by this argument.

[Lean](Cost.lean) · [Dependencies](lean.log) · [Generator](check.py) · [Independent integration](replay.py) · [Output](check.log) · [Reader output](replay.log). The estimates and harmonic analysis are written proofs.
