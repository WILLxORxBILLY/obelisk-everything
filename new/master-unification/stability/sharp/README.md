# Three exact balance regimes and a slow coherent family

[Explicit eleven-call rate](ROBUST.md) · [Native decision and rational controls](build.py) · [E](data/BoundaryE.obl) · [U](data/BoundaryU.obl) · [Permutations](data/routes.json) · [Lean components](Sector.lean) · [IX clean obstruction](../../returning/COHERENT.md)

## 1. What the data force

Keep the IX sixteen-level visible carrier, complete memory cap 16, fixed unitary U after the tag processor, and a rank-one clean success score at least h>15/16. The clean experiment bypasses feedback and supplies the tracial visible carrier independently of the memory. The score is attained or exceeded on some hidden input. It forces hidden dimension 16 by the [VIII rank bound](../../reset/MIXING.md). A performed service call has a uniform fresh visible label, eight labels for each of two tag states σ₀,σ₁. Given its label the tag is independent of the entire incoming memory and spectator. The same quantum channel D acts on memory and tag in both groups, leaving only the memory. Put

    F_j(X) = D(X ⊗ σ_j),            ‖F_j(I)−I‖∞ ≤ ε,   j=0,1,
    f ≤ ‖√σ₀ √σ₁‖₁,               0 ≤ f ≤ 1.

The defect is the operator norm on the **unnormalized** identity. For a tracial input divide it by 16. A residual copy outside the modeled wires is excluded. The visible label i is represented by an orthogonal ray. The update is the sum of U(|i⟩⟨i|⊗F_j(X))U† over labels, divided by 16 and traced over the visible output. No label, timing or postselection data subsequently enter by another route.

**Theorem.** Define

    b = [7+ε+(1−ε)2√(h(1−h))]/8.

The score, lower overlap and balance tolerance force complete forgetting uniformly across this class exactly in these cases.

| Conditional defect | Required inequality |
|---|---|
| 0 ≤ ε < 1/5 | f > b |
| 1/5 ≤ ε < 1/4 | f > max(b, √(2/3+ε)) |
| ε ≥ 1/4 | Impossible even for f=h=1 |

Equality allows a device preserving an old bit forever. Sufficiency holds for arbitrary mixed tags. Necessity is worst case given only the three bounds, attained with pure tags. For fixed operations forgetting gives convergence to a unique stationary replacement, possibly biased. For externally switched operations obeying the same bounds, forgetting means loss of the initial memory on that prescribed sequence. No common limit is promised for switched operations.

The [explicit rate](ROBUST.md) applies throughout these regimes wherever forgetting is forced.

At h=1 the critical root overlap increases from 7/8 to just under 9/10 as ε approaches 1/5. At 1/5 it jumps to √(13/15), and at 1/4 even identical programs no longer suffice. The second boundary comes from transient states, invisible if one searches only complementary projections.

## 2. Start with the surviving distinction

Apply [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) to two putative old populations. The target is whether an old binary distinction remains exact after continuation. A perfect distinction means disjoint output supports. In the support case bank, retain the two input ranks k,l, their output ranks p,q, and the two conditional intermediate ranks r₀,r₁ for the first population and t₀,t₁ for the second. The host strips support incidences to these counts, rejects impossible capacities and repeats on surviving rank pairs. The quantum argument below proves the elimination rules and turns the surviving alternatives into physical channels. The native search in §4 tests the missing incidence bit and its repair. These reductions do not manufacture the instrument from the logical words.

Suppose two states have orthogonal supports after eleven calls. Contractivity of trace distance implies they have orthogonal supports at every previous cut. Denote the current support projections by P,Q and the next ones by P′,Q′. Full rank on each state's own support implies that the output of P has support P′ and likewise for Q. Each positive summand before the visible trace lies within the corresponding visible space tensored with P′ or Q′. This follows by tracing against the complementary projection and using positivity. Consequently the two intermediate conditional images F_j(P), F_j(Q) have orthogonal supports for each j. Taking dimensions before and after the same U gives

    8(r₀+r₁) ≤ 16p,            8(t₀+t₁) ≤ 16q.

