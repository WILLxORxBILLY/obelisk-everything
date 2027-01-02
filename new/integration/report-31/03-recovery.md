# 31.3 · The price of undoing a coherent write

## What is supplied

Keep **all** the tests in §31.2. Fix the initial chart and omit the variable weight request for now. Add a second mutually exclusive terminal choice. An external path register can coherently control legal full command lists, with a fixed phase convention. Distinct finite paths have orthogonal basis names. The writer applies the same unitaries as for service. A receiver, holding that path and no other correlated resource except an inaccessible reference used to score it, should recover the initial path state. Arbitrary superpositions, entanglement with the reference and legal transports are allowed. This is an ideal coherent interface. It supplies no history to the ordinary service decoder.

At the recovery stop the sender has the writer alone. It may send one of $M$ classical messages and one quantum system of dimension $Q$. There is no preshared entanglement, random tape or side information between sender and receiver. The receiver may perform any channel on its path and the message. The score $F$ is the infimum of the overlap of the restored path and reference with the original joint pure state (squared fidelity). All terminal environments may be traced out. Perfect recovery requires no residual dependence on the path. It does not require return of a shared Bell pair to two local pure blanks. An exact heralded success probability is upper bounded by this same fidelity bound if the flag is paid and on failure a state is output. We will distinguish these scores.

## What is forced

**Theorem 3.** Let $C=M Q^2$. Write $\lambda_1\ge\lambda_2\ge\cdots$ for the spectrum of the diagnostic mean at $T$ in a pure seed component, padded with zeros. Set $p_k=\sum_{i\le k}\lambda_i$. With bars denoting the seed average, for every integer $k\ge0$,
$$
 \sqrt F\le\sqrt{\bar p_k}+\sqrt{C\,\bar\lambda_{k+1}}.
$$
In particular a minimum-size service writer has
$$
                   F\le\min(1,M Q^2/b^T).
$$
At any size $F\le C/L^T$ in the guarded game.

**Proof.** Challenge with the uniform maximally entangled path and reference on $h=N^T$ diagnostic words. For a pure seed the state after controlled writing is
$$
 h^{-1/2}\sum_w |w,w\rangle |\psi_w\rangle .
$$
The sender density is the diagnostic mean. Across the sender cut split off the top $k$ Schmidt terms. The norm of their contribution after a purified protocol and projection onto the desired entangled output is at most $\sqrt{p_k}$. The remaining subnormalized reduced state on path and reference is bounded by $\lambda_{k+1} P$, with $P=\sum_w |w,w\rangle\langle w,w|$. For each classical message the residual state $\sigma$ including the quantum message satisfies
$$
 \sigma\le Q\,(\operatorname{Tr}_Q\sigma)\otimes I_Q
       \le Q\lambda_{k+1} P\otimes I_Q.
$$
For the first inequality pinch in a basis of the message by averaging its $Q$ diagonal phase powers. The average dominates $\sigma/Q$ and each diagonal block is bounded by the sum of the blocks. For the second inequality sum all the sender outcomes before bounding one of them. Only trace preservation and locality are used. For any receiver channel on path and message, the overlap of the image of $P\otimes I_Q$ with the target is at most $Q$. Each diagonal path term contributes at most $Q/h$ by trace and its fixed reference label. Thus the squared tail contribution is bounded by $M Q^2\lambda_{k+1}$. The triangle inequality in a common dilation proves the first claim, including the mixed case by the triangle inequality over components in Euclidean norm. For the guarded bound, the mean is block diagonal across $L$ destinations. Each block is $1/L$ times an average of unitary images of the prior mean, so its norm is at most $1/L$ times the previous norm. Iterate and take $k=0$.

**A useful strengthening.** A pure component at any dimension also has $\lambda_1\le b^{-T/(T+1)}$ from §31.2 in the pure-start case. That constant-order estimate alone cannot decide whether recovery with a vanishing message rate survives. The whole spectrum is needed.

## Minimum price and construction

At $D=b^T$, for $Q=b^u$, $0\le2u\le T$, and **every** $M\ge1$, the upper bound on $F$ is exact. In particular the exact minimum classical alphabet for perfect recovery at $Q=1$ is $b^T$, and for even $T$ the minimum pure quantum dimension at $M=1$ is $b^{T/2}$.

