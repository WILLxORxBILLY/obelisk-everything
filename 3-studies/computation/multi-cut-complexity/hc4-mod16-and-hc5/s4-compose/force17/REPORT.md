# Forcing the split on the complete four-variable sign template

## Results and scope

The target F is SAT in activation coordinates from ../../s4-top-four/target.json. It is the OR of sixteen events, each requiring that four coordinates vanish. The conclusions below combine written arguments and exhaustive finite computations. See the final section for the Lean boundary.

1. **Exact function.** For every invertible affine input change (a,b) and affine output correction, F cannot equal A(a) B(b+g(a)) after correction when 2 ≤ dim b ≤ 31 and dim a ≥ 1. There is no gate budget in this assertion. Arbitrary Boolean A,B and arbitrary translations g are allowed.
2. **Arbitrary bypass.** When 15 ≤ dim b ≤ 31 this remains impossible even with an arbitrary Boolean output term Q(a). More generally, for every split of these sizes and every global affine correction there must be at least two distinct nonzero profiles of derivative weights among destination fibres. This constraint applies to any implementation of the exact function.
3. **The one-dimensional exception.** Under affine output correction alone, dim b = 1 is possible. The direction is forced to be a unit vector in the original coordinates. The required correction is the corresponding complemented activation bit. The partial translation has minimum algebraic degree exactly 28. For a 31-AND realization of this type, the relevant translation can be obtained from the first 29 source products and needs at least 29 products by LATE.md.
4. **Five leading layers only.** In the separate 17+15, 31-AND translated model, a first gate cannot have both raw operands of target contraction rank at most 16. This calculation allows unrestricted second operands from the source and reuse of the first product. It uses no derivative spectrum.

No claim here that an arbitrary 31-AND DAG admits such a decomposition. The exact test depends on lower layers and cannot be used to exclude rivals matching only the highest five layers.

## Exact function, proof

Put d=dim a, n=32−d and B₀=2³¹. Define

    D(t) = |{z : F(z) ≠ F(z+t)}| / 2.
    W(e) = sum_z (−1)^(F(z)+e·z).

Thus D counts changed unordered pairs. For nonzero t this number is odd because F has odd weight. An affine output correction changes D(t) to either D(t) or B₀−D(t). It changes the weight to B₀ ± W(e)/2. An affine input change simply transports the n-dimensional subspace V of destination shifts and preserves the multisets.

Let a₀ be the number of active source rows. Each such row is a translate of one Boolean destination function, possibly complemented. Every other row is constant. Therefore for every nonzero t in V one choice of corrected count obeys

    D'(t) = a₀ k(t),      1 ≤ k(t) ≤ 2^(n−1),     k(t) and a₀ odd.       (1)

Only equality of the row derivative-weight profiles is used. This proves the same test for any collection of rows having just one nonzero profile, including arbitrary source bypasses. Constants on rows have no effect. Zero nonzero profiles are impossible by oddness.

### Exact computation of D

inputs.py verifies the 32 simultaneous permutations from the earlier study preserve all 16 witness masks and the upper and lower halves. In exact.cpp the upper frequency has 2,812 representatives and the lower shift 2,476. The first map is the identity. For each nonempty subset J of the 16 witnesses, let U_J be the union of their masks. The contribution to W(e)/2 is

    (−1)^|J| 2^(32−|U_J|) [e ⊆ U_J].

Add B₀ at zero frequency. This is inclusion-exclusion, since the unspecified coordinates contribute zero unless the character is constant there. Subset sums on the low half evaluate every lower frequency for a fixed upper representative. Square the quotient and perform an unnormalized Hadamard transform on the low half. For every lower shift representative, use the simultaneous permutation carrying a given upper frequency to its representative to retrieve the corresponding transformed entry, and transform the upper half. Orthogonality gives

    sum_e (W(e)/2)^2 (−1)^(e·t) = B₀² − 2³² D(t).

All arithmetic is integer. The squared mass is checked to be 2⁶². D.bin contains 162,267,136 pairs of 32-bit words, with digest large.sha256. The table was regenerated twice with the same digest. direct.cpp evaluates all 2³² assignments independently as 64-lane words, getting weight 2,573,599,545 and confirming eight derivative counts. Exact extrema for nonzero directions are 190,560,111 and 1,208,608,621. There are 40,374 distinct absolute Walsh quotients.

### Dimensions 1 through 15, affine correction

When there is no arbitrary Q, write b₀ for the weight of the destination factor. Then a₀b₀=B₀±W(e)/2, both weights are odd, and k(t)≤min(b₀,2ⁿ−b₀) by counting changed pairs. weights.cpp enumerates all possible weight pairs. We allow either correction separately for each direction, a relaxation.

For k=min(n,3) the destination subspace intersects the space where the top n−k bits of the lower word vanish in dimension at least k. candidates.cpp folds d' to min(d',B₀−d'), indexes all admissible odd multiples, and expands compatible lower representatives under the symmetry group. The minimum of the orbit of any retained lower word also lies in that numeric interval. After expansion it searches for all nonzero points of a k-space. For k=3 this means x,y,x+y,z,x+z,y+z,x+y+z. Zero is excluded from the compatible set so dependent triples cannot pass. See stats for columns n, possible pairs, pairs with a direction, with enough directions, and with a subspace.