**Equality forces output rank eight.** Indeed in the first equality case the direct sum of the conditional range projections across all labels is exactly U†(I⊗P′)U. The preimage of visible success splits into ranks p and 16−p on this sum and its complement. For a hidden clean test vector e, bound the score by picking the p largest of the sixteen numbers a_i=⟨e|proj ran F_j(P)|e⟩ and adding the remaining 1−a_i, then dividing by 16. These are the extreme eigenvalue sums of the two compressions, as in IX §2. The list has just two entries repeated eight times each. Checking the four endpoints of the two variables in [0,1] bounds the numerator by max(p,16−p,16−|p−8|). Thus p=8. The second equality similarly forces q=8. This step needs no equality of the two intermediate ranks.

Let ε<1/4. Every r_j exceeds 4k/5 by the trace k and eigenvalue cap 1+ε. Likewise t_j>4l/5. For 1≤k≤5 the intermediate ranks are at least k, forcing p≥k+1 by the equality test. For k≥6 they are at least five, so p≥6. The same holds for l. Within five steps both inputs have rank at least six and this persists.

Write s=k+l and let T=I−P−Q. For each group j the unused intermediate directions number z=16−r_j−t_j. Their compression of F_j(T) is at least (1−ε) times identity. Its trace is bounded by 16−s. If s≥13 then z≤16−s, since (17−s)·3/4≥16−s and the lower eigenvalue is strictly greater than 3/4. Thus when p+q≤s, both capacity inequalities must be equalities and p=q=8, s=16.

The only lower-rank stall is s=p+q=12, hence k=l=p=q=6. Both sums of conditional ranks must be at most eleven. The trace-four complement requires z≤5 per group. Each r_j,t_j is at least five. The only possibility up to swapping groups is therefore

    (r₀,t₀)=(5,6),         (r₁,t₁)=(6,5).

This requires 5(1−ε)≤4, hence ε≥1/5. Above a bound excluding this stall, s reaches 16 in at most four further steps, then p=q=8 on the tenth step and the eleventh is a transition from complementary eights to complementary eights.

### Why the two overlap inequalities follow

For the rank-six stall each group spends at least 5(1−ε) of the four transient units on the unused five axes. Thus at most 5ε−1 remains on the two active subspaces. On its six-dimensional range the rank-six image has minimum eigenvalue at least (1−ε)−(5ε−1)=2−6ε. Feed P/6 into D, obtaining normalized states of ranks five and six. The latter has mass at least (2−6ε)/6 outside the former's range. Measure membership in that range. Monotonicity of root fidelity first under D and then under this binary measurement gives f≤√(2/3+ε).

For complementary eights the ranks r_j,t_j are at least seven by trace alone, but here F_j(I) is invertible, forcing r_j+t_j=16. The two capacities saturate. We must allow **unequal** ranks across tags, such as seven and nine. In that case the rank-nine image has at least two eigenvalues of weight ≥1−ε outside any rank-seven compression in the trace sense. Measuring membership in the smaller range gives f≤√(1−2(1−ε)/8) ≤ (7+ε)/8. This is below or equal to b.

In the equal-rank case let A₀,A₁ be the range projections of F_j(P) and c the smallest cosine of their principal angles. The clean bound gives 2h−1 ≤ ‖A₀−A₁‖∞=√(1−c²). On its range F_j(P)≥(1−ε)A_j because P+Q=I and the two images are orthogonal. In matched principal frames, any purifications of F_j(P)/8 have the form Σ_a v_ja ⊗ u_ja with squared row norms ‖u_ja‖²≥(1−ε)/8 summing to one. The frames v have diagonal cross matrix of principal cosines. Bounding each inner product by half the sum of the two squared row norms and retaining the loss on the smallest cosine gives

    f ≤ 1−(1−c)(1−ε)/8 ≤ b.

Here the maximum purification overlap equals the root fidelity, and preparing the same input P/8 cannot reduce the initial overlap. These are the [standard purification and transformation facts](../../returning/HANDOFF.md). This proves that eleven-step orthogonality is impossible above both applicable bounds.

