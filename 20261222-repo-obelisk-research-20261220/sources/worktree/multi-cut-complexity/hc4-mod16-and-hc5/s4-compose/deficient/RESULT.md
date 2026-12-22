# What the Walsh data miss, and what the first three AND gates force

For the original 32-input SAT template, no degree-tight circuit can begin with a raw rank-four triple supported on six or fewer coordinates. Of the 199 normalized triple patterns, **116 are impossible even for unrestricted raw embeddings**. The 83 remaining patterns still have free raw directions. The unrestricted 31-AND question remains open.

There is a second result about the proposed invariant itself. Even the **entire** normalized Walsh spectrum modulo 16 together with the top four ANF layers and exact acceptance count leaves **all 35,960 fourth-order parities independently free** in the class of Boolean functions. We exhibit an edit that passes a joint test failed by the original target, keeping all that data. This does not assert a 31-AND realization of any edited target.

## 1. Conventions and previous checks

Use the [original cover](../../s4-top-four/target.json). The bits z are the complements of activation bits. The 16 witness monomials are the stars of the four-cube and the target f is their OR. E denotes a parity sum over accepting inputs. Here E1 = 1 and Ez = 0. The model permits affine inputs and output, arbitrary XOR, cancellation and fan-out, and 31 two-input ANDs. For the full argument through the previous gate see [the prior study](../fifth-joint/REPORT.md). Its eight surviving quartets were already impossible because each contains an impossible pair. In particular an admissible assignment of just the scalar fifth-gate equations would not suffice. [Replay](replayAll.log) includes recovery of missing links in the local copy and the subsequent successful report checks. The inherited replay initially rewrote two checksum logs in the previous folder with byte-identical contents. Both destinations now point here and [all 155 original hashes pass](previous-check.log).

Write the 32 raw bits and 30 formal product bits as t. The last AND must be read for mass to be odd. With s tapped last, the accepting graph on 32+s−1 bits has degree at most 2s. At equality the only top term is the product of all 62 affine operands. Its parity is the determinant of their coefficient matrix, hence these operands are a basis. This argument permits overlapping subcircuits. Normalize constants out of successive operand pairs by propagating the resulting affine corrections to all future uses of their products. Do the same for basis changes within a pair. The raw span of the prefix is unchanged by these triangular operations. The [prior classification](complete.py) enumerates 13,504 labelled keys, using raw relations and the coefficients of earlier products. [normal.json](normal.json) contains 115, 74 and 10 representatives in raw ranks 4, 5, 6. Normalizing the prefix never assumes that a general raw basis change preserves the target.

## 2. A parity witness against 116 entire patterns

Take the first three gates, with raw basis x, products y₁,y₂,Y, and V the span on x-cells of one and their six operand functions. On fixing x, these six values are determined. In the full formal operand chart call the last 56 operands the exterior. Temporarily keep only the last 28 acceptance factors. Each has one distinguished pair product plus an affine tail with fixed exterior coefficients and a V-valued offset. This exterior weight has parity one, even on the cells being tested. Its singleton means are constant by replacing the opposite row of the top determinant. Center the exterior coordinates h by these means.

Moments involving one operand per exterior gate are constant by the same replacement. In degrees two and three, repeats collapse by idempotence and a same-gate product can be replaced by its affine tail plus one on this graph. The offset then multiplies at most a singleton mean. Thus every second and third moment belongs to V.

For raw rank four, the six formal selected rows already span the four raw forms and the first two formal products. Restoring the third consistency factor multiplies by Y+v+αh with v in V. The conditional parity p therefore belongs to Y+V.

For raw rank five, complete the six formal rows by one of the first two product coordinates τ. Fixing its actual value too imposes a second affine indicator. Together the two indicators have the form a+αh and b+βh, with a in τ+V, b in Y+V. Thus p belongs to

    τY + V + τV + YV + span(VV).

For both ranks, find a raw linear form u whose parity pairing over the x-cube is one against the leading term and zero against every correction generator. Then E u = 1, contradicting Ez = 0 without inspecting the suffix. [short.py](short.py) finds these separators. [Probe.lean](Probe.lean) recomputes the Boolean truth words and checks all 116 lists of pairings. [directions.json](directions.json) maps zero-based representative IDs to d, six operand masks, u and the τ choice. Raw bits start at zero and preceding products are bits 6 and 7. The choice of a formal complement and coverage of the classification are checked externally.

| Raw rank | Patterns | Impossible by parity | Remaining | Maximum profile rank among remaining |
|---|---:|---:|---:|---|
| 4 | 115 | 91 | 24 | 12 |
| 5 | 74 | 25 | 49 | 17 on 15 patterns, 18 on 34 |
| 6 | 10 | 0 by this argument | 10 | 22 from the earlier bound |

