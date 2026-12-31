# Equality, a physical channel and a missing sector weight

[The bound](Spin.md) · [Physical readout](Access.md) · [Controls](spin.py) · [Ancilla proof](lean/Ancilla.lean)

## 1. All equality ensembles

Work in one attained old cell. Set $\sigma=\sum_j p_j\rho_j$, $a_j=m(\rho_j)$, $b=m(\sigma)$ and $V=\operatorname{span}_{\mathbb R}\{a_j\}$. Ignore zero-probability labels. Projection equality means equality of the two Holevo quantities before and after applying $\mathcal E$. If all means coincide, this is equivalent to all states coinciding. Otherwise $\|b\|<1$ by strict convexity of the ball and the following gives the complete test.

**Theorem.** Equality holds iff, for the given states and their actual means, there is a single positive matrix $M$ of trace one with
$$
 [M,A(u)]=0\quad(u\in V),\qquad
 \rho_j=M(I+A(a_j)),\qquad \sigma=M(I+A(b)).
$$
Necessarily $M=\sigma(I+A(b))^{-1}$. For a proposed construction check the means on all original axes as well. The test alone with arbitrary labels cannot certify that no other coordinate was present.

**Two-axis reduction.** By positive data processing every pair $(\rho_j,\sigma)$ must attain equality separately. For $a_j=b$ this requires $\rho_j=\sigma$. Otherwise rotate coordinates so $a_j,b$ lie in the plane of the first two axes. Extend a line to a plane if necessary. The axes can be written $Z\otimes I,X\otimes I$ by diagonalizing the first and using the second to identify its eigenspaces. Partial trace to this qubit is a genuine channel. Write the qubit coordinates as $(x,y)$ with $x$ the two real-plane components and $y$ the remaining Pauli component. Deleting $y$ is averaging with transpose. The relative entropy of the resulting real pair equals the spin-projected relative entropy since the original canonical states on this plane tensor with a common maximally mixed spectator. We therefore have equality at both intermediate steps.

For clarity, deleting $y$ strictly loses relative entropy on any distinct pair unless both $y$ vanish. On the Bloch ball the relative entropy is the Bregman divergence of $F(\|x\|^2+y^2)$, by differentiating the trace entropy at the second state. The second state is full rank on this qubit since it dominates the first up to a positive factor and the two real means differ. The lost divergence is the Bregman divergence of
$$
 \delta(x,y)=\frac1{2\ln2}\int_0^1
 \frac{-\ln(1-t^2 y^2/(1-t^2\|x\|^2))}{t^2}\,dt .
$$
This is $F(\|x\|^2+y^2)-F(\|x\|^2)$ by expansion. For $0<t<1$ the inner ratio is convex by quadratic over positive concave denominator. If $x$ changes, strict concavity of the denominator gives strictness whenever the interpolated $y$ is nonzero. If it vanishes between two nonzero endpoints, the numerator inequality is already strict. For fixed $x$ strictness holds whenever $y$ changes. Compose with the increasing convex negative log expression and integrate. Only a segment wholly inside $y=0$ can be flat. This argument includes a pure first endpoint.