Only n=1, a₀=1,956,923,537 and b₀=1 survive (hits). At n=15 all 27,560 weight pairs fail. These are arithmetic tests, with no source gate limit.

### Dimensions 15 through 31, arbitrary bypass

Discard the weight-pair restriction entirely. By (1) test every odd a₀<2^d with a₀ 2^(n−1)≥190,560,111. For a₀=1 remove the source-only term and the global affine correction. The remaining support lies in one source fibre. Such a hyperplane-supported function of odd mass has singular centered second moment, since a nonzero linear form vanishes after centering. The removed terms have degree ≤17 and cannot affect moments through order two. The target has invertible H, excluding a₀=1. The same argument covers a single active row of any shape.

For 2≤d≤17, extend.py reads the 19-space consisting of the upper 16 bits and the lowest three bits. Its intersection with V has dimension at least 19−d. bypass.cpp requires at least 2^(19−d)−1 compatible directions and an independent plane (a three-space if d≤16). Modular inversion is exact since a₀ is odd, the quotient is bounded by 2^(n−1) and every allowed product is below 2³¹. In particular the two possible quotients modulo 2³² are r and 2³¹−r modulo 2³².

For every survivor cap.cpp repeats the test on a different 20-space. Its basis is printed in cap.log and independence is checked by enumerating all nonempty sums. It requires a subspace of dimension min(6,20−d) in the span of the first d+min(6,20−d) basis vectors. To search for a k-space in a set X, choose its smallest nonzero member u. In the quotient by u each remaining pair must have v and v+u in X. Keep v>u with v<v+u. Those canonical representatives have zero in the leading bit of u, so they form a linear section for the quotient. Recurse for k−1. Every case fails. For d=17 the first test retained 30 values of a₀ and the second retained zero. The spaces need no probabilistic assumptions. Each is a necessary intersection test for every V.

### The survivor, with an exact cost reduction

For n=1 the weight and shift tests give |W(e)/2|=190,560,111 and D(t)=190,560,111. exact.log checks all representatives attaining these values. Both masks have weight one. Since the correction must complement D(t), e·t=1, so they coincide. The sign of W forces correction 1+activation_i. The witness symmetries are transitive on the 32 coordinates.

Use centered bits z=1+activation. Put i=24, F₀=F at z_i=0 and F₁=F at z_i=1. Monotonicity gives F₀≤F₁. Set A=1+F₀+F₁. Then

    F = z_i + A (z_i+g),    g=F₀ on A=1, arbitrary on A=0.            (2)

Free source affine changes and a free shear of z_i are absorbed in g. The 31-bit function A has odd weight and degree 31. A 30-gate source producing A must use the final gate in the output. On A=1 one can therefore eliminate that gate from g. Conversely a 30-gate source producing A and an affine readout of its earlier wires agreeing with F₀ on A=1 yields a 31-gate circuit by (2).

**Degree lower bound.** Fix z₀=z₁=0 and z₂₈=1. This kills both events involving coordinate 24, so A=1. The 28 remaining free variables have full degree in the restricted F₀. pivot.py checks this by expanding the OR of the other 14 events in the Boolean ring. The full restricted coefficient is one. Thus every g has degree at least 28.

**Attainment.** degree28.json gives 303 points of the pivotal set A=0. Toggle F₀ there. pivot.py checks each point and verifies zero parity moments of orders 0,1,2 of the corrected function on the 31-cube. Hence all coefficients of degrees 31,30,29 vanish by the triangular relation between moments and omitted-coordinate coefficients. The correction was obtained by solving for face parities on the two possible pivotal branches. The direct checks on the final point list suffice. Minimum degree 28 is exact. The separate nine-face proof in LATE.md strengthens the degree bound to at least 29 ANDs. This does not prove simultaneous attainment within 30.

## Record and verification boundary

On the two functions F and F XOR [activation bits 5..31 are all zero], use the five top ANF layers as record and D(2³¹) as target. The added face indicator has degree 27. All 32 flipped points and their partners were originally accepting. The two targets are 190,560,111 and 190,560,143. The record collides. A single extra bit, bit five of D, decodes them exactly on this two-element domain. native.py compiles the Boolean evaluation on the 64 affected points, replays with expected SHA-256, and verifies the two-state minimum with both native engines. No general computation-cost conclusion follows from the one-bit information repair.

Probe.lean kernel-checks the Boolean crossing, the translated derivative sum with arbitrary source bypass, complement law, recovery implication, Boolean pivot rule and gate-index arithmetic. It does not certify the large enumerations or the architecture reduction end to end. See lean.log. No Lake builds. Run bash run.sh from this folder on the original machine with the frozen parents. It regenerates the 1.30 GB temporary derivative table. The table is omitted from the saved package. See GATES.md for the independent five-layer elimination.
