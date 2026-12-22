# How much common information was free?

## The 85 Settings Theorem

At dimension $D/2$ per station, suppose an extra classical setting is provided independently of the input and late question, visible to writers and readers, with its retention excluded from the bill. The charge for the source still includes the conditional entanglement of formation. The controller never learns the setting. Suppose the stations reach the former minimum $G_2(F_0)$ at $R_0$ rows. Then **each station must distinguish at least**
$$
\boxed{(D-1)/3}
$$
**settings**. Every individual setting has probability at most $3/(D-1)$. Both the minimum Shannon entropy and minimum min-entropy of the supplied setting are $\log_2((D-1)/3)$ bits. A uniform setting of that size suffices. For $D=256$ this means 85 values, or seven whole fixed-length bits, at each reader.

The result is about recovering the earlier minimum at a prescribed width. Reaching 95% with more source entanglement needs no additional setting. The statement also allows different finite labels at the two readers. The lower bound applies separately to each label. Any fresh reader randomness is independent of the source, labels and writing.

### Equality determines the conditional encoding

Use the preceding component notation, now allowing the readers to depend on the supplied label. Fresh common randomness at reading can be fixed for each mask by maximizing the overall Fourier coefficient, as before. In this proof use $F_0$ in place of $F_*$. At finite dimension the minimum pure-decomposition entropy is attained. Indeed the convex hull of the compact graph of pure states and their entropies is compact in a finite-dimensional real space, and finite convex combinations suffice. Apply this also conditionally on any finite accessible flags.

The reciprocal constraint implies $\langle\alpha\rangle\ge F_0$ by the arithmetic–harmonic mean inequality on the nonzero masks. On the other hand
$$
0=E-G_2(F_0)=\mathbb E_{\rm comp}[J+mM]+m(\langle\alpha\rangle-F_0).
$$
All terms are nonnegative. Thus $\alpha_a=\beta_0$ for every nonzero $a$ by equality of means. This also forces the original calibrated strengths to be identical since the selected coefficients only increased them. Almost surely both local tangent deficits and the product mismatch vanish. The Two-Coordinate Theorem forces exactly two positive Schmidt probabilities, $g=F_0$ and $e_A=e_B=0$. Consequently every $L_a,R_a$ is a two-dimensional Hermitian unitary, and $R_a=\overline{L_a}$ by the zero mismatch.

### One setting admits only three nonzero error labels

On the left use the $D$ states $\tau_x$ of the Fixed Quarter proof. For every $a$ the average of $\chi_a(x)\operatorname{Tr}(\tau_x(A_a\otimes\overline{L_a}))$ over $x$ equals one. Each summand is at most one. Hence every state is supported on the common eigenspaces with the specified signs. Distinct inputs are separated by a mask, so all $D$ supports are mutually orthogonal. Their ambient dimension is exactly $D$. Each support is one-dimensional, and in that orthonormal basis
$$
(A_a\otimes\overline{L_a})(A_b\otimes\overline{L_b})
=A_{a+b}\otimes\overline{L_{a+b}}.
$$
It follows that the $A_a$ are unitaries, and $L_a L_b$ is a unit-modulus scalar times $L_{a+b}$ by equality of simple tensors.

The scalar masks $K=\{a:L_a\text{ is scalar}\}$ form a subgroup. They are fixed by the reader alone, since the Fixed Quarter Theorem at $e=0$ selects $D/4$ scalar masks. There are exactly that many. In any Pauli basis the off-diagonal sum is $D/2$ by the two-sided estimate at $e=0$. Summing over three axes makes the sum of squared lengths of the traceless parts $3D/4$. Each two-dimensional Hermitian unitary is scalar or traceless, so exactly $D/4$ are scalar. Thus even a hidden draw at writing cannot change $K$ at the same reader setting. The right reader gives the identical subgroup by zero mismatch.

