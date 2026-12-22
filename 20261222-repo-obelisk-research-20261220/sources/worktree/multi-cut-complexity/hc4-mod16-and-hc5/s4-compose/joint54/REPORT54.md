# Six more S₄ patterns fail, and the combined record has an exact collision

**151 of 199 normalized first-three-gate patterns are excluded. 38 rank-five and 10 rank-six patterns remain open.** All six new exclusions use moments through order four. Two explicit Boolean rivals to the target pass the entire joint Gram test and recursive trace filtration on specified pattern 105 charts. Neither is a construction of a 31-AND circuit. The unrestricted lower bound of 32 remains open.

[Interactive map](Map54.html) · [199 records](ledger54.json) · [Independent verification](verification.log) · [Completed rivals](complete.json) · [Hashes](receipts.sha256)

## 1. What is forced?

### Scope and accounting

The model allows arbitrary affine XORs, binary ANDs, arbitrary shared wires, unrestricted fan-out, cancellation and an affine output. All coordinates are over F₂ unless stated otherwise. Pattern IDs use [the original numbering](../joint83/normal.json). The six new exclusions cover arbitrary independent raw directions by the inherited marked-orbit reduction. No restriction to coordinate projections, disjoint cones, orthogonal embeddings or tree circuits enters those exclusions.

| Source | Exclusions | Information used |
|---|---:|---|
| [Earlier deficient-direction result](../deficient/RESULT.md) | 116 | Earlier analysis, counted separately |
| [Rank four](../joint83/REPORT83.md) | 24 | Through order four |
| [Earlier rank five](../joint83/FIVE83.md) | 5 | Higher readings used for 29, 56, 60, 65, 69 |
| This calculation | 6 | Through order four for 30, 31, 32, 33, 110, 118 |
| Total | 151 | 48 open |

In complemented activation coordinates z, the target f is the OR of the 16 star monomials of the four-cube. Write E[u] for the parity of the sum of u over accepted z. Thus E[1]=1, E[z]=0, H=E[zzᵀ], T(x,y,z)=E[xyz] using direction names for linear forms, and Q₄ is the fourth moment. Include repeated indices. The mixed difference of the normalized Walsh spectrum W/2 on a set of k coordinates at zero is −(−2)^k times the integer accepting monomial count, up to the constant Walsh correction divisible by 32. Hence through k=4 its parity data are recovered from W/2 mod 32. The converse would need more than parities. The collision below preserves the entire normalized spectrum modulo 32.

For s ANDs introduce the first s−1 output bits as formal variables and multiply the s−1 graph indicators by the output. This has degree at most 2s on 32+s−1 bits. Odd mass forces s≥31 and equality forces the 62 linear operand rows to have determinant one. The top coefficient is that determinant since only the product of all quadratic parts reaches degree 62. Normalizing the first three gates therefore gives raw rank 4, 5 or 6. The chart transfer, exterior moment expansions and completeness of the input list use [the formal operand argument](../joint83/REPORT83.md), [the two-indicator expansion](../joint83/five/RESULT.md) and [the three-indicator expansion](../joint83/six/RESULT.md). These earlier reductions are premises of the computational coverage claim.

### One lift on an affine family

For the five-dimensional prefix let V be the seven cell functions consisting of one and the six operand readings. Use a,b for the local indicators and p for conditional mass. The 28 functions Y=(pV,aV,bV,V) are columns. Take moments against monomials of degree ≤3 on the five raw directions to form the first matrix Y₃. Every raw coordinate needs one coefficient vector hᵢ satisfying

    Y₃ hᵢ = (E[r zᵢ])_{deg r ≤ 3}.

The same lift C with rows hᵢ must satisfy E[λ zzᵀ] = C gλ Cᵀ for every quadratic λ annihilating Y. In gλ each entry u below denotes the seven-by-seven block with entries Σcells λ u VᵢVⱼ.

    p  a  b  1
    a  0  1  0
    b  1  0  0
    1  0  0  0

These are necessary conditions obtained by expanding both restored indicators. They survive any later sharing because all later operands are kept in the same exterior chart. Restricting first readings to degree three enlarges the allowable lifts. The scalar readings of p are used through degree four only.

