# Core CXIII — Genuine condensation walls between the geometric sandwiches, and exact limits of pairwise gluing

Core CXI constructed compatible geometric boundary labels at every dyadic resolution, while explicitly leaving actual inter-level categorical transport open. We now produce the actual bosonic condensation wall, prove its transport law and exact loss of common-sector labels, and show that **this entire pointed resolution tower has no further genuinely triple common-label obstruction once all pairs are retained**. Thus the C76 higher obstruction is a separate necessary datum.

[Core CXI](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6006c51d16b7f64932d4c579025ce610288aeb84/new/joint-acquisition-frontier/core-concordance-v1/core-cxi-geometric-port-tower) gives the geometric port assignment and finite defect laws; [Core CXII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e76da6c9593dbd30141918ca8a35d957b09b7799/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler) provides the native higher-phase compiler. [Historical C76](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/c76-fusion-2cat/README.md) distinguishes triple boundary choices by 32 versus zero joint full stabilizers even when individual pooled pair histograms agree. The standard condensation machinery is described in [Davydov–Simmons](https://arxiv.org/abs/1603.04650); the explicit arithmetic transport, deficit and all-arity intersection formulas below are the application to the native geometric construction.

## 1. Actual resolution-changing wall

Take N=2^(k+r), n=2^k, h=2^r, r≥1. Fine pointed bulk Z(Vec_((Z/N)^2)) has labels (u,a) with quadratic twist exp(2πi a·u/N). Condense the pure flux subgroup J=n(Z/N)^2⊕0. It is bosonic with trivial mutual braiding, so its subgroup-sum algebra is connected commutative separable. Deconfined anyons are exactly J^perp, where a is divisible by h. Their local-module quotient by J maps to the coarse pointed center by

    phi(u,a) = (u mod n, a/h mod n).

It is surjective with kernel J, and preserves the entire twist and polarized braiding on the deconfined quotient because a·u/N=(a/h)·u/n modulo 1. This is a genuine pointed condensation (local-module category) not a braided equivalence of all fine and coarse objects.

Each geometric Lagrangian L_p^N=U_p⊕Ann(U_p) is sent to the full coarse L_p^n after restricting to J^perp. The primitive flux generator reduces surjectively, and the annihilator generator det(p,−) is primitive, so the local fine character labels are exactly its h-multiples, which divide onto the coarse annihilator. Direct condensation and staged condensation agree on the local label quotient: kernel pullback and successive division compose. The actual categories are related by these condensation walls, not merely by matching the abstract projective labels.

## 2. Exact deficit for shared labels

For p,q, let t=min(k+r,v2(det(p,q))), v2(0)=infinity. The fine common flux and character subgroups each have 2^t elements. They are respectively the 2^(k+r−t) multiples of the primitive flux generator and its annihilator.

Reduce the common fluxes modulo n, leaving exactly 2^max(0,t−r) elements. Restrict the fine common characters to h-divisibility and then divide, leaving 2^min(t,k) elements, injectively. Thus

    |phi((L_p^N ∩ L_q^N)∩J^perp)|=2^(max(0,t−r)+min(t,k)).
    |L_p^n ∩ L_q^n|=2^(2 min(t,k)).
    index=2^(min(t,k)−max(0,t−r)).

The index measures independent coarse common labels which are not descended from any already-common fine label. For one adjacent-resolution step it is exactly two if 1≤v2(det(p,q))≤k, and one otherwise. Hence a genuine shared-label distinction can appear at coarse resolution that requires extra lifting data, rather than a single shared fine source.

Smallest example N=4,n=2,p=(1,0),q=(1,2). Their coarse boundaries coincide with four labels, but just two come from the already-common fine deconfined labels. The coarse flux (1,0) lifts separately to each boundary, but no single common fine flux maps to it. This is an exact order-of-gluing obstruction on the geometric sandwich, from the port determinant rather than an analogy.

## 3. All-arity extension and exclusion of a spurious C76 explanation

For any finite family p_0,...,p_l define t as the minimum of k+r and all the v2 determinants against p_0. The common fine flux subgroup is the intersection of cyclic subgroups inside U_p0 of orders 2^t_i. Such subgroups are nested, so their intersection is the unique order-2^t subgroup. The common character subgroup is the annihilator of the sum of lines, or equivalently the intersection of the corresponding cyclic subgroups in Ann(U_p0); it has the same order 2^t and the same nesting. Thus the identical index formula applies to the whole family.

More strongly, let I_ij be the image of the fine-common local labels of ports i,j under phi. Then

    phi((intersection_i L_pi^N)∩J^perp) = intersection_(i<j) I_ij.

Proof: Restrict first to pairs (0,i). Their fine common fluxes and local common characters are nested subgroups of the two cyclic components of L_p0. Reduction and division therefore commute with their intersections. The left side equals this star's intersection of image pairs. It is contained in every remaining pair image, while intersecting all pairs cannot exceed the star intersection. Equality follows. This proof also works for direct steps r>1.

So for **common-label sets in this untwisted geometric tower**, tracking the pair images exactly is sufficient for every finite joint common-label calculation. There is no additional irreducible triple deficit caused by resolution alone. This excludes a tempting but wrong identification of the pointed tower's common-sector failure with the C76 higher associator: C76 concerns compatible *marked boundary decorations and higher composition* rather than simple common underlying label sets. We need the actual coherent data CXII computes, plus the higher junction realization.

The real-versus-dyadic issue is stronger than failure of continuity: the rational diagonal in real projective directions × dyadic projective directions is dense in the entire product. On an affine projective chart any real open interval and any fixed dyadic residue condition can be met simultaneously by a rational, by weak approximation (or by choosing a large odd denominator and a numerator in the required residue class). The alternate chart covers infinity. Hence taking a closure of rational marked pairs cannot determine a unique dyadic port over a real direction; every residue is possible arbitrarily near each real point. A continuous real geometric port and an arithmetic label must be connected by actual additional operational information if both are retained. This is not a claim against the continuous real Lagrangian embedding of CXI.

## 4. Replay, interpretation, next contract

Independent replay enumerates all 3,060 ordered adjacent-level pairs through fine modulus32, with 930 index-two failures, and 126,360 ordered triples satisfying the all-pair image gluing identity. Further direct two-step resolutions and 15,552 triple cases recheck it. The theorem is all-arity and all-resolution, not just computational. No physical condensation, native Rust or Lean execution claimed.

The actual missing higher sandwich operation is now sharper: it must preserve the marked spin and C76 coherence under true inter-level condensation, rather than merely match reduced common labels. The native comparison records can distinguish the single missing bit of the minimal wall witness when an independent lift/read is admitted; a static coarse equality cannot force such a lift. Use this as a concrete acceptance fixture alongside original GTVW/Enriques spin transport and the CXII native C76 phase.
