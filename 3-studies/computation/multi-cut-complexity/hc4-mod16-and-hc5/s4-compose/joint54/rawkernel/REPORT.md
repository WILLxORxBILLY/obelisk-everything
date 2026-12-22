# Arbitrary raw directions and a shared coefficient kernel

[Interactive test map](Map.html) · [Verification log](verification.log) · [Related thread](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7)

**Result.** I eliminated the last raw direction symbolically on six dense ordered bases for each of the 48 IDs. I also derived an intrinsic fifth-order test that rejects 206 of 216 distinct sample five-spaces for every ordered basis and all 38 rank-five IDs. These are finite exclusions. **All 48 remain globally open.** No unrestricted lower bound or 31-gate circuit follows.

The model here is the [normalized ledger](../../joint48/ledger48.json), the [five](../../joint83/five/RESULT.md) and [six](../../joint83/six/RESULT.md) expansions and the [correction retaining all seven columns](../recursive/correction2709/REPORT.md). I assume these reductions from unrestricted DAGs. I allow free linear changes of input, fan-out, sharing and cancellation within those hypotheses. All ranks, parities and dimensions below are over the binary field.

## A basis-independent obstruction through order five

Let E be parity against the centered sign template. Use 33 affine inputs including one. For a raw five-space U let M be the 26-dimensional space of degree at most three functions on U's cells. Define

    J(f) = (E[f z],E[f]),     D = ker(J on M),     K = ker(Jᵀ).
    Q_f = E[f z zᵀ],         Q̂_f(x,t) = Q_f x.

If d = dim D then dim K = 7+d. The following condition uses only the target and U. It requires no choice of gate basis, constants or lift.

> There must be a four-space F inside D such that the vertical stack of Q̂_f on K, over one basis of F, has rank at most d+2.

Proof. The rank-five bank Y consists of the 28 columns (p,a,b,1)V. It contains every raw affine reading, since the earlier products used in the triangular inverse are in the span of V,a,b. The inclusion is also checked on all 38 normalized representatives in profiles_summary.py. Hence its annihilator has dimension at least four and consists of functions of degree at most three. Indeed products of degrees at most one and three sum to zero on five bits, and 6+26=32. Conditional first columns factor through one X from the 33 affine inputs to the 28 coefficients. Extend X on the constant by the p column. Thus every f annihilating Y belongs to D, and ker X lies in K.

Take any (x,t) in ker X. For this affine input all four coefficient blocks vanish and its conditional first column vanishes. The rank-five second-moment identity paired against any f annihilating Y gives zero against every second raw input. To check the constant extension directly, changing the first input by t adds t times the other first column to Q and adds t to L, with the mixed terms cancelling. Also E[f z]=0. So Q̂_f kills ker X for every such f simultaneously. Now dim ker X ≥ 33−28 = 5. Restricting the stack to K leaves rank at most dim K−5. This proves the claim. The argument commutes with every invertible raw basis change. All fifteen nonzero sums are covered by the stack, even though summing their ranks would double count. [Lean dimension proof](Stack.lean)

**Finite check.** Seed 870 gives 36 independent five-tuples at each row weight 2,3,4,6,10,16. Their row spaces are distinct. This is a stress test with a specified distribution. No population estimate is intended.

| Test on a five-space | Rejected at this step |
|---|---:|
| Fewer than four independent cubic relations | 187 |
| Individually low rank words span fewer than four dimensions | 9 |
| Enough words separately, no common stack fits | 10 |
| Left open | 10 |

For example at zero-based index 4, d = 5. Sixteen of 31 nonzero words meet the individual rank cap seven. Every independent quartet breaks the shared cap. The search adds one independent word at a time, merges equal spans and prunes a node as soon as a rank minor exceeds the cap. No Grassmannian of raw embeddings was generated. The full-kernel survivors also pass the truncated condition. Enlarging the input kernel by one dimension can raise the stacked rank by at most one, and the cap grows by the same amount. The ten live sample indices are 3,6,11,13,14,19,22,25,31,32. [Rows](intrinsic.json) · [Fifth-order search](fifth.py) · [Rejected nodes](fifth.json) · [Ranks](fifth.log)

The initial calculation used the full first kernel on all 32 cells, requiring orders through six. It rejected the same 206, with ten single and nine joint failures after the initial 187. [Full calculation](joint.py) · [Order comparison](order.log). The truncated calculation uses only orders through four in J and through five in Q. It does not establish a fourth-order-only rejection for the last 19.

## Eliminate one unrestricted raw vector by linear equations

Fix an arbitrary ordered independent base U of size d−1, where here d is raw rank five or six. For each base cell c compute mass p_c, first vector s_c and matrix B_c of second moments. The final linear form has unknown 32-bit direction x. Its upper sheet has mass s_c·x and first vector B_c x. The lower sheet is the old record plus that upper sheet. For any cell test f with sheets f₀,f₁ put u=f₀ and v=f₀+f₁. Subscripts on moment records denote summation against a test. A bank annihilator must satisfy

    B_v x = s_u,        s_v·x = p_u.

All equations use one x. This handles a dense base even when the full first map on the final cube could be injective on the input directions. The star-union parity calculation in lift.py uses degrees through six or seven for rank five or six respectively. A free subcube of higher dimension contributes zero by the degree bound. audit.py resums the stars before cancellation and tests the selected rank-six equations at zero and all 32 unit directions.