The conditional joint coefficients are now $c_a=\langle\psi|L_a\otimes\overline{L_a}|\psi\rangle$. The tensor operators form an ordinary representation of the mask group because the phases cancel. Therefore
$$
p(x)=D^{-1}\sum_a\chi_a(x)c_a
$$
is a probability law. Explicitly, replacing $c_a$ by its operator in that sum gives orthogonal projections by group multiplication and character cancellation, and they sum to the identity. Since $c_a$ is constant on cosets of $K$, this law is supported on $K^\perp$, a two-dimensional space of size four. Also $p(0)=F_0$ in each component, since $J_i=0$ forces $u_i=g=F_0$ and $M=0$. Thus the mass $\epsilon$ away from zero occupies only the three nonzero points of that space.

After averaging, all nonzero coefficients equal $\beta_0$. Fourier inversion therefore puts mass $\epsilon/N$ at every nonzero point. A setting of probability $p_s$ concentrates its contribution $p_s\epsilon$ on just three points, so $p_s\le3/N$ since $\epsilon>0$. Summing proves the alphabet bound. The entropy claims follow from the probability cap.

### A construction that meets the bound

Group the $n$ binary coordinates into pairs and identify each with a field element of $\mathbb F_4$, built using $u^2+u+1=0$. Multiplication by $u$ partitions nonzero vectors into triples $\{x,ux,u^2x\}$. Each triple together with zero is a two-dimensional binary subspace. The $N/3$ triples are disjoint.

Choose one triple uniformly as the common setting. Extend its two independent vectors to a binary basis. Use the first two input coordinates in that basis for the Pauli write and the remaining coordinates for ordinary storage. Use the dual coordinates at readout. At the source use the same isotropic two-qubit state at fidelity $F_0$ for every setting. Its three nonzero Bell errors have equal probabilities $\epsilon/3$ and correspond to that triple under the chosen coordinates. Averaging over settings gives exactly $\epsilon/N$ per nonzero error, so each nonzero question has strength $\beta_0$. The cost is $G_2(F_0)$ and the clean trial count suffices. ∎

### What happens when the label is billed?

If the retained label uses additional binary memory at the same positive holding rates as ordinary registers, it is already part of the Fixed Reader Price Theorem. Even an optimal externally accessible setting does not yield a cheaper billed implementation than that theorem permits. In the eight-generator example, restoring the free-setting minimum for the one-pair strategy saves only about $6.0\times10^{-12}$ bits of entanglement of formation per row. The source saving and the seven-bit fixed-length label requirement are different resources. Comparing their monetary value requires the corresponding prices.


### Numerical price of the extra source strength

For equal holding prices $w_C=w_Q=w>0$, put $r=\delta/w$. With eight generators the clean count is 175,927. The certified bounds for the one-pair entropy per row are

| Access at both readers | Lower endpoint | Upper endpoint |
|---|---:|---:|
| Free choice among 85 settings | 0.9999927327723913273 | 0.9999927327723913274 |
| All retained memory charged | 0.9999927327784206945 | 0.9999927327784206947 |

With fixed readers the optimum changes from a four-qubit design per station to one with six ordinary bits and one qubit at $r\approx2.000002652344830$. It changes again to eight ordinary bits at $r\approx2.000014534548784$. These are sharp crossings under the stated source tariff. Their small spacing is not evidence that available hardware could resolve the difference.

[Window.py](Window.py) brackets the vote threshold by directed binomial recurrence, evaluates both fidelities rationally, then bounds $1-G_2(f)$ in bits by summing the series $\sum_{i\ge1}(4f(1-f))^i/[2i(2i-1)\ln2]$. This follows from the Taylor expansion of binary entropy about one half. The positive remainder is bounded by a geometric tail. For the other logarithms use $\ln u=2\sum_{j\ge0}z^{2j+1}/(2j+1)$ with $z=(u-1)/(u+1)$ after rescaling $u$ to $[1,2]$. The [certificate](Window.log) includes all rounded endpoints at four, six and eight generators.
