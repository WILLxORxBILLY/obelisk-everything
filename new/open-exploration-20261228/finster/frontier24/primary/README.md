# 152 · The true budget slope comes from a rare insertion

[Exact insertion certificate](Insertion.md) · [Local support rigidity, 17](../../support/split/README.md) · [Coercive crossing test, 34](../../boundary/probe/README.md) · [Unconditional multiplier, 139](../../contact22/transfer/README.md) · [Phase coexistence, 142](../../closure23/phase/README.md) · [Original cube](../../range/README.md)

At the ten-word budget, the constrained problem has a strictly shallower right tangent than **any** global supporting multiplier at W. Its exact right slope is a finite-dimensional, attained algebraic optimization even with unrestricted measures. The first-order changes of all optimizing populations can be characterized. This refines the strict gap in 142 to a quantitative first-order gap and identifies which probes must carry it.

## From the primary principle to the two different optima

In [Finster, *Causal Variational Principles on Measure Spaces*, 0811.2666v7, §2.1, pp. 17–19](https://arxiv.org/pdf/0811.2666v7#page=17), take $f=4,n=2$. The measurable map on the unit-volume space has a Hermitian matrix value X with at most two positive and at most two negative eigenvalues. In (2.1)–(2.5) and (2.10), use the moduli $r_i$ of the four **eigenvalues** of the product, with algebraic multiplicity including zeros. The two kernels are
$$
 S(x,y)=\tfrac18\sum_{ij}(r_i-r_j)^2=\sum r_i^2-\tfrac14(\sum r_i)^2,\qquad
 T(x,y)=(\sum r_i)^2.
$$
They differ from formulas using singular values. Write $S(\mu),T(\mu)$ for integrals against $\mu\otimes\mu$, including the diagonal. For Finster's (C1), $\int\operatorname{tr}X=4$, use $x=X/4$ and take $\mu$ its law. The original functionals are then $256S,256T$. Theorem 2.2 with $\nu=1/k>0$ has objective $256(S+kT)/k$. Theorem 2.3 with bound C corresponds to $T\le C/256$. His stronger (C2) imposes $E x=I/4$. We impose no prescribed spectrum (C3). Pushforward proves the reduction on any probability space. The converse for all Borel laws holds for a freely varying space or the unit interval by standard Borel sampling. On a fixed atomic space only realizable laws transfer back. For example, a singleton cannot carry W. A lower bound still transfers, with equality precisely when an equality law is realizable and used.

[Finster, Kamran and Oppio, 2101.08673v2, §2.1](https://arxiv.org/pdf/2101.08673v2#page=5) give the volume, trace and boundedness formulation directly on operator measures. For finite positive volume v and nonzero mean trace m, divide the measure by v and push forward by $x\mapsto x/m$. Both original functionals scale by $v^2 m^4$. For negative m both signs swap, preserving the admissible cone. A multiplier for stationarity as in their (2.11) does not imply a global supporting inequality. [Finster, Jonsson and Kilbertus, 2201.06382v2, §2](https://arxiv.org/pdf/2201.06382v2#page=5) study a further finite weighted version with trace-one matrices and the boundedness constraint dropped. That optimization changes the admissible laws. None of these sources stipulates the ten-word price theorem, the specific budget or an occurrence mechanism.

For unrestricted Borel probabilities of integrable trace with mean one let
$$
 V_k=S+kT,\quad F(k)=\inf_\mu V_k(\mu),\quad
 J(B)=\inf_{T(\mu)\le B}S(\mu),\quad D(B)=\sup_{k\ge0}(F(k)-kB).
$$
For $k>0$, equality in $J(B)\ge F(k)-kB$ by an attaining measure requires and suffices for $T=B$ and global minimization of $V_k$. We show an open interval of budgets on which even the best such bound misses. Put $S_0=1/80$, $B_0=9/80$, the prices of the uniform words W. Write $k_*=7/172$ and let $\lambda\ge k_*$ be the first global W multiplier in [142](../../closure23/phase/README.md). Use $s(y)=E_W S(x,y),\ t(y)=E_W T(x,y)$ on admissible trace-one probes, and $h_k=s-S_0+k(t-B_0)$.

## Theorem

Define
$$
 \sigma=\max_{s(y)<S_0}\frac{S_0-s(y)}{t(y)-B_0}.
$$
The denominator is positive on this domain. The maximum exists and is algebraic. With $k_0=7/222$,
$$
 \boxed{\quad 1/36\le\sigma<k_0<k_*\le\lambda,\qquad
 \lim_{B_0\le b<c\to B_0}\frac{J(c)-J(b)}{c-b}=-\sigma.\quad}
$$
Thus for $\delta\downarrow0$
$$
 J(B_0+\delta)-D(B_0+\delta)=(\lambda-\sigma)\delta+o(\delta),\qquad
 \lambda-\sigma>7/172-7/222.
$$
Every sufficiently close budget above $B_0$ is active, and its minimizers are global minimizers of **no** $V_k$, $k\ge0$. The ordinary right derivative at $B_0$ is the same under (C2). In particular measuring the multiplier transition and measuring the slope of the physical budget curve answer different questions. The interval for $\sigma$ bounds the latter only.

### 1. Probes determining the slope

[The new 49-cone certificate](Insertion.md) proves $h_{k_0}\ge0$ with equality exactly at W sites. This gives the denominator claim. For the [cube probe](../../range/README.md#a-vanishing-mass-improves-the-action) $4y=I+\sqrt2\Gamma(\epsilon)$ with five arbitrary signs, the trace-four product has characteristic polynomial $(z^2-2Hz+9)^2$ with $H=3$ or $-1$. Thus $s=0,\ t=9/16$ and the ratio is $1/36$.

By [17, Theorem 1](../../support/split/README.md), S alone is locally minimal on laws in small support neighborhoods of W. Adding an infinitesimal atom shows $s\ge S_0$ within these neighborhoods. At infinity $t$ grows at least quadratically in the Hilbert–Schmidt norm by [34 (1)](../../boundary/probe/README.md) and $0\le s\le3t/4$. Thus positive ratios bounded away from zero stay in a compact set separated from the sites. A limit with $s=S_0$ would have $t>B_0$ by strictness at $k_0$, forcing the ratios to zero. This proves attainment and the strict upper bound. The matrix conditions and ratio graph are semialgebraic over real algebraic constants using the Pauli realization, unitary diagonalization of y and factorization of the characteristic polynomial over four complex roots with multiplicity. Quantifier elimination gives algebraicity of the attained maximum. No numerical value beyond the bracket is assumed.

Let E be the compact maximizing set. For $k\in[\sigma,k_*]$, $h_k\ge0$ everywhere, with zeros at the sites and additionally on E only at $\sigma$. Indeed if $t>B_0$ use the ratio definition, and if $t\le B_0$ use $h_{k_*}$ from 34. Every $k<\sigma$ fails on E. Away from any fixed open neighborhood of the zeros, $h_k\ge c(1+\|y\|^2)$ for some $c>0$, by continuity on compact sets and the growth of $t$.

### 2. Reduction to the core and the cost of the remainder

Minimizers at $B_0+\delta$ exist. The trace product bound implies
$$
 T(\mu)\ge E|\operatorname{tr}(xy)|^2\ge (E\|x\|^2)^2/16
$$
by the squared Frobenius norm of the second moment in real dimension sixteen, first truncating both factors. Hence tightness, uniform integrability of the trace and lower semicontinuity by weak product convergence give attainment. By 139 at $U=1/8$,
$$
 S_0-U\delta\le J(B_0+\delta)\le S_0,\qquad B_0\le T(\mu)\le B_0+\delta
$$
for minimizing laws. In particular S is positive for small $\delta$. Tilting by $(\operatorname{tr}x)_+^2/m$ with $m=E(\operatorname{tr}x)_+^2\ge1$ and mapping to $x/\operatorname{tr}x$ on the positive part gives a trace-one probability with costs at most the original costs divided by $m^2$ by homogeneity. Thus $m=1$ by minimality, forcing trace one almost surely. Every sequence of such minimizers has a subsequence weakly converging to W after common unitary alignment by 139 and the same compactness. All asymptotic arguments below can be made on such subsequences.

Fix disjoint small open balls around the sites avoiding E, small enough for 17 to apply to their union at $k=0,k_*$. Interpolation gives the same local bound at all intermediate k. Split the law as $(1-p)\rho+\eta$ where $\rho$ is the conditional probability inside, $\eta$ the unnormalized outside restriction of mass $p\to0$. Put $M=\int (1+\|y\|^2)d\eta$. The cross kernels against $\rho$ differ from those against W by $o(1)(1+\|y\|^2)$ uniformly in y. Indeed $\rho\to W$ on a fixed compact set. Normalize y by $\sqrt{1+\|y\|^2}$ and use homogeneity and uniform continuity of the kernel on compact products, including at multiple roots.

For fixed $\sigma<k\le k_*$ let $a=V_k(W)$. Positivity of the outside self term gives
$$
 V_k(\mu)-a\ge (1-p)^2(V_k(\rho)-a)+2(1-p)(c-o(1))M-p^2 a.
$$
Since $p\le M$, the last two terms dominate a positive constant times M. The left side is at most $k\delta$. This proves $M=O(\delta)$ and $J(B_0+\delta)\ge S_0-k\delta$ for sufficiently small $\delta$ for each fixed k. Conversely mixing mass q of a maximizing probe into W changes T by $2q(t-B_0)+O(q^2)$ and S by $-2q\sigma(t-B_0)+O(q^2)$. The first derivative of T is positive, so solve for q to use the exact budget. Letting $k\downarrow\sigma$ gives the right derivative.

Every small positive excess budget is used. For a fixed maximizing probe the cross potentials of $\mu$ converge to those of W by the compact core argument and $M=O(\delta)$. Thus adding a sufficiently small mass strictly lowers S, impossible with slack. By the two coexisting laws at $\lambda$ in 142 the best multiplier bound equals $S_0-\lambda\delta$ for small $\delta$ (test W for $k\ge\lambda$, the higher-T law for $k\le\lambda$). This proves the gap and the failure of the converse from constrained minimization to global price minimization.

### 3. Characterization of the first-order expenditure

At $k=\sigma$, the total price gap is $o(\delta)$. The outside self term is $O(M^2)$ by the bound $T(x,y)\le16\|x\|^2\|y\|^2$. The exact mixture expansion therefore gives
$$
 (1-p)^2\big(V_\sigma(\rho)-V_\sigma(W)\big)+2(1-p)\int h_\sigma\,d\eta=o(\delta).
$$
Both terms are nonnegative. The first is a strict convex combination, up to its prefactor, of the nonnegative core gaps at 0 and $k_*$. Consequently
$$
 S(\rho)-S_0=o(\delta),\qquad T(\rho)-B_0=o(\delta),\qquad
 2\int(t-B_0)d\eta=\delta+o(\delta).
$$
The last identity follows by expanding the active budget. Outside any neighborhood of E the weighted mass of $\eta$ is $o(\delta)$ by the bound on $h_\sigma$. Thus $p=\Theta(\delta)$ and every weak subsequential limit $\nu$ of $\eta/\delta$ is supported on E with $2\int(t-B_0)d\nu=1$. Such limits exist by tightness and the weighted tail estimate justifies the moment passage. Conversely every such positive measure yields a first-order optimal path $(1-q|\nu|)W+q\nu$ by solving the budget with $q=\delta+O(\delta^2)$. This converse claims first-order optimality only.

For the full secant limit take $B_0\le b<c\to B_0$. Starting from an optimizer at b, mixing a maximizing probe to reach c gives an upper bound on the secant of $-\sigma+o(1)$ by the same converging cross potentials and uniformly bounded quadratic coefficients. For the reverse inequality start from an optimizer at c, with $\delta=c-B_0$. Vary the outside probability u in $(1-u)\rho+u\eta/p$ from p down to zero. On $[0,p]$ the derivatives of T and S with respect to u are uniformly $\delta/p+o(1)$ and $-\sigma\delta/p+o(1)$ respectively. Indeed the quadratic coefficients are bounded by $M/p=O(1)$ and its square, and the endpoint differences were just computed. The T derivative stays positive. If $b\ge T(\rho)$ this path reaches b and gives the matching lower bound by feasibility there. Otherwise $b-B_0=o(\delta)$, so the ordinary right derivative already gives the limit.

### 4. The stronger identity condition

For (C2), the unconstrained-mean lower bound just proved applies by inclusion. For the matching upper derivative replace the probe by its uniform conjugation orbit under the 16 two-qubit Pauli matrices modulo phases. This group preserves W in the [Pauli realization](replay.py) because each generator changes only by sign. Its average sends any trace-one matrix to $I/4$ since each nonidentity Pauli component changes sign under some group element. Thus the mixed population obeys (C2) and has unchanged first derivatives. Its second-order term is evaluated with independent draws from the orbit. No identity preservation by the trace tilt was needed.

Both W and the [demicube](../../support/README.md) obey (C2). Their two price lines cross at $k_*$ with $T_D=23/128>B_0$. The best (C2) multiplier bound is therefore at most $S_0-k_*\delta$ between these budgets. This again gives a strict first-order gap. Even the stronger constraint cannot justify replacing the constrained optimization by a global multiplier search. No statement here identifies $\lambda$ with $k_*$, carries over the result to a fixed finite sampling space without the required laws, or derives the functional from primitive comparison.

## Replay

Use Python 3.11 or later, python-flint 0.9.0 and Lean 4.36.0 with Mathlib on the search path. Run in this directory with assertions enabled.

```sh
set -eu
python3 -B check.py >check.log
python3 -B replay.py >replay.log
lean -j1 Slope.lean >lean.log
```

The two Python readers prove the finite certificate. [Lean](Slope.lean) verifies the scalar insertion inequalities, mixture identity, outside-mass absorption and strict gap arithmetic ([axioms](lean.log)). The spectral inputs, tightness, asymptotics and transfer arguments are written proofs. Earlier exact dependencies are linked above.
