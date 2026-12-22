# Every remaining S₄ prefix needs a direction outside the intrinsic 16-space

The 48 patterns still have unresolved embeddings. All ten rank-six patterns fail if the six raw directions lie in A. Every rank-five pattern fails there as well, and 18 now require at least two directions independent modulo A. A second calculation excludes every rank-one change preserving the low mass readings and directed table of each of 134 rank-six anchors. The unrestricted 32-AND lower bound remains open.

[Interactive map](Map48.html) · [Ledger](ledger48.json) · [Previous result](../joint54/REPORT54.md) · [Replay](verification.log) · [Three-direction check](extra.log) · [Manifest](receipts.sha256)

## What is forced?

We use the inherited normalization for unrestricted affine XOR and 31 binary ANDs with sharing, fan-out, cancellation, and affine output. The formal operand determinant follows from odd mass at the degree bound. The [two-factor](../joint83/five/RESULT.md) and [three-factor](../joint83/six/RESULT.md) exterior moment formulas and earlier pattern and plane coverage are premises. All parity operations are over F₂. We write E for the unnormalized sum over accepted complemented activation inputs. The S₄ truth function is the OR of 16 star monomials of the four-cube. A direction is a linear form. Products inside E include repeated indices.

Use the second moment H, the third T and the fixed-H recursion from [joint54](../joint54/REPORT54.md). Define H(x ∗ᵢ y,z)=Fᵢ(x,y,z), F₀=T, Fᵢ₊₁(x,y,z)=Tr(Lₓ Lᵧ L_z) for multiplication by Fᵢ. A raw coordinate change conjugates the multiplication operators. Thus the construction transports under arbitrary invertible substitutions. Replayed radical dimensions are 1,23,32. Put U=rad F₂, D=U ∗₁ U, A=D ∗₀ D, with products of spaces denoting spans. The dimensions are 23,9,16.

**An exact identity at every order.** A equals the span of the sixteen forms zᵢ+z_{i XOR 7}, one per antipodal pair, checked by [basis comparison](anta.py). The permutation i ↦ i XOR 7 preserves the star list. Its two-point orbits cancel in the parity sum of every function of A. Every fixed input reads zero on all of A. Odd total mass therefore gives E[h(A)]=h(0) for every Boolean h. In transported coordinates use the conjugate involution. This exact mass argument uses the actual function. We do not attribute it to a truncated Walsh record.

### Rank six inside A

If the raw image lies in A, its mass word p is exactly the delta at zero. Centering the three gates leaves the origin fixed. Every first column S(u) for u in A vanishes on all 64 cells. Running the original three-factor equations at this specific p leaves 289 directed tables with 1,756 parameter modes per pattern. We keep all of them. The same target embedding and lift must realize every equation.

Use V for one and the six centered operand bits. For the three local factors aᵢ and complementary coefficients Cᵢ write Y=(pV,C₁V,C₂V,C₃V,a₁V,a₂V,a₃V,V). The full lift X satisfies S=YX. For any test λ orthogonal to Y, Qλ=E[λ zzᵀ]=XᵀgλX, with the symmetric 56-dimensional form in [step4](../joint83/six/pure6.py). This retains the same nuisance variables for all target columns. Let K=ker Y.

1. For a local product λ=uv annihilating Y the embedded pair a,b must satisfy E[ab z]=0. If g has rank eight, rank Qλ ≤ 8 and rank Qλ(A,−) ≤ rank g(K,−), since X(A) lies in K. [The target search](ante.cpp) goes through all 65,535 nonzero a in A and the kernel of T(a) on A for b. It orders only a and b. Replacing b by a+b would change the product by a. There are 465 candidate unordered pairs of ranks 0,6,8 with counts 12,60,393. The restricted ranks are in [cross.in](cross.in).
2. Choose three independent local directions x,y,z. In 9,856 modes we use two constrained edges xy,xz. In 7,704 we use three edges with common XOR z, namely (x,x+z),(y,y+z),(x+y,x+y+z). The 384 target permutations induce 192 actions on A. [Coverage](checkcover.py) regenerates candidate images up to these actions, checks the local edge ranks and colors, and enforces every implied edge inside the three-space. A triple fixes all its sums. No individual edge gets a separate change of coordinates.
3. On the eight monomials in the three directions, form P by pairing them with Y and S by pairing them with target z. Thus PX=S. Any λ in the left kernel of P is an allowed test of degree ≤3. Using a section J and a kernel basis N of P, the Gram discrepancy on columns (J,N) has Qλ added on its leading block. Solvability implies its rank is at most twice the rank of its bottom rows. Indeed the change of section to X makes the leading block zero and keeps the rank of the bottom rows. The proof applies to all later sharing. [Direct search](direct.py) checks the bound. It also allows stacked linear equations on isotropic corrections, though a rank failure always sufficed here.
4. [Independent verifier](border.py) removes the need to choose a section. Form the symmetric matrix

       [ g   Pᵀ   0 ]
       [ P    0   S ]
       [ 0   Sᵀ   Q ]

   Let r=rank P, t=rank of its top 64 rows including all columns, z=rank of the whole 96-square matrix. When S lies in the image of P, adding J times the first variables to the last variables by congruence clears S. Split off r pivot pairs between P and its transpose. The remaining free local variables are precisely ker P. The two ranks drop by 2r, leaving the correction-row rank and full discrepancy rank. In particular z−2r ≤ 2(t−2r) is necessary. The verifier works directly with these bordered ranks. It searches all combinations on the eight monomials in increasing pivot order.

