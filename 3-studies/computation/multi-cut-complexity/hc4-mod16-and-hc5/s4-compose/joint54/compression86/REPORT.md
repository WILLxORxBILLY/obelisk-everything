# One lift for all fifteen readings

**Coordinate result.** Conditional on the inherited normalized-prefix and conditional-moment reductions, no one of the 48 live patterns can use the span of the first d centered sign coordinates, with d the raw rank of that pattern. The calculation allows every invertible basis inside that span. It uses the exact target, including higher readings for the cell filters. It leaves all 48 IDs open on other subspaces. It proves no unrestricted 32-gate lower bound.

[Interactive calculation](Map.html) · [Locate](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7) · [Corrected seven-column argument](../recursive/correction2709/REPORT.md) · [Prefix ledger](../../joint48/ledger48.json) · [Recursive cost theorem](../recursive/Recursive.lean)

## What is forced by a shared construction

Use binary arithmetic. Let E be target parity, z the centered raw coordinates, and w the six operand readings. Fix the embedded raw d-space and its cell map once. Write p, S and Q for the conditional mass, first vector and second matrix on the cells. Thus S_x is the cell column for the linear raw reading x, and Q_f is the 32 by 32 sum of Q on cells selected by f. The constant belongs to V, the span of one and the six operands. All coefficient choices for the first moments form one linear map X from the 32 raw directions to a coefficient bank, with S = YX. Pairwise products in the next formulas are pointwise.

* In [rank five](../../joint83/five/RESULT.md), Y has the 28 columns (p,a,b,1)V. S = pL + aM + bN + P. Take f perpendicular to Y. The paired term in the second moment depends on the twelve nonconstant coordinates of M,N.
* In [rank six](../../joint83/six/RESULT.md), Y has the 56 columns (p,C₁,C₂,C₃,a₁,a₂,a₃,1)V. Take f perpendicular to W+pV where W = VV + Σ aᵢV + Σ aᵢaⱼV. This kills Y and VV. The bᵢ tⱼ terms die. The paired term depends on the eighteen nonconstant coordinates of the three bᵢ. Keep all seven pV columns. The inherited directed-table calculation gives dim W ≤ 53, so at least four independent tests remain.

For five bits dim Y ≤ 28 also leaves four tests. Both test spaces annihilate raw affine readings. The six-bit space also annihilates raw quadratics. The tests therefore have degree at most three in raw coordinates by complement duality. In each case write C for the paired coefficient map, L for its separate six-row linear-operand companion, A_f(x) = E[f w z_x] with z_x the scalar reading in direction x, and P_f for the matrix of p-weighted operand products against f. Substitution in the inherited second-moment expansions gives

    Q_f = Lᵀ A_f + A_fᵀ L + Lᵀ P_f L + Cᵀ B_f C.

Constant slots disappear because f kills S and the relevant single-factor multiples of V. In rank five B pairs M and N by the operand Gram matrix. In rank six its off-diagonal blocks pair bⱼ and bₖ by the aᵢ-weighted operand Gram, with zero diagonal blocks.

**The simultaneous restriction.** On K = ker(L,C) one has Q_f x = Lᵀ A_f x for every f. The same K has dimension at least 8 in rank six and at least 14 in rank five. The same output space im Lᵀ has dimension at most six. There is no general zero claim on K. In particular aᵢ tᵢ L can survive. [Probe](Probe.lean) checks this implication for arbitrary families once factored.

**Stronger test.** Set D₀ = ker S. On D₀, A_f x = 0. Stack all the Q_f vertically as maps on D₀. Their joint rank cannot exceed

    dim π(ker Y) = number of retained columns + rank(Y_free) − rank(Y),

