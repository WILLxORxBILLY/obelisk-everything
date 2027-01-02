# The critical exponent is two in every mixing regime

[Threshold and capacities](sharp/README.md) · [Explicit full-range bound](sharp/ROBUST.md) · [Efficient small-defect rate](RATE.md) · [Native seam and controls](power.py) · [Lean components](Power.lean)

Fix the [sixteen-level, two-group contract](sharp/README.md#1-what-the-data-force), including a common processor within each call, 15/16<h≤1 and 0≤ε<1/4. Put m=1−ε, c=2√(h(1−h)), b=1−m(1−c)/8. Write B=b below ε=1/5 and B=max(b,√(2/3+ε)) otherwise. The bounds h,ε stay fixed, and f=B+δ≤1 with δ>0 is a lower bound on root fidelity. All claims allow arbitrary mixed tags and arbitrary prescribed switching within the bounds.

**Theorem.** There is a constant K(h,ε)>0 such that every twelve consecutive calls contract trace distance by a factor at most **1−Kδ²**. In particular half diamond distance to the corresponding replacement is at most

    min{1, 16 exp(−Kδ² ⌊N/12⌋)}.

Conversely at all sufficiently small δ>0 a fixed device satisfying the bounds has a surviving binary mode of factor 1−Θ(δ²) per call. Hence for fixed target error in (0,1/2) the worst necessary number of calls is Θ(δ⁻²). This includes the crossing of the two thresholds and ε=1/5 itself. No uniformity as h decreases to 15/16 or ε varies is asserted.

The proof determines the power without an effective value for K. For actual counts use [the weighted recursion](RATE.md) where applicable and [the eleven-call rate](sharp/ROBUST.md) elsewhere. Twelve is a sufficient block length. No minimality of block length is asserted.

## 1. Perturb exactly the free native row

The [issued incidence program](sharp/data/BoundaryE.obl) distinguishes two disjoint old populations P,Q and a transient complement T. The only active axis free under the returned group is y=10. The [new probe](data/FlipE.obl) asks which active addresses change destination when only that comparison is reversed. Otherness of the two left questions returns exactly the seam y. The same computation in U has the same answer. Reassigning mass between fixed addresses cannot introduce this bidirectional group-dependent error. We move weight from the fixed axes to **that** row and read both transition probabilities through the [actual 256-entry permutation](sharp/data/routes.json).

For B=b use the [two-plane construction](sharp/README.md#3-the-exact-slow-mode), which has gap asymptotic to 4δ²/[m(2h−1)²]. When ε≥1/5 and B=√(2/3+ε) take the [6,6,4 model](sharp/README.md#4-the-extra-rank-patterns-are-attainable) and write z=2−6ε, u=5ε−1. For small a≥0 subtract a/5 from each entry on W in the P,0 output and on X in the Q,1 output, adding a to y in those same outputs. Explicit unnormalized table, with each entry applying to every axis of the named set,

| Input | W (5) | X (5) | y (1) | Z (5) |
|---|---:|---:|---:|---:|
| P,0 | (6−a)/5 | 0 | a | 0 |
| P,1 | (6−z)/5 | 0 | z | 0 |
| Q,0 | 0 | (6−z)/5 | z | 0 |
| Q,1 | 0 | (6−a)/5 | a | 0 |
| T,either | 0 | 0 | u | 1−ε |

The identity weight on y becomes m+a, within tolerance for a≤2ε. The other entries of the identity output remain within tolerance for 0≤a≤min(z,2ε). As before, common purification flags realize both preparations from a single pair of pure tags. Their overlap is

    f(a) = [√((6−a)(6−z))+√(az)]/6 = cos(θ−φ),
    sin² θ=z/6,    sin² φ=a/6,    B=cos θ.

Choose φ=θ−arccos(B+δ). The clean score remains one. The bit flips with probability a/12 in either direction, including the factor 1/2 for the vulnerable group. No mass visits T from P or Q. Thus λ=1−a/6 and

    (1−λ)/δ² = cos²(φ/2) / sin²(θ−φ/2) → 6/z.

At a=0 this is the exact obstruction. At positive a, initial states supported on the opposite sectors remain at distance at least λᴺ after N calls. No replacement can have error below λᴺ/2 for both. This prices an obstruction within the allowed common-processor model, without demanding that an unknown device implement the extremizer.

## 2. What a perfectly transmitted bit forces at threshold

The difficult direction is uniform over all processors. A near-perfect bit can pass through levels carrying arbitrarily small mass. Rounding every eigenvalue afresh loses the critical power. We instead use a forward pair of states and a backward binary effect, and locate a step at which the two descriptions agree on **both** sides.

Consider a perfect limit trajectory of twelve calls at lower bound B. Let ρᵢ,σᵢ be the states at cut i, and Mᵢ the final distinguishing effect pulled back to i, so tr Mᵢρᵢ=1 and tr Mᵢσᵢ=0. Denote its one and zero eigenspaces by Hᵢ,Lᵢ. These contain the respective forward supports. Every state on either backward space goes into the corresponding next backward space, by positivity and the adjoint identity. Thus the [integer support inequalities](sharp/README.md#2-start-with-the-surviving-distinction) apply both to the actual forward supports and to the backward spaces. For the latter one may also propagate their full-rank mixtures forward, whose supports remain inside those spaces.

**Saturation lemma.** In a perfect transition from complementary eights to complementary eights at f≥B, every input state in either of these sectors reaches full rank eight on its destination.

Indeed both capacity inequalities saturate. The possible unequal conditional ranks seven and nine would give f≤√(1−2m/8)<1−m/8≤b. Hence all conditional ranks are eight. For the first sector let A₀,A₁ denote its two intermediate range projections. The other ranges are their complements. The principal-angle proof gives smallest cosine s≤c and f≤1−m(1−s)/8≤b≤B. All inequalities are therefore equalities. In particular s=c<1, and there is only one principal cosine below one, since any second loss would incur at least m times that loss in the unnormalized purification bound.

For any unit input vector in the first sector, let x₀,x₁ be the probabilities of the respective distinguished principal lines in its two intermediate outputs. Their root fidelity is at least b. Expanding purifications in the matched frames and using twice the product ≤ sum of squares gives

    b ≤ fidelity ≤ 1−(1−c)(x₀+x₁)/2.

Thus (x₀+x₁)/2≤m/8 on every vector. Its average over any sector basis is at least m/8, since Fⱼ(I)≥mI and the other sector occupies only the complementary range. Equality holds on every vector by completing it to a basis. Equality of the row bounds gives x₀=x₁=m/8 if c>0. Even at c=0 the other seven matched rows have equal norms term by term, so normalization gives the same conclusion. The identical reasoning applies to the complementary sector.

Let e be the pure clean test vector. The two readings of Aⱼ on e differ by 2h−1=√(1−c²), saturating the operator norm. After exchanging groups if needed, the first is larger. Thus e lies in the distinguished principal plane. Its normalized projection onto the first group's first sector is exactly that group's distinguished line. The visible pass pulled back inside the sector has rank eight and attains the maximum on the incident clean projection. The eight large eigenvalues are strictly above the eight small ones. Hence the pass subspace there consists precisely of the eight label copies of this line in the first group. In the complementary sector the roles reverse. Under U those eight vectors map to the pass ray tensored with an orthonormal basis of the destination sector. The visible pass block alone therefore contributes (m/8)/16 times its identity to the hidden output of **every** input state there. The other visible blocks are positive. This proves the lemma, including for mixed inputs by convexity.

**Matching step.** By time 5 both forward ranks are at least six. If dim H₆+dim L₆=12, then both pairs of ranks at times 5 and 6 equal (6,6). A larger sum at time 5 could not fall to twelve. So on both sides of step 5→6 the forward supports equal the backward spaces. Otherwise start full-rank mixtures on H₆,L₆ with total rank at least thirteen. Until sixteen their total grows by at least one each step. At total sixteen the next pair must be (8,8). Thus by time 10 the propagated pair occupies complementary eights, which are also the entire backward spaces. The saturation lemma on 10→11 forces the actual forward ranks to be (8,8) at 11, even if they had been smaller all along. The same holds at 12. Step 11→12 matches on both sides. This argument covers a tied boundary without assuming that the two obstructions cannot coexist.

## 3. Recover a linear leakage budget

Suppose the uniform conclusion false. Take twelve-call trajectories with final trace distance 1−E and E/δ²→0. Use a maximizing final binary effect for each. Pass to a convergent subsequence of states, channels, unitaries, partitions and effects. This uses only finite-dimensional compactness, since [purifying and compressing the pair](sharp/README.md#2-start-with-the-surviving-distinction) realizes both processors from a common qubit program port in each call. The limiting lower bound must be B by the strict eleven-call theorem, so δ→0. The limit is a perfect trajectory as above.

Fix its matching step. On both sides take P,Q to be the spectral projections of the **prelimit** backward effect for the clusters tending to one and zero. Use primes for the output side. These are orthogonal, have the exact matched ranks eventually, and converge to the corresponding limiting spaces. Outside each cluster the relevant error operator I−M or M has a strictly positive lower bound along the subsequence. Each of the two test errors is at most E at every cut. Hence

    tr[(I−P)ρ], tr[(I−Q)σ], tr[(I−P′)ρ′], tr[(I−Q′)σ′] = O(E).

By matching and convergence, PρP≥c₀P and QσQ≥c₀Q for some fixed c₀>0. For G=Ψ*(I−P′) we have 0≤G≤I and

    c₀ tr(GP) ≤ ‖√G P√ρ‖₂²
               ≤ 2 tr(Gρ) + 2 tr[(I−P)ρ] = O(E).

Here the 2-norm is Hilbert–Schmidt. Apply the same split to Q. Thus the two *projection* leakages are O(E), even with off-diagonal coherences of size √E. The constants need only be finite on this one subsequence.

## 4. Recover the overlap to order √E

For each conditional image Fⱼ(P), Fⱼ(Q), retain as many top eigenvectors as its **limit rank**, with range projections Aⱼ,Cⱼ. All retained eigenvalues are bounded below along the subsequence. Let L and J be the respective repeated sums across the labels, and K=U†(I⊗P′)U, V=U†(I⊗Q′)U. From the leakage budget,

    tr[(I−K)L], tr[(I−V)J] = O(E),      ‖Aⱼ Cⱼ‖∞ = O(√E).

The latter follows by inserting the orthogonal K,V as in the [finite-resolution proof](sharp/ROBUST.md). Every discarded eigenvalue is O(E). For complementary eights the capacity is already full. For sixes the retained sum of the two conditional ranks of each population is eleven, one short of twelve. If the first omitted eigenvalue divided by E were unbounded, pass to a subsequence where this ratio diverges and the corresponding eigenline converges, then add that eigenline for its group. Its limit need not belong to the range of the limiting image. The capacity test only needs repeated group projections. Its eight label copies have total leakage o(1). In the full case this overfills the output. In the six case it saturates capacity in the limit with repeated group blocks, forcing output rank eight by the clean score test. Both are impossible. This also covers different eigenbases in different calls.

For matched sixes, the first population has conditional ranks five and six in some order. On the rank-six range its image is at least (2−6ε−O(E)) times identity. Indeed the five unused dimensions in that group need at least 5(m−O(E)) of the transient trace four. The other population contributes only O(E) on the chosen range by the squared cross norm and omitted tails. A binary test on the other group's rank-five projection now has miss O(E) for its own normalized image and hit at most 1−(2−6ε)/6+O(E) on the rank-six image. Root fidelity monotonicity gives f≤√(2/3+ε)+O(√E).

For matched eights the ranges have rank eight in both groups by the saturation lemma. The retained eigenvalues are at least m−O(E) by the same cross-norm argument with no transient input. Also ‖K−L‖₂²=O(E) by equal ranks. Apply the [clean projection triangle inequality](RATE.md#31-transfer-the-miss-count) to get √e(L)≤√(1−h)+O(√E). Thus the smallest principal cosine is at most c+O(√E), **also at h=1**. Projecting purifications of the normalized images onto the retained ranges changes their overlap by O(√E). Charging the smallest cosine to its retained row gives f≤b+O(√E).

In either case δ≤O(√E), impossible along the chosen subsequence. This proves existence of a positive uniform K for twelve-call contraction, hence the asserted complete estimate by [Jordan decomposition and the spectator expansion](sharp/README.md#2-start-with-the-surviving-distinction). The contradiction is quantitative in the margin power but leaves K implicit. The argument requires neither a common eigenbasis across calls nor a common stationary state for different calls.
