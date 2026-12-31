# 80 · One independent reference and two related draws

[Compact excess, 76](../kernel/README.md) · [Controlled counts, 77](../probes/README.md) · [Mark moments](../probes/Radial.md) · [Insertion, 22](../../joint/split/README.md) · [Pair formula, 16](../../support/codes/README.md)

**There is a single scalar test of price compatibility on the full compact domain.** It uses an independently refreshed reference with the same marginal, an extra sampling capability. It has degree three in the slots if the marginal is known. Any finite list of fixed one-draw means, even supplemented by factorization of all disjoint invariant readings at every order, can fail to give this guarantee. This distinction concerns identifying the action. A product law can still be hard to minimize.

## 1. The test

Use compact shapes z and excess K of 76. Let P be a symmetric Borel pair law with marginal ρ and $P(f,f)\ge0$ for every continuous real f, where $P(f,g)=\int f(y)g(z)\,dP(y,z)$. Then $T=P-\rho^{\otimes2}$ is PSD by centering, also for bounded Borel functions by $L^2(\rho)$ density and Cauchy. Infinitely extendible exchangeable laws satisfy this hypothesis by squaring empirical averages. A finite exchangeable array need not. Write $K_x(y)=K(x,y)$, $v(x)=T(K_x,K_x)\ge0$. Compare
$$
 J=\int v\,d\rho
 =E_{\rho\otimes P}K(X,Y)K(X,Z)
 -E_{\rho^{\otimes3}}K(X,Y)K(X,Z).
$$
In both experiments X is independent of the entire pair. Y and Z in the first experiment may share context. Both references to X use the same draw. This compares two settings, each with at most three slots. Merely adding a third slot from the original exchangeable sequence does not do this.

**If J vanishes, $E_P K=I(\rho)$ exactly.** Quantitatively, for every finite measurable partition of the marginal into N positive mass cells of Frobenius diameter at most u,
$$
 |E_P K-I(\rho)|\ \le\ 2\omega(u)+\sqrt{NJ},\qquad
 \omega(u)=89(1024u)^{1/4}+.94u. \tag{1}
$$
Indeed for arbitrary anchors $x_i$ in the cells $A_i$, replace the first variable in K by its anchor at total cost at most $2\omega(u)$. The resulting difference has absolute value at most
$$
 \sum_i |T(1_{A_i},K_{x_i})|\le\sum_i\sqrt{\rho(A_i)v(x_i)}
 \le\sqrt{N\sum_i\rho(A_i)v(x_i)} .
$$
Average with independent anchors distributed according to ρ in each cell and apply Jensen. Compactness supplies partitions for arbitrarily small u. In particular use $N\le(1+8/u)^{16}$ by packing a maximal $u/2$-net in a real radius-two ball and assigning nearest centers. Finite known supports allow singleton cells with zero error. A deterministic mesh has the alternative bound $2\omega(u)+\sqrt{\sum_i v(x_i)}$. In the exchangeable mixture interpretation J is the integrated variance of the *conditional potential*, not the variance of a raw interaction.