Choose a linear section J of the first equations and put the homogeneous solutions in columns of K. Every candidate is J+XKᵀ. For a given λ set

    D = E[λ zzᵀ] + JgλJᵀ,     B = JgλK,     N = KᵀgλK.

The enlarged discrepancy is [[D,B],[Bᵀ,N]]. If a correction works, the graph of the corrected rows is totally isotropic. In a basis consisting of that graph and the correction space the upper-left block vanishes. The rank is at most twice the rank of the bottom block row, which is invariant under the column basis change. This proves the requested inequality for every linear combination with the same X. For every decisive certificate N=0. Then the inequality is equivalent to D vanishing on ker Bᵀ × ker Bᵀ, by splitting off rank B hyperbolic pairs. The implementation uses just the necessary implication, also immediate by expanding D=BXᵀ+XBᵀ.

The input signatures fix three normals up to symmetry and six labelings per orbit. The representatives in bit masks are (257,259,131584) and (257,259,131074). [The earlier pencil and quotient reduction](../joint83/FIVE83.md) supplies [the bilinear systems](bilinear.in). One of d,e,d+e is fixed on each remaining affine fibre. All required readings are affine in its parameters t since a repeated Boolean form squares to itself. This holds even for the vector and pair readings with two varying directions. Thus J and B are affine and D is quadratic.

[The search](lowproof.cpp) forms every nonzero mask of the annihilator basis, retaining the whole subspace representing polynomials of degree ≤2. Its dimensions are 4 on 3,968 charts, 5 on 480 and 6 on eight. This includes combinations cancelling higher terms. It orders masks by correction rank and stops at the first contradiction. For a sufficient test it skips nonisotropic corrections and large projections. No rejection is inferred from a skip. Higher-degree tests are unnecessary once a quadratic combination fails.

For one mask take covectors orthogonal to all columns of B at the origin and every unit parameter. This holds everywhere by affinity. On their span the correction is invisible. Eliminate the nonconstant coefficient matrices of the restricted D, folding tᵢ² into tᵢ. A dual functional is a list of raw pairs (u,v) such that the XOR of uᵀDv over the list is identically 1. This contradicts any lift on the entire fibre. Independent [first-equation](first.cpp) and [Gram](verify.cpp) verifiers reconstruct the tests from [the fourth table](e4.in). They use a separate pivot order and rebuild the cell functions. The verifier checks annihilation, isotropy, correction independence and the first equations. For the final polynomial it suffices to have value one at the origin and units and zero mixed second differences. In particular, checking the units alone would be insufficient.

| ID | Charts | Chart × fibre | First inconsistent | Reach Gram | Final Gram certificates |
|---|---:|---:|---:|---:|---:|
| 30 | 640 | 78,272 | 34,272 | 44,000 | 44,000 |
| 31 | 864 | 90,432 | 39,264 | 51,168 | 51,168 |
| 32 | 648 | 65,952 | 17,216 | 48,736 | 53,136 |
| 33 | 1,024 | 114,336 | 49,440 | 64,896 | 64,896 |
| 110 | 640 | 78,272 | 34,272 | 44,000 | 44,000 |
| 118 | 640 | 78,304 | 34,272 | 44,032 | 44,032 |
| Total | 4,456 | 505,568 | 208,736 | 296,832 | 301,232 |

There are 3,092 signature/ID keys and 270,960 underlying fibre rows before chart multiplicities. The dual certificates close 296,624 of the 296,832 Gram branches symbolically. The 208 exceptions concern eight charts of pattern 32, local rows 1569–1576. Each remaining fibre has dimension at most six. The 4,608 resulting points all fail. No dimension-22 fibre was expanded. Of the final certificates 205,672 use one basis mask, 95,536 use two and 24 use four. This is the count for the chosen ordering, without a claim that each mask length is minimal.

[First dual masks](first.dat) · [Gram dual masks](low.dual) · [Residual points](res.out) · [Counts](first.log) · [Verification](verify.log)

### What the recursive trace forces

Keep H fixed at the original second moment. For a symmetric trilinear G define x ∗ᴳ y by H(x ∗ᴳ y,z)=G(x,y,z). Write Lₓ for left multiplication. Set F₀=T, Fᵢ₊₁(x,y,z)=Tr(Lₓ Lᵧ L_z) using Fᵢ for each operator. Each L is H-self-adjoint, so cyclicity and reversal preserve the trace. Under any simultaneous invertible coordinate transport of H and G the products intertwine by nondegeneracy, hence all three operators conjugate. The trace, radical and iterated product spaces therefore transport. This accommodates dense changes of basis.