Use the cyclic tape of §31.2. Even at earlier stops the blanks are flat. In the Fourier basis for the vertex bits and actor coordinates in their ordinary basis, every reached pure state is a product of flat vectors, including after active guards and any common turns. Group $2u$ slots into two registers of dimension $Q$. The sender applies a diagonal phase $\exp(2\pi i rs/Q)$ on coordinates $r,s$. In each path the coefficient matrix is
$$
            Q^{-1}\operatorname{diag}(\eta)\,
            [\exp(2\pi i rs/Q)]_{rs}\,\operatorname{diag}(\theta)
$$
with unit-modulus entries in $\eta,\theta$. Its two reductions are $I/Q$ by summing characters. Send the first register. Controlled by its coherent path, the receiver can therefore rotate the received half to align the joint vector to the *same* maximally entangled pair, including its scalar phase. The sender measures the remaining slots in the flat basis. Every index has probability $1/b^{T-2u}$ independently of path. For any $M$ selected indices (or all if fewer) send the index so the receiver can remove its path phase. Map other indices to an already used message. Correctly decoded events contribute $\min(1,C/b^T)$ to every input fidelity. There is no free detection of the other events. A separate classical failure symbol would suffice to herald that subset. The upper bound proves optimal worst-case fidelity. All phases can be taken real using a real Hadamard of order 120 if available, but this construction only claims the complex contract.

**Cost of the counted chart.** For independent private initial charts as in §31.2 and minimum joint size, the same diagnostic upper bound holds on each fixed starting chart by the rank argument. For an explicit simultaneous upper bound one may also send a quantum chart of dimension 483840. The receiver applies the inverse permutation controlled on the path, leaving just the initial chart independent of the path, even when unknown. This fixed factor does not alter either rate. The exact additional terminal price for a private chart at finite horizon is not assumed zero.

## Next irreducible reduction

**Identical responses, different erasability.** Perfect recovery with an arbitrary finite classical message for a fixed pure writer requires a rank-one POVM on its reachable span with each row of amplitudes of constant modulus across all paths. Sufficiency follows by controlled phases. For necessity refine the sender measurement into rank-one rows. For any pure input the output after correction is pure, so each nonzero corrected subchannel lies on the same ray. Equivalently on a finite path set the identity channel has rank-one Choi matrix. Each refined outcome has input-independent probability, giving the claimed condition, even for a general receiver. It suffices to disprove this on a finite subset.

Here is a counterexample **at minimum dimension**, $L=1,T=2$. Modify each optional turn on the tape to perform the required front permutation and a unitary fixing the back blank $u_0$. The latter is invisible after one write, and the back is never needed for another write once the second has occurred. Fix nonzero $x$ and write $x,0$. Up to a real sign the back state is $\alpha u_0+\sqrt{1-\alpha^2}e$ for $\alpha=1/15$, $e$ a unit orthogonal vector. Two back actions can be involutions whose product multiplies $e$ by $i$ while fixing $u_0$. Use two swaps with relative phase on $e$ and a second orthogonal direction. Four repetitions of the product test the four phases. The front remains $u_0$. Compare also with writes $0,0$. For a flat row let $z$ be its coefficient on $u_0\otimes u_0$, $y$ on $u_0\otimes e$. Constancy of
$$
 |\alpha z+i^j\sqrt{1-\alpha^2}y|=|z|,\qquad j=0,1,2,3
$$
forces $\bar z y=0$, hence $z=0$. No complete POVM can do this. Thus even unlimited classical feedback can fail for a service-optimal writer. This variation is legal when only the terminal service and involutivity are required. Requiring all abstract group relations on every unused register would narrow the contract.

A separate obstruction precedes any recovery scheme. Multiplying one controlled letter by $-1$ changes no response on individual paths. Two implementations can then give the same joint input to recovery on opposite initial two-path superpositions, even if the entire writer is sent. A uniform decoder ignorant of the section has worst overlap at most $1/2$ there. A known compiled phase convention or an additional coherent reference is essential. No classical transcript proves that a particular physical controlled act occurred.
