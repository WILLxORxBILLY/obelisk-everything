# How little boundary data detects C76?

**One binary fusion test suffices.** Gauge the normal subgroup A = ⟨i,t⟩ ≅ C₄ × C₂ of Q₈ × C₂. Among the four invertible simple objects, ask if any square differs from the unit. No for zero, yes for C76. With a marked outside lift, one product and a comparison to the vacuum suffice. Even if the basis is erased, the abstract integral object rings differ. No higher associator or second interface is needed in this experiment.

**The exact minimum depends on what one can observe.** We use equality of records, and price an extra binary column at one. The two inputs have one nonconstant partition. Every sufficient record refines that partition, and every nonconstant bit induces it. This proves an information minimum. It cannot rank laboratories by cost. In particular the proposed observations do not form a refinement chain. Two differently constrained menus below each need three elementary readings. A joint statistic costs one bit if it can be read directly.

## Models, operations and controls

The binary target is the presence of C76. In order, the five labeled inputs are Q₈ × C₂ at 0, the same group at C76, Q₈ ∘ C₄, D₈ × C₂, M₁₆. D₈ has order eight. Rivals have **zero** bulk and boundary cochains. No rival twist was specified. A second target asks for the complete five-way identity. We distinguish multiplication of objects, vertical composition of simple 1-morphisms, a cohomological probe, and linked-line measurements after compactification. All comparisons are finite, with supplied groups and gaugings. We assume access to simple labels within an experiment, fusion multiplicities, and equality of lines or objects, unless a record explicitly forgets them.

The quaternion coordinates are those of the [frozen census](../README.md). Write z = −1, t for the extra C₂, x,y for the i,j quotient bits, and a for the t bit. The representative in turns is x(g)x(h)y(k)a(l)/2. Every proper restriction is exact. All 160 commuting ordered pairs have trivial double-slant **classes**. An explicit trivializing cochain in the inherited sign convention is (y(g)a(h)−y(h)a(g))x/4. The cochain before trivialization need not be zero. The guarded complete-index theorem applies on elementary abelian pullbacks. It gives 1 there. We do not extend its hypotheses to nonabelian groups or to C₄ × C₂.

The common A has elements (u,v) modulo (4,2), encoded u+4v, and an outside bit e worth 8. Multiplication adds the first coordinate pair to ρᵉ of the second plus ef q, then adds the outside bits mod two. Here q denotes a pair with second component zero. The table below also gives the results. The curvature engine returns the same support {0,16/3} and entropy 1 for all five.

| Model | ρ(u,v) | q | Nonidentity involutions | Ring class | Commutative | Orders of invertible objects |
|---|---|---:|---:|---:|---|---|
| Q0 | (−u,v) | 2 | 3 | 0 | yes | 1,2,2,2 |
| Q76 | (−u,v) | 2 | 3 | 1 | yes | 1,2,4,4 |
| central product | (u+2v,v) | 2 | 7 | 2 | no | 1,2,2,2 |
| dihedral product | (−u,v) | 0 | 11 | 0 | yes | 1,2,2,2 |
| modular | (u+2v,v) | 1 | 3 | 2 | no | 1,2,2,2 |

For the central product use A = ⟨c,ic⁻¹⟩, c central of order four with c²=z, outside j. For M₁₆ use ⟨a²,b⟩, outside a, with a of order eight, b²=1, bab=a⁵. For the dihedral product use a rotation, the extra involution, and an outside reflection. [groups.json](groups.json) contains all products.

## Fusion, with the grading forgotten

The [original verifier](../verify.py) implements the supplied local Lin–Wang–Zheng Theorem 3.1. [fusion.py](fusion.py) reuses the exact diagonal calculation and compares every one of 119 boundary classes per twist. The local paper describes simple-object products. Vertical composition is a separate equivariant-matrix calculation. The [original source notes](../README.md) give the TeX hash, prism conventions and choice of origins. Results below concern the split ring on simple objects.