| Check | Count |
|---|---:|
| Local modes across ten patterns | 17,560 |
| Candidate triples rejected by an implied edge | 9,685 |
| Bordered contradictions with λ of degree ≤2 | 67,962 |
| Bordered contradictions with λ of degree 3 | 72 |
| Modes left inside A | 0 |

The 72 fifth-order comparisons occur in 27 modes of 54, six of 106, sixteen of 107 and 23 of 108. This is the order used by these certificates, without a minimality claim. The other comparisons use through fourth moments after imposing exact antipodal mass. [Triples](direct.json) are in [cells.in](cells.in) order. [Border certificates](border.json) give order, monomial mask, r,t,z or null for an implied edge rejection. The earlier [partial matches](crosslive.json) were a search guide. The final three-direction argument covers all modes directly.

### Rank five under arbitrary embeddings

Use the original 32 local cells, V spanned by one and the six operand bits, local factors a,b, centered exterior parts α,β and mass p=ab+[αβ]. Brackets denote parity against the 28 exterior factors alone. Every raw direction has a shared expression u=Lᵤ+rᵤ with L in V and r exterior centered. Write Mᵤ=[βrᵤ], Nᵤ=[αrᵤ], Pᵤ=[αβrᵤ]. Then Sᵤ=pLᵤ+aMᵤ+bNᵤ+Pᵤ. Second and third exterior moments lie in V. The fourth equals the sum of the three pair products modulo V, and the fifth equals the sum of pair times triple products modulo V, by [the exterior identities](../joint83/six/RESULT.md).

For a mandatory weight-eight quadratic plane q annihilating VV, aV, bV and abV, restrict to its affine three-cube. The space spanned by V,a,b is totally isotropic for parity of products, including the diagonal by idempotence. It contains all affine functions there because the raw coordinates lie in V plus the missing product τ in a+V. Affine functions have dimension four, half of eight, so this space is exactly the affine functions. The product ab is orthogonal to it and is affine too. The slopes of a,b are therefore dependent. Also p is affine.

Write Hq=E[q uv], Tq=E[q uvw] as forms. If a slope is nonzero, swap and shear factors so a has nonzero slope and b is constant. Replacing the second restored bit by itself plus the first plus one preserves their product. On restored support α=a+1, so add α to r and a+1 to L wherever needed to choose the slope of L in a fixed two-space complementary to the slope of a. This is a linear choice in u. Recompute M,N,P after the change. In particular M can change by [αβ].

After integrating over the cube the surviving pair expression is

    p Lᵤ Lᵥ + a (Lᵤ Mᵥ + Lᵥ Mᵤ).

The omitted M N terms integrate to zero because the restricted functions are affine. On the two-dimensional complementary slopes of L and the slopes of M modulo a, the cross pairing is determinant with a, hence perfect. The p term adds only an alternating upper block. This gives a map into a symplectic four-space. Its kernel K lies in ker Hq. Rank four forces image dimension four, rank two gives at most three and rank zero at most two. If both a,b are constant, use just the three slopes of L. The pair form then has rank at most two.

**Fifth-order consequence.** Tq vanishes on K³. For three kernel directions the L parts are constant, and their lower contributions vanish by Hq, E[q u]=0 and E[q]=0. For the three exterior parts r,s,t the integrand is

    ab[rst] + a[βrst] + b[αrst] + [αβrst].

The only potential degree-three contribution is from a times the fourth moment. Its pair terms include Mᵣ[st] and its two permutations. Mᵣ is in the span of one and a on K, so multiplication by a keeps degree at most two in each term. If both factors are constant all four terms have degree at most two directly. This step requires the pair terms.

For Hq rank 4,2,0 respectively, K has codimension at most d=0,1,3 inside ker Hq. Any contraction by a direction in K, restricted to ker Hq, has rank at most 2d by the zero block on K. A (d+1)-space whose every nonzero direction has contraction rank above 2d gives a contradiction by intersection. [The search](fixed.cpp) proposes such spaces. [A separate expansion](cert.py) verifies all 52 nonzero combinations for ten successful orbit representatives from the star formula. Failed searches have no exclusion force.

