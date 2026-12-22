# S₄ · What one outside direction forces

[Explore 199 patterns](Map.html) · [Ledger](ledger.json) · [Prior reduction](../../joint48/REPORT48.md) · [Replay](verification.log) · [Manifest](receipts.sha256)

**Conditional on the inherited circuit-to-prefix reduction, every remaining rank-six pattern with exactly one independent direction outside A needs a nonlinear change to its delta mass in operand coordinates.** This covers all ten patterns. At rank five, 8,180 of 10,182 coefficient charts still allow quotient dimension one. This study leaves 48 normalized patterns open. It does not establish an unrestricted gate separation.

## What is forced?

Use the complemented activation convention and centered directions of the [previous study](../../joint48/REPORT48.md). E sums over accepted S₄ inputs with parity in F₂. H, T, Q and F₅ are second through fifth moments, **including repeated slots**. The injective raw embedding B and the exterior lift X are each fixed throughout any proposed solution. The inputs are arbitrary linear forms. The argument assumes the earlier formal determinant, normalization and [two-factor](../../joint83/five/RESULT.md) and [three-factor](../../joint83/six/RESULT.md) moment deductions. It allows reuse of later wires, fan-out and cancellation under those deductions.

With H fixed, iterating the trace of three multiplication operators gives radical dimensions 1, 23, 32. The prior calculation identifies A as the span of products under the original multiplication of the nine-space obtained by multiplying the 23-space with itself under the first iterate. Equivalently A is spanned by the sixteen antipodal pairs of coordinates. The [native replays](controls.log) include the trace and all squarefree readings through order five. Antipodal invariance and odd mass give E[f(A)] = f(0).

A one-dimensional projection of B modulo A is a nonzero local vector h. The embedded direction B(u) belongs to A exactly when u·h=0. All outside directions in B have the **same** nonzero coset. Summing the masses of cells t and t+h yields the corresponding sum for delta at zero. Every moment equation uses this same h. Under an invertible change of coordinates transport A as well as the moments and the embedding. The tests use the original star coordinates as a computational basis.

### A sharp rank threshold independent of the gate pattern

For a product of two distinct nonzero linear forms x,y define the matrix D(x,y)=E[xy zzᵀ]. Suppose E[xy z]=0. Then

> If x and y have the same nonzero image modulo A, rank D(x,y) is at least 12.

Here is the finite reduction. Put a=x+y in A, b=y. The identity b²=b gives
       
    (H + T(a)) b = 0
    D(x,y) = T(b) + Q(a,b).

The [full computation](same.cpp) runs through 65,535 nonzero a and the kernel of that matrix for b outside A. Of 3,356,304 ordered choices the minimum 12 occurs 384 times. A witness is x=3394755, y=3394560 with a=195. [Rows](minimum.json) · [Lean pivots](Minor.lean) · [Spectrum](same.log). The same test with a inside and b outside uses T(a)b=0 and Q(a,b). Of 45,650,976 mixed candidates exactly 5,496 have rank at most eight. The [second enumeration](audit.py) rebuilt H,T,Q from star unions and used 530 representatives of a under the 384 star symmetries. It reproduced both rank distributions and the complete mixed list. [Audit](audit.log).

For the local lift S=YX, each λ killing all columns of Y requires Dλ=XᵀgλX. When λ=uv and gλ has rank at most eight, the two embedded directions cannot have equal nonzero cosets. This necessary condition applies even in quotient dimension greater than one. It uses moments through four once λ is supplied.

### Rank six, all ten patterns

Take raw mass delta first. There are 1,756 modes per pattern from the inherited 289 directed tables. A mode fixes the local functions aᵢ,Cᵢ and the 56 columns of Y. Use all 63 choices of h. The following counts are disjoint steps in the certificate order.

| Test that rejects the choice | Mode and hyperplane choices |
|---|---:|
| Two endpoints in the same outside coset | 723,480 |
| No common linear labeling of the constrained pairs | 183,216 |
| Three-direction tests with one lift | 199,584 |
| Remaining | **0** |

For each mode use the [earlier edge list](../../joint48/cross.out) of products killing Y with rank-eight pullback. Only the rank-eight property is used here. The last digit of the earlier edge color bounded a restriction under the all-inside hypothesis and is ignored. Combine the 465 inside pairs and 5,496 mixed pairs. The [labeling search](test6.cpp) fixes one ordered edge up to star symmetry and extends by adding every sum with a newly assigned direction. Distinct local vectors must have distinct images, including when a sum appears as another endpoint. The coset and adjacency tests are imposed on all assigned endpoints. The program reserves status 3 for budget exhaustion. There were zero such statuses. [Root data](root.in) · [Search](result6.txt) · [Counters](summary.log).