For five bits enumerate a,b and the common p=ab+r with r in V, starting with the required folded mass. Every relation in Y perpendicular yields the equations above. For six bits use the centered triangular labels w. Their constant shifts are known before x is chosen because the new raw linear form has zero mean and enters only in the last slot. For a directed table let W be the span of VV, aᵢV and aᵢaⱼV, and allow the enlarged mass coset abc + span(aᵢV,V,aᵢaⱼ). This covers all offsets. First impose the mass equations. On any eight independent tests inside W perpendicular, the seven coefficients of pV leave a nonzero common kernel word. Such a word must kill J as well. For each of the 255 nonzero sums require J=0 and the six extra p wᵢ readings zero. The mass is already part of J. These are all linear in the same x, since the labels are fixed cell functions. Selecting a different test subspace for each known table is legitimate. The implication holds on every selected subspace. [Lean pressure proof](Probe.lean)

| Ordered base index | Rank-five mass choices tested | Rank-six tables passing folded mass, indexed by ID |
|---|---:|---:|
| 0 | 0 | 0 |
| 1 | 26,112 | 16 |
| 2 | 1,024 | 20 |
| 3 | 512 | 44 |
| 4 | 512 | 0 |
| 5 | 2,048 | 0 |

All 30,208 five-bit choices fail by linear contradiction. Of 245,760 rank-six ID/table checks, 80 pass folded mass. In 77 of those, eight tests suffice. For the other three (106/2462, 106/3006, 107/2462 on base 1), take nine independent tests. Of 1,533 nonzero words, 1,488 give linear contradictions. Each remaining system forces all 27 equations of membership in the old five-space, violating independence. This covers every independent last direction, including every change by an old direction. The counts 25,769,803,680 and 25,769,803,584 per respective ID count ordered completions across the six bases, not distinct raw subspaces. The bases themselves are fixed. [Bases](summary.log) · [Selectors](selected.py) · [Exceptions](exceptions.json) · [Totals](finish.log)

## Universal restrictions on the previous directions

Fold by summing the two sheets. In rank five write V=B+span(h), with B the six invariant generators and h toggling. For each allowed a,b and toggle bit ε set z=ab+εh. Then p=z+r with r in B. Folded columns from (a,b,1)V and zB form a fixed space D₀. Only F(ph) is missing. The full rank is bounded by both dim D₀+1 and dim(D₀+span(F(zh))+B), since F(rh)=r on the base. Parity and the zero singleton means filter ab because every v in V has both those moments zero.

Of 77,824 tagged cases, 58,240 have two independent tests killing D₀ and 17,280 have a test killing even the enlarged space. The other 2,304 permit the cap 16 only with folded mass of weight 7 or 9. Therefore IDs 71–78, 127,129,133,135 and 137–148 force first-record rank at most 15 on the first four directions. A base of rank 16 with folded weight outside {7,9} excludes every five-bit ID. The converse is not asserted.

In rank six consider each of the three nonzero translations on the last operand pair. Folding W+pV costs at most seven extra dimensions beyond folded W. When all three five-dimensional base records have rank 32, all three folded W ranks must be at least 25. Only 864 of the 4,096 directed tables remain in that regime. In any single fold the rank of folded W is at most 27. Without an earlier indicator toggling it is at most 24. With one toggling, choose a toggling affine operand t and an earlier toggling indicator a. Keep the full term

    F(pt) = F(pa) + (a+t)F(p).

Here pa+p is in W by multiplying the true mass expansion by 1+a. Invariant affine operands and a+t descend into F(W) by multiplication by t before folding. Thus the extra rank is bounded by the smaller support size of F(p) and 1+F(p), as well as seven. Full rank forces each weight at least five. A control at table 2407 with affine data 133330132 has mass 0xbf7491a624dc4284 and all three actual folded banks have rank 32. This only witnesses the bank calculation. [Profiles](profiles.log) · [Upper certificates](bounds.py)

## Obelisk comparison and verification boundary

On base 1, ID 106, table 3006, x=0xc6f4a940 is independent and mass-compatible in the enlarged model. One nonzero test among the full eleven directions can agree. The seven coefficient readings on that eleven-space have rank five. Their six-dimensional zero fibre carries 32 distinct target first labels. The minimum repair on that fibre is exactly five binary probes, attained by coordinates 0,1,2,3,7. This follows by counting labels and by the separating probes in the [local compiler receipt](local.json). A repair here separates comparison records. It is not an AND price. For larger templates the linear selector and intersection arguments transport whenever the same type of prefix factorization exists. The numeric ranks, dimensions and case counts depend on this template.

The standalone Lean files check abstract implications and packed arithmetic. Arithmetic.lean checks 23,710 distinct selected XOR contradictions, 1,215 forced dual equations and target base ranks. Bounds.lean checks scalar annihilations and rank-six independent dual witnesses. JointData.lean and FifthData.lean check packed orthogonality and right-inverse products. The translation from gates, enumeration coverage, choice and indexing of matrices, packing and the mathematical link to the stars remain written or executable. This is not an end-to-end Lean theorem about S₄. Native expected receipts cover invertible XOR readings of the supplied target columns and the distinct bit lanes of the contradictions. The engines do not independently derive the enumeration. No build was run.

Run `bash replay.sh` here for prior hashes, controls, a sheet audit and native replay. The `full` option also regenerates arrays in this directory and checks each Lean file in succession. The longer components were executed in stages. The manifest excludes itself. The next unresolved part is to control the intrinsic kernel conditions as the base moves, especially six-spaces with deficient five-dimensional projections. Neither failure on one test nor success on one selected word settles those spaces.