**From support to complete forgetting.** A pair of mixed tags can be purified with overlap their root fidelity and compressed to their at-most-two-dimensional span. The processor can embed that span and discard the purifying part. Thus the effective pair of channels belongs to the compact image of processors with qubit programs. Include the closed score, fidelity and defect bounds, compact unitaries, and the finite choices of partition. Maximizing eleven-step trace distance over these data and two input states gives c₁₁<1 in the stated region. This first argument is qualitative. The [quantitative proof](ROBUST.md) bounds c₁₁ by 1−η. Jordan decomposition contracts arbitrary traceless Hermitian inputs by c₁₁ per block. For a fixed repeated channel there is a stationary state by compactness and Cesàro averaging, unique by contraction. For a prescribed sequence compare with the output obtained by starting at a fixed state. To include a spectator, expand a pure input in at most 16 Schmidt rows. The difference from that replacement on each diagonal matrix unit has trace norm at most 2c₁₁^L after L blocks. The same bound on each off-diagonal unit follows by expressing it as two traceless Hermitian parts of trace norm one. The squared sum of Schmidt amplitudes is at most 16. Hence half diamond distance to the stated comparison channel is at most min(1,16c₁₁^L). Convexity and purification remove the pure-input restriction.

## 3. The exact slow mode

Put n=8 and choose 0≤α≤γ≤π/4 with h=cos²α>15/16 and 0≤ε<1/4. Choose two orthogonal sets of n−1 fixed axes and one common two-plane. In that plane take the first lines in groups 0 and 1 to have vectors (cos γ,sin γ) and (sin γ,cos γ), respectively. Use their positive right-angle rotations for the second lines.

Measure the hidden input against a fixed complementary pair of n-spaces P,Q. Conditional on P, consume the tag to prepare the first set of fixed axes, each with mass [1+ε/(n−1)]/n, and the corresponding first line with mass (1−ε)/n. Conditional on Q use the second set and second line with the same weights. Each preparation can be realized by a single channel on the tag. Indeed purify by appending an orthogonal flag for each summand, matching flags in the two groups. Both resulting pairs of purifications have common inner product

    f_γ = [n−1+ε+(1−ε) sin(2γ)]/n.

Two pure programs of overlap f_γ therefore map isometrically to the purifications in either outcome of the hidden measurement. Extend the isometries if necessary and discard the flags. This is one physical CPTP processor on the full input, including superpositions and entangled references. Its conditional identity spectrum is 1+ε/(n−1) on the fixed axes and 1−ε on the plane. No tag discrimination is used.

For the fixed U first rotate the plane by the inverse of its frame at angle α controlled by visible group. Send the first and second fixed-axis sets together with their respective unrotated plane axes to standard sectors P and Q. In the first group send its first plane axis to pass, and in the second group its second plane axis to pass. Use distinct output hidden indices within each of the two sectors, then complete each sector by a permutation. The clean success effect on hidden inputs is the average of the first α-line projector for group 0 and the second α-line projector for group 1. Its largest eigenvalue is exactly cos²α. The actual sector probabilities follow a symmetric two-state chain with off-diagonal probability (1−ε) sin²(γ−α)/n, because only the plane leaks between sectors. The processor measures the sector again each time. The signed population therefore multiplies by

    λ = 1−2(1−ε) sin²(γ−α)/n.

At γ=α the overlap f_γ=b is attained with two disjoint stationary sectors. This defeats any weaker lower bound f≤b. Above the boundary put δ=f_γ−b. The trigonometric difference identity gives the exact law

    1−λ = n δ² / [2(1−ε) cos²(γ+α)].

For fixed h and ε this is quadratic in the excess overlap as δ goes to zero. In a regime where the balanced-sector boundary b is decisive, no uniform contraction exponent can be asymptotically larger in order. For example at h=1, ε=0, f=7/8+δ this construction gives 1−λ asymptotic to 4δ². Measuring the sector shows that two initially disjoint inputs still have trace distance at least λ^k after k calls. Any common replacement is therefore at half diamond error at least λ^k/2 for one of them. Thus for desired error η<1/2 require at least log(1/(2η))/(−log λ) calls when 0<λ<1. The order statement is a lower obstruction on mixing time. It does not assert that the coefficient is globally extremal.

## 4. The extra rank patterns are attainable