The corrected test rejects **972 of 25,148** candidate target planes, 888 of rank four and 84 of rank zero. All 9,392 planes containing the origin survive this screen. An earlier provisional count of 10,364 was invalid because the cubic table had been read before the quartic diagonal was populated. The final array extracts repeated indices directly from the fifth table. All tables depending on that initialization were regenerated.

### Join to A and the common lift

If four directions lie in A, let the associated local hyperplane be h perpendicular. The mass word satisfies p(t)+p(t+h)=[t=0]+[t=h]. The [linear join](flag.py) enforces one injective labeling of all mandatory planes with one quotient coset. Twelve possible target planes entirely in A and 24 more with one-dimensional projection fail the fifth test, leaving 192 with one-dimensional projection. On every one of those 192, Hq restricted to A×A has rank four.

For u in A, Sᵤ(t)=Sᵤ(t+h) since summing over that pair gives a first reading inside A. Thus the same lift maps A into the kernel of the difference of Y=(pV,aV,bV,V) under translation by h. Restrict the pullback form to this kernel. It must still have rank at least four whenever a plane is required. [The computation](coforce.py) rejects 1,332 hyperplane choices at rank two and 116 at rank zero. We count distinct coefficient charts after allowing every possible h.

| Charts capable of four directions in A | Count |
|---|---:|
| Before these tests | 98,912 |
| After the fifth-order plane join | 11,424 |
| After the common lift restriction | 10,182 |

There are 3,964,928 charts in the 38 patterns overall. Eighteen IDs need at least two independent directions outside A, listed in [map.log](map.log). The remaining 20 may have a four-dimensional intersection. No assertion of realizability follows.

## How does the fifth obstruction travel outside A?

[Direct substitution](dense.py) accepts arbitrary independent masks B. Its frame routine expands each squarefree monomial in B, collapsing repeats in the original raw variables. It returns mass through degree five, first vectors through degree four and pair matrices through degree three. Inverting each subset transform uses XOR. The missing mass bit on six variables permits a constant cell-word change. First-vector ambiguity is affine on six variables and constant on five. Appending these ambiguity generators to the first equations with zero Gram rows enforces a single lift. For an isotropic correction space all Gram equations are linear in the same corrections. A nonisotropic pending result is inconclusive. The numerical sweep below uses a smaller family than the arbitrary-mask evaluator supports.

A whole pencil of potentially dense embeddings can be handled symbolically. For fixed B and nonzero six-bit u change B to B+u xᵀ for any 32-bit direction x. For every subset test l,

    l(Bz + u(x·z)) = l(Bz) + (x·z) (l(Bz)+l(Bz+u)).

The difference lowers degree by at least one. Every target reading in the preceding paragraph varies affinely with x at the same total degree. Hold fixed the directed table and the anchor's mass readings through degree five. All centering means are then unchanged. Both possible mass words are tried. Annihilating the first equation modulo affine slack gives further linear equations in x. For each affine solution family choose a linear section. Its Gram discrepancy is quadratic in the family parameters. We set t²=t.

The [134 anchors](../joint54/six.json) lie in six pattern IDs, 53,54,105,106,107,108. They are the saved order-four passes. The 328 mass modes times 63 nonzero u give 20,664 mode and direction choices. [Linear elimination](transport.py) contradicts 14,768. The other 5,896 give [affine families](slices.json) of dimension at most 19. Their 7,809,136 parameter points include 7,803,592 nonzero changes counted with multiplicity. [Stratification](strata.log) uses the exact intersection with A. The five unchanged directions span L. The additional direction lands in A+L precisely when the intersection dimension increases by one. Points in L itself would be dependent and were subtracted. The retained intersections have dimensions zero through three.

[Projected Gram duals](eliminate.py) contradict 5,880 families by choosing raw covectors orthogonal to all correction columns at the origin and unit parameters. The remaining 16 are in pattern 105. Each has dimension 14. Keep correction variables and parameter times correction variables as formal unknowns across every annihilator. The homogeneous correction space is isotropic on the forms used here. [Shared elimination](branch.py) contradicts eight families directly. In the other eight the XOR of parameter bits one and three, mask 10 in the saved basis, fixes a varying correction coefficient. Both children fail. Every contradiction takes the XOR of equations to obtain the constant one. [Branches](branch.json) · [independent direct evaluation](dense.log). The second solver rejected all 328 original mass modes and the origin of every one of the 24 terminal branches, which had intersection dimension one with A. These spot checks complement the symbolic calculation.

