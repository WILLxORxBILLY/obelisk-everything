# What the next read forces

[Interactive planes](index.html) · [Exact future laws](laws.json) · [Kernel receipts](kernel.log) · [Lean](Probe.lean) · [Replay](replay.sh)

## 1. A future recovers the record without a choice of score

Use the frozen [matched cylinder](../../obelisk-v7/engine/arena/hosts.py) with n ≥ 2, stationary prior πᵢₖ = (2i+1)/n³ and no mirror exchange. A reading picks one coordinate by a fresh independent fair coin without marking which. The two-record experiment reads j, then reads i either immediately or after one discrete tick W = I + L/4. Log the mode. The next permitted action is one additional immediate read on that same current site. This is a nondisturbing classical sensor. It is the distribution of the next answer, not its realized value, that defines equivalence.

**Theorem.** The coarsest predictive record on these histories identifies the two orders of each off-diagonal immediate pair and makes no other identifications. Its cardinality is n(n+1)/2 + n². This partition already preserves every further continuation whose law depends only on the current site and the new actions. It need not preserve inspection of the historical order itself.

**Proof.** Index from zero. Write r=2i+1 and rₖ=2k+1. The current site has at least one endpoint i. Write k for the other endpoint, including k=i. If its conditional law is w then the next read has law (δᵢ+w)/2. Given a baseline off-diagonal pair, the law is uniform on its two bins regardless of order. Given two immediate i readings the unnormalized w weights are 4r at i and r+rₖ elsewhere.

For a lagged history let A,B be the radial and vertical column generators on amounts, and put U=4I+A, V=4I+B. Detailed balance reverses the tick. Conditioning on j then i, the unnormalized weights for k are

    mⱼ(k) = r(Uⱼᵢ + Vⱼₖ) + rₖ(Vⱼᵢ + Uⱼₖ).

This counts both positions for the current i, also when both equal i. It follows by applying the reversed tick to the earlier endpoint indicator. U and V have positive entries exactly at distance at most one. If |j−i|>1 the support of w is the closed neighborhood of j, disjoint from i and of size at least two. The unique half-mass endpoint identifies i and the neighborhood identifies j. If |j−i|≤1 all weights are positive and i is the unique endpoint above one half. This also identifies i on an immediate double. We must distinguish those remaining possibilities.

For r≥3 scan the neighbors k=i+s with s=±1. Exactly when the lagged earlier endpoint j equals k does mⱼ(k)>mⱼ(i). Indeed when j=k the difference is r Vₖₖ+rₖ Uₖₖ−(r+s+rₖ)>0 since both diagonal entries are at least two. For j the opposite neighbor the difference is 2s−(2r−s)<0. For j=i it is 2s Vᵢᵢ+2r+s−r(Uᵢᵢ+Vᵢᵢ)<0, using Vᵢᵢ=2 if s=1. The immediate double has neighbor ratio (r+rₖ)/(4r)<1. To separate j=i lagged from the immediate double, the lagged neighbor ratio exceeds that baseline ratio, with difference

    (2r+s+s(Vᵢᵢ−Uᵢᵢ))/(2r(Uᵢᵢ+Vᵢᵢ)) > 0.

At i=0 the ratios for k=1 are respectively 1 for the immediate double, 7/5 for lagged j=0, and 13/6 for j=1 (3 when n=2). This proves separation. Reversing the baseline pair gives the same current posterior by commutation of the two likelihood factors, proving the converse and the continuation claim.

Exactly n−1 individual next-bin probabilities are sufficient and necessary among coordinate panels. Normalization gives sufficiency. If two bins are omitted and n≥3, use baseline pairs consisting of the same third bin and either omitted bin. For n=2 the empty panel fails. With the old four-bin encoder supplied, either bin 1 or bin 2 probability alone repairs it. A probability is not a bit or a single shot.

[Exact computations](future.log) check n=2…10. The native Core replays coordinate repair through n=6. At four bins the already compiled [Renewed.obl](../entropy-29199/Renewed.obl) gives exactly this quotient on all 32 rows. With equally likely modes the old record loses 0.130898224537076 bits of next-read information via the difference of conditional entropies. These are floating log evaluations of rational laws. The earlier 0.424509 bits concern the starting site.

## 2. What a boundary can expose for arbitrary preparations