The profile X is the 26 by 32 matrix of centered moments of a raw coordinate times a monomial choosing at most one centered operand per selected gate. This rank is different from the raw rank d. A useful general bound for a prefix of k gates with raw rank d is

    rank X ≤ 2k + 2k(d−k).

Indeed 2k−d independent combinations of the formal operand rows are pure product directions. For an exterior operand, the first factor of its determinant insertion array is perpendicular to these directions. The insertion arrays consequently live in a space of dimension at most 2k(d−k). The local operands add at most 2k. See the [insertion formula](../fifth-joint/REPORT.md). For k=3, the two deficient cases give 12 and 18 immediately. For the sharper pattern-by-pattern check, [narrow.py](narrow.py) also imposes the local part of each pure product identity and intersects the resulting insertion image with the space of evaluation differences. In the uncentered basis the own-pair coefficient is one plus the mean of the opposite operand. Omitting that one gives an incorrect filter. [caps.json](caps.json) agrees with the independent [rank-five projection](rank4/FIVE.md) on every representative.

The bounds of 12 and 18 cannot be improved uniformly by using the top three layers. See the [rank-four compiled examples](rank4/REPORT.md) and [rank-five control](rank4/full5.json). For the latter a 20-input, 19-AND example has profile rank 18 and full centered pair rank. Center its other input bits, multiply by six independent centered two-bit weight-three factors, and transform the nonsingular alternating pair matrix by congruence. The gate count is 19+6+6 and the profile rank is preserved. The lift in rank five is a written construction.

## 3. Excluding sparse rank-four spaces with the same unknowns

In rank four V is W = span(1,x₁,…,x₄,y₁,y₂). For each projected cell write S for the XOR of z and Q for the sum of zzᵀ on its accepting points. Express z=L+Rh for constant R and W-valued L. Restoring the third factor p+αh and expanding the first three exterior moments gives

    S = pL + M
    Q = p(LLᵀ+C) + LMᵀ + MLᵀ + B

with all entries of M,B,C in W. In particular A=L+M must extend S on the odd cells and M must extend S on the even cells. The extension spaces are affine. Test the following two conditions on a basis of the relations among the W evaluations on each side.

* For each relation m supported where p=0, the sum against m of Qᵢⱼ+AᵢSⱼ+AⱼSᵢ must vanish. The **same** A is required for every relation and every pair. Solve all equations in one binary system.
* For a relation m supported where p=1, the sum against m of Q+SSᵀ must be the Gram matrix of M under b(u,v)=Σmuv. Its rank is at most rank b on W. Take any extension M₀ from the even cells, and write U for the subspace of W vanishing there. On the kernel of the cross pairing of M₀ with U, the difference from the known Gram matrix of M₀ must have rank at most rank of b on U. See the [alternate block-rank proof](audit/law.md).

The tests are necessary. A pass means only that these particular contradictions are absent. The second side uses rank bounds, without claiming to solve every quadratic constraint.

[screens.py](screens.py) and [makew.py](makew.py) independently enumerate the same 2,485 possible spaces W. Modulo affine terms the first product is one of the 35 two-planes in four dimensions. The second uses arbitrary linear combinations of x and that product. A dependent product would be eliminable, contradicting odd mass with 30 gates. Every raw four-space is tested in one chosen basis, with all W allowed. Support means the union of the coordinates used by the space, independent of that basis.

| Support size | Support orbits | Full-support four-spaces per support | Four-spaces covered | Representative space and W pairs sent to odd test | Survive |
|---|---:|---:|---:|---:|---:|
| 4 | 140 | 1 | 35,960 | 0 | 0 |
| 5 | 604 | 26 | 5,235,776 | 292 | 0 |
| 6 | 2,596 | 480 | 434,972,160 | 11,648 | 0 |

The group of 384 signed permutations of the four witness bits acts on the 32 edge labels and preserves the cover. For each support orbit enumerate **all** four-subspaces of that exact support. Multiply space counts by the orbit size, without multiplying tested pairs a second time. [mixed.cpp](mixed.cpp) and [mixed.log](mixed.log) give the bounds-checked first pass. It retains any case with more than three free extension coefficients per column for Python to resolve. [left.py](left.py) and [left.log](left.log) confirm all 11,940 actual incoming cases pass the even test and fail an odd test. [Independent replay](audit/odd.log) recomputed all 1,015 remaining projections by a different method. Pivot order can change which odd inequality fails first. [382 legal controls](audit/controls2.log) passed. The initial coordinate-only enumeration [fibre.log](fibre.log) agrees, including the 5,907 first-stage survivors. A preliminary mixed run was discarded after fixing an out-of-bounds temporary bookkeeping array. Only the corrected sanitized run is used.

