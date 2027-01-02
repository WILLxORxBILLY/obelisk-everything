# 37.1 · A forced exchange sector

## What is forced

**Theorem 1.** Suppose five qubits suffice for two writes. In every common real product chart define the normalized symmetric matrix
$$
 C=VV^t/16,\qquad
 \eta=\left\|(C-C^{\Gamma_E})/2\right\|_F^2 .
$$
Here $V$ is the actual sender from the two input slots to remainder $E$ and message $Q$. Transpose in $VV^t$ is bilinear. The following strict tests hold.

| Support | Necessary squared weight $\eta$ |
|---|---:|
| $r=8$ | $>0.1984$ |
| $r=9$ | $>0.1422$ |
| All surviving $8\le r\le28$ | $>0.05915$ |

In particular **no square sender is real in any pair of local output bases**. Every square sender would have normalized Frobenius distance greater than $0.222$ from every such real isometry. Even a rectangular sender cannot have a range with a real orthonormal product basis in which the encoded real structure is ordinary conjugation. This restriction permits arbitrary real input mixing.

**Theorem 2.** For 26 message levels, write $x=\operatorname{vec} V/16$, $\rho=xx^*$, $\alpha=\operatorname{Tr}\rho_{BE}^2$ and $\beta=\operatorname{Tr}\rho_{AE}^2$. Then $|\alpha-\beta|>27/5000$. Hence no sender at that price can respect exchange of the two writes up to local unitaries and conjugation. This statement does not impose exchange symmetry on the physical experiment.

## What is supplied

Start at 719a5cf00f. Keep the 256-dimensional closed writer, F8 charged words, F18 signed turns including the optional continuations, latest-line alternative and perfect coherent path recovery of [§34.1](../report-34/01-reduction.md). Its common invariant line, finite group lemma and independent sign comparisons are needed to force the common real product chart. Only the path owner has the specified coherent path control. There is no intermediate output, extra label, shared entanglement or supplementary memory. No distribution on requests is used.

By that reduction the exact feasibility test is an isometry $V$ on two complex 16-spaces with
$$
 \rho_{AB}=I/256,\qquad
 \mathcal S_A\mathcal S_B\rho_{ABE}=(I/256)\otimes\rho_E,\qquad
 \mathcal S_i=(1+\Gamma_i)/2. \tag{1}
$$
The projection keeps the symmetric words in each real chart. It is forced by the legal continuations, not supplied as a new primitive. The converse uses the real tape installation and controlled alignment of purifications. The [exterior test](../report-35/01-bound.md) applies after removing the kernel of $\rho_E$. At message size 32 it rules out actual supports 29 through 32. At 26, $a=20$ fails since $230230\cdot64$ has residue 128 modulo 256. Pad the remainder by zero only after this test. Volume gives $qr\ge256$. Thus the square box has no unused dimension.

## Minimum repair and proof

### Which comparison was missing?

Write $C$ as a tensor with two output pairs. It is the mathematical image of the real Bell vector under $V\otimes V$. Isometry gives $\|C\|_F=1$. Interchanging the two $E$ ends acts by $\Gamma_E$, a self-adjoint involution. Total exchange fixes $C$, so the negative $E$ space is also negative on the two message ends. The two sectors are symmetric by symmetric and alternating by alternating. No Bell source, second service call or sector flag is given to the decoder.

Let $t=\langle C,C^{\Gamma_E}\rangle=1-2\eta$. Expand by indices. Two copies of $x$ are joined on both inputs, as are two conjugates. Join their $E$ edges crossed and $Q$ edges straight. The result is $t/256$. This is address 0 in the nine-entry two-copy list in [split.py](split.py). Multiplying by two unit contractions places it in the order-four register. By [§37.2](02-cuts.md), $1-t>0.3968$ in the square box, $1-t>0.2844$ at nine and $1-t>0.11830$ in the unrestricted padded box. This proves the sector bounds. Local output unitaries act identically on the two copies of each output and preserve both norms.

For a square locally real $W$, $WW^t/16$ in those bases is the identity divided by 16. More generally, if conjugation transported from the inputs fixes an orthonormal product basis of the range, the corresponding matrix is a sum of terms $(u u^t)\otimes(v v^t)/16$. Its alternating projection vanishes even without real output coordinates. For either comparison,
$$
 \sqrt{\eta}\le \|VV^t-WW^t\|_F/16\le 2\|V-W\|_F/16 .
$$
This proves the distance claim. For a real rectangular isometry the range projector need not have a product basis. Its normalized overlap with $I/\sqrt{qr}$ is $16/\sqrt{qr}$, so $\eta\le1-256/(qr)$ by orthogonality. At $r=9$ this ceiling is $1/9$, so the second certificate excludes even that real rectangle. More generally, the distance from a locally real rank-nine isometry exceeds $0.021$, by subtracting $1/3$ from the alternating norm before applying the factor of two. These arguments leave the real cases from 10 through 28 open.

### Exact joint charge

In units of $256$ times squared Hilbert-Schmidt mass, let $K$ be the skew by skew part of $\rho_{ABE}$. Orthogonal real slot transpose projections split this operator into four parts. The symmetric pair contributes $\operatorname{Tr}\rho_E^2$ by (1). Total mass is $256\operatorname{Tr}\rho_Q^2$ by purity. The signed sum with sign given by simultaneous transpose on both inputs is exactly $t$, by the same contraction. Therefore
$$
 K=128\operatorname{Tr}\rho_Q^2+\tfrac12-\eta-\operatorname{Tr}\rho_E^2 .
$$
This also gives a checkable interpretation in the charged word basis. At the square price, $K=35/8-\eta$. In particular a square sender needs **less** than $4.1766$ of this mass. A real square sender would have $35/8$. Local skew signs and their joint sign give different tests.

### Unequal slots

Index each real leg by cup, straight, crossed in this order. Keep $E$ crossed and $Q$ straight. Entries 5 and 7 are precisely the purities $\alpha,\beta$ by the swap identity. On disjoint pairs the averaged joint comparison $D_{55}$ is $(\alpha^2+\beta^2)/2$ and $D_{75}=\alpha\beta$. The fourth cut gives $2(D_{55}-D_{75})>(27/5000)^2$. Only after forming the joint test may we average over slot exchange. Multiplying two separately averaged values would erase the witness.

## Next irreducible reduction

The forced sector is compatible with complex amplitudes. For example the symmetric unitary $J_8\otimes J_{32}$, with $J_d$ a direct sum of real two-dimensional quarter turns, is alternating on both legs. A spectral square root realizes it as $VV^t$ with $V$ unitary. This only tests volume and the sector, with no guarantee of (1). The next requirement is a single rank factor satisfying **both**. The physical dimension interval remains $26\le Q\le64$.