**Two six-dimensional protected sectors.** Take ε in [1/5,1/4). Measure input against P,Q,T of ranks 6,6,4. Choose two orthogonal sets of five intermediate axes W and X, one axis y, and a remaining five-space Z. Write c=2−6ε and u=5ε−1. The following are the *unnormalized* outputs on P,Q,T. Divide each by its input rank for the state prepared upon that measurement outcome.

| Input | Tag 0 | Tag 1 |
|---|---|---|
| P | 6/5 on each W | (6−c)/5 on each W, c on y |
| Q | (6−c)/5 on each X, c on y | 6/5 on each X |
| T | 1−ε on each Z, u on y | same |

These positive lists have the required traces. The identity output on y and Z is 1−ε and the remaining entries are within 1±ε. The normalized pairs for P and Q each have root fidelity √((6−c)/6)=√(2/3+ε). Matching flags as in §3 realizes both with one measured-input processor and pure tags of that overlap. For T simply discard the tag and prepare the common state. The outputs have different rank for the two programs. A hidden input already in P or Q never needs to enter T.

The charged terminal bank supplies the two roles at the cut. The [native replay](build.py) reissues IX's signed-chart terminal comparisons and the 256 ordered label and translation pairs in each chart. Read visible group from the high bit of the first address, and use the translation profile as the ordered index of an intermediate axis. The choice to label this auxiliary space by sixteen translation addresses is a supplied coordinate convention. W occupies 0–4, X occupies 5–9 and y has address 10. The least missing distinction in the axis-only bank occurs on y. The reader forces its left-membership question free there and refutes coverage by all three static incidence bits. Adding the returned group bit permits one native change with the y predicate, and otherness constructs both assignments. At fixed y these assignments differ on exactly the group split. They are not affine in the four inputs W,X,y,group, as seen by restricting to y and an unused axis with both group values. This makes one binary distinction and one product minimal for that prescribed incidence menu. There is no claim of minimal cost of an arbitrary physical unitary.

Consume the returned incidence table to build U. Reserve the sixteen input directions |i,15⟩ for visible pass with distinct hidden indices. Each protected sector needs 8·5+8·6=88 slots from the remaining addresses. Each has 15·6=90 available nonpass slots. Inject both lists separately and fill the remaining slots bijectively. The resulting [full permutation](data/routes.json) attains clean score one on hidden axis 15. With the processor active every P input goes to P and every Q input to Q. This proves permanent distinction at the second threshold including its left endpoint. The transient input is needed to pay the missing balance, even if it is never subsequently occupied.

**Two five-dimensional protected sectors.** For ε≥1/4 use identical programs, measure ranks 5,5,6 and prepare the respective uniform states on disjoint sets of 4,4,8 intermediate axes. The conditional identity eigenvalues are 5/4 and 3/4. Reserve axis 15 in the last set for pass as before. The first and second sets each need 16·4=64 slots and each has 15·5=75 nonpass slots. Thus the same construction at f=h=1 prevents forgetting. This also proves a sharp limit on a balance tolerance inferred from *perfect* clean and tag tests.

## 5. Replay, costs and limits

Run `bash replay.sh /absolute/path/to/obelisk-lang` with NumPy and Lean 4.36. The [exact log](checks.log) includes both native banks, 52 judgments repeated twice with both polarities, capacity and unitarity checks of both 256-address permutations, a rank-transition recurrence, rational transient spectra, fifteen exact slow modes and three exact rate budgets. The recurrence overapproximates admissible transitions via integer rank bounds with strict ε<1/5 or ε<1/4. It removes the indicated exceptional loops already analyzed in the proof. [Lean](lean.log) checks fourteen arithmetic components with printed axiom dependencies. The channel and optimality arguments are written proofs.

The rank search is polynomial in d for a fixed number of groups by direct bounded enumeration of integer ranks. It does not perform quantum tomography. One physical step in these examples uses the supplied fresh label, a tag preparation, a two- or three-outcome hidden measurement, a conditional preparation, one joint contact and irreversible discard. Tag states can occupy two dimensions. Environment flags and their isolation are extra obligations. No physical clock or cost of programming an arbitrary U is derived from the native register. In particular the hidden measurement in the countermodels belongs to the allowed adversarial processor, not to a proposed visible calibration. The next question is a usable uniform numerical rate near the two transient boundaries.
