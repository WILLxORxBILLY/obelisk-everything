# Does otherness select free fall?

[Three-page proof](../../output/pdf/Obelisk-Physical-Selection.pdf) · [Lean](Selection.lean) · [Exact checks](verify.py) · [Earlier construction](../counts/README.md)

## Claim

Fix every comparison K on the full positive real four-bin domain of the earlier construction. A global symmetry is any bijection of this domain preserving K for all pairs. Require a smooth deterministic second-order evolution, reversible with respect to its parameter, that conserves squared speed, respects all global symmetries and agrees on the unparametrized null paths. Even these added conditions leave a continuum of possible relative accelerations. This is a mathematical non-identifiability result. It does not say that empirical tests cannot distinguish the laws.

## Derivation and checks on the scope

Use the notation on pages 2 and 3. With P a lifted bag, H its component in the orthogonal complement of the space of bounded profiles, f = B(H,H), W = P − H/f, and V = P', the family is

    P'' = −B(V,V)P + λ [ B(V,V) W − B(V,W) V ].

The right hand side is smooth on the positive chart since f > 0 there. Its normal part preserves the unit-quadric constraint for tangent initial data. Its tangent part is orthogonal to velocity. Local solutions are unique for every choice of λ. This family is a witness against uniqueness. No assumption that all possible laws belong to this family is required.

The bounded profiles are determined by K itself. Form the span of the functions K(p,·), pairing the generators by K(p,q) and extending bilinearly. A linear relation pairs to zero with every generator, so this is well defined. The lift on page 2 identifies this span with a five-dimensional nondegenerate paired space. Its bounded functions correspond exactly to the three middle coordinates. Every score-preserving bijection acts on this span by permuting the generating functions. It preserves boundedness, the pairing and the orthogonal projection. Thus the same global covariance holds for every λ. The construction uses the global domain of allowed counts, including its positivity restriction. It does not add a spatial vector or single out a named rule.

### Relative acceleration across the whole family

At the central launch Z = 0, W = 0. All parameters give the same path P(s) = (exp(−s), 0, −exp(s)). Let E = (0,b,0) for a unit middle vector b. The neighboring initial bags and velocities are those on page 3. In lifted coordinates J(0) = E and J'(0) = 0. At a central point a middle variation J has δH = δf = 0 and δW = J. For a transverse field J = jE the velocity variation is j'E, orthogonal to V. The variation in B(V,V) is zero, and so is that in B(V,W). Differentiating the law gives

    j'' = (1 − λ)j,     j(0) = 1,     j'(0) = 0.

The transverse ansatz solves the entire linearized initial-value problem, hence is unique. In particular the initial relative acceleration ranges over all real numbers. At λ = 0 the separation multiplier is cosh(s), at λ = 1 it is 1, and at λ = 2 it is cos(s). This chart has unit curvature scale. Conservation of speed is along each trajectory. Covariance means that applying a global symmetry to a solution gives another solution. It does not require distances between distinct freely moving trajectories to stay fixed.

### Why the apparent shortcut is circular here

If a deterministic law of position and velocity alone must commute with every *local* score isometry, then at each centre the sign flip on tangent space makes tangent acceleration odd in velocity. Time reversal makes it even. Thus acceleration vanishes. Conversely, geodesics are covariant under those isometries and reversible. Treating this pair of requirements as a physical axiom for that class of laws would reintroduce the target. Reversing a comparison in the algebra does not state that physical evolution commutes with it. Preserving global symmetries of the given domain is weaker, as the explicit family demonstrates.

### What one new comparison answers

The page 1 example fixes two past bags and the adjacent scores. It does not fix initial velocities. The geodesic in the example stays inside the chart between samples. Indeed in the lifted plane the geodesic interpolant between adjacent points with score a > 1 is the positive linear combination with coefficients sinh((1−u)h)/sinh(h) and sinh(uh)/sinh(h), where cosh(h) = a and 0 ≤ u ≤ 1. Their sum is at most one. The first coordinate stays positive and the middle vector stays in the open convex tetrahedron containing zero. The first-to-third score selects between the two named candidates with one bit. That test does not establish a universal law of nature or classify every λ.

## Replay

Run from this directory using a built v6 checkout and its Lake dependencies, external to this package.

    bash check.sh /absolute/path/to/obelisk-v6
    python3 verify.py

The six-module Lean log in check.log includes the checkout revision and toolchain. Selection.lean proves the boundedness lemma along the uniform family, scalar identities used for speed, reversal, replication and null paths, the gap and exact scores, and the obstruction for a hidden choice with identical retained answers. The continuous symmetry argument, family construction and derivation of the general variation equation are written proofs. SymPy independently checks the profile span, replication law, matched initial data, both endpoint variations and exact integer example. Its middle coordinates are scaled by √3 relative to the paper and its pairing compensates by 1/3.
