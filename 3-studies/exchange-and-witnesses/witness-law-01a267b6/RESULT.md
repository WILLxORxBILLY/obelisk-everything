# The 256-Question Theorem

[Interactive proof examples](Explore.html) · [Lean source](Probe.lean) · [Kernel receipt](proof.log) · [Obelisk receipts](native_run.log) · [Finite certificate](certificate.json)

**The first possible size of a nonclosed table under the conditions below is 256. At that size the full ternary comparison table is unique up to relabelling. Every larger qualifying table contains a copy of it.** The number 256, the two four-bit words, the correction of failed comparisons and the weights 120 and 136 are outputs. They are absent from the hypotheses.

Reversal alone does not entail those hypotheses. The distinction between an arbitrary relabelling of the inputs and a symmetry preserving the observed answers is crucial.

## What is supplied

Work with a finite collection of reciprocal binary comparisons on every distinct pair. Reversing a participant flips all its incident signs. The invariant T(a,b,c) is the product of the three comparisons. Give repeated triples the neutral answer. Use any one anchor o to write H(x,y)=T(o,x,y). This is symmetric, has positive diagonal and positive row o, and

    T(x,y,z) = H(x,y) H(y,z) H(z,x).

Use distinct profiles, identifying exact duplicates. The anchor is a proof device. Changing it multiplies the table by endpoint signs. In the calculations below products of signs become sums of bits, with negative encoded as one. All uses of signed count refer to that convention.

Call a row p **universal** if multiplying every row by p permutes the set of rows. It is a distinction that can combine with every question without leaving the family. Write L for these rows, including the neutral one. L is a group under multiplication since translations compose, every row squares to one and applying any translation to the neutral row returns a row. Its orbits are the groups of mutually translatable questions. Neither L nor its orbits are supplied. Equivalently use the stabilizer of the row set under sign multiplication. Under reanchoring the stabilizer changes only by a constant sign per translating row. A translation on the questions can also be described by preserving row differences up to those constants.

The following conditions are explicit. They can be checked for a temporary anchor. The classification needs one such anchor. Requiring them at every anchor gives the same sharp minimum, since the attaining model is transitive.

1. **Failure.** Some row product is missing. Equivalently, some question is not universal.
2. **Visibility.** If two questions are in different L-orbits, some universal row answers them differently. This asks for detection only across the orbits. Within an orbit the universal tests can be blind.
3. **No opposite biases.** Among nonneutral universal rows there is no pair in which one has more positive answers and the other more negative answers. This can be replaced by an entirely structural symmetry. Every nonneutral universal row can be carried to every other by a comparison symmetry fixing the anchor.
4. **Shared tests.** The local comparisons of planes sharing a nonzero direction all agree, with no answer specified. The planes are sets of dependent binary profiles defined below. There is also a version requiring just one symmetry condition in place of 3 and 4.

All four are substantive. The first gives a nontrivial obstruction. The second links that obstruction to the table's own universal rows. The last two forbid specific forms of privilege. Complete pair access and a finite nonempty domain are a regime for this result. The earlier witness theorem yields access given a live uniform witness family. Using that implication here to justify access before deriving uniformity would be circular.

## The Bias Conservation Theorem

For each universal p let b(p) be its signed row sum. Under visibility alone, for every question y,

    Σ { b(p) | p universal and p(y) negative } = 0.

Here and below a sum counts each indexed row once. To see why, write τₚ for the induced permutation. Symmetry gives H(x,τₚ t)=p(x)H(x,t). If x,y are in different orbits, visibility supplies a p reversing the product of their responses. Pairing t with τₚ t cancels their correlation. Within one orbit the correlation between x and τₚ x equals b(p) by squaring each entry. Compute (H³)(o,y) in the two orders H²H and HH². The first gives Σ b(p)p(y), the other Σ b(p). Their equality is the displayed identity.

