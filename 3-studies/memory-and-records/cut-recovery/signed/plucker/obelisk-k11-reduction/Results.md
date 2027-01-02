# Eleven-site recovery after removing the menu assumptions

**The audited period fails before the three-bit calculation.** Every two of its cosets collide on a balanced cut. An inclusion-minimal family of 123 cuts certifies this. Any sharp menu, including one with no symmetries or periods, must meet at least 16 of its cosets. The unrestricted eleven-site minimum is still open.

**At five sites, four prescribed rows separate affine from nonlinear completion.** With these rows mandatory, the exact optima are 128 and 64. With the rows optional, both optima are 64. An independent five-site example shows precisely why the smaller cuts have to be checked.

[Interactive geometry](Geometry.html) · [Lean source](Probe.lean) · [Axiom log](lean.log) · [Private witnesses](private.json) · [Physical pair](lifted-pair.json) · [Replay](replay.sh)

## The Fibre Theorem

Use `Obelisk.recovery_iff_constant_on_fibres` with a preparation as input, the tuple of exact joint laws under the available toggles and probe choices as read, and every future requested response as target. A target is decodable on attained records exactly when equal reads imply equal targets. For balanced-only recovery the target is restricted to the specified moments, even though the record can contain other moments.

**Supplied physical model.** A reproducible preparation is an arbitrary mixture of graphs g on n labelled sites and stored binary signs for each allowed local probe. The net toggle T is binary XOR on the original edges. Each edge of g XOR T supplies fresh fair endpoint signs with a known product H of the endpoint probes. Different edges use independent randomness. The observed sign multiplies the stored sign by the incident contributions. There is at least one probe at each site. Choices of probes and repeated exact law access are free. Each distinct fixed toggle costs one, including the identity. No adaptive schedule, extra sites, grouped symbols, finite-sample error or quantum memory model enters this count. The fibre theorem alone does not supply these assumptions.

For nonempty S, write C for its crossing edges. For each pattern c and choice of probes on S take the moment

    E[ 1{g|C = c} · product of stored signs on S · product of H on internal g-edges of S ].

A surviving crossing edge supplies one unpaired fair sign. Thus T reads just the coordinate c = T|C for this S, up to the known internal T factor. Expanding products of binary outcome indicators recovers the entire law from the moments. S equal to the full vertex set has the empty pattern and is read by any one row. Complementary sides require the same patterns with different sign products.

**Exact collision.** For a missing c set g equal to c on C and zero elsewhere. Select one stored probe per site of S. Draw the signs uniformly conditional on the selected product being respectively +1 and −1, with other signs independently fair. For a single probe at each site the laws on negative-position masks b are

    μ±(g',b) = 2^(1−n) · 1{g'=g} · 1{(−1)^|b ∩ S| = ±1}.

Only the empty and the selected parity monomials survive averaging. Any other nonempty monomial has a sign flip, or a pair of sign flips, preserving the constraint and reversing its value. A mismatch kills the selected monomial as well. Hence both observed laws are uniform for every available toggle. T=g yields opposite parity. One matching toggle separates this pair. The two laws isolate the single missing label even if all other moments are read. This proves necessity from the fibre theorem. Sufficiency follows by choosing one matching toggle per label, undoing its internal sign and inverting the moments.

## The Assumption Audit

Write q=floor(n²/4), Q=2^q, B for balanced cuts, A for all nontrivial cuts modulo complement, U for the unrestricted minimum and L for the smallest linear menu size. Nonlinear is permitted in U. The comparison includes linear menus. Translation changes target labels by known XOR, so linear and affine minima agree in the absence of mandatory rows.

