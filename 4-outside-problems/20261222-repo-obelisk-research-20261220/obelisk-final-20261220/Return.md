# When first return commutes with parallel composition

This answers the compositional trace proposal in the [supplied memo](file:///Users/will/Downloads/deep-research-report.md) for explicit classical and quantum contracts. The return in this note is a first **positive** return. It is distinct from multiplying signed Pauli operators to recover a missing operator. These are written deductions. For comparison with existing first-return methods see [Grünbaum and Velázquez, 2017](https://arxiv.org/abs/1702.04032), [Grünbaum et al., 2012](https://arxiv.org/abs/1202.3903), and [Grünbaum and Velázquez, 2019](https://arxiv.org/abs/1907.01310). The priority question concerns tensor products with simultaneous monitoring.

## 1. Two partners decide universal composition

For a finite Markov kernel P and nonempty window A let $F_n$ be the kernel on A of first return at step n and $R_A=\sum_{n\ge1} F_n$. Assume return almost surely from every state of A. Evolve both partners independently at each tick. Observe the product for the first time both are in their windows again. For every finite partner with almost sure individual returns,

$$R_{A\times B}(P\otimes Q)=R_A(P)\otimes R_B(Q)$$

holds **if and only if A is closed and $P_{AA}^2=P_{AA}$**. Two tests suffice.

* Use a fully observed two-state chain with nonconstant eigenvalue $t=1/2$ (diagonal probabilities 3/4). Apply equality on its eigenfunction. It gives $\sum t^n F_n=t\sum F_n$. Entrywise nonnegativity forces every $F_n$ after step one to vanish. With almost sure return this proves closure.
* Use a deterministic two-cycle observed at just one state. The resulting condition is idempotence of the closed restriction.
* Conversely, at any partner return time n the first factor has kernel $P_{AA}^n=P_{AA}$. Sum over n. The partner's first return is the joint one.

This distinguishes universal composition from simultaneous recurrence. Two chains with the same deterministic period can have synchronized returns without either composing universally.

## 2. A sharp criterion for a fixed pair

Let P and Q be finite irreducible reversible stochastic matrices with **nonnegative spectra**, which includes the usual half-lazy case. Take any nonempty windows A,B. Write $E_A$ for extension by zero, and use the stationary distribution conditioned on A for the inner product there. Define the condition

$$Z(P,A):\qquad P E_A f=0\quad\text{for every } f\text{ of conditional mean zero on A}.$$

It says the transition probabilities into A, conditional on entering A in one step, always have the same proportions, namely the stationary conditional law. In a one-point window it is automatic. The exact criterion is

$$\boxed{(B\text{ full or }Z(P,A))\quad\text{and}\quad(A\text{ full or }Z(Q,B)).}$$

**Proof.** Put $U_n=(P^n)_{AA}$ and $V_n=(Q^n)_{BB}$. These are unrestricted return probabilities at a time, allowing earlier visits. The elementary first-return decomposition yields $\sum_{n\ge0} z^n U_n=(I-\sum_{n\ge1}z^n F_n)^{-1}$ for $0<z<1$. For centered f,

$$\sum_{n\ge0}\langle f,U_n f\rangle_A=\langle f,(I-R_A)^{-1}_{0} f\rangle_A.$$

For detail, $R_A$ is irreducible by recording consecutive visits, reversible by reversing first-return paths, and has conditional stationary law. All return moments are finite by a geometric tail in blocks. Split constants from their orthogonal complement in the inverse above. The constant diagonal is $(1-z)$ times the positive mean return time plus $O((1-z)^2)$ before inversion, the off-diagonal blocks are $O(1-z)$, and the centered block tends to invertible $I-R_A$ there. The centered Schur correction vanishes. This proves the identity. The series converges since nontrivial eigenvalues lie in $[0,1)$. The same reasoning works for the product, irreducible by aperiodicity.

If the factorization holds, apply this identity to $f\otimes 1$ on the product. The centered inverse on the right reduces to that of the individual trace because $R_B 1=1$. Thus

$$\sum_{n\ge0}\langle f,U_n f\rangle_A\left(1-\langle 1,V_n1\rangle_B\right)=0.$$

All summands are nonnegative. The first factor is the quadratic form of $P^n$ on the zero extension, divided by stationary mass of A. If B is proper the second factor at n=1 is strictly positive by irreducibility. Positive semidefiniteness then forces $P E_A f=0$. Exchange the two factors for the other implication. In fact the n=1 term lower bounds the discrepancy of the two centered inverse forms whenever this condition fails.

Conversely, Z implies every $U_n$ for n positive is a scalar multiple of the conditional averaging projection. Indeed it kills the centered subspace and is self-adjoint. By the renewal recursion every positive first-return kernel has that form too, and their sum is the averaging projection. If both windows are proper, $U_n\otimes V_n$ is also a multiple of the product averaging projection for each positive n. Recurrence yields the product answer. If one window is full and the other proper, the full chain is a one-step averaging projection under the stated condition, so Section 1 applies. For two full windows equality is immediate.

**A sharp boundary.** If the two matrices are positive definite, a proper window in one factor forces the other window to be a singleton. If both windows are proper the only success then has both singletons. With zero eigenvalues present genuine larger windows are possible. The nonnegative spectrum is used in the no-cancellation step. No general necessity assertion for signed spectra is required.

## 3. Quantum analogue and the phase test

Let U be finite-dimensional unitary and $\Pi$ project onto a nonzero detection subspace. Put $K_n=\Pi U((I-\Pi)U)^{n-1}\Pi$. Monitor only the **joint** projection at each step, forgetting the return time after detection. For every finite unitary partner with its own projection the resulting return channel factors into the individual monitored return channels **if and only if the window reduces U and U on it is scalar**.

First, eventual detection has probability one from the window. On the exterior, $D=(I-\Pi)U(I-\Pi)$ is a contraction. Its unimodular eigenvectors reduce U and are dark to the window by unitarity. On their orthogonal complement its powers decay in finite dimension. The escaped vectors are in this complement, so the remaining survival probability vanishes. This argument also applies to the product.

Take a fully observed partner with unitary $\operatorname{diag}(1,e^{it})$. Testing an off-diagonal matrix unit by linearity gives equality of the series of maps $\sum_n e^{int}K_n(\cdot)K_n^*$ with $e^{it}\sum_n K_n(\cdot)K_n^*$ for all t. Fourier coefficients vanish at n greater than one. Indeed a **single** angle with $t/(2\pi)$ irrational suffices by taking the real part after removing $e^{it}$ and evaluating traces on a faithful input. All later terms have strictly smaller cosine. Thus $K_1$ is isometric on the window, which reduces U. Write V for its restriction. The swap partner with a one-dimensional window now forces $\operatorname{Ad}_{V^2}=\operatorname{Ad}_V$, hence V is scalar. Conversely every partner path at time n then acquires the same scalar phase to the nth power, which cancels in the monitored channel. This proves the assertion. At amplitude level even the scalar is visible to a coherent reference. Universal amplitude factorization at unit generating parameter requires V=I by the same two-cycle test once restricted to this monitored-universal class.

**When a phase survives.** With return times resolved but incoherent, two single-Kraus instruments agree iff $K'_n=e^{i\theta_n}K_n$ for each nonzero term, with zero terms matched. This follows from their rank-one Choi matrices. With coherent time bins retained the cross terms $K_n\rho K_m^*$ are available. Equality now requires a single phase shared by all nonzero terms, by applying the same argument to the stacked isometry. A controlled bypass can expose even that common phase. If time is discarded from the start, arbitrary unitary mixing of Kraus labels can leave the channel unchanged. A scalar generating function at one frequency need not distinguish every phase. These statements specify exactly which access can support a claim about an order sign or cocycle. They do not supply the missing categorical data.

[Reproducible computation](return_check.py) · [Results](return.log). On symmetric half-lazy irreducible matrices of orders two and three with entries in quarters and all nonempty windows, direct rational Schur complements give 348 factorizing pairs and 808 failures. The criterion agrees on all 1,156 ordered pairs.
