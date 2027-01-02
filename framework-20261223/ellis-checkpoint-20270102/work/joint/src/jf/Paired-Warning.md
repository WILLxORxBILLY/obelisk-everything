# Exact candidate verification is quadratic even on promised reusable frames

The prior [Holdout](Holdout.md) establishes low-cost probabilistic equality testing, and [Integration Report 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a01c260aafc9da7c4b1079589cdcf51b2412e9c/new/integration/report-19/02-certificate.md) gives a constructive deterministic quadratic terminal test on genuine frames. The remaining question was whether a deterministic known-candidate verification panel might be subquadratic. The answer is no, even when every possible alternative is a lawful mathematical frame. The proof uses the classical Chevalley–Warning/degree–support principle (see [Heath-Brown, A Note on the Chevalley–Warning Theorems](https://arxiv.org/abs/1009.3764)), with an explicit paired-isotropic family of orthogonal changes. This is a written derivation for the Obelisk oracle contract; no priority claim on finite orthogonal groups or the underlying polynomial theorem.

## 1. A high-dimensional fully lawful family

Work in the public candidate orthonormal chart of V=F2^r. Put m=floor(r/2), and let U be the r×m matrix whose j-th column is u_j=e_{2j}+e_{2j+1}, using zero-based indices. U^T U=0. If r is odd leave the final coordinate alone.

For any symmetric m×m binary matrix S with zero diagonal, define

    O_S=I+U S U^T.

Since S=S^T and U^T U=0, O_S^T O_S=I, so its columns form a genuine orthonormal frame. There are d=binom(m,2) free bits. In pair j the two columns are e_{2j}+v_j and e_{2j+1}+v_j where v_j=U S e_j. Their pair-parity vector is e_j, so as unordered frames the columns of one pair cannot be mistaken for those of another. The unordered pair is determined by v_j mod u_j; the zero diagonal fixes this ambiguity. Consequently the 2^d frames are all distinct, and the candidate is exactly S=0. Every member is a stable associative calibrated product. No extra columns, invalid tensors or changing installation are needed.

For each scalar cubic query (x,y,z),

    C_S(x,y,z)=sum_f (f^T x)(f^T y)(f^T z).

In pair j each of the two summands is a polynomial of degree at most three in the free entries of S. Their top-degree terms are identical because their variable-dependent column parts are the same v_j. They cancel over F2. Thus every scalar query is a polynomial of degree at most two in S. The same is true of its difference from the candidate answer. This uses pairing of columns, not an assumption that the full cubic map is affine.

## 2. Exact lower bound, including the accepting transcript

Fix any deterministic adaptive verification procedure, given the candidate, that must accept that candidate and refuse every distinct genuine frame. Follow its accepting transcript on S=0 until q scalar queries. The queries on that path become fixed triples with known answers. Let p_i(S) be the difference polynomial (degree≤2) for query i. The inputs producing this same transcript are exactly their common zeros on this family.

Their indicator on the Boolean cube is F(S)=prod_i (1+p_i(S)). It is nonzero because F(0)=1 and its reduced Boolean degree is ≤2q. A nonzero Boolean function in d variables of degree at most h≤d has support at least 2^(d−h): induct on d, removing a last variable; if both restrictions are nonzero, each has degree≤h and use induction; if one is zero, the other has degree≤h−1 (the polynomial factors by the last variable or its complement) and use induction. Therefore

    number of genuinely valid frames consistent with the candidate transcript ≥2^max(d−2q,0).

To force a unique candidate requires

    q ≥ ceil(d/2) = ceil(binomial(floor(r/2),2)/2) = Ω(r²).

This bound is on the exact accepting transcript, even with adaptively chosen queries. A zero-error randomized verifier also obeys it almost surely: intersect its full-measure correct-seed sets over the finite family, then fix such a seed. The proof applies to any supplied reference frame by transforming the public orthonormal chart. It does not say the algorithm must learn an unknown full tensor, and it holds even with the promise of zero extra channels.

With Integration's deterministic quadratic upper on the promise, **known-candidate exact scalar certification is Θ(r²)**. Compare the rank-independent constant-confidence test in Holdout, and cubic exact validation when arbitrary calibrated forms, including nonframes, are allowed. We now have a genuine three-regime verification frontier:

| task | worst/expected scalar order under stated contract |
|---|---|
| probabilistic candidate equality, fixed confidence and stable calibrated source | O(1) |
| exact candidate equality, only reusable frames allowed | Θ(r²) |
| exact identify-or-refuse, all calibrated forms allowed | Θ(r³) |

The first row is a different decision guarantee, the upper in the second is Integration's construction, and the third is Certification-gap. This is not a claim about source authenticity or physical execution.

## 3. A more general lower bound on the semantic degree of the requested continuations

Use OBL Report 17's [same-frame Boolean continuation language](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse/FOUR.md): arbitrary fixed expressions of public vector inputs/constants, XOR, unit and the same frame product, with final fixed linear scalar readout. Each atom carries the same Boolean polynomial in the atom-coordinate inputs (the bits f^T x for finitely many public operands). Let k_i be its reduced Boolean degree, before multiplication by the final readout f^T z. Substitution of f=e_{2j}+v_j or e_{2j+1}+v_j turns the atom expression times the final readout into a polynomial of degree≤k_i+1 in S. Top degree cancels pairwise because the variable-dependent portions of every operand and the reader are identical in the two atoms. Thus any such scalar continuation has degree≤k_i in S (a constant query is harmless). Branches on released earlier readings can be fixed along an accepting path; cross-atom maps or changes of geometry are outside this claim.

The same support proof proves a **semantic-degree budget** for any exact sequence of such comparisons:

    sum_i k_i ≥ d,

and at least 2^max(d−sum_i k_i,0) valid geometries survive otherwise. A more complex question may compress many checks into one bit, but it must consume semantic degree; it is not an ordinary scalar triple at unit bill. This bound does not itself count primitive runtime instructions. A constructive separation or gate-cost lower bound for large-degree legal continuations is a new target, not implied by this degree inequality.

Under the uniform prior on the paired-isotropic family, the accepting transcript has conditional entropy at least max(d−2q,0) bits, because all inputs surviving it have equal probability. This connects the exact force criterion to a resource floor without assuming an affine fibre of cubics.

## 4. Finite controls

[paired-warning-check.mjs](paired-warning-check.mjs) enumerates every frame in this family through r=12, including 32,768 distinct frames at r=12, checks orthogonality and injectivity, checks polynomial degree of sampled scalar queries by the Boolean Möbius transform, tests uniform support lower bounds on selected query panels and verifies direct coordinate readout.

A useful check: S_ij for i≠j is read by the single scalar difference triple (e_{2i}, u_j, e_{2j}). Expansion gives S_ij exactly; thus the family is not observationally ambiguous on the full oracle. It is a worst-case low-degree obstruction on insufficient *exact* tests. The exact finite outputs are [paired-warning-checks.json](paired-warning-checks.json). The general proof above is algebraic, not an exhaustive search or a physical attestation.

## 5. Next leverage

Tighten the leading constant of exact certification, extend the paired-family lower bound to actual charged .obl executions with a degree-to-turn price, and use it to compare short deterministic certificates with probabilistic holdout and separately verified structured evidence. Investigate matching constructions in the unipotent family, lower bounds under arbitrary memory and interaction contracts, and whether real/quantum analogues have a corresponding degree–resource obstruction rather than merely a counting bound.
