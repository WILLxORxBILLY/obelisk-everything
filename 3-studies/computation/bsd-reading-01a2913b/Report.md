# Recovering Obelisk wiring from what can be read

[Paper and page guide](Reading.md) · [Interactive reconstruction](explorer.html) · [Lean proof](proof/Probe.lean) · [Checker](verify.sh) · [Previous three investigations](../frontier-01a290db/Report.md)

**Central finding.** The mixed comparison missing from an isolated port is already present among Obelisk’s exchanges. For a three-direction frame, six ordered, distinct-port readings and four exchange readings recover any homogeneous quadratic response on the two-by-two operator. Two of the four comparisons are exactly the exchanges of the original distinctions, up to an overall sign. Each remaining comparison exchanges a different pair in the same triangle. A separate inverse result recovers hidden pairings on the Ising boundary. Both results specify when the inverse exists and show what stays invisible.

[The linked manuscript](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture) studies a different inverse problem. Its Example 13.21 on p. 814 isolates the same determinant ambiguity. The deductions below are independent of its claimed rank theorem, its arithmetic constructions and its companion preprints. They are derived here for the specified Obelisk realizations. No priority claim is made.

## 1 · Start at the ports

Use the [original distinction vectors and exchanges](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean#L53), [exterior bracket](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean) and [ordered operator calculation](../whole-board-01a290db/Ports.md). Fix a frame

    A = isNot = (1,0)       B = is = (0,1)       C = both = (1,1).

An ordered excitation acts by w ↦ p[k,w], where brackets denote determinants. Its bracket with w returns [p,w][k,w]. For the six ordered pairs of distinct frame directions normalize the operator by [k,p], a unit ±1 here. Write

    P_pk w = p[k,w]/[k,p].

This normalization fixes p and kills k. It gives P_pk + P_kp = I. The normalized excitation reading includes the corresponding scale factor. Repeated directions have no such normalization. We do not infer any general link scale from incidence. Compare the [frozen scale counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3842).

**Question.** An unknown homogeneous quadratic polynomial H on matrix entries is evaluated with the same coefficients throughout. Can the current observations recover the law H? Grant values on differences of the displayed operators as the extra experiments. A difference measurement is an additional operation. Subtracting the two separately observed values would give no extra information.

### Why even every rank-one test can fail

The zero law and determinant agree on every rank-one input. Conversely, in row-major coordinates (w,x,y,z), testing the four matrix units kills the four square coefficients of any invisible law. Testing sums of two units sharing one row or column kills four more. Testing the all-ones matrix leaves only a multiple of wz−xy. This argument uses no division and works over a commutative ring. These nine probes have allowed coincident image and kernel. Any additional input with unit determinant recovers the missing coefficient. In the binary square these are precisely the six fermionic labels in the [earlier determinant reading](../whole-board-01a290db/Ports.md).

Page 814 uses half the cross term over the reals. Here we use H(P+S)−H(P)−H(S), with no half. In the actual [CodePair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodePair.lean) model the quadratic form is already specified. If the polar form is fixed in advance, adding a nonzero determinant multiple changes it. The ambiguity applies to inferring an unknown response, not to the definition of the fixed law.

### Six distinct-port readings require four more

Use these rows and this order. Each row gives the input matrix flattened by rows.

| Input | (w,x,y,z) | Binary label |
|---|---|---|
| P_AB | 1,0,0,0 | 1000 |
| P_AC | 1,−1,0,0 | 1100 |
| P_BA | 0,0,0,1 | 0010 |
| P_BC | 0,0,−1,1 | 0011 |
| P_CA | 0,1,0,1 | 0110 |
| P_CB | 1,0,1,0 | 1001 |
| P_BC − P_CA | 0,−1,−1,0 | 0101 |
| P_BA − P_AB | −1,0,0,1 | 1010 |
| P_BA − P_CB | −1,0,−1,1 | 1011 |
| P_BA − P_AC | −1,1,0,1 | 1110 |

**Proof.** On each row evaluate the ten monomials w², wx, wy, wz, x², xy, xz, y², yz, z². The integer matrix of evaluations has determinant −1. [Exact elimination](test/frame.py) produces the inverse. [Frame.roundtrip and Frame.recovery](proof/Probe.lean) check the polynomial identities and use Obelisk’s fibre criterion over any commutative ring. For example the coefficient of wz is the first reading plus the third minus the eighth. The six initial rows are part of a basis, leaving precisely four free coefficients. Four additional scalar tests are necessary over a field for linear evaluations, including adaptive choices along the all-zero branch. Over the binary field the 1,024 laws collapse to 64 records, each with 16 rivals including the truth. Each extra answer gives at most one bit. [Native computation](test/ports.log)

**Why these particular four?** Up to sign the first two mixed rows are X and Z. [Exchange.X, Exchange.Z and Exchange.harmonicReturn](proof/Probe.lean) check their actions using the actual bracket and distinction definitions. Z takes both to neither, the harmonic fourth. In characteristic two those directions coalesce. The two remaining matrices interchange A with C or B with C projectively, respectively. They square to I. Over the integers the X and Z lifts anticommute, giving the existing quarter-turn with square −I before binary reduction. The panel contains a test that leaves the triangle in the original frame.

For the six operators, nine of fifteen pair differences are invertible. Each has determinant −1 and trace zero. The other six differences share image or kernel. Of the 126 ways to pick four invertible differences, exactly 24 give an integral basis. These are precisely the choices with four distinct binary reductions. [Enumeration](test/gen.log)

In the convention M = ((a₁,a₂),(−b₂,b₁)), the four reductions are the identity and three transpositions on the three binary directions. Here is a second derivation. Each P has trace one, hence every difference has trace zero. An invertible binary matrix of trace zero satisfies U²=I. Conversely an involution has trace zero here. The port action (i,k) ↦ (Uk,U⁻¹i) descends to an unordered pair exactly when U² acts trivially, by the [earlier descent proof](../whole-board-01a290db/Ports.md). Thus **the entire invertible difference menu modulo two is exactly the order-forgetting menu**. The other two invertible matrices are three-cycles. One cannot obtain either as a single difference in this normalization.

This recovers coefficients using the six *ordered* original readings. Descent of the four extra turn actions does not license erasing the order of the initial six. Nor does it make four arbitrary fermionic tests sufficient. With the six initial values fixed, seven of fifteen four-subsets of all six invertibles work. The difference construction singles out one of these seven.

## 2 · From observation to wiring on the fusion boundary

The paper compares cuts using their intersections (§9.14, pp. 597–599) and separates dimensions from realized support (pp. 725, 883). Here is a finite inverse problem implementing that distinction.

**Supplied setting.** Take N=2m ≥ 4 ordered Majorana endpoints in fixed vacuum parity. Use [the even-string algebra](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Pairing/Majorana.lean), [the pairing interpretation](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/AdaptiveMajorana.lean) and the [A₃ realization and braid convention](../frontier-01a290db/Report.md). Each Q_j = iγ_jγ_{j+1}. Positive letters act up to scalar by (I−iQ_j)/√2. A supplied adjacency order enables the elementary contacts. No coordinate distance, speed or global clock is used. This is one representation of the boundary. A general Γ need not be an ordered Majorana register.

A signed perfect matching state is a simultaneous eigenstate of disjoint pair bilinears B_ab = iγ_aγ_b, a<b, with compatible total parity. For an interval I define the scalar

    R(I) = Σ_{a<b in I} ⟨B_ab⟩².

Each matched edge contributes one. A nonedge bilinear anticommutes with the matched bilinear at one end, so its expectation is zero. Hence R is the number of complete pairs inside I. R is an exact ensemble statistic. One can estimate each square by multiplying outcomes on two independent identically prepared copies. The interval score is a stipulated aggregate interface. If the individual signed readings are exposed there is a richer interface with different costs. Independent preparations matter.

**Inverse.** Write R(i,j) for an inclusive interval and use zero for empty intervals. Then

    R(i,j) − R(i+1,j) − R(i,j−1) + R(i+1,j−1) = 1_{i paired to j}.

Only the span with both specified ends survives. The cancellation is checked as Frame.pair_cancel. For arbitrary states the right side is instead ⟨B_ij⟩². Under the matching promise, rounding each interval score first is safe for errors strictly below 1/2. Without that promise, nearly integral data need a separate test. For a proposed disjoint matching with measured signed means μ_e, choose the nearest signs. The total weight outside the joint eigenspace is at most Σ_e(1−|μ_e|)/2 by the union bound on the commuting projectors. A bound below one proves consistency with parity and gives a fidelity lower bound to the unique joint state, in the squared-overlap convention.

**A geometry that follows from the reading.** At each gap g let S_g be the set of pairs with just one end on its left. Between gaps g and h with g<h,

    |S_g △ S_h| = (h−g) − 2R(g+1,h).

This is Hamming distance on the resulting sets. Distinct gaps can have the same set. Collapse those zero-distance gaps to obtain a metric. The value counts pairs crossing the selected region, independent of how long a drawn arc appears. This is a derived metric on observable cuts. It does not fix an ambient metric, curvature or bulk.

### Exact price of a fixed panel

For a perfect matching the two sides of a split have the same number of crossing pairs. Thus R(I)−R(Iᶜ)=|I|−m. A wrapped complement can be represented by the nonwrapped side. Empty and singleton sides cost no information. There remain exactly N(N−3)/2 unordered nontrivial interval splits, one per pair of nonadjacent gaps in the cyclic listing. Listing complements uses no additional physical wraparound gate.

Every split is indispensable for a fixed panel that must work on all matchings. For omitted split I=[b,c], denote its exterior neighbors by a and d, so a,b and c,d are consecutive. Compare (a,c),(b,d) against (a,d),(b,c), matching the rest identically. On any tested side with membership bits x, the difference is

    (x_a−x_b)(x_c−x_d).

To be nonzero, both interval boundaries must be exactly the two chosen gaps. Thus all other splits collide. This also proves that one missing split has a one-scalar repair. At N=4 complementary bilinears agree up to a sign in the fixed sector. The counts still refer to the two actual matched edges.

| Endpoints | All matchings | Exact fixed panel | Adaptive worst case |
|---:|---:|---:|---:|
|4|3|2|2 exact|
|6|15|9|5 exact|
|8|105|20|8 exact|
|10|945|35|≤24|
|12|10,395|54|≤32|

The exact small adaptive values come from the [finite decision recursion](test/adapt.py). A current candidate set is feasible at depth k precisely when it is a singleton or some allowed split leaves every nonempty child feasible at depth k−1. The code prunes sets too large for the maximum answer alphabet and merges equal partitions. The larger bounds use binary search on the remaining possible partners of i. R(i,j)−R(i+1,j) answers whether the partner lies at or before j when i is the first unmatched endpoint. Two reads per bisection suffice. The candidate set can be updated by filtering on the current answer. No past log is required.

### What actually happened in the previous handoff

Using the same all-zero initial path, two outputs have R(8,11)=2. After 24 crossings the internal pairs are (8,9),(10,11). After 26 crossings they are (8,11),(9,10). **R(9,10) alone separates these two cases** with values 0 and 1. An identical total is compatible with distinct wiring. [Integer replay](test/bridge.log) · [Inspect any prefix](explorer.html)

The proof recovers the matching. Reversing two compatible signs leaves every squared score fixed. At a known matching exactly m−1 independent binary signs remain, since the product of the m bilinears is fixed up to the permutation orientation. Reading m−1 of them suffices and there are 2^(m−1) possibilities. This explains why a paired receiver can keep its wiring while changing its answer. Physical operations with equal endpoint permutations can differ by signs.

Related work already studies [Majorana pairing dynamics](https://arxiv.org/abs/1911.11169) and [link recovery from partition entropies](https://arxiv.org/abs/2103.08929). The argument here uses a specified quadratic response, gives its own split-by-split lower bound, and checks the two actual Obelisk words. The mixed-difference technique itself is not claimed as new.

## 3 · Which record can serve as the next participant?

For unknown matching states, access to arbitrary signed adjacent braids followed by a single adjacent parity measurement allows any pair observable up to a known sign. Therefore two such states have the same future reading laws iff their signed matchings agree. Sufficiency uses the fact that the commuting signed stabilizers specify a rank-one state in fixed parity. Necessity follows by bringing a differing edge to the observed position.

This class is closed under the supplied operations. A braid permutes the labels and updates signs by conjugation. A sharp parity test on an existing pair is deterministic. Testing across two distinct pairs gives either sign with probability 1/2. The new measured pair and the two leftover ends become paired. The product of the old stabilizers commutes with the measurement and determines the remaining sign once the measured sign and ordering are fixed. All other pairs stay fixed. This gives a Markov update on signed matchings with no reference to how the previous pairing arose. On forgetting signs the update of partners still closes, while the forecast of the signs fails.

### Exact hierarchy for unrestricted states

Allow every density matrix in one fixed vacuum sector, known adjacent braid letters and ideal binary Lüders measurements of adjacent parity. Choices may be conditioned on previous replies. Count only the number k of parity measurements in a branch. Braids can be arbitrarily long. The target is the law of every allowed transcript of at most k replies.

**Theorem.** A complete and necessary linear record consists of all signed Hermitian even-string expectations with

    min(|S|, N−|S|) ≤ 2k,

using one representative per complementary pair of supports and omitting the known identity. This is a statement about the linear span of observable effects. It does not count bits of precision or make a claim about arbitrary encodings of real numbers.

**Upper bound.** Pull the identity back along a fixed branch. A braid permutes signed supports. With Π=(I±B)/2, the map O ↦ ΠOΠ kills an anticommuting monomial. A commuting monomial goes to (O±BO)/2. Multiplication by B toggles exactly two endpoints, so the maximum needed support grows by at most two per reply. Once a branch is fixed its adaptive choices are fixed too. Linear expectation computes every branch probability.

**Lower bound.** Partition a representative of size 2j into j disjoint pairs. Braid them into adjacent positions. Their outcomes commute and the product, up to a known sign, measures the monomial. In fixed parity, equal labels up to phase are exactly complementary or identical supports. Indeed the commutation signs with adjacent bonds give the consecutive differences of the support bits. A nonconstant difference anticommutes with a bond and is traceless. The resulting distinct Hermitian labels are trace-orthogonal. For any missing nonidentity label H the states (I±H)/d, with d=2^(m−1), agree on every other basis coordinate and give opposite H. This also proves necessity against any proposed record identifying these two states. At k=⌊N/4⌋ all even labels are present, giving d²−1 nonconstant real coordinates.

| N | One reply | Two | Three | Four |
|---:|---:|---:|---:|---:|
| 6 | 15, complete | 15 | 15 | 15 |
| 8 | 28 | 63, complete | 63 | 63 |
| 12 | 66 | 561 | 1,023, complete | 1,023 |
| 16 | 120 | 1,940 | 9,948 | 16,383, complete |

**A direct falsification.** On eight endpoints H=Q₁Q₃ is independent of every bilinear. In (I+H)/8 and (I−H)/8 every possible one-reply parity sign is fair. Ask Q₁ and Q₃ together. The answers always agree in the first state and always disagree in the second. The reduced record loses a current correlation. Adding an intrinsic memory of past events would not explain which present observable was omitted. For this pair of rivals a single product expectation resolves the collision.

[All support spans through 16 endpoints](test/future.log) · [Proof by recurrence in code](test/future.py)

### Consequence for a practical Obelisk implementation

Maintain the signed matching when preparation and every admissible update preserve the pairing family. For a larger state space, compile the required observables backwards from the permitted continuations. For finite-dimensional operations this means closing the test span under the adjoints of the enabled instrument branches until no new direction appears. The span has a current value on every state. Equal values give equal predictions, and a basis of the span suffices. A purported smaller linear span that misses an allowed effect fails by taking a small traceless perturbation of the full-rank mixed state orthogonal to the smaller span. Include identity in every span.

The distinction matters for the earlier [four-state feedback experiment](../frontier-01a290db/Cycle.md). Its record is sufficient on the calibrated, known Bell-pair family and specified controls. In a general vacuum register such a record would miss higher-order correlations. The experiment identifies how a relation can generate a further local choice once that guard exists. Neither the arithmetic paper nor these proofs force a first event, the guard, or the full SymTFT data from port incidence.

## 4 · What the linked paper changes

* **Wiring.** Example 13.21 gives a concrete blind direction in the same two-by-two determinant space. The port calculation closes it with explicit differences and checks the converse. The remaining challenge is physical access to a common response on those operator differences.
* **Witnessing.** Definition 1.6 and §9.14 suggest that the right experiment should test joint restriction and overlap. The fixed-panel adversaries show exactly when an arrangement of ports cannot be inferred, even with every other interval observed. Adaptive access is a resource with a calculable price.
* **Persistence.** Example 3.90, Example 10.79 and the support argument in §15 prevent a false inference from separate local successes to one common realization. Here a single signed state has to produce the entire family of records and survive the allowed operations. The eight-endpoint counterexample shows the failure of a smaller description off the pairing family.

The rank conjecture for rational points does not imply any of these finite results. The productive transfer is a proof strategy. Use the same underlying object throughout, expose a mixed degree or intersection by varying the restrictions, produce a separating witness, and then prove that the recovered object supports the next operation.