| Tensor | dim rad F₁ | dim rad F₂ | dim rad F₃ |
|---|---:|---:|---:|
| Actual S₄ | 1 | 23 | 32 |
| T plus alternating determinant on masks 126,189,219 | 1 | 5 | 32 |
| Saved 651 rival | 0 | stopped | stopped |
| Locate seed 4773 rival | 0 | stopped | stopped |

[Reconstruction](recurse.py) uses the 4773 centered generator before congruence and [the stored rival triples](../joint83/witness.json). [Trace arrays](trace.json) and [the log](tr.log) include repeated indices. The two rivals already fail at stage one.

For products ∗ᵢ use Fᵢ. A product of spaces means the span of all products. Direct elimination on the actual arrays gives the following stronger intrinsic structure.

* rad F₁ is the all-ones line. Put U=rad F₂. Then D=U ∗₁ U=U perpendicular under H has dimension 9 and lies in U. W=D ∗₁ U has dimension 5 and W ∗₁ U=W. The ∗₁ annihilators of U,D,W have dimensions 1,14,17. In contrast U ∗₀ U is the whole space.
* A=D ∗₀ D has dimension 16 with D ⊂ A ⊂ U and A=A perpendicular under H. Also A ∗₀ A=A. For the fourth moment, contracting Q₄ with three vectors of A always gives a covector in H A. This follows from the rank-16 span check including H A and all triple contractions in [geom.py](geom.py). Thus Q₄ vanishes on A⁴. Every positive-degree moment through four vanishes there by repetition. This last calculation uses the actual fourth array.

Let B₀ embed the d-dimensional raw direction space. The exact intersection dimension with A is d−rank(Aᵀ H B₀), where columns denote basis vectors. The same preimage must be used in every mass, first and Gram equation. For example a product of one to three forms in A gives a first vector in H A. Two such forms give a pair matrix vanishing on A×A. Where these are lift equations they constrain the images under the same C. The trace itself cannot be evaluated by simply compressing the operators to the first d directions. C is rectangular, and the radical need not pull back as an equality under restriction. No such step was used.

[Geometry](geometry.json) · [Product ranks](geom.log) · [Chart restrictions](flags.log)

### Implications for the 38 plus 10

**Rank five.** If four raw directions land in A, they form a hyperplane h perpendicular in the local coefficient space. Their whole pushforward parity distribution must be the point at zero. Indeed the 16 squarefree monomials span functions on four bits, and every nonconstant one has expectation zero. In cell coordinates this says

    p(t) + p(t+h) = [t=0] + [t=h].

If all five lie in A every nonzero h must work. This allows both δ₀ and δ₀+1 at five bits. We then join the mandatory weight-eight plane tests of each chart to the 25,148 saved target planes using a single linear labeling. Only 12 target normal planes lie in A and 216 project to dimension one modulo A. The 12 intersect pairwise only at zero. All 228 have the type excluding the origin. Each outside normal must represent the same nonzero coset modulo A for a rank-one projection. [The join](fastflag.py) extends labels to every sum after adding each normal and tests injectivity and membership in A. This is necessary. A partial labeling passing the join need not extend to the full target.

| Raw coefficient charts in the 38 patterns | Count |
|---|---:|
| No hyperplane passes even the mass test | 3,466,208 |
| A hyperplane passes mass, every labeling fails | 399,588 |
| Every hyperplane passes mass, every labeling fails | 220 |
| A dimension-four intersection survives these screens | 98,912 |
| Total | 3,964,928 |

Hence **five directions in A are impossible** for every remaining rank-five pattern. For **127, 129, 133, 135** even four are impossible. A chart counted in the first three rows can still have intersection dimension at most three. These rows do not eliminate entire patterns. [Totals](flags.err)