For the remaining choices use two edges xy,xz or three edges (x,x+z),(y,y+z),(x+y,x+y+z) in a three-space. The image enumeration takes one ordered root pair per orbit and then lists every permitted neighbor or sum. The orientation of mixed pairs matters. We also use the vanishing of the mass pair on these raw directions. [Coverage](cover.py) verifies the assignments and reconstructs the target arrays for six lists containing 221,109,131,126,20,94 triples. [Paths](paths.json) are indexed by 63 times the zero-based mode row plus h−1. Values 0,1 denote the first two tests. Subtract two from any higher value to index [the selected triples](selected.in).

Pair Y with the eight squarefree monomials of that triple to form P. Pair the same monomials with the target raw columns to form S. Then PX=S. A left relation d on P must kill S. If it does, the same X must realize Qd=XᵀgdX. The symmetric matrix

    [ gd  Pᵀ   0 ]
    [ P    0   S ]
    [ 0   Sᵀ  Qd ]

has rank z. Let t be the rank of the first two block rows and r the rank of P. Necessarily z−2r ≤ 2(t−2r). To see this, add the first block of coordinates times X into the last block by congruence. The S and Qd blocks clear. Splitting off r pivot pairs leaves the form on ker P and a zero block on the last variables. The remaining rank is at most twice the rank of its rows on ker P. This argument also works whenever a different section is chosen. Every violated inequality is a necessary condition on a single common lift.

The [selected certificates](selected.out) represent 67,220 distinct mode and ordered triple keys. After six header fields each triple of integers gives d,t,z. A negative d is a relation failing on S. The [second evaluator](recheck.cpp) constructs the matrices entry by entry and reduces full 96-bit rows in the opposite pivot order. It verified 578,132 first-column failures and 8,054,944 Gram failures. Exactly 1,512 Gram certificates use a cubic multiplier in the local directions, hence fifth-order readings. They involve five distinct combinations of list, target index and multiplier. [Native replay](fifth.log) · [Direct ranks](recheck.log). Counts of certificates do not count inequivalent circuits or prove fifth order necessary. These are conditional tests after exact mass and the inherited target geometry are imposed.

### Why all 128 changes transfer

Let W(t) be the triangular uncentered operand permutation, fixing zero. Consider the entire class p(t)=[t=0]+ν(W(t)), for affine ν on the six operand bits. The mean of each operand is zero since ν times an operand has degree at most two on the six-cube and the delta is at zero. Thus the operand coordinates already coincide with the centered ones. In the exterior mass formula the change can be subtracted from the unrestricted affine triple moment. This is a bijection on the permitted mass parameters keeping aᵢ,Cᵢ fixed. Every raw bit is a linear combination of operands and earlier pair products. Hence ν(W(t)) has raw degree at most three. Its sum against any raw quadratic is zero.

Only the pV block of Y changes. On the chosen triples every monomial D has degree at most three in the operands, verified by [coverage](cover.log). Thus DνV has degree at most five and integrates to zero. The projected P is unchanged. In gλ only the upper block changes by the integral of λνVV. Every graph edge has operand degree two, so all edge tests transfer. The same cancellation holds for all projected relations of operand degree at most two and for a constant shift even at degree three. For a cubic relation and linear shift, [transfer.py](transfer.py) selected all 1,512 potentially affected comparisons in 824 keys. [shift.cpp](shift.cpp) recomputes the whole relation space for each of 64 linear parts on those images. Every pass mask in [shift.out](shift.out) is zero. No change of lift can repair the failed ranks. This argument is specific to affine perturbations **in the operand coordinates**. An affine function in raw coordinates can become quadratic there.

### Rank five

Start from the 13,144 hyperplane choices in [live4](../../joint48/live4.json), covering 10,182 distinct tuples (ID,a,b,p). On the 7,000 choices with a mandatory plane the earlier fifth-order screen and antipodal incidence force the ordered representative x=24 inside, y=536 outside. This uses the inherited orbit census, including elimination of orbit 1384. The orbit contains 192 ordered pairs including the representative. Work throughout in A plus the line through 536. For z in A, the first column on a pair of sheets sums to zero. Consequently X(A) lies in the kernel K of the difference of Y between sheets. Each additional constrained pair must obey both rank D ≤ rank g and rank D(A,−) ≤ rank g(K,−).

* [Join](glue.py) eliminates 3,352 choices using the [17-dimensional pair list](pair.in). It imposes every selected rank-at-most-eight edge and its linear sums at the same time.
* [Four-direction test](check5.py) eliminates 620 more. Under the stabilizer of the ordered pair, 180,088 images fail projected mass and 80,088 fail first moments. All 736 remaining comparisons give (r,t,z)=(12,25,30). The right bound on z is 26. The full four-direction first column can use fifth moments.
* [Third-direction test](filter.py) removes 164 more. With monomials ordered 1,x,y,xy,d,xd,yd,xyd, mask 196 requires (T(y)+Q(x,y))d=Hy for d in A. The functional 520 kills the left side and reads one on the right. This rejects 44 choices. For mask 128, d is in the kernel of Q(x,y). In 120 further choices all 2,046 candidates left by the scalar test give (6,15,20), whereas z must be at most 18. The rejecting Gram multiplier here is xy. [Counts](filter.log).
* The other 6,144 choices with no mandatory plane are carried forward unchanged. The total is 9,008 hyperplane choices, or 8,180 distinct charts, after allowing any h. This removes 2,002 distinct charts. The same 18 of 38 rank-five IDs as before require at least two outside directions. No whole new ID is excluded.