Now admit any initial distribution P of ordered sites. This is a separate experiment. At each observation time, take two independent endpoint draws on the same site. Only their joint distribution is used. Independent ensembles at the two times suffice. If M is the resulting matrix then S=(P+Pᵀ)/2=2M−diag(M1). Equivalently the record gives unordered masses. Denote that record by U from here on. The old [single-endpoint null space](../unify/research/working-files/older-repos/obelisk-v5-arkenos/research/observability/CYLINDER.md) remains valid under its original contract.

With L(P)=AP+PBᵀ write D=A−B. After subtracting the known evolution of S, the unresolved part Q=P−S is skew. For a tick I+τL, τ>0, the next symmetrized residual multiplied by 2/τ is

    Y = DQ − QDᵀ.

**General criterion.** Two snapshots recover every preparation iff D is cyclic, meaning one vector and its successive images span the n-dimensional space. If D is cyclic so is Dᵀ, for instance by transposing the minimal polynomial relation and using the cyclic-vector criterion. For cyclic v of Dᵀ and Y=0, the skew form xᵀQy lets Dᵀ pass from one input to the other. Every entry on the spanning list reduces to vᵀQ(Dᵀ)ᵏv, which equals its own negative. Conversely if D is not cyclic, its complex Jordan form has two independent eigenvectors x,y at a common eigenvalue. Then xyᵀ−yxᵀ is a nonzero skew kernel element. Its real or imaginary part gives a real one, realizable by opposite small perturbations of a positive preparation. The criterion applies to this discrete product-generator tick, not every finite-time semigroup.

**Direct cylinder decoder.** D is tridiagonal with Dⱼ,ⱼ₊₁=−1/(2j+3). In Yᵢⱼ for 0≤i≤j≤n−2 the coefficient of Qᵢ,ⱼ₊₁ is −Dⱼ,ⱼ₊₁ (twice this for i=j). All other terms are smaller gaps or earlier in the same gap, by tridiagonality. Solve by increasing j−i then increasing i. Exactly n(n−1)/2 later unordered mass coordinates suffice and that many linear scalars are necessary by the dimension of the skew space. The diagonal coordinates here are reconstructed unordered masses, not raw diagonal coin-event probabilities. [Exact check](angular.py) tests every point mass for n=2…6. [Core](panel.json) gets seven strictly positive preparations requiring all six selected coordinates at n=4. Equal coordinate dynamics give D=0 and every hidden direction stays hidden.

## 3. Where the original triangle lives

Take R to be the stationary split of U and K=I−R. R and K are complementary projections, orthogonal in the inner product weighted by 1/π. This metric follows from the curvature of relative entropy at π. It is also, up to scale, the unique positive diagonal weighting making W self-adjoint, by detailed balance along every edge of the connected cylinder. No primitive angle was assumed.

The crossing map C=RWK from hidden to visible is injective on the hidden space by section 2. For any nonzero hidden h, the plane with basis h,Ch is two-dimensional. Before imposing any metric, use ports h,Ch,h+Ch. The existing [triangle transport](../../obelisk-v7/core/ObeliskV6/Bridges/PortTransport.lean) in these coordinates acts by (x,y)↦(−y,x). [Lean](lean.log) checks the actual imported map. This fixes a vector normalization. It preserves the bracket and squares to minus identity. It need not preserve physical lengths.

For the equilibrium angular version take orthonormal singular pairs Chⱼ=σⱼvⱼ. In this basis use ports hⱼ,vⱼ,hⱼ+vⱼ. The commutator RW−WR acts as σⱼ times that same quarter turn on each plane because W is self-adjoint. On the active span write V for the polar isometry of C, X=V+V*, Z=R−K. Then J=ZX=V−V*, J²=−I there. The remaining n visible directions lie in the kernel of the commutator. Reversing the order changes the sign. Equal-coordinate dynamics lose this construction entirely. The sum port and the vector-preserving transport are supplied when making the triangle comparison.

A hidden perturbation of size ε along hⱼ becomes visible after one actual tick with norm εσⱼ. Its visible relative entropy is ε²σⱼ²/2 + O(ε³). At arbitrary amplitude the exact chain rule splits D(p||π)=D(Up||Uπ)+D(p||Rp). The interactive figure computes both terms, with signed preparations at radius 0.10, below the smallest square root of a stationary coordinate. Angles parameterize preparations and normalized exchange. The stochastic tick is not a rotation.

## Checks and limits

[Native checks](kernel.py), [Lean](Probe.lean), [earlier adversarial controls](prior.log), [visualization tests](view.log). The all-n proofs above are written arguments. Exact rank tests and decoder checks are rational. The singular vectors and interactive display are numerical. No angular identity for quantum hardware, association between entropy and joules, or universal nine-pair preference is inferred.