Every nonneutral p is negative somewhere. If all biases have one weak sign, each term in each vanishing sum must vanish. Consequently every distinct pair of rows is orthogonal, including pairs within orbits. Conversely orthogonality implies zero bias by comparing each row to o. **Under visibility, absence of opposite biases is necessary and sufficient for balance.** Permutation symmetry of nonneutral universal tests suffices because it preserves their signed sums.

This proves H²=nI, without an equal-count axiom on the pairs. Each distinct pair has n/2 negative ternary witnesses, since the two rows agree and disagree equally often, and the repeated triples are positive. Lean verifies the correlation, conservation, sufficiency and interchangeability steps in WitnessLaw. The hypotheses in the Lean structure are the induced action, its freeness, symmetry, sign values, neutral row and visibility.

## The Profile Decomposition Theorem

In bits write P for H. The universal group L is a binary vector space, with neutral row o as zero. Let B(p,q)=P(p,q) on L. This is an alternating bilinear form by symmetry, the translation law and the zero diagonal. Write K for its radical and choose a complementary subspace N. The restriction to N is nondegenerate. It has even dimension, since splitting off a pair with pairing one removes a nondegenerate two-dimensional summand and the argument repeats.

Each question x supplies a linear function χₓ on L, by evaluation p ↦ P(p,x). All such functions occur equally often. Indeed the indicator of χₓ=χ is the average over p in L of the sign of χₓ(p)+χ(p). A nonzero linear function has cancelling values by translation. Summing the indicator over x leaves just the neutral term by balance. Thus no completeness assumption on the restricted questions is needed.

Translation by p changes χₓ by B(p,·). Identical restrictions imply the same orbit by visibility, and within an orbit precisely the K translations preserve a restriction. Each restriction occurs |K| times. The orbits are indexed by u in V=K*, since the changes B(p,·) exhaust the linear functions vanishing on K. Put k=dim K. Consequently

    n = |L| |K| = 2^(dim N + 2k).

Pick one representative per orbit whose restriction on N vanishes, using o for the zero orbit. Write the other elements by their translation coordinates z in N and s in K. The translation identity now forces

    P((u,s,z),(v,t,w)) = s(v) + t(u) + B(z,w) + C(u,v).

C is symmetric with zero diagonal and zero row at zero. The formula follows by translating each argument in turn. The coordinates merely prove the decomposition. Changing the representatives by r(u) in K adds r(u)(v)+r(v)(u) to C.

## The Shared Plane Theorem

Write E for the free binary vector space on the nonzero elements of V. Let J be the kernel of the map sending each formal symbol [u] to u. Set [0]=0. All relations are generated by

    p(a,b) = [a]+[b]+[a+b].

For independent a,b this is the three nonzero labels of a two-dimensional subspace, called a plane. Any sum reduces to its total label modulo those relations, proving generation. The extension of C by bilinearity to E gives an alternating form F on J. Its value on two planes is the parity of the nine comparisons between their three representatives. This value is independent of representative choice. Both changes r(u)(v) and r(v)(u) sum to zero.

F is the **entire** residual information about C up to the allowed changes of representatives. To verify this, suppose a difference D vanishes on J × J. Choose basis labels eᵢ of V. Make D zero on pairs of basis labels by a triangular choice of r(eᵢ)(eⱼ). Then for every other u choose r(u)(eᵢ) to kill its comparisons with the basis. The remaining entries are evaluations on the relations [u]+Σ uᵢ[eᵢ], hence vanish. Conversely every alternating form on J extends to E by declaring the basis labels orthogonal to everything. If F vanishes everywhere, C can be removed and the displayed P is bilinear on a vector space. Every row is universal, contradicting failure.

Two different planes sharing a nonzero label yield a **shared test**. Suppose they all give the same answer r. Fix a plane A generated by a,b and take c outside. The three planes generated by (a,c), (b,c), (a+c,b+c) each meet A in one nonzero label. Their sum as formal relations is A. Testing A against that sum gives r+r+r=F(A,A)=0, forcing r=0. For k below three there are no such pairs, and J has dimension at most one. Its alternating form vanishes anyway.