## What collides, and what is the minimum repair?

On the supplied two-state comparison retain E[xy z], and ask if rank D exceeds eight. Both the mixed pair (24,536) and the equal-coset pair (3394755,3394560) read zero. Their ranks are four and twelve. On this domain the bit saying that the cosets agree distinguishes them. No decoder of the old record can return both different answers. With the bit the identity decoder attains the minimum of one. [Local Obelisk compiler](repair.json) · [Expected receipts](native). No universal decoder for arbitrary pairs follows.

A different boundary case is the [actual pattern 50 projection](nonlinear.json). Its ordered masks are 84741643, 3177611715, 2113979202, 1015146330, 3875543259, 3685033191. The last five are independent in A and the first is outside. In zero-based operand numbering the mass departure is **1 + w₂w₃ + w₄ + w₅**. It passes the mass equation in 1,756 modes by changing the complementary coefficient for zero-based gate 1 for the middle pair and absorbing the affine part. In every mode the target first column for raw coordinate zero lies outside Y. [Dual list](duals.json) · [Exact projection](nonlinear.py) · [Check](collision.py). The 40 distinct tests certify this failure before searching over lifts. This is an embedding and mass witness only.

## What remains, and what lifts?

For rank six and one outside direction, solve for a nonlinear mass departure with the **same** outside form across every reading. [Mass reduction](mass.cpp) tests 6,967,296 pattern, center, h and code choices. For each code expand the product of the three indicators with unknown constants. Its variable part lies in the span of the three constant-free indicators times V, V itself and the three pair products. The pair-product coefficients determine the constants, and lower terms are absorbed by the first span. Project this affine system through W with each attainable centering offset and impose the 32 sheet sums and the six means in each coordinate system. The offset candidates span the triangular output shifts because they are the image of the previous product bits. There are 482,628 nonempty relaxed families before applying the affine cut. [Rows](mass.out) give ID, offset, h, code and dimension. They overlap and include excluded words. They are not a survivor census.

**Next attack.** On the nonlinear families condition the first-column spaces on the same five-plane U in A. For each local function f of U, the free sheet mass E[c f(U)] is linear in the outside form c. First readings E[c f(U)z] are linear in that very same c. Stack the dual conditions for the raw coordinates before factoring the remaining pair forms. The example shows why fixing just the mass is insufficient. Quotient dimensions greater than one are not covered by the one-sheet census.

For Sₘ, antipodal pairing, multiplication-operator conjugacy, the same-coset equation, the common-lift inequality and the six-variable degree cancellations are structural when their hypotheses hold. The particular A from the trace flag, the minimum 12, the 199 normalized patterns and the finite lists of embeddings are S₄ inputs or computations. No conclusion about asymptotic lower bounds follows.

## Verification limits and replay

[Probe](Probe.lean) checks recovery, guarded crossing, common rank, same-coset substitution, the dual implication and the two rank-five inequalities. [Shift](Shift.lean) checks paired cancellation and the shift algebra. [Minor](Minor.lean) checks the exhibited pivot XORs and the functional 520. [Values](Values.lean) checks the 20 rank-six numerical inequalities. [Witness](Witness.lean) and [Packed](Packed.lean) check the displayed nonlinear mass bit identity and the 40 positive and 10,363 distinct zero parities. See [Probe log](lean.log), [Shift log](shiftlean.log), [Minor log](minor.log), [Values log](values.log), [Witness log](witness.log), [Packed log](packed.log). The files were checked individually against the shared Lean 4.36.0 cache. An overlapping check of the last two files was interrupted and the packed file run again after the witness. No Lake build.

The kernel did not check the full enumeration, the exterior construction, code and orbit coverage, or the bridges from the supplied bit arrays to the SAT function. The finite conclusions combine written deductions and executable checks. The native engine replays supplied Boolean computations. It does not certify Gaussian elimination. The map was tested with a mock DOM.

Run `bash replay.sh quick` for the [byte comparisons](verification.log), or `bash replay.sh` to also regenerate the pair and graph searches, rank-five computations, prior controls and Lean logs. The quick run was executed after the initial computations. The full wrapper is provided for reproduction. [Earlier checksums before](before.log) and [after](after.log) cover 2,374 entries. The exploratory, compare and binary products are outside the manifest. Use `shasum -a 256 -c receipts.sha256` to check the retained inputs and outputs.
