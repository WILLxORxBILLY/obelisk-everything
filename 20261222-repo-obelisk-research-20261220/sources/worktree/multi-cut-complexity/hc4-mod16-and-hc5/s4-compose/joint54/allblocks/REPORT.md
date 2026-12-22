# What the common lift forces when a rank bound is tight

[Interactive orbit map](Map.html) · [Verification](verification.log) · [General Lean proof](Probe.lean) · [Gate lemmas](Gates.lean) · [New coordinate certificates](new.json) · [Sparse examples](eight.log)

**The block rank question is settled at every positive block size in two finite families.** At equality the kernel itself forces four-cell relations. Using the actual three gate pairs rules out further spaces whose ranks pass every block test. All claims about circuits assume the inherited [normalization](../../joint48/ledger48.json), [rank-five expansion](../../joint83/five/RESULT.md) and [coefficient factorization](../kernelpush/REPORT.md). The scope is all ordered bases of the listed spaces, for all 38 live rank-five IDs, with sharing, fan-out and cancellation allowed. The ten rank-six IDs require a different bank. All 48 IDs remain open over arbitrary embeddings. No unrestricted lower bound follows yet.

## Coverage

A sparse space has four distinct coordinate generators and the XOR of two other coordinates. Its only coordinate axes are its four generators. Thus these spaces are unique and disjoint from the ordinary five-coordinate family.

| Family | Orbits | Spaces | Rank exclusion | Extra exclusion at equality | Still open |
|---|---:|---:|---:|---:|---:|
| Five coordinates | 604 | 201,376 | 31,360 | 4,224 | 165,792 |
| Four coordinates and one XOR | 36,249 | 13,592,880 | 6,025,248 | 405,312 | 7,162,320 |

The 384 automorphisms used are translations and axis permutations of the four-cube, acting on the 32 sign positions as permutations of edges preserving the sixteen incident stars. The sparse enumeration fixes one representative of the four axes first and takes pairs of remaining positions modulo its stabilizer. The total is C(32,4) C(28,2). Indices in the files are zero-based orbit indices within the indicated family. The coordinate result includes 30,784 earlier exclusions. Two additional rank contradictions and thirteen structural contradictions add 4,800. The sparse counts are coverage in this study, with no assumption of novelty versus other studies.

| First successful sparse rank screen in this search | Orbits | Spaces |
|---|---:|---:|
| Three copies | 15,717 | 5,914,848 |
| Four | 209 | 79,488 |
| Five | 10 | 3,648 |
| Six | 72 | 24,960 |
| Eight | 6 | 2,304 |

The first line includes 13,440 spaces with d below four, already excluded by dimension. The chosen witness size need not be minimal. Sparse orbit 4668 uses the span of 0,1,6,25 and 20 XOR 24. With d = 13 its eight-copy matrix has rank 76, exceeding 8(13−4) = 72. Coordinate orbits 488 and 552 attain 33 versus 30 and 36 versus 33 using three copies. All remaining rows after the rank screen have explicit subspaces bounding **every** block size.

## 1. What is forced

All arithmetic is binary. Use parity on the centered target. On a five-dimensional raw projection there are 32 cells. Let S send an affine input x on the 32 original bits to its vector of conditional first sums. Q(x,y) is the vector of conditional sums of the product. Write D for the cubic-or-lower masks f killing S, d for its dimension, K for the x with Sx constant, and A_y for the map from D to the dual of K given by

    (A_y f)(x) = ⟨f,Q(x,y)⟩.

These data use moments of order at most five. The masks of degree ≤4 annihilate just the constants, so the unknown constant in reconstructing S never matters. The constant part of x contributes a multiple of Sy and vanishes after pairing. Product tests use degree ≤3 plus two. A change of basis in the five-space permutes cells and preserves these polynomial spaces. The first-sum reconstruction in banks.py uses all cell moments, but the constant ambiguity drops out upon adjoining 1. The sparse computation sets the missing degree-five mask reading of S to zero. The checks compare against direct cell sums.