Because the planes generate J, a nonzero F must have a nonzero test. Since all shared tests vanish and F is alternating, that test uses **two disjoint planes**. Their span W has dimension four. In particular k≥4, which gives n≥256.

### Why the whole comparison table is forced on W

Within W fix a plane A. Replacing a generator x of a complementary plane by x+s with s in A does not change the test against A. Indeed

    p(x+s,y) + p(x,y) = p(s,x) + p(s,x+y).

Both terms on the right meet A or vanish. Any two complements of A differ by such changes of lifts of a basis of W/A. So the value against A is independent of the complement. Any two planes admit a common complement. For disjoint planes take the graph of an isomorphism between them. For planes spanned by (a,b) and (a,c), extend a,b,c by d and use the span of b+c and d. Hence all disjoint tests in W give the same answer, necessarily one.

The simple table C₀(u,v)=[u≠0 and v≠0 and u≠v] gives exactly this form. Its nine-term parity on two planes is the parity of nine minus their number of shared nonzero labels. By the preceding argument a change of representatives makes C equal to C₀ on W. Set z=0 and take a subspace of K restricting bijectively to W*. The resulting **256 actual questions** have the full table

    P((u,s),(v,t)) = s(v) + t(u) + [u,v distinct and nonzero].

At size 256 this is the entire table. In larger models the choice of W and lifts need not be unique. Every nonzero disjoint test supports such a copy. No minimality premise was used to obtain the copy. One would need an additional irreducibility principle to exclude larger systems.

For attainment, allow k≥4, omit N, and use C₀ on the entire V. The vertical rows are universal and distinguish all different first labels. No other row is universal. Indeed for a nonzero first label a choose b independent of a, and a plane disjoint from their plane. A literal composition with first label b would have first label a+b by testing vertical columns. Its remaining discrepancy would be a linear function of the column label, which sums to zero on that disjoint plane, contradicting the observed one. All basis changes act with the inverse dual action on the vertical coordinates. The shared tests vanish. T is translation invariant since it is obtained from the pair function f(u,s)=s(u)+[u≠0] on pairwise differences. Thus any anchor works.

### A formulation without counting in the premises

Replace conditions 3 and 4 together by the condition that **every reversible change of universal rows preserving their composition extends to a symmetry of the rooted table**. This is stronger than needed. It implies transitivity on the nonzero universal rows. K is invariant under all these changes, so K=0 or K=L. If K=0 the decomposition has one orbit and every question is universal. Failure excludes this. With K=L the induced actions on V include every invertible linear transformation. They are transitive on ordered pairs of planes sharing a direction, by extending each defining independent triple to a basis. F is intrinsic, forcing the common answer. This version starts with a qualitative extension principle, without a weight, preferred frame or fixed dimension. Reversal alone does not imply extension.

## The 54-Test Theorem

Fix the transcript model carefully. Use k=4, N=0, keep the binary labels of the 16 groups fixed, and forget changes of their representatives. Require the full period group to consist of the 16 vertical rows. The task is to decide whether the table is the inherited one up to those changes. All possible shared tests are allowed, one bit each, in any adaptive order. Their common outcome is **not** assumed during certification.

Here and in the table below the recovery criterion is `Obelisk.recovery_iff_constant_on_fibres`. Equal records must force equal targets, where the record includes the answers to every query actually made. The obstruction for each lower bound is a fibre containing different targets. The upper bound is an explicit decoder.

J has dimension 15−4=11. An alternating form on it has 55 free bits. These describe labelled residual forms, not 55 independently observed measurements and not a count of isomorphism classes. For each nonzero a let Dₐ be the span of the planes p(a,x). A horizontal translation with first label a is possible exactly when Dₐ is in the radical of F. This follows by testing a product of two rows on the vertical columns first, which fixes its candidate first label. The remaining response must be linear in the column label. Its failure to be linear is precisely evaluation on J.

