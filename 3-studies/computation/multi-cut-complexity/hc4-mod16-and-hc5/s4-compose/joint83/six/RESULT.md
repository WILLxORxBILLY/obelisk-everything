# Rank six, conditional pair and triple expansion

This applies to all ten normalized rank-six patterns. The exclusions counted below concern only the 566 supplied embedded triples with their supplied directed tables.

Let w be the six globally centered operand readings of the first three gates, which parameterize the raw six-cube triangularly. Let V be their affine span including one. Use the invertible formal operand chart of the previous study. Fix w and omit the first three constraints. The exterior parity weight has mass one and constant singleton means. Write h for any linear combination of the exterior operands centered by these means. Its second and third moments B and T, multilinear in their arguments, are V-valued. This follows by the determinant for distinct gates and affine replacement for a pair in the same gate.

**Higher conditional identity.** Modulo V, the fourth moment is the sum over the three pairings of products of B. The fifth is the sum over the ten pair/triple partitions of B times T. To see this, check basis operands by multilinearity. For distinct gates everything is constant. If an operand repeats, idempotence reduces the left side by one degree. Terms separating the repeated slots cancel in pairs. In degree five those together in the triple give precisely the three fourth-moment pairings, since B(h,h)=0. Otherwise take a same-gate pair u,v and replace uv on the support by B(u,v)+L with L centered linear in the exterior. In degree four what remains beyond B(u,v) times the opposite pair is V-valued. In degree five this substitution gives B(u,v) times the complementary triple plus the fourth moment with L. Its three pairings use B(L,x)=T(u,v,x) for the three remaining slots x. Every other pairing splits u and v, hence has constant pair factor and belongs to V. This proves both identities.

Restore factors aᵢ+hᵢ for i=1,2,3. Here aᵢ is the product of the two w bits plus both own bits plus the directed off-diagonal linear part with opposite slots interchanged, plus an unknown constant. Put Cᵢ=aⱼaₖ+B(hⱼ,hₖ) for complementary indices j,k. Let p,S,Q be conditional mass, first and second raw moments. Then

    p = a₁a₂a₃ + Σ aᵢ B(hⱼ,hₖ) + T(h₁,h₂,h₃).

Enumerate the eight constants and solve linearly for the V-valued last four readings. For raw zᵣ=Lᵣ+gᵣ in this chart, Lᵣ in V and gᵣ exterior, write bᵣᵢ=B(gᵣ,hᵢ), tᵣᵢ=T(gᵣ,hⱼ,hₖ). Put Y=pV+Σ CᵢV+Σ aᵢV+V. Expansion forces

    Sᵣ = pLᵣ + Σ Cᵢ bᵣᵢ + Σ aᵢ tᵣᵢ   modulo V
    Qᵣₛ + LᵣSₛ + LₛSᵣ + pLᵣLₛ =
       Σ aᵢ (bᵣⱼ bₛₖ + bᵣₖ bₛⱼ) + Σ (bᵣᵢ tₛᵢ + bₛᵢ tᵣᵢ)   modulo Y.

Indeed coefficients of B(gᵣ,gₛ) and T(hᵢ,gᵣ,gₛ) on the second line are p and Cᵢ. The same lift L,b,t must work for every pair and every functional killing Y. Form the discrepancy Gram matrix on one particular choice per raw bit and a basis K of the homogeneous solutions of the first equation. If all rows on K vanish then no adjustment of the lifts changes any entry. The script also implements the weaker general necessary bound rank G ≤ 2 rank G(K,−).

## Results

Run PYTHONDONTWRITEBYTECODE=1 python3.12 exact6.py here. Of 566 entries, six have no first-order solution. For 548 others every surviving choice of the conditional mass parameters fails using a relation on Q of degree at most two in raw forms. Thus these Q readings require at most the mod-32 fourth layer, **conditional on the p and S used**, which may themselves involve higher moments. Twelve entries used a higher-degree relation in this test basis. This does not prove higher moments necessary. Each of the 567 tested mass choices had zero correction rows but nonzero Gram rank. witness6.json lists [quadratic, dimension of quadratic relations, relation mask, full rank, correction row rank] per choice in input order. Seven entries needed two mass choices. The label four in exact6.log includes the six entries excluded before Q.

positive.py independently evaluates random small odd-mass circuits and their inverse operand maps. All 51 eligible controls passed the tests. Probe.lean checks the abstract fixed-entry contradiction and elementary Boolean primitives. The conditional derivation and computational enumeration are separate from kernel verification. The previous fixtures, native receipts and Obelisk collision are shared with the enclosing study.