Let V be the span of one and the first six operand functions. The 28 columns Y are the four products of V with p,a,b,1. In the inherited rank-five model S=YX for one linear lift X. Let F be the annihilator of Y, with dimension s. Raw affine functions belong to the bank, so F lies in D by degree duality. For x in K subtract the constant-column lift e of Sx from Xx. The result lies in ker Y of dimension s−4. The second-moment expression paired with f in F factors in x through this same difference for every y. The removed term is a multiple of an element of V. Hence all A_y send F into a single subspace U of dimension at most s−4.

For any t by t array M of A_y blocks, M sends F^t into U^t. Rank-nullity gives

    rank M + t(dim F − dim U) ≤ td.

This gives the obstruction at gap four. Conversely any displayed F,U with that inclusion and gap at least four certifies the entire family of rank inequalities. Such spaces alone do not recover the gate bank. The verifier checks inclusion on all 32 basis directions, sufficient by linearity. For every coordinate representative the two witnesses even match exactly. In this finite census the following three quantities agree by the upper bound and a supplied attaining matrix.

* Maximum dim F − dim U over subspaces with all images contained.
* Minimum dim ker M / t over all positive sizes and choices of blocks.
* d minus the supremum of rank M / t over the same choices.

[Optimal witnesses](opt.json) use sizes 3, 4 and 6 on 536, 49 and 19 representatives respectively. The generation uses binary matrices, including multiplication tables as candidate generators. Verification depends only on the supplied binary products. The proof uses no generic large-field rank assumption. The sparse screen only needs a decision at gap four.

## 2. What equality adds

Suppose rank M = t(d−4). For an actual compatible bank, dim(F^t) − dim(U^t) ≥ 4t = dim ker M. The inclusion M(F^t) ⊆ U^t forces equality throughout and

    M⁻¹(U^t) = F^t,      ker M ⊆ F^t.

Thus **each component of every block dependency is a forced annihilator word**. This holds for the actual unknown bank, even if the subspaces used for the upper certificate are different. Let Z be the span of those components in cell coordinates. Only these forced words enter the extra exclusions.

Take a weight-four word in Z. Its four distinct cells have four distinct operand labels, since the triangular prefix recovers the five raw coordinates from the six operands. For each of a,b,p, the selected subset of these four cells where the multiplier is one has even size and XOR-zero operand labels, by orthogonality to the corresponding multiple of V. Two distinct labels cannot XOR to zero. Each multiplier is therefore constant on these four cells. This propagates across intersections. For every connected union C of such words,

    Y restricted to C has column space V restricted to C.

Here the columns from 1 times V give the reverse inclusion. The span B of raw affine readings and S on C must be contained in V on C. Dimension above seven is impossible. Also each of the three pair products belongs to V on C. In the normalized prefix, V plus a and b contains the raw functions and all three products, since a and b represent the two missing product directions. The check in extra_check.py verifies this span and injectivity for each of the 38 rows.

Let L be the words of Z supported within C. Then V restricted to C lies in the orthogonal complement of L there. If dim B + dim L = |C|, V on C equals B. Set v = dim B − 1. In B modulo constants, enumerate all independent pairs whose pointwise product belongs to B. This property is unchanged by adding constants. Let b₀ be the dimension of the joint span of their endpoints. If m of the three actual operand pairs are independent modulo constants, then

    v ≤ 2m + (3−m),        v ≤ b₀ + (3−m),        2v ≤ b₀ + 6.

This last constraint comes from requiring one set of three gates to generate the whole space. It remains meaningful when one pair degenerates on C. The test only uses local equality of the restricted spaces.

| Failure after passing all rank tests | Coordinate spaces | Sparse spaces |
|---|---:|---:|
| More than seven columns | 1,728 | 162,624 |
| v = 6, b₀ = 5 | 1,728 | 237,120 |
| v = 5, b₀ < 4 | 768 | 2,688 |
| v = 4, b₀ = 0 | 0 | 2,880 |