where π retains the nonconstant L,C slots, and Y_free deletes them. Indeed X maps D₀ into ker Y and the stack factors through πX there. The dimension formula subtracts the kernel of the projection. If Y contains each singleton indicator on the support of (p,S), f vanishes pointwise there, so A_f and P_f vanish. Now retain just C. This last step also works if the annihilators used vanish there for another reason. [Joint.stack](Joint.lean) checks the shared rank implication. The full-domain output image of the individual matrices should not be substituted for the rank of a stack on one restricted domain.

## The original coordinate escape

The four masks in [local86.py](local86.py) have 15 nonzero combinations. Their matrices are supported on six raw indices, 8,12,16,20,24,28. They have a common 26-dimensional kernel. Thus the bare 8-to-6 condition accepts this example. Even the entire 31-dimensional cubic first-reading kernel on this span has stacked rank 22. The sixteen masks give eight distinct matrix labels over a constant first record. The three entries (8,12), (16,20), (24,28) separate the labels. Fewer binary tests cannot. [Local compiler receipt](local.json)

There is also a short exclusion for this particular four-space as a subspace of the required rank-six annihilator. Number combinations by binary masks in the supplied order. Words 11, 9 and 10 are the parallel three-planes with low three raw bits 0, 2 and 4. The eighths with odd p are 1, 6 and 7, so the fourth plane in their affine closure, 6, is odd.

1. On each selected set of eight cells the evaluations of V are self-orthogonal since f kills VV. Thus the affine hull in operand coordinates has dimension at most three, and eight distinct cells fill it. Orthogonality of aᵢ to V there makes aᵢ affine, by self-duality of affine functions on a three-cube. The only quadratic term of aᵢ is its own pair product. Each pair therefore projects to at most a line. All three projections must be lines and the plane is their product. Orthogonality of aᵢaⱼ to V makes every pair product affine too, so the three slopes have rank at most one.
2. The lines have common directions across the three planes. In the triangular inverse map, varying just pair i gives a column supported in pairs i and later, with its own nonzero direction in pair i. Intersect the common raw direction with the flag of vectors whose earlier pairs vanish and project to pair i. This recovers that line direction uniquely.
3. Index the eight products of these parallel lines by three bits y. Choosing a base point on each line makes the raw base point affine in y, because the inverse uses only linear terms and individual pair products. Each direction column depends only on its own yᵢ. Hence the fourth product obtained by XOR of the three labels has the same direction and maps to the fourth raw plane. On every product the slope matrix is a fixed off-diagonal table with independently toggled diagonal entries. The mass parity is its determinant. Indeed p = a₁a₂a₃ + Σ aᵢuᵢ + r with uᵢ,r affine, so only the product of three slopes contributes.
4. [Probe.completions](Probe.lean) checks all 64 off-diagonal tables. An invertible completion with the three other completions in an affine two-plane of rank at most one forces every diagonal bit to vary and just one invertible completion in the entire cube. As all bits vary already among the three low planes, every possible direction column belongs to the same raw direction. All eight planes are parallel in raw coordinates. This predicts one odd plane where the target has three.

The full calculation below does not presume these four masks are forced.

## Exact placement counts

| Rank | IDs | Before the extra first-cell tests | After first moments | Single witness among 15 | Stack required on these 15 | Left |
|---|---:|---:|---:|---:|---:|---:|
| Five | 38 | 4,436 banks before choosing bases | 5,312 placements | 5,312 | 0 | 0 |
| Six | 10 | 474,601,248 bank and mass placements | 3,268,744 placements | 3,258,032 | 10,712 | 0 |

Counts are indexed presentations and can include symmetry copies. The ten rank-six patterns are covered by a common enlargement. The 289 graphs are not a one-to-one classification of the ten IDs.

### Five

[Target](cube.py) sums the sixteen stars over binary parity. On the first five coordinates the support of p is 7,9,15,22,23. It has rank four with sole relation their total XOR. There are nine nonempty first cells and rank nine including p. The bank must therefore contain all nine singleton indicators, since its restriction contains the entire nine-dimensional supported space. For each ID [five.py](five.py) forms the two allowed indicator cosets, enumerates p = ab + D with D in V, and imposes weight five and rank four. Only 3,545 banks cover the five mass points with at least nine singleton columns. Every linear placement onto a given mass support is a permutation of those five points followed by one of sixteen choices outside the hyperplane, hence 1,920 candidates. Testing the other four cells leaves 5,312.

