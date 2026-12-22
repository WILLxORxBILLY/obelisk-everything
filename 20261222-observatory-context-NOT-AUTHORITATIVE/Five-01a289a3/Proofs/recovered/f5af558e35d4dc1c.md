# Giving different questions different guarantees

## The Line Allocation Theorem

Use $n=r+2s$, $w=r+s$, $q=2^s$, $s\ge1$ as in the [Residual Lines Theorem](Spread.md). Each station has $w$ qubits. Keep the $r$-dimensional core perfect. On all lifts of the nonzero members of each residual line $i$ demand a floor $b_i\in[0,1]$. Define
$$
S=\sum_{i=1}^{q+1} b_i,\qquad c=\max(0,(S-1)/q),\qquad
f=\frac{1+(q-1)S}{q^2}.
$$
Whenever $\min_i b_i\ge c$, the exact minimum source Schmidt number and entanglement of formation, optimized separately, are
$$
\boxed{K_{\min}=\lceil q f\rceil,\qquad E_{\min}=G_q(f).}
$$
This includes one whole line at strength $h$ and the other $q$ lines at $b\le h$ for every $0\le b\le h\le1$, since $h\le1$ gives $c\le b$. At $S\le1$ the same demands are feasible classically for $r\ge2$ by choosing the lines with probabilities at least their targets in the Paired Walsh construction. If $S>1$, classical and separable sources cannot meet them by the sum bound. Cases with $\min b_i<c$ are outside the sufficiency claim.

**Necessity.** Including the constant, the required strength sum is at least $2^r[1+(q-1)S]$. Divide by $2^n$ to get $f$. The rank budget bounds the normalized sum by $K/q$. In the entropy argument of [Block](Block.md) the local matrices have entries at most $2^w/2^n=1/q$ and require no grouping. Thus the [Schmidt Compression and Entropy Curve Theorems](previous/Entropy.md) yield $E_F\ge G_q(f)$ even with arbitrary finite source dimensions. Here $G_q$ is zero for $f\le1/q$. For clarity, put
$$
\gamma=\frac{(\sqrt f+\sqrt{(q-1)(1-f)})^2}{q},\qquad
f_*=\frac{4(q-1)}{q^2}.
$$
From $1/q$ through $f_*$ the curve is $h_2(\gamma)+(1-\gamma)\log_2(q-1)$. Above $f_*$ for $q>2$ it is $\log_2 q-q(1-f)\log_2(q-1)/(q-2)$. The underlying entropy optimization is related to isotropic states, as in [Terhal and Vollbrecht](https://arxiv.org/abs/quant-ph/0005062). The earlier Obelisk chapter supplies the scalar derivation and the operator-to-entropy comparison used here.

**Attainment.** Use the Pauli displacement and fixed readouts from [Spread](Spread.md) on the residual space, with the core stored directly. For $S\le1$ assign each line probability at least $b_i$ and use the separable construction. For $c=1$ all targets are one and $s$ Bell pairs suffice. Otherwise $1<S<q+1$. Choose line $i$ at the source with probability
$$
\pi_i=\frac{b_i-c}{1-c}.
$$
These are nonnegative and sum to one since $S=1+qc$. The reader never learns the line. For each selected line we will obtain strength one there and at least $c$ everywhere else. The resulting average on line $i$ is at least $c+(1-c)\pi_i=b_i$.

In the selected line's eigenbasis $|e_z\rangle$, use a pure vector $\sum_z\sqrt{p_z}\,|\overline e_z\rangle|e_z\rangle$ or a mixture of such vectors. A residual Pauli maps each basis vector to another up to a phase. Its joint correlation is $\sum_z\sqrt{p_zp_{\sigma(z)}}$ since conjugation cancels the phases. On the selected line the permutation is the identity. Off that line it is fixed-point-free.

- For Schmidt number take a uniform subset of size $L=\lceil q f\rceil$ and probabilities uniform on it. Each point's partner is included conditional on the point with probability $(L-1)/(q-1)\ge c$. This is the average outside correlation.
- For entropy use the one-distinguished-entry probability vectors realizing the convex envelope in the earlier Entropy Curve Theorem. For a vector with parameter $f_i=(\sum_z\sqrt{p_z})^2/q$ every fixed-point-free permutation has the same correlation $(qf_i-1)/(q-1)$. Indeed, if the amplitudes are $u,v,\ldots,v$ the correlation is $2uv+(q-2)v^2$. Mixing to mean parameter $f$ therefore gives mean correlation $c$ and mean entropy $G_q(f)$.

All mixtures can be made before the inputs are supplied. The lower bounds certify that further decompositions cannot reduce the stated minima. ∎

## The Seventeen Lines Theorem

At $n=8,w=4$ the nonzero masks partition into 17 lines of 15. For one prescribed four-dimensional menu with guaranteed strength $h$ on its 15 masks and $b$ on all 240 others, $0\le b\le h\le1$, the sharp separable condition is
$$
\boxed{h+16b\le1.}
$$
The full prices are $K_{\min}=\left\lceil(1+15(h+16b))/16\right\rceil$ and $E_{\min}=G_{16}((1+15(h+16b))/256)$. Any prescribed four-dimensional menu can be made the first line by a binary basis change. These claims follow by substituting into the Line Allocation Theorem. ∎

For instance, an exactly perfect menu leaves no room at a separable source, whereas a menu of strength $0.84$ permits a floor of exactly $0.01$. The strongest uniform guarantee at each Schmidt cap $K=1,\ldots,16$ is $(16K-1)/255$. At powers of two the numerators are $15,31,63,127,255$. The earlier [Entropy–Visibility result](previous/Entropy.md) already includes the uniform case and the separable value $1/17$. The different simultaneous guarantees and their sharp costs are the extension here.