## 4. A real fourth-order contradiction and its exact memory cost

Choose x=(z₀,z₁,z₈,z₉), s the XOR of the four, and start with

    y₁=x₀x₂,   y₂=x₁x₃,   Y=(s+y₁)(s+y₂).

Index cells by x₀+2x₁+4x₂+8x₃. The actual projected mass word is 59520 = Y XOR s in packed truth-table notation. Both first-moment extensions exist. On cells 0,4,8,12 the mass and each of S₂₄,S₂₈ vanish separately. Every member of W has zero XOR on those four cells. Yet Q₂₄,₂₈ takes the values 0,1,1,1. The required even equation is impossible for every A. The detector is E[(1+z₀)(1+z₁)z₂₄z₂₈]. It first uses information of degree four. [Probe.lean](Probe.lean) computes the six-variable projection from the original black and white witness masks and checks the four displayed words, the mass identity and the silent local generators. The earlier [two-border test](gatecheck.py) also rejects this prefix.

**Record and domain.** Fix this prefix and the original p,S. Observe also the exact acceptance count, all top four ANF layers and every normalized Walsh coefficient modulo 16. Permit Boolean targets differing by XOR with selected balanced pairs of affine four-dimensional faces defined below. The future operation is any further selection of those same pairs, including undoing a move. The target is whether the simultaneous even equations are consistent after that operation.

The four independent relations on the even cells are the masks 4369, 4626, 4420, 4680. On the 28 exterior coordinates they index 4 times 378 equations. The [binary system](syndrome.json) has coefficient rank zero and augmented rank one. Indeed all choices of the extensions A give the same residual vector. Local coordinates can always use Aᵢ=xᵢ because their Sᵢ=p xᵢ and Qᵢⱼ=xᵢSⱼ. Thus the external tests suffice for the even system. The residual has eleven ones. The four masks are affine two-planes and their dot-product matrix is the reverse identity.

For each relation and exterior pair i,j, take the dual plane in the reversed list and vary the two exterior bits i,j freely. At a fixed offset this is a four-face. In each affected cell its parity and singletons vanish and only Qᵢⱼ and Qⱼᵢ change. The duality flips exactly one of the 1,512 residuals. Choose the offset with all 16 points accepted. Balance it by a second face with four free exterior bits, all points rejected. This second face changes no conditional moments through order two. All 3,024 faces are mutually disjoint. The [compiled choices](replica.json) and [native checks](native-replica.json) certify these finite assertions. The native evaluator uses 63 ANDs to evaluate the defining SAT cover. It is a reference evaluator, not a degree-tight rival.

Thus every one of the 2^1512 residual vectors is attainable in this domain. A future XOR that zeros one vector leaves any different vector nonzero. Every sufficient record must distinguish them, and storing the residual attains **exactly 1,512 additional bits** in the worst case for these futures. The final decision alone needs just one bit without continuations. The kernel proves injectivity for the abstract continuation rule. The link to the target is the construction and executable verification. [minimum.py](minimum.py) also runs the native finite repair and local recovery checker on a single binary loss.

Applying only the eleven necessary moves changes 352 truth-table entries and passes both cell screens, including the odd screen. The change of target is deliberate. This is a counterexample to sufficiency of the old observations for this test, with no circuit-size assumption on the edited function. [Replay](replica.log) and [native evaluation](native-replica.log).

## 5. All 35,960 fourth parities are independently free

Let W_f(t) = Σ_z (−1)^(f(z)+t·z). Changing a constant four-face changes W_f(t)/2 by a signed sum of a character over the face. It is zero or ±16, for every t. Every polynomial of degree below four sums to zero there in GF(2). The top four ANF layers are determined by moments up to degree three, since the coefficient omitting D equals the parity sum of f times the product of (1+zᵢ) over i in D. Complementing all the inputs preserves the claim about agreement. A balanced pair of opposite constant faces also preserves the exact acceptance count.

Here is a separate construction, with no conditional p,S requirement. For each four-set of unit directions a,b,c,d choose a spare unit e such that a,b,c,e are not a witness star. Take an accepting translate with directions a,b,c,d+e and a rejecting translate with directions a,b,c,e. On a four-face, the degree-four differential of a coordinate monomial is the determinant of the four restricted columns. Thus the first face changes exactly the moments abcd and abce. The second changes abce. Together they toggle **only abcd**. Linearity and mutual disjointness allow arbitrary combinations. [free4.py](free4.py) constructs the offsets. [checkfree.py](checkfree.py) independently verifies coverage, signs, disjointness and the individual unit differentials on all 1,150,720 points. [Certificate](free4.json) and [counts](free4.log).