**Scope.** This eliminates the specified rank-one deformations, including changes outside A. Changing the mass signature or the table, or using an embedding further from all these anchors, requires another argument. An arbitrary invertible change of coordinates applied to the entire problem preserves the tests. Changing the embedding while holding the target fixed can change all their values.

## What collides and what is the minimum repair?

The old record preserves the normalized Walsh spectrum modulo 32, the recursive trace flag, and the successful predictions of the supplied relaxed fourth-order chart tests. The two [previous completions](complete.json) for pattern 105 are genuine Boolean rivals. [Replay](fullcheck.log) checks acceptance on removed points, the stored lift and 4,095 comparisons per rival. With the original coordinate numbering put

    m = z₅(1+z₃)(1+(z₁₁+z₁₂)(1+z₁₆)+z₂z₁₆).

The reading E[m z₂₅] is one for S₄ and zero for both rivals. On these three states, recovering this bit requires at least one bit by the collision and one suffices by projection. [Local compiler](repair.json) gives the binary decoder from the three supplied records. The labels in [its input](repair.in) are the actual readings after the separate replay. This is a minimum repair for this observable and domain only. No matching unrestricted circuit has been found. The new exclusions leave raw charts unresolved, with no claim that a fully passing map exists in each.

## What generalizes?

For any S_m the graph substitution, common-lift rank inequality, annihilator linear combinations, and rank-one transport law work whenever the corresponding determinant chart and exterior formulas hold. For a nondegenerate H the recursive trace construction transports as well. Antipodal complementation of witnesses permutes activation coordinates by complementary signs and preserves the star OR. Pair cancellation gives the evaluation-at-zero law for invariant linear forms whenever the total parity is odd. The translation group of witness flips has order a power of two, and its only fixed unsatisfied activation is the all-inactive one, giving odd parity here. Identifying that fixed-form space with the recursive product A, its dimensions, the target pair census, and the short three-direction certificates are specific to this S₄ computation. No asymptotic gate separation follows.

The smallest remaining quotient to attack has dimension one. With raw image modulo A of dimension one, split a cell into its A readings and a single outside reading c. The sum of the two sheets is fixed by the antipodal identity. The one free sheet consists of readings E[c h(A)], linear in c. Keep these same coefficients across all first and pair equations, including tests that use different local triples. This avoids selecting a separate outside representative for each triple. At rank five the 10,182 candidate charts specify where to run this test. At rank six it requires a fresh mass enumeration.

## Verification boundary

* [Probe](Probe.lean) checks Obelisk recovery, guarded crossing, the Boolean change-of-factor identity, rank-one substitution, the finite two-stage counting obstruction and dual cancellation. [Log](lean.log).
* [Rank](Rank.lean) checks the unrestricted symmetric matrix inequality and the 13 numerical contradictions. If V selects correction rows and G vanishes on the graph parametrized by I−UV, write G=U(VG)+(I−UV)(VG)ᵀUᵀ. Subadditivity and transpose invariance give rank G ≤ 2 rank(VG). [Log](rank.log).
* [Minors](Minors.lean) checks 322 masked pivot combinations on the supplied contraction rows. [Log](minors.log). [Duals](Duals.lean) checks packed XORs of all 5,766 distinct linear, 45 projected and 18 final shared contradiction lists. [Log](duals.log). The files use the read-only Lean 4.36.0 cache one at a time, with warnings as errors and only standard axioms.
* Lean checks the specified statements. The exterior argument, basis and orbit coverage, dictionary linking rows to certificates, rank extraction, and census remain mathematical deductions and executable checks. There is no end-to-end kernel theorem excluding all patterns.
* [525 native requests and expected receipts](native) include the original star unions, trace products and accepted-point replays plus 238 batches computing all 242,825 squarefree parity readings through degree five. [Output](fifth.log). The engine evaluates the supplied Boolean operations. Subset selection, Gaussian elimination and pattern coverage are external. The exploratory counts from the uncorrected repeated-index table have been discarded.
* [Primary byte comparisons](verification.log) · [Independent rank and coverage replay](extra.log) · [Rank log replay](rankverify.log) · [Before](before.log) · [After](after.log). The map was tested on all 199 detail views and the open and rank filters using a mock DOM. No separate browser rendering test was run.

With the frozen siblings available, run these in this folder.

    bash replay.sh
    bash verify_extra.sh
    bash checkrank.sh
    bash prior.sh | cmp before.log -
    shasum -a 256 -c receipts.sha256

Regeneration writes only in this study. The compare directory and generated executables and object files are scratch. No Lake builds are used.

The exploratory directory preserves superseded trials and temporary replay products outside the manifest. Its drafts and provisional counts are excluded from the evidence.