| Boundary type | Number of H | Choices per H | Object ring | 1-composition |
|---|---:|---:|---|---|
| smaller central or cyclic | 11 | 39 total | same labeled tables at paired origins | same |
| quaternion graph | 4 | 8 | rank 12 → 11, invertibles 2 → 1 | other block 2,889 → 1,872 rows |
| C₄ × C₂ | 3 | 16 | rank 20 both, mod-two square rank 1 → 2 | identical in each block |

The A comparison uses coordinate zero in [K0.json](K0.json). Row 20i+j lists pairs of output index and multiplicity. There are 400 products per model. For zero cochains the formula simplifies directly. For two labels (e,L,η) and (f,R,ξ), replace R by ρᵉR and pull ξ along the same identification. Put J=L∩ρᵉR. There are 8/|L+ρᵉR| copies of (e+f,J,η|J+ξ|J), with the second class transported as above. Indeed the middle A double cosets are cosets of the sum, every stabilizer is the intersection, and translation back by q acts trivially in A. Only A and A[2] have nontrivial H² here, both C₂. The alternating generator on A restricts to zero on A[2], since the first cyclic generator is doubled. Automorphisms fix the unique nonzero class. This gives the rival tables and reproduces all 400 Q0 products independently. Inversion fixes every subgroup, the shear interchanges two order-two subgroups. Full equality within the two colliding pairs and commutativity across the two actions settle those comparisons even after arbitrary basis changes.

For the two Q models the four units have product
`(e,b)(f,c)=(e+f,b+c+s ef)` over F₂, s the twist bit. The unit has index 8. Indices 18 and 19 both square to 8 at zero and to 9 at C76. The other two squares always give 8. This is the same obstruction as the guarded lift-square class, for every carry and both choices of lift. Changing coordinates among the ψ classes can change other labeled rows.

**Abstract ring check.** In the commutative reduction modulo two, squaring is linear. All sixteen nonunit basis elements square to zero there. The surviving columns span the unit alone or the unit and the other neutral invertible. Thus the Frobenius ranks are 1 and 2. Equivalently, every element satisfies u⁴=u² at zero, whereas index 18 violates it at C76. Any integral isomorphism would induce one modulo two. [fusion.txt](fusion.txt) records the rank test for all ψ and all axes. [audit.txt](audit.txt) gives the columns encoded by zero or one plus the basis index.

**The collision immediately below this test.** Erase object multiplication. Keep both canonical blocks, all local simple 1-morphisms, their vertical compositions, stabilizer dimensions, and the object dimension multiset. Each A block has the identical [9,792-row table](composition.json) and [carrier list](carriers.json). There are no cross-block arrows. The row format is X,i,Y,j,Z followed by multiplicities for composing i and j. The projective stabilizer d² histogram per block is 300 copies of 1 and 12 of 4, including 80 endomorphism entries all at 1. Object dimensions |A|/|L| are 1,2,4,8 with respective counts 4,8,6,2. These statements survive a separate canonical gauge in each block. Horizontal tensoring of arrows is outside this record.

A different minimum is available on Q₈. Take the surviving cyclic stabilizer ⟨i⟩ in the t block. All eight endomorphism simples have d²=1. The following are the entire two pointed laws, one digit per product in each row, unit 0. The numbers squaring to the unit, including the unit, are 6 and 2.

```text
D8  01234567 12305674 23016745 30127456 47650321 54761032 65472103 76543210
Q8  01234567 12305674 23016745 30127456 47652103 54763210 65470321 76541032
```

With these labels 4² changes from 0 to 2. Without labels the count suffices. The unit endomorphism category Rep(Q₈) stays fixed with squares of irreducible dimensions 1,1,1,1,4. The local Rep(D4) control has the same based representation ring, as seen from four linear characters acting on the unique two-dimensional one whose square is their sum. That control should be distinguished from the eight-element pointed laws. The local composition engine finds that identity testing with arbitrary future left and right products distinguishes all eight states in **each** law. Its state count alone still collides.

## What a torus record keeps

We used two precise readings of “all commuting 2-flux linkings.” The slant-class array forgets charge trivializations. Every entry is zero. On the five inputs we also suppress the ambient name and keep the 160 zero entries. Keeping the group law itself would distinguish some rivals and would leave Q0 and Q76 together.