There is also a direct existence argument. A spare e exists since each coordinate belongs to only two witness stars. There is a star disjoint from the five labels, since five edges meet at most ten vertices. Fix its four bits to one for an accepting face, leaving 2^(32−4−4)=2^24 disjoint translates. For the rejecting face, sample the 28 fixed bits. Each vertex needs at least one fixed incident zero. At most eight vertices touch a free edge and no vertex has all four edges free. Each touched condition holds with probability at least 1/2, each untouched condition with probability 15/16. These decreasing events are positively correlated. This follows by induction conditioning on the last bit, since the two conditional means of any two decreasing functions vary in the same direction. A coarse uniform bound is (1/2)^8 (15/16)^8. Taking the rejecting translates first leaves more than 16 times 35,960 choices at each direction before previously used points are excluded. Then take the accepting translates, each with far more choices than the final number of occupied points. At most one translate of the specified direction is blocked per previously used point.

The observation lost exactly 35,960 bits for recovery of all fourth parities on this family, by counting and the identity decoder. There is an exact next digit for these readings. For t expressed in Boolean coordinates,

    W_f(t)/2 = 2^31 [t=0] − Σ_z f(z) ∏ⱼ (1−2tⱼzⱼ).

Take the integer mixed difference at the origin in any four distinct coordinates I. Modulo 32 the result is −16 times the raw fourth parity for I. Consequently the spectrum modulo 32 recovers the whole layer. This proves that mod 16 misses these readings even with exact mass and the top four layers. It does **not** exclude a different proof that no small circuit matches the mod-16 data. Neither a fourth-order reading nor a count of bits required on an unrestricted Boolean family is a charge per AND gate.

## 6. The unrestricted rank-six opening

The [joint comparison](radical/REPORT.md) shows all 566 saved rank-six candidates have a common radical of dimension at least ten, yet all fail simultaneous lifting. Ranks even of all linear combinations and a stacked rank can agree while joint feasibility differs. See the [kernel-checked five-dimensional example](radical/Stricter.lean). The two examples are abstract alternating forms.

For each discrepancy form on the lift space write its blocks as Aᵢ,Bᵢ,Bᵢᵀ,Cᵢ relative to a local correction space K and a complement. The requirement on a single shared graph L is

    Lᵀ Aᵢ L + Lᵀ Bᵢ + Bᵢᵀ L + Cᵢ = 0 for every i.

All 566 cases reduce to a single linear system and fail. More generally [the exact reduction](radical/EXACT.md) gives a simultaneous complement solver with running time 2^O(k²) times a polynomial in the ambient dimension, for k the effective correction dimension. The [solver](radical/solve.py) agreed with exhaustive checks on [675 controls](radical/solve.log). It solves the complement problem, which is only necessary for a circuit. The 566 are saved examples with their directed tables, not the set of all embeddings.

**Next decisive check.** In each of the 83 remaining normalized patterns, require one common raw embedding, one directed table and one correction map for every bilinear test. A consequence of the present work is that a proposed rank-four example must use at least seven original coordinates. For rank six, the useful unknowns are the actual shared lifts constrained by the fourth and higher moments. Filtering again by the dimension of their common radical would retain every saved example. A finite gate improvement on S₄ would still require a separate asymptotic argument to bear on P versus NP.

## Reproduction and proof boundary

All commands run in this directory. The three scripts cover different parts of the work.

* [run.sh](run.sh) replays the previous fixtures. [lanes.sh](lanes.sh) covers the rank controls, audits and simultaneous solver. [pursuit.sh](pursuit.sh) recomputes the new certificates and the sparse census. Executions use Python 3.12, C++20 and the existing shared Lean cache. No Lake builds.
* The [main Lean log](probe.log), [rank-four log](rank4/lean.log), [audit log](audit/lean.log), [joint log](radical/lean.log) and [strictness log](radical/stricter-lean.log) report only the allowed standard axioms. Lean checks the concrete projection arithmetic, Boolean reductions, duality, four-face character product, fourth-difference digit arithmetic, the 116 packed witnesses, finite collisions and the abstract 1,512-bit injectivity argument. It does not prove correctness of every external calculation, the general formal-operand argument, or exhaustive program coverage.
* [certify_replica.py](certify_replica.py) reconstructs all native batches from the offsets and checks SHA-256 on replay. The larger 35,960-pair construction is checked separately in Python. [verify_result.py](verify_result.py) checks the reported counts, receipts and links. The [receipt manifest](result.sha256) identifies the delivered files.