Here is a uniform modulus proof including defective roots. If $\|z-z'\|_F\le u$, products $A=zw,B=z'w$ have operator norm at most four and distance at most $2u$. At an eigenvalue λ anywhere on their straight segment take a unit eigenvector as first input column. Hadamard gives $|\det(\lambda I-A)|\le 2u\,8^3$, hence distance to the spectrum of A at most $d=(1024u)^{1/4}$. The four closed d-disks about the initial roots have finitely many separated connected components. The multiset root count in each is constant by continuity, so match within components at cost at most $7d$ per root including multiplicities. Changes of the squared-moduli sum and square of the moduli sum are bounded by $32\cdot7d$ and $128\cdot7d$ using moduli at most four. Apply the coefficients .215 and .045. The trace term costs at most $.94u$ because $|\tau z|\le1$ and $|\tau(z-z')|\le u/2$. No smooth-root assumption enters.

The result gives a price guarantee, not full independence. More precisely J detects exactly whether $K_x$ is in the nullspace of T for every x in the marginal support, by continuity and PSD. The converse from *price alone* can fail by cancellation of modes of opposite signs, as shown next.

## 2. A continuum of actual counterexamples to finite fixed controls

Use trace-four shapes, price C of 22, and $U_\theta=\cos\theta\,\Gamma_1+\sin\theta\,\Gamma_2$ in a Clifford star. Fix $a>1$. Write $Q_0$ for the uniform law of $I+\sqrt a\,U_\theta$. Receive **any** m bounded real Borel single-draw functions, including finitely many calibrated price readings against prescribed shapes, or a finite collection of output probabilities. This is a claim about means, not the entire output distribution of an arbitrary injective analog reading.

Let $k_j=4j+1$ for $1\le j\le m+1$, $k_*=4m+5$, $D=k_*(k_*^2-4)$. Choose real coefficients of Euclidean norm one such that
$$ g(\theta)=\sum_j b_j\cos(k_j\theta) $$
is orthogonal to all m readings on the circle. This is a homogeneous linear system with at least one free dimension. Both densities $1\pm g/\sqrt{m+1}$ relative to $Q_0$ are probabilities by Cauchy. Call the laws $Q_\pm$. All means agree, including with $Q_0$.

Take $0<p\le9/10$, $q=p/10$ and $Y=\operatorname{diag}(3,2,-1,0)$ in a basis with $\Gamma_3=\operatorname{diag}(1,1,-1,-1)$. Form the **actual iid options**
$$
 \mu_i=(1-p-q)W+pQ_i+q\delta_Y,\quad i=0,+,-.
$$
All shapes have trace four, allowed signature, bounded norm. Divide by four for physical trace one. Conjugation by $\Gamma_3$ interchanges the two signs and fixes W as a law and Y pointwise. Thus $\mu_0=(\mu_++\mu_-)/2$. The infinite exchangeable law that picks a fair sign once and then draws iid from that option has the same one-slot marginal as iid from $\mu_0$. Its disjoint simultaneous-unitary-invariant readings on any number of groups factor, since the conditional laws of those readings do not depend on the sign. This also works with the prescribed one-draw means tested on separate groups. The statement does not cover arbitrary products of controlled readings in one slot. All ordinary and rooted conditional PSD tests from independent sampling within a context hold. The conditional options are themselves legal populations, with no constraint on stationarity or positive index assumed.

Nevertheless their action differs from the iid price of the marginal. On the circle, with $c=\cos(\theta-\phi)$,
$$ C_a=.14(a-1)^2+[a(2-a)+2a c+a^2c^2]_+ .$$
At $a=2$ the convolution eigenvalue for $k=4j+1\ge5$ is
$$
 \lambda_k=\frac4\pi\int_0^{\pi/2}(\cos t+\cos^2t)\cos(kt)\,dt
 =-\frac8{\pi k(k^2-4)} .
$$
The first term integrates to zero, the second uses the frequencies $k,k\pm2$. Hence at two,
$$ L(\mu_0)-L(\mu_\pm)=\frac{p^2}{m+1}\sum_j\frac{4b_j^2}{\pi k_j(k_j^2-4)} . \tag{2} $$
The linear term is zero by the conjugation, and $\int g^2\,dQ_0=1/2$. For $|a-2|\le1/(100D)$ the drop remains **at least $p^2/((m+1)D)$**. Indeed on $1<a<3$ the sup price variation is at most $12|a-2|$ by the derivative of the two branches. Eigenvalues change by at most this amount. Use $3<\pi<22/7$.

These options approach W as $p\downarrow0$ but are **strictly above** .94. At two the uniform circle costs $1.14+4/\pi$ and the possible drop on the circle is at most $4/(315)$. The perturbation costs at most $12/10500$, so every circle option costs more than two. The normalized non-W part costs at least $2(10/11)^2$ by nonnegativity. All cross interactions with W average at least .94 by Report 22. This is a strict failure of identification, not a lower competitor.

For the converse caveat in §1 use the circle alone, $a=2$. The mode $k=7$ has eigenvalue $+8/(315\pi)$ by the same integration. Thus $g=(\cos5\theta+\sqrt3\cos7\theta)/2$ has unit coefficient norm and zero quadratic price. Densities $1\pm g/\sqrt2$ retain nonconstant conditional potentials, so J is positive despite equal prices. The circle has constant Frobenius norm and trace, so passing to compact K rescales all nonconstant Fourier modes by one positive factor. In (2) the negative modes also give a strictly positive test J after compact normalization since the differences of the two conditional laws are confined to one constant-norm circle and their potentials differ there.

## 3. Interpretation

The [eleven tests](../probes/README.md) exploit a specific finite set of ports and a reuse promise. Here the extra instrument draws an independent copy of the marginal, holds its matrix fixed and reads two interactions. Knowledge of a Gram matrix of anonymous counts does not by itself implement this operation. No execution, sign choice, clock or source of fresh references follows from the price functional.

[Lean algebra](Reference.lean) · [Exact ledger](modes.csv) · [Generator](check.py) · [Independent Laurent check](replay.py)