| Choice | What follows | What is still supplied |
|---|---|---|
| Any menu | Each target cut restriction must be surjective. One largest cut forces Q rows. | That these cut labels are the target. |
| Exactly Q rows | Every balanced restriction is bijective. One balanced chart writes the menu as the graph of an arbitrary function. | Existence of a simultaneous transversal. |
| All cuts | At eleven there are 462 balanced and 561 smaller tests. The smaller tests require surjectivity. | Uniform multiplicity on smaller cuts would be stronger. |
| Linear | Columns on a cut are independent iff it is covered. Under all cuts the dual contains no nonzero bipartite graph. | Linearity. Balanced tests alone exclude only graphs supported on a 5 by 6 cut. The ten-edge star does not fit. |
| Sparse Walsh | Under the earlier written classification, for S < 4·2²⁵ a sharp graph has the common-factor quadratic form or the three-bit form. The exceptional support size is 29·2²². | The strict spectral budget. The first branch selects a balanced linear solution. Its support argument need not preserve smaller-cut coverage. |
| Specified period P | A P-invariant menu is a union of entire cosets. The pair obstruction below also bounds partial occupancy without assuming invariance. | That the particular P occurs. Neither the cap theorem nor the four-word test forces it. |
| Site symmetry or fixed parent | The prior dihedral, multiplier, transitivity and parent exclusions survive within their hypotheses. | An arbitrary menu need not have transitive symmetry or lie in any of those parents. |
| Fractional, spectral or signed relaxations | Their feasibility is necessary when derived from a menu. The archived theta optimum equals Q. | A compatible choice of signs, a Boolean inverse and full smaller-cut coverage. |

The earlier Lean Klein equivalence tests a supplied family of sections. It does not produce the global period or the sections. The current argument on the saved period does not invoke that classification. The closed-route queries returned no exact matching closed route for the searched phrases. The recorded additive witness concerns a single period. The existing negative spectral and smaller-cut fixtures were replayed before drawing conclusions. A proof can use symmetry of a relaxation without granting symmetry to an integral menu.

## The Puncture Theorem

For either B or A, at every size with a nonempty maximum cut,

    U < L   iff   L > Q.

Indeed if L=Q, one cut already proves U=L. Otherwise a minimum linear menu has dimension r>q. Each pattern on a cut of size d has exactly 2^(r−d) representatives, at least two. Deleting any one row preserves all requested projections and gives size L−1. The resulting menu has non-power-of-two size. The same proof works if the minimum linear space was first translated. In Lean, Stripped.puncture proves survival of every such binary projection via the fibre theorem.

This removes the need to search nonlinear menus to answer the strict-advantage question. An odd-size advantage exists iff some odd size lacks a sharp linear solution. This is a different question from whether U equals Q. At eleven the saved all-cut rank-31 parent and its deletion give the following exhaustive alternatives.

| All-cut linear optimum at 11 | Consequence |
|---|---|
| 2³⁰ | U=L=2³⁰ |
| 2³¹ | U<L, with 2³⁰ ≤ U ≤ 7·2²⁸ from the earlier three-check construction |

In the second row even a strict nonlinear advantage leaves U=Q possible. The existence of an odd size with strict unconditional advantage remains unresolved.

## The Benchmark Theorem

The exact lower bound covers every arbitrary set of rows, including every nonlinear set. The upper witnesses are the saved binary column lists. [The checker](certificates.py) rechecks the ranks on all cuts. This settles the value comparison exhaustively without listing every possible menu.

| Sites | Maximum cut bits | Cuts tested | Balanced U=L | All-cut U=L |
|---:|---:|---:|---:|---:|
| 5 | 6 | 15 | 64 | 64 |
| 7 | 12 | 63 | 4,096 | 4,096 |
| 9 | 20 | 255 | 1,048,576 | 1,048,576 |

Ranks through ten appear in [certificates.log](certificates.log). For each benchmark remove zero from the saved linear optimum. This leaves a failed candidate of size Q−1 with the displayed zero-pattern collision on the first maximum cut. Adding zero repairs every cut. More generally deleting d rows from an optimum costs exactly d to undo, even with arbitrary replacements. The maximum cut loses d distinct patterns. [Five](pair5.json) · [Seven](pair7.json) · [Nine](pair9.json) · [Eleven](pair11.json). The eleven-site pair applies when this pattern is absent. Deleting zero alone from the saved rank-31 parent does **not** remove the pattern.

## The One-Direction Theorem

For each saved optimal linear benchmark V, every sharp balanced menu contained in any affine parent of dimension q+1 whose direction contains V is affine. This statement depends on the chosen V. To prove it, translate the parent to V + span(v) and normalize v to vanish on the first chart. A sharp menu must be x + f(x)v for x in V and a Boolean selector f. On a balanced cut C write d_C for the unique element of V restricting to v|C. The projection is bijective exactly when f is constant on pairs x,x+d_C, since unequal selector values then collide if d_C is nonzero. The selector descends to the quotient by the span of these d_C. Codimension at most one forces it affine. [extensions.py](extensions.py) checks this for all 15, 511 and 65,535 nonzero quotient directions, respectively. The scan stops a rank computation once rank q−1 has been reached. It does not classify other parents.