**Rank six.** If all six land in A, the mass word is δ₀ plus an affine function of the raw cell coordinates. The orthogonal complement of degree ≤4 functions on six bits consists exactly of affine functions by multiplication and dimension. In the triangular operand coordinates w, each raw bit is affine in w and the three within-pair products. The origin maps to the operand origin for this purpose. The first pair product has zero expectation, and every monomial selecting at most one operand from each pair has zero expectation in these ten normal forms, checked in [sub6.py](sub6.py) for the 128 possible words. This also checks the centering convention.

In the three-indicator mass equation write aᵢ=w₂ᵢw₂ᵢ₊₁ + ℓᵢ + constant, with both own coefficients one. The other terms beyond a₁a₂a₃ are sums of aᵢ times an affine function and an affine remainder. In the operand ANF the coefficient of a monomial containing one complete pair and one selected bit in each other pair must be one. It equals 1+ab, with a,b the two reciprocal cross coefficients for those selected bits. Thus a directed two-cycle is impossible. For one bit in each pair the coefficient is the permanent over F₂ of the three selected linear columns. Its identity term is one, transpositions vanished, and at most one directed triangle can contribute. It too must vanish. This uses absence of any complete pair in the latter monomial. These coefficients are unaffected by the unknown constants, affine slack and mass remainder.

This leaves **289 of 4,096** tables on each of the ten patterns when the raw image lies inside A. [All codes](allsix.py) independently solve the mass equations allowing constants and confirm exactly the acyclic tables pass. [Raw rank](sub6.log) leaves 224,768 mass parameter choices per pattern at this stage. The table count also follows from one empty graph, 18 single edges, 108 two-edge choices and 162 labeled acyclic orientations of a triangle. These are conditional restrictions. Outside A no acyclicity condition follows from this argument.

## 2. What is supplied, and what collides?

Use the 32-bit target, the specified normal forms, the marked-orbit list, the simultaneous raw labeling and lift requirements, and the observation record consisting of W/2 modulo 32 and the entire recursive trace data. The inputs for the collision are Boolean targets. The predicate to recover is feasibility of the stated first and Gram equations for a fixed chart. Neither circuit realization nor SAT membership for the rivals is assumed.

[The prior coordinate search](../joint83/six/COORDINATE.md) leaves 134 of 6,742 labeled rows after its order-four tests. [six.py](six.py) recovers relaxed witnesses for all 134 and checks every combination of the available quadratic annihilators. Some rows have none. Pattern 105 is a nonvacuous test. In the following orders the last two gates exchange roles.

| Code | Six raw coordinate indices | Quotient ranks mod U,D,W,A | Removed flats | Removed points |
|---|---|---|---:|---:|
| 4030 | 11,3,2,16,5,12 | 4,6,6,4 | 90 of dimension 5 and 46 of dimension 6 | 5,824 |
| 4075 | 11,3,5,12,2,16 | 4,6,6,4 | 85 of dimension 5 and 43 of dimension 6 | 5,472 |

These are two supplied embeddings of the same span, each with a single common lift for all 32 coordinates. Starting at dimension six, multiplication closure has dimensions 6,13,32 for ∗₀, 6,19,32 for ∗₁ and 6,11 for ∗₂. Their intersection with A has dimension two. Their directed tables can therefore have cycles.

**A full completion of the missing readings.** Start with the older five-flat on which z₂+z₃=z₂+z₅+z₁₁+z₁₆=1, z₂₅ free, all other exterior bits one. Removing it changes only the desired exterior first column among the 26 such columns. That single flat passes the available quadratic relation after correction but leaves higher Gram failures for that lift. [survive.py](survive.py) records this intermediate control.

In the six-dimensional chart Y has 56 columns, rank 52 and four-dimensional homogeneous lift kernel. Its annihilator has dimension 12. For each of the six internal raw forms r choose the lift hᵣ of rp satisfying

    gλ hᵣ = Yᵀ(λ r)    for every λ in the annihilator.

Among the sixteen choices for each, exactly one works. This forces every mixed internal/exterior product for the chosen exterior lifts. The diagonal identities also hold. For each distinct exterior pair solve for its remaining discrepancy on the 12 basis masks by a polynomial of degree ≤3 in the six raw coordinates. Existence follows because the orthogonal complement of degree ≤3 is degree ≤2 on six bits, and the quadratic annihilator test already passed. [complete.py](complete.py) solves those systems directly.