The [rank certificate](checks.py) verifies that the 15 excluded subspaces each have dimension six and any two intersect only at zero. This is also visible by taking the quotient J/Dₐ. Identifying [x+a] with [x]+[a] leaves the relations among the labels of the three-dimensional quotient, of dimension 7−3=4. Two independent directions leave the two-dimensional quotient, whose relation space has dimension one. Thus the exact number of admissible forms is

    2^55 − 1 − 15(2^6−1) = 36,028,797,018,963,022.

The 315 shared tests have rank 54. Their common kernel consists of zero and the inherited form h. Zero violates the required period group. A basis of 54 shared tests therefore suffices. The decoder accepts precisely the all-zero transcript. [Probe.lean](Probe.lean) verifies the 54 forced coordinate relations from the selected test masks, and [audit.py](audit.py) matches their inputs and outputs to [certificate.json](certificate.json).

**Necessity for adaptive strategies.** Follow the all-zero answers on h. Fewer than 54 shared tests leave a linear kernel of dimension at least two. Take z outside {0,h} in this kernel. Both z and z+h give the same transcript as h. They cannot both be excluded. If z vanishes on Dₐ against everything and z+h does likewise on Dᵦ, then h vanishes on Dₐ × Dᵦ. When a and b differ there are disjoint planes respectively containing a and b, a contradiction. When a=b, h itself would be excluded. The [finite check](checks.log) independently enumerates all 946 excluded forms and verifies disjointness from their translate by h. At least one rival is admissible and the full transcript collides. This proves the matching lower bound.

The 54 fixed-basis omissions each have their own admissible rival, with exactly one chosen test changed. The [native omission run](native/omission.out.json) groups these 54 collisions by omitted index. Each is repaired with exactly the missing bit. The general lower bound above is stronger than the single-omission calculation.

| Record and admissible worlds | Target | Exact additional observation |
|---|---|---|
| Size, complete access and participant symmetry in the controlled target versus blind example | Balanced or unbalanced | One binary check of a specified pair's balanced count |
| Same coarse record in the controlled target versus thin example | Balanced or unbalanced | One such check |
| Entire list of witness counts and 16 universal rows in the target versus cyclic rival | Which of the two forms | One differing shared test |
| Seven nonzero cyclically invariant forms, all with the same counts | Inherited or rival | Two shared tests |
| Same seven forms | Entire labelled form | Three independent coordinate tests |
| All admissible forms above | Inherited or rival | 54 shared tests |
| All admissible forms above | Entire labelled form | 55 unrestricted binary bits |

In the first two cases the native input stores the common size and access flag. Participant symmetry is verified by the constructions below and is also common. The chosen pair can depend on which two worlds are under test. The first two finite jobs therefore have identical encoded inputs. In the third case the all-128 record is encoded once. For the cyclic case the fixed space is three-dimensional. The shared tests restrict to a space of rank two. One leaves at least three nonzero forms on the all-zero path. Two distinguish h from all the others. Recovering all seven needs three bits by cardinality and the independent coordinate probes attain it. The final row follows since there are more than 2^54 admissible forms and all 55 coordinates suffice. These are restricted observation costs. An unrestricted yes/no oracle for membership trivially costs one bit. No claim is made that 54 raw pair reports suffice.

## The Countermodel Theorem