A different experiment fixes a central holonomy t and resolves the lines in the reduced double. This introduces a base flux in the original space-time. The reduction and the interpretation of braiding relative to a base loop motivate the experiment. [Else–Nayak](https://arxiv.org/abs/1702.02148) [Wang–Levin](https://arxiv.org/abs/1403.7437) We use the exact twisted-double action, Hopf trace and closed braid conventions of [Kulkarni–Mignard–Schauenburg, §§2–4](https://arxiv.org/pdf/1806.03158#page=4). Our inputs and table results are calculated here. No identification with an arbitrary experimental boundary apparatus is assumed.

For the Q pair the reduced 3-cocycle is (−1)^(s x x y). On degree a, multiply the ordinary action of g by i^(s x(g)y(a)). The ratio on composition is (−1)^(s x(g)x(h)y(a)), exactly the transgressed multiplier because the other two terms cancel. Here i in phases is the imaginary unit. The factor is constant on conjugacy classes. This explains how every multiplier class can vanish while joint traces retain information. The other three bulks have trivial reductions at any central holonomy. For Q76 the two central holonomies t and zt give this reduction, and 1,z give the trivial one.

[hopf.py](hopf.py) enumerates all linear characters of each abelian centralizer and induces the two nonlinear ambient characters from A. For a Hopf entry sum the two mutual character values multiplied together over commuting elements of the two classes, with the indicated transport and projective phase. All five S matrices are symmetric and pass SS* = 256 I. [Hopf.json](Hopf.json) stores the unnormalized entries in the integral basis 1,ζ₈,ζ₈²,ζ₈³ and labels (flux, local charge, dimension, spin exponent mod 8).

1. Keep the 32 dimension-one lines. Within these, take the eight columns linking trivially with every dimension-one line.
2. Select dimension-two rows with positive self-trace Sᵢᵢ=4. Call their number N. Restrict to the eight columns and divide each entry by two.
3. Collapse identical restricted rows, then multiply the **distinct** rows coordinatewise. Call the number of nonidentity coordinates J. This is invariant under simultaneous relabeling, including any permutation of the eight columns. Dimensions and the vacuum are part of the record.

| Input | d² histogram | N | Multiplicities of distinct rows | J |
|---|---|---:|---|---:|
| Q0 | 32 × 1, 56 × 4 | 32 | 8,8,8,8 | 4 |
| Q76 | same | 32 | 8,8,8,8 | 0 |
| central product | same | 40 | 4,4,4,4,8,8,8 | 0 |
| dihedral product | same | 48 | 8,8,8,8,8,8 | 4 |
| modular | same | 24 | 4,4,4,4,8 | 4 |

The Q signatures are P,Q,Z,PQZˢ as functions of three independent signs. Hence their product is Z^(1+s). The [audit](audit.py) checks the assignment on every column. Multiplying all rows with repetitions instead would give a constant. **The full reduced charged Hopf data separate** even without matching charges or using spins. Calling those data blind on the strength of exact double slants would be incorrect.

## Matched lines, three-strand braids and the ambient phase

In the t sector take the three quaternion classes ±i, ±j, ±k with trivial extra charge. For representative a choose the ordinary character a ↦ iᵐ before applying the projective factor. The spin exponent mod four is m+s x(a)y(a). [experiments.py](experiments.py) computes monomial actions in the two cosets of ⟨a⟩, verifies the multiplier and the spin, and checks every inverse crossing by composition. With left association the second crossing includes the before and after 3-cocycle phases. The trace of the closure of (σ₁ followed by σ₂⁻¹)³ gives the following [exact results](braids.json).

| Matching | Hopf diagonal on i,j,k at 0 → C76 | Off-diagonal | Borromean trace | Product of three central links |
|---|---|---|---|---|
| m=0 on all three | (4,4,4) → (4,4,−4) | 0 | 8 → 8 | +1 → +1 |
| spin +1 on all three | (4,4,4) → (4,4,4) | 0 | 8 → −8 | +1 → −1 |

Here the central flux is z, dressed with one common unknown linear character with signs (−1)ᵖ,(−1)ᑫ on i,j. The normalized link to a is (−1)ᵐ χ(a), since z=a² in the quaternion group. With spin fixed, the exponents are (p,q,p+q+s). For fixed s the four observed triples have parity s. **Any pair of readings has all four possible outputs for each twist.** With all three, XOR is the decoder. With supplied p,q, just the k reading suffices. These are different resource counts from measuring a joint sign directly. Matching m across gauges presupposes a trivialization. The spin-one prescription instead uses an observable.

These are compactified calculations. A reduced Hopf braid has the extra base holonomy in four dimensions. A reduced Borromean closure has three strands in addition to that base. This should not be identified with every spacetime triple-link or the particle–loop–loop experiment of [Chan–Ye–Ryu](https://arxiv.org/abs/1703.01926). A closed alternating evaluation of this representative on four mutually commuting holonomies is blind by restriction. An individual 10j entry depends on choices of basis. As a gauge-invariant coherence check, the frozen verifier's `audit_group` takes 11 signed quaternion triples, shuffles in t with alternating signs, checks zero integral bar boundary and evaluates the ambient four-cochain. The product of pointed phases is +1 versus −1. This is an explicit closed chain contraction. No general recoupling tensor of the gauged category or unprovided laboratory protocol is inferred from it.

## Mixed interfaces and the ladder

For the original mixed-object calculation see the [57 generating pairs](../verify.txt), replayed at 4,224 decoration pairs per twist. At fixed coordinates 1,152 overlap classes differ, but every individual pair has the same pooled histogram. On three distinct quaternion graphs use labels a,b,c in C₈. A pair admits a full-intersection object exactly when the label difference is 2s modulo four. This is the guarded `CosetLoops.joint` criterion. The operation here is **joint feasibility with the same label at each reused boundary**. Averaging independently on each edge discards it.

| Record on 512 assignments | Q0 | Q76 |
|---|---:|---:|
| One edge admits a full object | 128 | 128 |
| Two adjacent edges both admit full objects | 32 | 32 |
| All three do | 32 | 0 |

For any two edges the complete Boolean histogram is (288,96,96,32) in order 00,01,10,11. On a path shift successive vertex labels by 0,2,4 to pass between twists. The closing edge obstructs that shift. Every proper subset collides, so the triangle is minimal in this edge menu. This is a statement about the distribution or feasibility over all assignments. One arbitrary failed triple does not identify C76. [network.txt](network.txt) includes all eight masks.

### Changing the group and the degree

The n of LadderQuillen counts elementary abelian rank. Q₈ × C₂ is nonabelian of order 2⁴ and is not a rung of that family. In rank n≥3, an essential degree-four class cannot exist since 2ⁿ−2≥6. The first degrees for ranks 2,3,4 are 2,6,14. The following tests change dimension and compare the zero class to the unique first essential class. No literal 3+1D fusion ring or C₄ × C₂ lift is transported to this family.

**The triangle fails.** At rank two distinct lines intersect trivially. At rank three the seven maximal subgroups are planes. Each has an H⁵(plane,Q/Z) torsor of dimension four over F₂. Indeed the degree-five monomials map under Sq¹ onto the four even exponent monomials of degree six. Shifting a plane primitive by the half-cups x⁵, y⁵, x³y² can prescribe its three line classes independently. The matrix acts as (p,q,r) ↦ (p,q,p+q+r), since the generator of H⁵(C₂,Q/Z) restricts as the half-cup of the nonzero linear form to the fifth power. Choose a common reference primitive on each line. Each incident plane has a discrepancy bit measured against it. The shifts can set **all 21 incidence bits** arbitrarily, whatever the starting discrepancies. In particular both twists have the same distribution of the entire labeled edge vector.

On each of seven lines, three plane values give three pairwise differences of rank two. The total rank is 14 on 28 boundary-shift bits. There are 2¹⁴ assignments making every edge compatible on either side. Of 35 triangles, seven share a line and give rank two, the other 28 give rank three. [network.py](network.py) checks the incidence matrix by exact elimination. The deeper collision is present even with all 21 edges in this pairwise class menu. Higher coherences are omitted.

For three hyperplanes at any rank n≥3, the same loss of the triangle follows by linear retractions. First align all three primitives on the triple intersection by extending their cohomology differences back along projections. On each pair intersection choose a shared target primitive agreeing there in class with this alignment on the triple intersection. On each plane the two required corrections restrict to zero on the common subspace. Split that subspace off, choose complementary directions for the two intersections, and extend each correction by pullback along the projection killing the other direction. Its restriction to the other intersection is zero. Adding them achieves both prescribed corrections. Translation by this solution identifies the zero and twisted overlap distributions. This argument concerns three hyperplanes only at higher rank.

**The one-outside-loop test survives.** Use the polynomial reading of the Bockstein in the guarded LadderQuillen and LadderSqOne modules. For n≥3 take the F₂ sum P of all permutations of exponent vector (1,2,4,…,2ⁿ⁻²,2ⁿ⁻¹−1), interpreted as a sum of ordered cup words. For n=3 this is (1,2,3), exactly `LadderSix.yB`. For rank two take xy. Dividing this Boolean cocycle by two gives a Q/Z class. The mod-two Bockstein is Sq¹P, the determinant D of the Frobenius powers with exponents 1,2,…,2ⁿ⁻¹. Raising the initial odd exponent produces canceling repeated twos, raising the last gives D. The determinant is divisible by each nonzero linear form by column dependence and has their total degree, hence equals their product. It vanishes on each proper subspace. Positive-degree Q/Z classes here are detected by the reduced integral Bockstein by exponent two, as in the guarded ladder argument.

Insert the final basis vector in all positions and restrict the other arguments to the complementary hyperplane. On cup words this acts by ∂ₙ followed by setting xₙ=0. Signs disappear on halves. Sq¹ commutes with this derivative in characteristic two, since it is the derivation with coefficients xᵢ². The new reading is Dₙ₋₁², nonzero. Two derivatives of D vanish since each term has just one odd exponent. Thus double slant classes still collide in positive remaining degree, while the first slant on the complement separates. At rank two the double slant has degree zero and can itself be nonzero.

There is also a direct integral pairing. Take the signed shuffle W of the other generators with multiplicities 2,4,…,2ⁿ⁻¹. In the normalized bar complex each even pure block has boundary twice the block shortened by one, by order two. Mixed merges cancel in pairs by commutativity. Thus ∂W/2 is the sum of signed shuffles with one multiplicity lowered, a cycle since the chains are torsion free. Only the ordering matching a cup word contributes, and exactly one lowered profile matches the restricted derivative. The pairing is 1/2. [experiments.txt](experiments.txt) gives the polynomial checks for ranks 2–5. Large shuffle sizes are multinomial counts, without materializing trillions of words. At rank three Lean checks the actual 15 terms, annihilation of every normalized coboundary, and the signal against the registered six-cocycle. In `response` take h=1/2 mod one, so addition represents XOR. The generic finite sum proof works for any nonzero h on this particular support.

## Reproduction and proof boundaries

Run `bash replay.sh` here with the existing read-only 4.36.0 cache and the two prescribed launchers. The script regenerates this study's data in place, checks the frozen hashes before and after, and runs one Lean file at a time with `lean -j1 -DwarningAsError=true`. No Lake commands are used. [queries.txt](queries.txt) records the canon and closed searches. The earlier closed half-duality and Klein mirror questions supply no fusion rule here. [fixtures.txt](fixtures.txt) records the native controls, guarded cross-check and byte comparison to the frozen verifier. The essential and Klein controls live in [ladder](ladder/). The degree-six calculation changes the group and degree explicitly.

* [Reduction.lean](Reduction.lean) contains the relevant exact excerpts of the frozen file followed by the new reduction. It imports the guarded modules directly. `exact_minimum` proves that adding any record to `readClass` recovers the twist iff its two values differ. `square_minimum` uses the actual CosetSquare theorem. `diagonal`, `ring_minimum`, `extend_square` and `no_iso` check the supplied diagonal criterion and the algebraic implications. `mixed_minimum` uses CosetLoops. `links_minimum` checks every keep mask, and `radical`, `reduced_links`, `five` check the corresponding finite response models. `no_four`, `first_six`, `closed`, `signal`, `ladder_recovery` and `independent_lines` separate the guarded bounds, explicit cycle and line decoder. [Probe.lean](Probe.lean) additionally uses the guarded future-menu result. It allows arbitrary later additions of quaternion loop probes. The current record needs only whether a detector is already present.
* [integrity.txt](integrity.txt) checks the 157 inherited source lines, numeric Lean profiles against the stored tables, and all 15 signed cycle terms against an independent normalized bar calculation. [Reduction.txt](Reduction.txt), [probe.txt](probe.txt) and [proofs.txt](proofs.txt) are the kernel and axiom logs. Lean does not construct an abstract fusion 2-category, prove the paper's theorem, execute the 119-class census, classify rival gaugings, or derive the physical trace interpretation. The ring columns, five group profiles and reduced-line coordinates are finite inputs to the corresponding Lean statements. The table derivations are independent exact computations. The general ladder argument and its network interpretation are written deductions, with the finite portions identified above.
* [native.txt](native.txt) and [network_native.txt](network_native.txt) give the finite minima. [cases.json](cases.json) contains the target, record and probe columns. It uses integer IDs for equality classes of complete records. The A block is shared by construction for the three zero-twist rivals. For Q76 its gauge reduction is checked by `homcheck`. Ring IDs come from equality of full tables with independent separating invariants. [receipts.txt](receipts.txt) indexes all seven SHA-256 checks. Each has request, result, request with `expected`, and checked response in [receipts](receipts/). The native operators are the regular action of an outside unit and the normalized sign with a reference channel. The native finite engine checks supplied partitions, never a Python or Lean proof. Local recovery, finite_model, composition and science_fusion/cocycle inputs and outputs are also saved. The cocycle tool checks closure and exactness over F₂ of the t-reduced degree-three representative. The Q/Z witness is separately supplied by the integral cycle and the guarded loop calculation.
* [SHA256SUMS](SHA256SUMS) covers these artifacts. [inputs.sha256](inputs.sha256) covers external source and launcher dependencies. [frozen.sha256](frozen.sha256) covers the original three files and the previous Lean study.

## 1. What the record forced

For the supplied two models, the A lift square, the integral abstract ring, quaternion rank, surviving quaternion transport, the closed overlap triangle, and a joint charged Hopf statistic each recover the twist. They have different experimental prerequisites. Among all five inputs, the common A object ring alone already answers “is this C76?” The reduced (N,J) pair identifies every input.

## 2. What it did NOT force

The two twists give equal proper restriction and double-slant classes, equal canonical A composition tables and equal projective d² profiles. Q0 and the dihedral product have literally the same common-boundary ring. The central product and modular group also share one. For matched spin, the three selected Hopf rows restricted to one another collide. Without charge calibration the two twist assignments (s,p,q)=(0,0,0) and (1,0,0) both give 00 on the first two central links. Deleting the first or second link instead gives collisions with (1,1,0) or (1,0,1). The choice of A, the zero rival twists, the allowed observables, the base holonomy and the cost per reading were supplied here. An absolute weakest physical instrument is underdetermined.

## 3. Exact minimum repair

One binary column is necessary and sufficient on the two-model collision. Return C76 exactly when some invertible square misses the vacuum. On the five models, once the A ring is given, one extra bit is necessary and sufficient for full identity. Use whether the ambient involution count is at least seven. In class 0 that bit picks the dihedral product, in class 2 it picks the central product, and class 1 already means C76. This extra bit presumes ambient group access. From the common composition record alone the binary lower bound is three for five identities, attained by noncommutativity, the square test and this ambient bit. In the restricted joint-edge and shared-charge menus three elementary observations are necessary and sufficient. The triangle statistic fails on the elementary ladder, where the complementary outside-loop evaluation still needs just one output bit.

## 4. Next foundational reduction

Remove ambient group access from the **single-boundary** five-way decoder. Determine whether one closed boundary coherence measurement sees the extension square q simultaneously in the two equal-ring pairs, with all boundary rephasings allowed. The reduced Hopf calculation already gives a solution with central compactification access. A realization using only the given boundary and no supplied base holonomy remains open.