For each monomial of degree j in the correction for pair i,k, set the j selected raw coordinates to one, sweep the other 6−j raw coordinates and both exterior bits i,k. Fix the remaining exterior bits to an assignment making the whole flat accepted and disjoint from previously removed points. The saved finite choices witness existence. This changes the one pair profile by that monomial. Every mass, first reading and other pair profile cancels along at least one swept exterior bit. The resulting dimension is 8−j ≥5. The chosen disjoint flats and lifts are explicit in [complete.json](complete.json).

The normalized Walsh change on any one removed flat is a character sum. It is zero by translation pairing or ± the cardinality. As all flats are disjoint and accepted, the changes add over the integers and every one is divisible by 32. Consequently each rival has the **entire** target record modulo 32, the actual H,T,Q₄ and all Fᵢ, including the complete flag. This holds for every frequency. No random-frequency sampling enters the claim.

[fullcheck.py](fullcheck.py) recomputes the original conditional mass, singles and pairs from the star unions, accounts for every removed point, checks the raw permutation and directed table, and recomputes the predicted pairs directly in the cell algebra. All 1,024 residual columns per rival belong to im Y. The same lift works for **every one of 4,095 nonzero combinations**, which is stronger than the rank inequalities. The [log](fullcheck.log) and [Lean column certificates](Lift.lean) cover both rivals.

**Where the actual target fails.** For either order, write

    m = z₅ (1+z₃) (1+(z₁₁+z₁₂)(1+z₁₆)+z₂z₁₆).

The [prior 21 dual masks](../joint83/six/Last.lean) force E[m z₂₅]=0 for these charts independently of the unknown mass constants. On the real target it is 1. The first flat flips it and no pair correction can change it. Thus the combined observation cannot decide full chart feasibility across Boolean targets. The rivals agree with the actual target on the observation, while only the rivals provide the full lifted tables on these particular embeddings. This does not exhibit a matching 31-AND DAG, or pass the actual fifth reading.

## 3. Minimum repair

On the three supplied states consisting of f and the two completed rivals, use as target the bit E[m z₂₅], or equivalently failure of the full first and Gram equations on the respective chart when comparing f with its designated rival. A decoder from the common record alone would have to return both 0 and 1. One additional Boolean observation of that fifth-order polynomial attains the minimum via projection onto the added bit. Even arbitrary processing of the common record cannot substitute for it. On this finite domain the readout also determines the two classes under future observations that only ask this predicate again or its complement. No minimum is asserted for reconstructing all conditional tables or for separating arbitrary circuit functions. The construction leaves open whether other restrictions, derived from circuit realizability, defeat such rivals.

## 4. Next irreducible reduction and general m

For each of the 38 rank-five and ten rank-six labels, quantify over all injective raw maps, directed tables allowed by the chart, mass parameters and one common exterior lift. Impose the actual higher first and pair readings, with raw products and all sums transported by that same map. An obstruction for every such choice would suffice. The specific next test is to transport the fifth-order dual used at 105 across candidate raw maps and impose its values simultaneously with pair corrections. Its nonconstant dependence on the embedding is essential. A single surviving relaxed lift need not extend to the remaining 28 gates. The collisions demonstrate exactly why more trace iterations of the same cubic cannot supply the missing observation.

**Nonsingularity for all m≥4.** For the complete template with eight signs per variable triple, a witness selects one sign per triple. The target in complemented coordinates is the OR of all witness monomials. Modulo two, E of a monomial on a set of signs counts nonempty witness subsets whose union covers every sign outside that set. This follows by expanding the OR and summing over all Boolean inputs. Translation of witness assignments permutes signs. The parity of any invariant finite set under a group of order a power of two is the parity of its common fixed points.

For no omitted signs, translation on all variables is transitive and only the full witness set contributes, giving odd mass. For one or two omissions in a triple I use translations outside I. A fixed subset is a union of whole assignment fibres over I. Its missing I-patterns must be among the omitted signs. Missing one pattern still covers every other triple. Missing two patterns uncovers another sign exactly when they differ in one coordinate. In that case take the two agreeing coordinates and one outside I. Conversely an uncovered projection on another triple requires missing a full fibre over at most two common coordinates, hence with at most two missing patterns they must be adjacent. Thus singleton parity is zero. A same-triple off-diagonal entry of H is one precisely for adjacent patterns, since three of four choices survive there. The diagonal block has row sum 3, odd. For different triples I,J translation in J outside I pairs the J columns in any fixed I row. Their sum is zero.