[Filter](filter5.py) selects four independent bank annihilators for each placement. The projection retains slots 7–12 and 14–19 in zero-based order. Of the selected tests 5,290 placements fail on the first word and 22 fail on the XOR of words one and two. [Audit](audit.py) reconstructs the stars without point enumeration, changes pivots and the basis of the support, regenerates placements, recomputes capacity by complementary rank, and agrees on 79,680 ranks. [Witnesses](charts5.json) · [Ranks](ranks.json)

### Six

On the first six coordinates the nine mass cells are 22,27,31,39,41,47,55,59,63. Cells 61 and 62 complete the first support of size eleven and rank eleven including p. Again each of these eleven deltas must belong to Y.

**Bank enumeration.** Pair permutations and independent linear pair changes preserve OR, V and the allowed mass and bank formulas. The [verified transports](../recursive/correction2709/verify.py) take the 4,096 directed tables to 30 representatives. The larger affine space of candidate masses is a₁a₂a₃ plus Σ aᵢV + V + span of the three pair products, allowing all offsets. Every weight-nine word has at most four points in one of two complementary halves. [Mass](mass.py) solves each half restriction including its kernel and filters the full weight. [Independent mass check](masscheck.py) uses other halves and the opposite elimination order. There are 18,149 representative-indexed words. Restoring the eight indicator offsets and solving for all affine uᵢ,r gives 109,384 exact banks. Of these 67,050 satisfy the mass singleton test and have at least eleven singletons.

**Transport.** In centered operand bits the six independent raw readings have an invertible block triangular linear part plus earlier pair products and constants. Pair basis changes turn each product into itself plus linear terms. After inverting the linear part on the output there remains

    F(w) = w + Σ hᵢ w₂ᵢ w₂ᵢ₊₁,      raw(w) = F(w) + Σ_{p(w)=1} F(w).

The second term centers the raw readings because total parity is odd. Each hᵢ has entries only at later pairs for some order. Enumerating all six orders gives 289 distinct graphs. Every graph is triangular in some order and therefore bijective. Arbitrary invertible linear postcomposition remains allowed.

**Mass matching.** A permutation of nine spanning points extends to a unique invertible linear map precisely when it preserves the linear relations. In the displayed mass order the relation space has dimension three. Its unique weight-three set has indices 0,4,8. Its two weight-four sets have indices 1,2,7,8 and 3,5,6,8. Thus index 8 is fixed by incidence, 0 and 4 can swap, the two triples can swap and each can permute independently. This gives 144 transports onto each matching set. In raw coordinates the extra cells are XORs of points (4,5,7) and (0,2,6). [Independent count](count6.py) finds the two four-circuits by low pivots, counts disjoint edges between the triples, and matches [the search](all6.py) on all 289 graphs. Each edge pair has four orientations. Counts after both extra cells agree exactly.

**Shared test.** The projected map retains the eighteen nonconstant b slots. [Review](review6.py) decodes the binary trace, verifies distinct placements within each graph, reconstructs the linear map, checks bank annihilation and recomputes the capacity from complementary columns. Its 22-dimensional domain is ker S. It checks all fifteen individual ranks and, where needed, the stacked rank using a different nullspace basis. No placement needs more than four independent masks. The 10,712 stack exclusions have 3,336 distinct ordered compressed mask and capacity combinations in the saved table. Checking the whole annihilator later finds an individual violation in every one of these cases. Thus the joint test is strictly stronger on those selected panels, with no gain in final coverage here over a full-span search. [Full-span replay](fullspan.py)