## The Four Prescribed Rows Theorem

Use zero-based vertices and lexicographic edges throughout. On K₅ use binary columns

    (7,1,2,4,8,16,32,24,43,54).

The j-th edge of L(x) is the parity of column j AND x, for x from 0 through 63. The menu covers all ten balanced cuts. Its star at site 0 has even parity and loses exactly the eight odd labels 1,2,4,7,8,11,13,14. All other stars are covered. The frozen-menu repair costs eight extra toggles, one per missing label. Replacing rows instead, define

    M(x) = L(x) XOR (7 if bits 3 and 4 of x are both 1, otherwise 0).

M meets every cut in 64 rows. On that star each even label appears six times and each odd label twice. The Walsh support is 40, below 4·16. This is an explicit instance of the common-factor form in which stripping the quadratic with this linear part loses a smaller cut. Other linear choices can succeed. The 64-row optimum itself does not force uniformity on smaller cuts.

The four mandatory rows at inputs 0,8,16,27 are 0,400,672,305. An affine space containing them also contains 400 XOR 672 XOR 305 = 513. This differs from zero only on edges 01 and 34, both internal to {0,1} | {2,3,4}. Its intersection with crossing mask 126 is zero. Two different rows would collide, so no affine 64-row completion is possible. The rank-seven parent L + span(7) contains M and attains 128. All four three-row deletions admit affine 64-row completions. This is an inclusion-minimal obstruction to sharp affine completion. In particular the all-cut repair of the four rows costs 60 arbitrary additions or 124 additions if the final menu must be affine.

[The independent systematic census](five.cpp) fixes the six crossing columns of that first cut to the coordinate basis. Each of the four remaining columns must be nonzero because it appears in another balanced cut. There are 63⁴ choices. Exactly 4,324 pass all balanced cuts. Exactly 3,444 pass every cut, and 176 per vertex fail just the corresponding star. The rank checker independently checks all survivors and the three-row completions. No enumeration of the unrestricted power set is needed. [Evidence](certificates.log).

## The Independent Cut Theorem

At any n, distinct nonempty cuts of a complete graph are incomparable. If one is contained in another, fix an opposite pair in the first. The second must separate that pair. Every other vertex has its second colour fixed relative to one of these two, so the cuts coincide. Delete all settings realizing one pattern c on C from the entire edge space. Every other cut still has complete projection since a private edge of C can be changed. Exactly one extra matching toggle repairs all cuts. The antichain and private-edge deductions are checked in Lean.

On K₁₁ even much smaller examples exist. Take the saved rank-31 parent A. For S={0,…,i−1} with i=1,2,3, enlarge it by the unit edge {0,i}. For i=4,5 use A unchanged. Delete the rows zero on δS. [isolate.py](isolate.py) checks all 1,023 cut ranks in each construction, and that adjoining the columns of δS to any other cut strictly increases its rank. Consequently the fibre of any other pattern has a direction varying δS, so at least one representative remains. Translation and site relabelling give every pattern and side. The cost is one added zero toggle in the normalized chart. [Exact counts](isolate.log). These examples exceed Q. The smaller-cut implication at exactly Q for K₁₁ is unresolved.

## The Six-Row Theorem

Take an arbitrary sharp balanced menu on eleven sites and delete any one site. Within a fibre of the remaining ten-site graph any two settings must differ on at least six of the ten deleted edges. Otherwise there are five equal star bits. Put their neighbours on the five-side opposite the deleted site. All crossing bits now coincide, impossible.

Seven such words would need at least 21·6=126 pair separations, while each column supplies at most 3·4=12 and all ten supply at most 120. With six words both bounds are 90. Every pair must have distance six and every column must split 3 against 3. Complement columns so the last word is zero. The five others have weight six and pairwise intersection three. Writing one multiplicity for each possible triple of five rows, the ten pair incidence equations have unique solution all ones by [exact rational elimination](certificates.py). Thus the ten columns are precisely the ten unordered 3|3 splits of six rows. The masks 63,455,729,874,948,0 realize the local bound. Among odd sizes n≥3, eleven is the first where the local six-word example is possible. At n=3,5,7,9 the distance must be at least (n+1)/2, so six rows would require more than 9(n−1) separations.