**Recovery at the qubit step.** Apply the ordinary channel sufficiency theorem to the partial trace, as in [Junge et al., introduction and Petz formula](https://arxiv.org/abs/1509.07127). It gives a channel back recovering both states, with inverses on supports. This use of Petz concerns a completely positive channel. Compose the recovery with another partial trace. The resulting qubit channel fixes the two reduced states. Their difference is proportional to a difference of opposite pure projectors. The output difference has trace norm two, so the channel fixes each of those projectors by uniqueness of positive and negative parts. Every Kraus operator is therefore diagonal in that basis. If the two states do not commute, one has a nonzero off-diagonal entry there, forcing the channel to be the identity.

An extension of the identity channel to an extra register can only append a common spectator. Its positive Choi matrix has rank-one marginal on the input and qubit, so it factors. For commuting distinct states, each recovered basis projector has pure qubit marginal and hence factors with a possibly different spectator. In the first case $M=I_2/2\otimes\eta$. In the second $M$ is the sum of the two signed projectors tensored with their respective spectators, divided by two. In either case $M$ commutes with both directions and equals $\sigma(I+A(b))^{-1}$. This forces the **same** matrix in every pair, even when their qubit embeddings differ. The equal-mean children follow automatically.

Conversely, on the support of $M$ the common logarithm cancels from each relative entropy. Each $\log(I+A(x))$ is scalar plus a multiple of $A(x)$, with the pure limit evaluated on its support. The remaining trace depends only on actual means, giving exactly the canonical relative entropy. This proves the theorem, including singular spectators.

## 2. Exact recovery for the whole experiment

Under equality, a positive trace-preserving recovery always exists. Project onto the smaller spin span $I,A(V)$ first, then conjugate by $\sqrt{D M}$. This recovers all displayed states from their canonical versions. Trace preservation follows from $\operatorname{tr}M A(u)=0$ on $V$. Indeed on one direction the two spectral weights of $M$ are equal by the preceding construction, and for higher dimension an orthogonal anticommuting direction flips each sign while preserving $M$.

**Channel criterion.** Let $\mathcal A$ be the complex matrix algebra generated by $A(V)$ and $P_\alpha$ its minimal central projections. For a nonconstant equality ensemble, the following are equivalent.

1. A single completely positive trace-preserving map recovers all states from their canonical versions.
2. A single such map realizes the forward projection on just these states.
3. Every sector has the canonical weight $\operatorname{tr}(P_\alpha M)=\operatorname{tr}(P_\alpha)/D$.

For a constant ensemble either conversion is a preparation. For multiple known old cells the channel may depend on the old cell. The test on each cell alone does not certify a single channel when the old cell is unavailable.

**Necessity.** Write either conversion as $L(I+A(a_j))\mapsto N(I+A(a_j))$ with $L,N$ equal to $I/D,M$ in the indicated order. For a unit normalized difference $u$ linearity forces $LA(u)\mapsto NA(u)$. Both have trace norm one. The two positive parts carried with opposite signs have total trace one, so equality in the trace-norm bound forces them separately to the corresponding Jordan parts. This follows by testing the positive and negative spectral projections of the difference. Hence $L\mapsto N$ and every $LA(v)\mapsto NA(v)$ on $V$.

For each unit $v\in V$ the two input spectral sectors of $A(v)$ within $\operatorname{supp}L$ then go entirely into the same signed sectors. The input weights are faithful on those subspaces. Every Kraus operator restricted to that support must intertwine $A(v)$, since a positive sum has no cancellation outside the target support. This extends to the generated algebra and in particular to each central projector. Trace preservation forces equal sector masses.

**Sufficiency.** In the finite algebra decomposition $\mathcal A=\bigoplus_\alpha M_{n_\alpha}\otimes I_{m_\alpha}$, both weights have maximally mixed first factor and arbitrary spectator on the second, conditional on sector. Measure the sector, keep the first factor and reset the spectator to the desired one. The common weights give the correct states. The register or environment discarded in this channel must still be accounted for in a reversible implementation.

**Four-dimensional separation.** Use $(X,Y,Z)\oplus(X,-Y,Z)$ as the three axes. Take the six equally likely means $\pm t e_i$, $0<t\le1$, and $M=(3I_2/8)\oplus(I_2/8)$. They attain the absolute lower bound $F(t^2)$. The product $iQ_1Q_2Q_3$ separates the two sectors, whose weights are $3/4,1/4$ instead of $1/2,1/2$. No channel in either direction exists for the full ensemble. Every individual real two-axis subproblem has a physical recovery. Thus separate pairwise recovery tests cannot certify joint physical realization.

## 3. Universal projection and the sharp isotropic repair

Consider the unital linear family
$$
 \mathcal E_\eta(X)=\left[\operatorname{tr}X\,I+\eta\sum_i\operatorname{tr}(XQ_i)Q_i\right]/D,
 \qquad 0\le\eta\le1 .
$$
The Choi test gives a sharp threshold. With $k$ even, or $k$ odd and both signs of the normalized central product present, the largest channel coefficient is $1/k$. With $k$ odd and one sign it is $1/(k-2)$. In particular the full spin projection is a channel precisely for three axes of one handedness under $k\ge2$. The two-axis failure already occurs on a qubit. [Lean](lean/Ancilla.lean) checks the negative ancillary test.

Indeed $D$ times the Choi matrix is $I+\eta\sum_i\overline{Q_i}\otimes Q_i$. The summands after the identity are commuting involutions. On vectorized matrices their signs are the signs for conjugation by the axes. The identity has all signs positive. Multiplication by one generator toggles all signs except its own. These patterns generate every sign string for even $k$, and the even-parity strings for odd $k$ by elementary binary elimination. In odd dimension of the axis span the product is conjugation by the normalized central product. A cross-sector matrix supplies an odd-parity joint eigenspace iff both sectors occur. Thus the least sum is $-k$ or $2-k$ respectively, proving the thresholds. This prices exact isotropic scaling with all discarded components set to zero. It is not a bound on arbitrary channels allowed to retain those components.

The [five real axes](spin.py) from Claude's bank have a scalar product of all five up to sign. Their complex extension permits exactly $\eta\le1/3$ in this family. In contrast the identity channel preserves all five means at full strength and need not output canonical states. The distinction is operationally significant.