The common fixed space is precisely vectors constant within each triple. H acts as the identity there. Its kernel is invariant. Any nonzero invariant kernel under commuting involutions in characteristic two contains a nonzero common fixed vector. Process generators in order, keeping a fixed vector when possible and otherwise replacing x by x+gx, nonzero and still fixed by previous generators. This contradicts the identity on the fixed space. Hence H is nonsingular for every m≥4.

The trace recursion therefore exists and transports through every invertible linear coordinate change for this whole family. The Gram argument is dimension-independent whenever the chart gives the stated shared first lift and bilinear equations. The particular radical dimensions, the 16-space, finite chart list, explicit flats and numerical lower bound do not follow for general m from this argument.

## Verification boundary and replay

The [catalogue queries](queries.log), [suite list](suite.log), [schema](schema.log), [force](force.json) and [group curvature](group-curvature.json) document the Obelisk inputs and auxiliary checks. The local suite supplies diagnostics. The decisive finite computation uses the native Boolean engine, custom F₂ elimination and Lean separately. Prior stored [native fixtures](fixtures.log) and the two example receipts were replayed. [Controls](controls.log), [radical cases](ctrl2.log), [rank five](ctrl3.log) and [rank six](ctrl4.log) retain prior rival results.

There are 287 [native request/receipt pairs](native). The 128 star requests cover all 65,536 witness subsets. Python reduces the native union masks to 34,953 odd masks, 1,409 of order ≤4. [audit.py](audit.py) compares all 1,048,576 fourth tensor entries with the prior array. The 136 trace requests XOR the supplied diagonal contributions for 528 pairs and 32 third arguments at eight stages. Matrix products and rank extraction are external. The 23 further requests check acceptance of all 11,296 removed points counted across the two constructions. Each stored request embeds the expected SHA-256 and replay compares the complete response. The [independent calculation log](verification.log) records byte comparisons.

| Standalone Lean file | Kernel checks | Axiom log |
|---|---|---|
| [Probe](Probe.lean) | Obelisk recovery and crossing, common correction, Boolean affine products, quadratic block cancellation, trace and radical transfer, examples | [log](lean.log) |
| [First](First.lean) | 109 packed comparisons covering 208,736 first inconsistencies | [log](firstlean.log) |
| [Packed](Packed.lean) | 415 packed comparisons covering 2,599,648 origin/unit disagreements and 10,952,896 mixed equalities | [log](packed.log) |
| [Ranks](Ranks.lean) | 256 dependence and pivot identities on supplied trace arrays | [log](ranklean.log) |
| [General](General.lean) | Fixed-vector induction, conditional injectivity, row parity, conjugacy and examples | [log](general.log) |
| [Cycles](Cycles.lean) | Cycle implications and 64 table counts with total | [log](cycles.log) |
| [Flat](Flat.lean) | Character sums, annihilator transfer and exact binary recovery obstruction with examples | [log](flat.log) |
| [Lift](Lift.lean) | Packed first and pair column identities for the two completions | [log](lift.log) |

The kernel checks the listed identities on the supplied data. The circuit-to-chart reduction, orbit coverage, table construction, dual extraction, flat enumeration, mapping of packed bits to indices and general witness-subset argument rely on written deductions and executable checks. **There is no end-to-end Lean proof of the 151 exclusions.** The scripts use the shared read-only cache, standard axioms only and no Lake builds.

Run from this folder with the neighboring frozen inputs in place. Each command writes only here. The first two commands use the native receipts and rebuild the marked-fibre calculation with C++ sanitizers. The third regenerates the two completions, flags, code sweep and map. The fourth runs one Lean file at a time, comparing all eight logs. The last command checks the original manifest. Temporary scratch output is outside the manifest.

    bash redo.sh native
    bash redo.sh calc
    bash morechecks.sh
    bash check54.sh
    shasum -a 256 -c receipts.sha256

[Before](before.log) and [after](after.log) cover the prior manifests including all 246 joint83 hashes. The map was exercised on all 199 detail records and the open/rank filters with a mock DOM. Browser rendering was not separately inspected.