Fix a 5|5 partition of the ten retained sites. Each 25-bit crossing pattern has exactly 32 rows above it by balancing the added site. Each distinct retained graph can account for at most six rows, so at least six graphs per pattern are needed. Every sharp menu requires at least **6·2²⁵ = 201,326,592** distinct retained graphs at every deletion. For affine menus the fibre size is a power of two, hence at most four and the projection rank is at least 28. This rules out simply repeating each row of a sharp ten-site menu 32 times and filling in the new star. The local six-word example does not give an eleven-site menu.

## The Two-Coset Theorem

Let P be the exact 27-dimensional period in the audited additive fixture. On every balanced C the restriction P→F₂^C is injective. A coset u+P therefore occupies a block of 2²⁷ patterns indexed by three bits. Two such blocks coincide or are disjoint. Put D=P⊥ and H_C=D ∩ F₂^C. The blocks for u,v coincide exactly when u+v annihilates H_C. This is the ordinary binary dot pairing, since H_C is the annihilator of the projected period.

**Every two cosets have coincident blocks on some balanced cut.** There is no restriction on u,v in the 55-edge space. In particular this eliminates every P-periodic sharp menu, before one considers quadratics, spectral support or smaller cuts.

The finite certificate identifies D* with 28 bits by evaluation on the ordered basis of D. For each of the 462 balanced cuts compute the three independent rows of H_C in that basis. The forbidden difference words form their common kernel. [period.py](period.py) checks that the union of these kernels is all of D*. The first 147 suffice in the recorded order. For a fixed high word, precompute the low words whose three evaluations differ from the high evaluations. Intersect these bit sets across the cuts. An empty intersection means the entire high-word block is covered. This is an exact finite covering computation over quotient words, with no enumeration of menus.

[core.cpp](core.cpp) deletes redundant cuts, leaving [123](minimal.txt). [verify_core.py](verify_core.py) verifies emptiness again with 12 low and 16 high bits, the cut order reversed, and independently verifies all private witnesses by ranks in the actual edge coordinates. [private.json](private.json) lists the zero-based cut index, site mask, dual-coordinate difference and 55-edge word. Each private word collides on its own cut alone within the retained family. Hence no proper subfamily has the pair obstruction. This is minimal by inclusion for this property and this P. It neither establishes minimum cardinality nor certifies impossibility for all periods.

For any sharp balanced menu, let m be the number of P-cosets it meets and a_i their occupancies. For i≠j a coincident block gives a_i+a_j≤2²⁷ by injectivity. Summing over pairs gives 2Q≤m·2²⁷ since m≥8. Thus **m≥16**, without a period hypothesis on the menu. At equality all occupancies must be 2²⁶. In particular any union of eight fixed P-cosets contains at most Q/2 selected settings of a sharp menu. The same two-coset computation works on the earlier four-check period and the three-check period of dimension 28, with the block capacity changed accordingly.

## The Unique Partner Theorem

The two-coset obstruction cannot be universal under just the cut rank assumptions. Start with the tested 28-period T of the seven-coset upper construction. Drop its last basis vector in the coordinate order of [rival.py](rival.py), giving P′. Every balanced restriction has rank 27 and the codimension in every smaller pattern space is at most three. The deleted vector generates the other half of T. The halves are disjoint under every balanced restriction because T projects injectively. [The exact sieve](rival.log) gives **exactly one** compatible nonzero quotient difference, 134800668 in the specified basis. Hence no three P′-cosets can be pairwise disjoint in every balanced projection. [Actual edge generators](rival.json).

In general, for a rank-27 balanced-injective P the compatible nonzero differences correspond bijectively to rank-28 balanced-injective extensions containing P. Over the binary field each extension adds just one coset. Two different partners x and y compatible with each other give an injected 29-space, since all three nonzero differences x,y,x+y survive. Conversely such an extension supplies three partners. Thus the partner test produces a sequence of exact necessary conditions before the nonlinear lift. The example uses the rank assumptions alone. No small-cut label assignment is assumed.