* **Survival.** A table of the form s(x)s(y) can have both raw signs while every triple is positive. Independent reversals admit it. Empty access also survives reversals. No exchange law gives a physical obligation to create a comparison.
* **Participant anonymity without visibility.** Take a two-bit symplectic table times a 64-label table whose anchored bit is one precisely on unequal nonzero labels. The latter has negative triples exactly on distinct arguments. Both factors are transitive on participants. The product has four universal rows, and every change of basis on these two binary directions extends, since every invertible two-by-two binary matrix preserves their alternating form. Yet 8,064 pairs across orbits are invisible to the universal rows. Pair witness counts are 128 and 248.
* **Visibility without uniformity.** Take the eight labels (a,b,c,ab,ac) inside five binary dimensions and pair them with all 32 dual labels using the cross terms in the decomposition. The labels span, and the only translation preserving their set is zero, as seen by varying a,b,c in the two products. The vertical rows are exactly the universal rows and separate every different first label. Translations of the three input bits extend to affine permutations of the five coordinates because the product differences are affine. Use the inverse dual on the second labels and arbitrary translations there. These preserve T, so every participant can be sent to every other. Universal biases include both −128 and +128. Witness counts are 64, 128 and 192. This refutes the implication from full participant interchangeability to uniform pair counts even with visibility.
* **Balance without the local law.** On 15 nonzero four-bit labels let σ be the cycle given by shifting left and reducing by the binary polynomial encoded by 19. Set C(a,b)=1 on cycle edges and zero elsewhere. The cycle and its inverse dual preserve the table. The dual action cycles through all nonzero universal tests, since every nonidentity power has no nonzero fixed vector on the labels and hence neither on the dual. Visibility holds. All 32,640 pair counts are 128, exactly as in the inherited table. But 180 of 315 shared tests give one. The inherited table gives zero on all of them at every anchor. This distinction is invariant under relabelling. A 64-question rival also exists without shared consistency, using k=3 and the three edges (1,2),(3,4),(5,6). Its 2,016 pair counts are all 32.
* **Failure removed.** With C=0 and all labels present the rows close under products. There is no nonzero obstruction to extract.
* **Exact size.** Taking k=5 and C₀ gives 1,024 questions with the same structural laws. Thus 256 is a forced minimum and an embedded copy, never an automatic upper bound. A separate, less symmetric [extraction experiment](checks.py) adds to C₀ two pullbacks omitting different coordinates. It checks the shared-plane law, the actual period group, the section change and all 65,536 entries on 256 selected questions. Equality of all 16,777,216 ternary entries follows by the three-factor identity. The 256 recovered labels appear in the embedding field of the certificate.

## What this settles for the inherited family

The inherited source table is compared entry by entry against the previous study in [experiment.py](experiment.py). On its 256 questions balance gives 128 negative and 126 positive distinct thirds. The earlier square-sum argument gives mean negative degree in [120,136] with equality exactly for a constant row degree. Both extremes occur. Its eigenspace dimensions follow by taking the trace of (I ± H/16)/2. This is a decomposition of the response space. The preceding collisions still prevent selecting a literal negative partner list or which extremum was physically presented from T alone. Reversal symmetry also does not supply memory, production or a time direction.

## Verification boundary

The side study uses Lean 4.36.0 with one job and warnings treated as errors. No Lake build was run. All new files are isolated from the frozen sources. The previous Return proof was rechecked against its previous imports. Earlier native controls, the 23 pinned receipts and the reversible transport control were replayed. The older field-exchange obstruction still applies to attempts to obtain signs from exchange alone. The present proof uses the action of actual profile translations.

**Kernel-checked.** The 70 declarations include 12 general lemmas in WitnessLaw, four Boolean identities in Local and 54 coordinate deductions. Lean checks the conservation law, its consequence for balance, the local cancellation identities and the finite linear implications. The audit maps the generated masks to exact finite calculations and checks the allowed foundational dependencies.

**Written proofs and exact certificates.** The group decomposition, derivation of the plane representation, general embedded-copy and uniqueness argument, and decision-tree lower bound are written proofs. They are not presented as a single end-to-end Lean theorem. [Checks](checks.log), [experiments](experiment.log), [linear ranks](residue.log) and [native runs](native_run.log) cover their specified finite cases. Only the controlled finite records went to the native engine. The large family is treated by linear algebra, with no attempted exhaustive storage. No priority claim is made.

To reproduce, run `bash verify.sh` here with the frozen inputs and preceding study available. [Explore.html](Explore.html) is self-contained. The display positions, sizes and colours have no role in the proof.