For instance, coordinate orbit 178 has a six-copy rank of 78 at d = 17, exactly the ceiling. Ten independent forced relations supported on a connected set of sixteen cells fix six columns including the constant. No independent pair in the resulting five-dimensional quotient has product staying in the space. Three dependent pairs span at most three directions. This contradiction uses the gate structure after the optimal block inequality has been exhausted. Sparse orbit 10008 needs nine columns on its component. The sparse structural screen used tight three-copy witnesses in 8,478 passing orbits. No completeness for all possible structural deductions is assumed.

## 3. Collision, repair and limitations

For coordinate orbit 124 the cluster needs eight columns, of which six are raw affine. Consider XORs of first readings over cell subsets, recording their constant and five raw parities. The four subset masks 0, 85, 4369, 4420 have zero record and four different first labels. Raw output bits 7 and 24 distinguish these four labels. They repair the entire cluster record as their adjoining columns raise the rank from six to eight. Fewer than two extra binary readings cannot separate four values. [Local compiler replay](local.json) checks this finite example. The bank only has one spare column. The information count alone prices extra readings, without converting bits to gates.

The live comparison here is a family of maps with a common exceptional subspace. A single truth table's translation dimension has the prior linear ceiling recorded in [OPEN.md](/Users/will/Developer/obelisk-v7/OPEN.md#L4233). These results address a finite target at one gate budget. They supply no asymptotic separation. An exploratory further restricted Gram check on selected coordinate clusters found no extra violations [log](clusterQ.log).

## 4. Next reduction

For rank slack h = dim ker M / t greater than four, at least 4t dimensions of ker M still lie in F^t. For every chosen M, a feasible F must admit one subspace of ker M of dimension 4t whose components all lie in that same F. The components from every chosen block may be pooled. Applying the cluster test to all of ker M in this case would be unsound. The remaining task is to force forbidden connected sets even after these choices, or realize a bank that avoids them and satisfies the actual lift. This dimension argument transports to other models with a common image gap. The constants and pair tests rely on the rank-five three-gate reduction.

## Reproduction boundary

Run `bash replay.sh audit` for both family audits, the second calculation on the new coordinate certificates, expected native receipts, and manifest checks. The full option regenerates arrays and checks Lean in sequence. The long generating stages and Lean files were run individually. No Lake builds. Python 3.12 uses bytecode suppression and all new outputs are local. `node mapcheck.js` checks the map's filtering and example values without launching a browser.

* [Probe.lean](Probe.lean) checks the general block dimension bound, tight preimage lemma, recovery implication and auxiliary statements. [Gates.lean](Gates.lean) checks the four-label lemma, propagation, dimension arithmetic and examples.
* [Arithmetic.lean](Arithmetic.lean) checks packed matrix products and forbidden product pairings for the 15 new coordinate orbits. [Sparse.lean](Sparse.lean) checks selected packed products for orbits 4668 and 10008. The Lean logs list the axioms. The choice of matrices, connection to the actual prefix, unpacking, enumeration and orbit coverage are written or executable arguments. The kernel has not certified the whole census or an unrestricted S₄ theorem.
* [Coordinate audit](audit.py) and [sparse audit](audit_sparse.py) use direct parity quadrature, opposite pivots for rank checks and independent block evaluation. [Extra check](extra_check.py) reconstructs the added coordinate cases. Native requests and results are paired as zlib-compressed JSON in [native](native). The expected receipts check selected arithmetic, with no claim of an engine-internal derivation of the theorem.
* The [sparse array](sparse.json) stores the three initial arrays followed by rows (four axes, XOR positions, orbit weight, d, dim K, test index, rank). Index −1 continues in [more](more.json), with either a larger rejecting block or a pair of common subspaces. [Sparse cluster cuts](sparsecuts.json) reference the orbit index and the tight witness. [Coordinate optima](opt.json) store index, axes, weight and (d, dim K, t, rank, gap, lower subspace, image, companion subspace, block directions).