## The Ninth Coset Theorem

For each tested 27-period even **nine entire cosets** cannot cover all balanced cuts. Eight are excluded above. Suppose nine suffice. On each cut the eight quotient labels occur once each with a single repeat. Translate all representatives by their XOR so the repeat becomes zero on every cut. For each nonzero h of each H_C the nine evaluations now have weight four.

The function e₂(h) obtained by summing the products of evaluations over all unordered pairs of these nine positions is a binary quadratic without constant term. Its value at weight w is binomial(w,2) modulo two, so it vanishes on every H_C. [The rank computations](period.log) give all 406 independent quadratic coefficients, including the diagonal linear terms. Hence e₂ vanishes everywhere. The XOR after translation is zero, so every evaluation has even weight, necessarily divisible by four.

This length-nine evaluation code is self-orthogonal since the weights of any two words and their sum are multiples of four. Its dimension is at most four. Distinctness of the nine cosets forces dimension at least four, since a basis of the evaluation code must distinguish nine positions. If none of the translated cosets is zero, each position is one on eight of the sixteen codewords. Total weight 72 among fifteen nonzero words of weights four or eight forces three words of weight eight. Two distinct such words differ in exactly two places, impossible. Thus zero is among the translated cosets. Removing it still covers every cut, contradicting the two-coset result. A menu invariant under either 27-period therefore needs at least 10·2²⁷ settings. This lower bound concerns periodic menus of any size. The earlier 16-coset bound concerns occupancy at exactly Q, where injectivity holds.

For the tested 28-period, four cosets are excluded by the pair computation. Five would have all four labels with one repeat. The same translation gives weight two, requiring e₂=1 on all nonzero section words. The coefficient rank is 378 and the augmented rank is 379. Thus at least six cosets, or 6·2²⁸ settings, are required there. The saved seven-coset construction attains 7·2²⁸. Six remains undecided by these tests.

## The Lifted Collision Theorem

Use the first row of [private.json](private.json). Take 0 and its private word, followed by six actual representatives of quotient labels 2 through 7. [lifted-pair.json](lifted-pair.json) gives all 27 period generators, eight representatives, the dual block basis, both uniform laws as lists of sign masks, and the repair generator. It explicitly specifies Q different rows without printing a billion masks. On the side {0,1,2,3,6}, the eight cosets have block labels

    0, 0, 2, 3, 4, 5, 6, 7.

The graph consisting of edge {6,8} alone, mask 2⁴⁶, has label 1. Use the two preparations above, each supported on 1,024 sign masks. All Q toggles give identical reads on the two preparations. Exactly 2²⁷ patterns are missing on this cut. Adding the coset through that graph repairs the cut at the minimum of 134,217,728 extra toggles. Even after that repair some balanced cut still fails by the Ninth Coset Theorem. This illustrates the difference between repairing one pair, one cut and the full record. The exact unrestricted simultaneous repair count for these eight particular cosets was not numerically computed.

## Verification boundary

* [Probe.lean](Probe.lean) checks 20 new theorems under Lean 4.36.0 with `lean -j1 -DwarningAsError=true`. Finite decisions use `decide +kernel`. The guard is used directly for the corrected parity reading, projection coverage, missing labels and recovery, and the guarded continuation theorem for future profiles. The checked concrete facts include the Q−1 pigeonhole result, all five-site image masks, the four-row XOR, the star arithmetic, and the eight-label collision and repair. The mask evaluator uses bit number v for projected value v. Its interpretation, physical averaging, quotient basis computations, rational elimination, nine-coset argument and full incidence counting remain written or finite external checks. The Lean capacity lemma takes a common injective block map as input. The kernel does not replay the 123-cut computation.
* [replay.sh](replay.sh) regenerates the study, including the local and native cases. [controls.sh](controls.sh) is the separate replay of prior rivals, the additive control, earlier K₁₁ exclusions, matching fixtures and signed and unsigned spectral checks on copies. The old Frobenius and rank controls, negative sign tests and exact results are preserved. No Lake build is used. The shared tool installations and both reference checkouts are read-only. [frozen.sha](frozen.sha) records pre-run hashes for the two neighbouring studies.
* [native.py](native.py) runs local recovery and finite_model on explicit opposite-sign rows and the sixteen five-site star cases. The projected records are exact on those inputs. The eight independent charge slots are a supplied encoding of missing coordinates. The charges outputs measure silent bits. The two joint_repair requests encode eight necessary unit clauses with and without the last setting forbidden. Their interior costs belong to that compiler. They are not toggle counts. The original combined phase_fold exceeded the native boundary-state limit, retained in [phase-limit.log](phase-limit.log). Eliminating seven independent positive units leaves the exact satisfiability question for one variable. Both resulting force_compile and phase_fold requests replayed with matching receipts. Native comparison and finite test the two-state collision with a control, and [concrete.py](concrete.py) tests the eight actual block labels. [Six checked SHA-256 receipts](review.log) and their raw input/output files in receipts/ accompany the package. Local one-probe results concern representative pairs or blocks. The cut repair count follows by counting actual patterns, not by interpreting a coset as one toggle.
* [Geometry.html](Geometry.html) is an offline rotatable SVG view of the lifted collision and six-star code. The script checks cover the two render modes, the repaired state and all ten 3|3 columns. The star positions are illustrative, with actual distances in the displayed bit table.

