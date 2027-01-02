# Which entanglement survives the native complex restriction?

[Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) · [Pooling theorem](POOL.md) · [Replay](check.log)

## Operational question

Use the same signed 16-dimensional module, h=3, J=J₃ and either E or U multiplication with the strict lower triangle plus diagonal convention. For an odd n≥3 let Ωₙ(P) be the encoded state of Core XI for a real pure ray P. A competing preparation is any convex combination of products of arbitrary local density matrices, even complex ones. Use trace distance, equal to the best single-effect acceptance gap. Compare two read contracts.

1. With all effects admitted, use ordinary distance to the fully separable set.
2. For **one encoded preparation** restrict to effects invariant under the common phase Rθ at all terminals. Equivalently compute the distance after averaging both hypotheses under that action. The result below is identical for independently phased terminals or any partition between the two extremes. Averaging preserves separability and a closest invariant alternative can itself be used. If the comparison is made only after the full decoder and J-twirl on its output, the same distance results below hold for the described families by the same witnesses and alternatives. This last equivalence concerns the computed answers, not all possible devices.

Write P_c=(P+JPJᵀ)/2 and Q=2P_c. J is skew orthogonal so Q projects onto the real plane of the complex ray. Denote by W the grade kernel B(h,·)=0. There are 63 nonidentity symmetric grades in W. Outside W the symmetric grades occur in 36 pairs A,JA rotated by ±2θ. Every hot tensor power A^⊗n has zero common average, since its Fourier modes are sums of n signs and n is odd. Thus the visible state in contract 2 is exactly Ωₙ(P_c). The independent phase model gives the same answer for one copy. For several copies sharing a phase, replacing each input by its one-copy average loses information.

## Two sharp visible tests

**Theorem.** The one-copy visible distance is zero precisely when the complex line is the simultaneous signed eigenspace of a totally singular three-space in W. There are **1,080** such lines per chart. On every flat ray the one-copy visible distance is exactly **7/12**, compared with **5/8** in the full read contract.

Take any local density matrix, replace it by its real part and average under J. Neither step changes expectations of real symmetric grades in W. The result has eigenvalues of even real multiplicity, so purity at most 1/2. Trace orthogonality yields the local budget Σ_{a≠0 in W, q(a)=0} mₐ² ≤7. For a product alternative the sum of absolute diagonal correlations is at most seven by Cauchy–Schwarz on any two sites and the unit bound on the others. The same bound holds on a convex mixture. All these tests are phase invariant and are also the pullbacks of the commuting-with-J output tests.

On P_c the sum of squared nonidentity coefficients is exactly seven. Therefore visible separability would require |xₐ|=xₐ² at every one of these 63 coordinates. Seven nonzero coefficients of unit magnitude must commute, since a unit expectation places the support in an eigenspace. They generate a totally singular subspace whose signed eigenspace contains this whole two-plane. An r-space has eigenspace dimension 16/2ʳ by tracing its signed projector, so the span has dimension exactly three. Conversely the coefficients of this normalized rank-two projector lie in the commuting subspace. Its encoded state is diagonal in the corresponding local joint eigenbasis, hence fully separable.

For the count, the nondegenerate symplectic quotient W/⟨h⟩ has dimension six. Each totally isotropic three-space lifts uniquely to a totally singular three-space in W by choosing the unique singular lift of each point (addition preserves charge zero on isotropic pairs). There are (63·30·12)/(7·6·4)=135 such subspaces by successive independent choices and basis division. Each has eight distinct signed lines. The [native sector reconstruction](check.py) also finds all 135 by intersecting the 270 maximal singular subspaces with W, obtaining multiplicity two. Every such line admits an orthonormal real basis of stabilizer rays.

For a flat pure P, xₐ has magnitude 1/3 at all 63 coordinates. Use the real projector Q after decoding, or its invariant lifted effect before decoding. Its expectation on the target is one. On a separable preparation with diagonal correlations cₐ its expectation is at most

    (1+Σ xₐ cₐ)/8 ≤ (1+7/3)/8 = 5/12.

This lower bound on distance is attained. The 72-stabilizer mixture of Core XI, independently reconstructed in [flat.py](flat.py) on both charts, gives σ*=I/16+(P−I/16)/3. Its encoded state is separable. Averaging gives Ωₙ(I/16+(P_c−I/16)/3). The address permutation preserves the trace distance and the normalized identity factors do not change it. On the rank-two plane the distance from P_c to this alternative is (2/3)(1−2/16)=7/12. This attainment uses the [published flat orbit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d86d4614f8e997cd71b7040b6a6c8c600d117fcf/new/quaternionic-descent/FLAT.md) and the exact Core XI mixture. It makes no assertion that one binary record certifies all these incompatible expectation signs.

## Exact hidden distance on every visibly separable pure orbit

Let P₀ be a compatible signed stabilizer ray on one of the lines above. Pick a symmetric word A stabilizing it from outside W, allowing sign. Set B=JA. Then A,B are anticommuting symmetric involutions whose expectation vector on RθP₀Rθᵀ is (cos α,sin α), α=2θ. On the explicit Core XI witness A=J₉₆ can be used in E and U. Its stabilizer is generated by the signed words on 6,9,96,144. The common commuting intersection has grade list

    0 6 9 15 240 246 249 255.

Let Π be the joint rank-two projector for the signed characters of that intersection. Since Π commutes with J,A,B, the rotating ray is Π(I+A cos α+B sin α)/2. This model applies on every one of the 1,080 complex stabilizer lines by extending the three-space to a four-space and assigning compatible signs.

**Theorem.** The full distance to the fully separable set at any such ray is

    (|cos α| + |sin α| − 1)/(2√2).

The entire curve is invisible in contract 2. For the sharp two-state witness the distances are zero and (2−√2)/4. Thus a quarter discrepancy in the quartic return has a nonzero, exactly priced entanglement discrepancy on preparations visible as the same complex line.

Indeed anticommutation bounds each local (A,B) expectation vector by the Euclidean unit disk. For a fully separable alternative, Cauchy–Schwarz again places the two diagonal correlations inside the diamond |u|+|v|≤1. Because A^⊗n and B^⊗n anticommute for odd n, the operator with coefficients sign(cos α), sign(sin α), normalized by √2, has norm one (use either sign at zero). This gives the stated lower bound by trace duality. Orthogonal projection of the unit-circle point onto the diamond subtracts (|cos α|+|sin α|−1)/2 from both absolute coordinates, preserving nonnegativity. The projected state in Π is a mixture of the four stabilizer rays on the A,B axes. Its encoded state is separable by simultaneous diagonalization term by term. Trace distance on the plane is half Euclidean displacement in these coordinates. The full encoding preserves that distance, giving equality.

This last experiment has no borrowed reference for contract 2. Any number of separate, independently rephased preparations remain blind to these orbits. [With copies sharing the same phase](POOL.md), changing the allowed effect algebra at a single cut changes the answer.