**Concrete case.** In [samples.json](samples.json), record 2 has graph zero, table 341, mass 0x22d0000200320000, and capacity four. Its four words give ranks 4,0,4,4,4,4,4,0,4,0,4,4,4,4,4. The shared rank is six. The whole seven-dimensional bank annihilator reaches rank ten. [Witness](Witness.lean) checks packed annihilations, upper and lower witnesses and the individual factorizations.

### Why the matrix arithmetic is small

The only cells outside the first support that contribute to Q are the 17 listed by six.J. In increasing bit order, the active coordinates form five pairs of two-by-two blocks and one pair of singleton blocks. The first sides are (8,11), (9,10), (16,19), (17,18), (25,26), (24), with their partners four higher. Each off-diagonal block is symmetric when aligned with its partner. Thus a stack selects a row subspace in each two-dimensional block and its copy. Projecting ker S onto these 22 coordinates gives the hyperplane normal to 0xffff00. The rank is twice the sum of the one-side dimensions, reduced by one exactly when all first four row spaces contain 11 in binary. [Block calculation](blocks.py) agrees with elimination on all 131,072 combinations of active cells. [Basis certificates](Blocks.lean) check independent row witnesses for the 6,249 nonempty canonical block systems, plus the zero-first basis and original masks. Selection of the arrays is executable.

## Verification boundary and next reduction

The five standalone Lean files have 116 logged axiom checks. Probe and Joint prove linear implications from factorization and finite identities. Arithmetic checks packed dual certificates for the 363 distinct rank-five banks, independent output minors, and selected annihilations. Blocks and Witness check supplied arrays. Packing concatenates independent scalar dot-product tests in separate bits, computes the XOR of bitwise ANDs, and compares the packed result. Native expected-receipt replay checks target columns and the selected table-341 readings and bank using the Boolean operation. The local compiler checks the separate minimum-three-bit label problem. No build was run.

The reduction from unrestricted DAGs to normalized prefix charts, the general moment formulas, the action on raw embeddings, the derivation of the matrices from the star union, rank-six bank capacities beyond the example, enumeration coverage and correspondence to the packed integers remain written arguments and executable checks. There is no single end-to-end Lean theorem excluding every placement. The older recursive theorem supplies the cost semantics. None of these tests assumes an unshared tree.

**Order of information.** The selected cubic Q readings use moments through five. Constructing the exact first-cell records can need order six in rank five and seven in rank six. The coordinate-plane mass argument uses only cubic mass readings once the four words are specified. The full coordinate exclusion should not be cited as a fifth-order-only exclusion.

**Collision and repair.** The original four-word panel passes the common 8-to-6 condition. Preserving the first-moment lift rules out the coordinate charts. The minimum of three extra binary readings refers to distinguishing the eight original panel labels. For the table-341 witness a single additional bank word of rank above four suffices if only individual ranks are used. There is no minimum extra gate count established.

**Transport to other spans.** For an arbitrary raw subspace first compute the exact conditional map S. Do not require singleton support unless rank proves it. Keep the nonconstant L slots as well as C and apply the same projection bound to ker S. The bound and joint test commute with invertible raw changes. For targets with more variables the same linear lemma applies with changed dimensions whenever the corresponding conditional expansion holds. The sparse supports, four-circuit geometry, the number 289 for three pairs, and the target ranks are finite data. The unresolved step is coverage of other five- and six-spaces in the fixed target. Changing the basis within a space cannot move it to a different space of the target.

Run `bash replay.sh` for the independent five-bit enumeration, joint examples, additional span checks, mass and block checks, native replay and prior hashes. `bash replay.sh full` also regenerates the main tables, binary trace, secondary scan and Lean files and checks them one file at a time with the prebuilt cache. The long calculations were executed in stages. The trace uses little-endian 32-bit words, one length per graph followed by triples decoded in inspect6.py and review6.py. Logs in pilot are superseded partial experiments only. The manifest excludes its own hash and replay.log.