## 1. What the record forced

For the declared sign model the exact criterion is simultaneous surjectivity on the target cuts. Every maximum cut forces Q settings. At equality every such projection is bijective, even for arbitrary nonlinear menus. The smaller-cut clauses and supplied menu restrictions cannot be silently discarded. The saved period already fails at two cosets. No cap compatibility calculation is required to see this failure.

## 2. What it did NOT force

The record does not prescribe linearity, Walsh sparsity, a parent, a period, a site group or four mandatory rows. It does not establish a strict eleven-site gap. [badlinear.json](badlinear.json) gives the five-site smaller-cut failure with two actual laws. [pinned.json](pinned.json) gives the four prescribed rows and a missing balanced pattern. [minus0.json](minus0.json) removes one row from the nonlinear optimum. [lifted-pair.json](lifted-pair.json) gives the eleven-site example. In all files the plus and minus arrays encode uniform laws with the stated denominator. The 123-cut family is a minimal obstruction for the saved period's pair test. No single universal obstruction separating all eleven-site menus from the solved sizes has been proved.

## 3. Exact minimum repair

Apply `Obelisk.recovery_iff_constant_on_fibres` to the augmented read. For any fixed menu, form a vertex for each missing cut pattern and join two when they prescribe different values on a common edge. An added toggle can serve only an independent set. Conversely, all prescriptions in a colour class agree on every shared edge, so assign them and fill the rest with zero. The resulting toggles repair the entire record by the moment decoder. Thus the exact simultaneous cost is the chromatic number of this graph. [repair.py](repair.py) takes n as its first argument and a JSON array of toggle masks on standard input, with optional `--balanced`. It returns a physical pair and an optimal list for small explicit inputs. Its exponential search is unsuitable for a billion-row input.

| Fixed starting point | Demanded target | Exact extra toggles |
|---|---|---:|
| Any displayed parity pair | Separate that pair | 1 |
| A cut with d absent patterns | All its coordinates | d |
| d deleted rows of a sharp all-cut menu | All cuts | d |
| Five-site even-star example | All cuts | 8 |
| Four prescribed rows | All cuts | 60 |
| Four prescribed rows, final affine menu | All cuts | 124 |
| Eleven-site single-pattern deletions | All cuts | 1 |
| Eight lifted cosets | Displayed balanced cut | 134,217,728 |

## 4. Next foundational reduction

For strict nonlinear advantage, the remaining yes/no question is sharp linear feasibility. For eleven-site equality, remove a site and choose a 5|5 split of the rest. Index rows by the 25 internal crossing bits x and five star bits a on one side. The five opposite star bits must be a permutation πₓ(a) for each x, by the complementary balanced cut. The other twenty internal bits are unrestricted functions of (x,a). This chart is lossless. Enforce the other 460 balanced bijections and the 561 smaller surjections. The six-row bound applies at every site and the 16-coset inequalities apply to every relabelling of the audited period. These necessary conditions retain arbitrary nonlinear menus. The outstanding step is proving that these simultaneous constraints are inconsistent or finding a compatible table. The verified range remains 1,073,741,824 ≤ U(11) ≤ 1,879,048,192.
