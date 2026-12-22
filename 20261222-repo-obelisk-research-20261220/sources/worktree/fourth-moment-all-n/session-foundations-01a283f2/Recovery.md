# The same parameter determines a quantum recovery problem

[Equality classification and heat experiment](Rigidity.md) · [Overview](README.md)

Let a logical state be encoded as $Vx=x\otimes\psi$, where the active four modes form the logical register. This is a conditional application of the classification. The error analysis itself holds for every such encoding independent of the Harper bound. Rotating the generator frame transports both the code and the error model.

## An exact error space

Write $\gamma(v)=\Gamma(a)\otimes I+\Pi_4\otimes\eta(b)$ with $v=(a,b)\in\mathbb R^8\oplus\mathbb R^{10}$, $\Pi_4$ the active parity sign, and $\eta$ the residual letters. For a fixed unknown encoded state allow the identity and any single letter in a real directional subspace, including arbitrary coherent Kraus combinations from their complex linear span. Demand a common perfect recovery for all channels in this error model on the **full** 16-dimensional code.

1. The largest such real directional space is exactly the residual ten-plane. Its orthogonal projector is $I-G/8$.
2. The syndrome rank for the ten letters alone is 5 when $w=1$ and 9 for $0\le w<1$. Including the identity raises each by one.
3. With the identity omitted and only unit-direction faults required, the largest dimension becomes 11. The allowed real subspaces are precisely those whose active projection has dimension at most one.

**Proof.** For residual errors, $V^\dagger\gamma_iV=0$ and $V^\dagger\gamma_i\gamma_jV=\langle\psi,\eta_i\eta_j\psi\rangle I$. There is a direct decoder. The syndrome register contains the even line $\psi$ for no error, or the odd vector $\eta(b)\psi$ with the logical register acted on by $\Pi_4$. Apply $\Pi_4$ controlled on odd syndrome parity and discard the syndrome. The result on each error vector factors as $x$ times an error-dependent vector. Linearity handles arbitrary superpositions, reference entanglement and mixtures. Re-encode if desired.

Necessity follows by dilating a common decoder to an isometry $W$. For a unitary fault $U$, $WUVx=x\otimes s_U$ on every unit $x$ because the decoded marginal is pure. Superpositions of basis vectors force $s_U$ independent of $x$. Taking inner products requires $V^\dagger U^\dagger U'V$ scalar. In particular comparison to identity forces $\Gamma(a)$ scalar, hence zero by tracelessness, and $a=0$ by squaring. This proves 1.

Without identity, pair comparison requires $\Gamma(a)\Gamma(a')$ scalar because the cross terms flip residual parity. Its degree-two part is the wedge $a\wedge a'$ in an independent word basis. It vanishes precisely for collinear projections. For sufficiency, on the even syndrome apply the fixed unit active letter along that line and on the odd syndrome apply $\Pi_4$. This also proves the bound in 3. A requirement to distinguish which individual fault occurred would be stronger.

## Two independent measurements of one invariant

The ten residual error vectors have Gram $C_{ij}=\langle\psi,\eta_i\eta_j\psi\rangle$. In the [normal form](Rigidity.md) this is a direct sum of five blocks with diagonal 1 and imaginary off-diagonal entries of modulus $c,c,c,c,1$. Indeed different modes connect occupations at distance two and cannot link the two components at distance four. Thus the nontrivial data are

$$\operatorname{spec} C=\{2,0,(1+c)^{[4]},(1-c)^{[4]}\},\qquad
\operatorname{Tr}(C/10)^2=(12+8w)/100.$$

Here the trace is of the square. This is also the purity of the mixture of residual syndrome states after a uniformly random single residual letter. It is invariant under orthogonal remixing of those letters. The rank claims follow immediately. Minimal syndrome dimension for a coherent decoder follows from the rank of its required inner-product matrix, attained by using the span of the displayed error vectors.

Writing $J$ for this syndrome purity, $Y$ for the heated code density purity and $W_2$ for the squared degree-two coefficient mass of $32P$, we get three exactly equivalent scalar readings for $0<u<1$:

$$\boxed{\quad \frac{100J-12}{8}
=\frac{W_2-1}{4}
=1-\frac{(1+u)^5-512Y}{4u(1-u)^2(1+u)}
=w .\quad}$$

Thus one has three different experimental meanings for the same residual parameter. The syndrome **rank** alone cannot recover it. The real compression Gram fixes the correctable directions but discards the imaginary pairings which determine the syndrome spectrum. This is an actual identification of records on one physical family. It does not identify the distinct helix, phantom or Ising codes with this spinor code.

With a parity superselection restriction on logical operations, the full-matrix channel requirement would need separate justification. Here the model explicitly allows arbitrary logical states, as in ordinary subspace quantum error correction.
