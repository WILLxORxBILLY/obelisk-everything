# What the interaction at Γ forces

[Experiment](instrument.html) · [Lean proofs](Probe.lean) · [Native calculation](derive.py) · [Checks](Evidence.md) · [Session text](Turns.md) · [Earlier half theorem](../gamma-half-01a2913b/Report.md)

**The earlier proof assumed a new unordered test and its invariance. Both can be conclusions.** There are two routes. The short one constructs a new pair in the actual two-component port reading. The longer one derives the existing four-state crossing, three unordered pairs and the action of the symmetries from reusable questions. They meet at the same algebraic equation. Neither route says every admissible site must implement a question.

The decisive distinction is between the questions definable at an encounter, the distinctions every implementation must retain for a specified future use, and the states an encounter actually emits. The third does not follow from either of the first two.

## 1 · Start with the fields

The [locked statement](../../obelisk-v7/core/Obelisk/Primitives.lean) has Γ given by r = 1 − h, the interior field, the exterior field and the two-setpoint condition. A meridian is a label. These equations allow an identity update with one constant report at every site. Even a mandatory visit to Γ changes nothing in this example. It is an exact countermodel to compulsory emission from these invariants. The two setpoints are not two independent channel projectors.

Use the existing [exterior excitation](../../obelisk-v7/core/Obelisk/ExteriorField.lean) and [form join](../../obelisk-v7/core/ObeliskV6/Bridges/ExcitationJoin.lean). A form has value [w,Tw], where brackets on vectors mean the alternating determinant. Wiring a port w means the value vanishes. The [shared-port test](../../obelisk-v7/core/Obelisk/SharedPorts.lean) distinguishes a common zero, a linked pair and an unlinked pair. Linked exterior excitations produce an interior cross with **no** real fixed port. Calling the interior a shared interface can describe how the two responses are compared. It cannot mean a port common to the linked pair.

In this reading take a nonzero repeated-port operator N and an interior operator J. They are traceless, N² = 0 and J² = jI with j < 0. Work over the rationals unless specified. These are explicit inputs of a contact, achievable using a repeated port of a linked pair and its cross. No metric, inner product, spatial axis, clock, probability, Ising datum or third port is supplied.

Let p be the line im N = ker N. Then q = Jp differs from p by [interior_no_port](../../obelisk-v7/core/ObeliskV6/Forms/Traceless.lean), and Jq = p projectively. On this orbit J induces the unique other s,

    s(i) = k  ⇔  i ≠ k.

This supplies the actual premise of [OneLaw](../../obelisk-v7/core/ObeliskV6/Bridges/UnaryOther.lean). The choice of a Boolean index in the proof only enumerates the orbit. This bypasses the need to begin with three distinct ports in a fourth-port construction. It also avoids deriving otherness from bare existence. See contact_other in [Lean](Probe.lean).

## 2 · The short route to a pair on the original ports

**Substitution.** On rational-valued questions on these two endpoints the induced operation is Sf = f ∘ s. Necessarily S² = I by composition. Asking for a question unchanged up to scale gives only two lines. Indeed (v,u) = k(u,v) implies k² = 1, giving the constant and contrast lines. They have both components nonzero. Both are different from the two indicator lines. With grade A given by + on p and − on q, the two lines are exchanged by A. This is the anticommutation in OneLaw.law_iff_anticommute. Reversing the reference changes the grade's overall sign.

**Return to the input carrier.** Choose any representative y of q and set x = Ny. Then x spans p and [x,y] ≠ 0. The map

    (u,v) ↦ ux + vy

is fixed up to a common scalar because changing y rescales x too. In these coordinates, with t = tr(NJ) ≠ 0,

    N = [[0,1],[0,0]]       J = [[0,j/t],[t,0]]
    A = (NJ−JN)/t           S ↦ B = N + JNJ/t² = [[0,1],[1,0]].

Thus the output is precisely the unordered set of lines through y+x and y−x. It can equally be computed as the two inverse [boundary flows](../../obelisk-v7/core/ObeliskV6/Forms/Traceless.lean) (I±N)y. Either sign of N gives the same pair. The rational function construction is one available reading of the orbit. The map just given explains exactly how it is realized on the original port space.

**Full stabilizer.** If g preserves both input forms with their values, it preserves the zero line p of the boundary form. For traceless T, equality of forms implies det(g)g⁻¹Tg = T by the alternating determinant and injectivity of T ↦ [w,Tw]. Thus g also preserves Jp. It is diagonal in (x,y). The coefficients of u² and v² in the interior form t u² − (j/t)v² are both nonzero. Each diagonal entry must square to one. Conversely all four sign matrices preserve both forms. The common group is exactly {I,−I,A,−A}. It preserves the constructed output as a set and exchanges its members by A. No signed member is fixed by all these symmetries. This is a calculation of the stabilizer and of its action on the output. No axiom of output equivariance entered.

For arbitrary nonzero a the inverse flows (I±aN)y have determinant 2a[x,y] against one another. For e = y+ax and f = y−ax,

    [x,e][y,f] + [x,f][y,e] = 0.

This is the harmonic equation of [Distinctions](../../obelisk-v7/core/Obelisk/Distinctions.lean). The scale of N matters for selecting which pair. If N is only a projective direction, the unit step does not have an invariant meaning. In particular [BoundaryResponse](../../obelisk-v7/core/ObeliskV6/Forms/BoundaryResponse.lean) excludes a fresh equivariant single output from an unscaled boundary line and a probe under its dilation group. Keeping the interior form changes the stabilizer.

**Why this is an actual reduction.** A strict lift exchanging the two indicator lines must have matrix [[0,b],[c,0]] with bc = 1. Its fixed directions are [±b,1]. Thus every such lift works, even without the particular scale above. J itself is a counterexample if only a projective exchange is required. It exchanges p and q but squares to a negative scalar, has no rational fixed direction, and no rational multiple squares to I. The strict involution came from substitution on functions.

In a device allowed only words in N and J applied to x or y, every nonzero answer remains on one of the two original lines. This follows by induction on words. Retaining both histories and allowing a signed sum gives y±Ny in one addition per answer. In this word model zero additions fail and one suffices. Access to the whole orbit as a mathematical set does not give a device the ability to prepare its members.

## 3 · Derive the actual crossing before invoking any signed carrier

Take the Boolean questions on the orbit. A separating question r has row 10 or 01. Substitution s exchanges the entries. Use the same starting probe for comparisons as in [v8 §1](../../obelisk-v8/SPEC.md). Pointwise disagreement gives XOR. The comparisons r ⊕ r and r ⊕ sr generate 00 and 11. These two exhaust Fix(s). The other duality d₂, complement after substitution, fixes both separating questions and exchanges these two constants. This is the same pair as the [FourStates](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) meet/join output on is and is not. The comparison proof needs no lattice order. Substitution and complement alone leave the two atoms closed.

These are **questions**. Zero is not a port vector. Mapping every bit to a sign would also collapse complementary rows projectively. The real pair in §2 came from invariant lines of substitution. This resolves the ambiguity in the [return study](../axiom-return-1220/Result.md). Nor is d₂ a toric fusion symmetry. It moves the unit. The symmetry of a derived contact rule can exceed the symmetry of a primitive used to write it.

**Uniqueness theorem for active contact.** Let an actor x pass through to the right, with updated partner F(x,y) on the left. Work in the pure term language of two question variables, pointwise XOR and simultaneous substitution s. No fixed nonzero parameter, conditional branch or other gate. Require a repeated question to remain itself, reversibility in y at each x, and some change to a partner. Then necessarily

    F(x,y) = x ⊕ s(x ⊕ y).
    Crossing(x,y) = (F(x,y),x).

Proof. By induction each term has the form ax ⊕ bsx ⊕ cy ⊕ dsy for bits a,b,c,d, since s distributes and squares to identity. Each is attainable and the four coefficients can be recovered by setting one input to 10 and the other to 00. The diagonal condition gives a+c=1 and b+d=0 over F₂. The y map is invertible just when c≠d. The two possibilities are y and the displayed answer. Only the latter acts. Equivalently the actor compares the partner with the actor, applies the exchange to the difference and restores the actor's contribution.

In the official chart is = 0, neither = 1, is not = 2, both = 3, this is precisely 2x−y mod 4. It commutes with both dualities by substitution into the formula, including the affine d₂ because the coefficients sum to one. This **derives** the existing Bq operation in a specified language. It also explains the braid equation. Fₓ is the conjugate of s by translation by x, and Fₓ Fᵧ Fₓ⁻¹ = F_{Fₓ(y)}. No spectral phase, harmonicity or equivariance was used to select F.

The hypotheses matter. If activity is dropped, the passive crossing (y,x) remains. Removing the diagonal condition permits sy. Removing reversibility permits x. Allow branching by the actor's family and either family alone can be active with the braid equation still true. The controls below show why this matters. The pure language is a sublanguage of Obelisk. Granting all logics as alternative interventions does not enforce this particular program at every contact.

## 4 · Generate the seed and compute the least reusable answers

Reuse three occurrences (r,r,r ⊕ r). The first two agree and the third has opposite chart parity. This derives a mixed seed from one separating question, given permission to reuse it. These are three handles to classical question values, with two adjacent positions available for contact. There is no cloning of a quantum state. No distinguished time step is needed. A word denotes composition.

Ask only whether the first two records agree. Obelisk identifies inputs precisely when **every allowed continuation** gives the same reply. The [native run](derive.log) starts from the raw table without a proposed partition. The single seed reaches 12 triples and requires six states. All 48 mixed triples have the same six-state quotient. Here is the proof.

Let u=x−y, v=y−z modulo four. Use T for the inverse right crossing and U for the inverse left. Each inverse is a cube of the forward crossing. The induced maps are the [boundary shear and reciprocal shear](../../obelisk-v7/core/ObeliskV6/Forms/BoundaryResponse.lean)

    T(u,v) = (u+v,v)       U(u,v) = (u,v−u).

At least one difference is odd. Joint sign disappears under equality and all subsequent crossings. The resulting classes and their two actions are

| ID | label | [u,v] up to sign | T | U | x=y |
|---|---|---|---|---|---|
| 0 | p | 1,0 | p | f | no |
| 1 | p′ | 1,2 | p′ | e | no |
| 2 | q | 0,1 | e | q | yes |
| 3 | q′ | 2,1 | f | q′ | no |
| 4 | e | 1,1 | q′ | p | no |
| 5 | f | 1,3 | q | p′ | no |

Letters here name finite response classes. They are not rational vectors. Equality selects exactly q. The table is transitive, so any state can be carried to q by some word, and no second state can follow it there under that permutation. This proves minimality. Lean also checks separating words on every mixed pair of triples.

**No output pair was supplied.** Take the nonloop contacts incident to the unique positive answer in the directed graph. Its only immediate successor other than itself is f under the forward convention. Its only other immediate predecessor is e. Thus the set of incident alternatives is {e,f}. They are different even operationally. A further T gives q′ from e and q from f. A device retaining only today's reply loses this difference. A rule that only ever executes the forward edge sends one member, so incidence alone is not simultaneous emission.

There is a second recovery of the same pair, requiring no choice of incoming versus outgoing. Put K = T² and L = U². They are distinct commuting involutions.

    Fix(K) = {p,p′}    Fix(L) = {q,q′}    Fix(KL) = {e,f}.

Both K and L exchange e with f. The fixed sets and their preservation follow from composition. Even without naming the first positive answer the three sets are determined. They are the three two-point orbits of the generated four-element subgroup. No assignment of spatial axes is needed.

**A second symmetry has a different meaning.** If every individual crossing is replaced by its inverse in the same written order, the map D[u,v] = [u,−v] intertwines the responses and fixes q. It exchanges e,f. It is unique since two such maps agreeing at q agree on its entire orbit. Enumeration of all 720 permutations finds two intertwiners before fixing the positive reading and one after it. This reversal exchanges generator names with their inverses. It is not a symmetry fixing every named action. Indeed a permutation commuting with T and U and fixing q is the identity. The forward convention still distinguishes the two histories.

### What has to survive

Among all 203 partitions of these six states only three are stable under both crossings. They are the constant partition, the three opposite pairs and the six singletons. To see this without search, any identification on different axes propagates to every cross-axis pair. The squares flip any two axes and the generators permute the axes transitively on ordered distinct axes. This connects all six vertices. Identifying opposite members on one axis propagates to all three axes. Hence for **any** sensor on the six classes the exact condition for all six to survive is separation of at least one opposite pair. Among 64 binary sensors, 56 do, six give three states and two are constant.

The ordinary equality sensor separates q from q′. Equality of parity loses this one distinction and makes e and f indistinguishable forever. On all mixed inputs T alone needs five states. Allow all 64 triples and both crossings and the count becomes ten. Also permit the first-pair meet/join and the count becomes 34. The six-state result is specific to its operations and domain.

In the actor-dependent control, activity of the odd actor alone gives six future states from (0,0,1), while activity of the even actor alone gives three. For (1,1,0) the roles reverse. The singleton family must be active for this test in these four programs. Mere activity somewhere plus the braid law does not force the result.

## 5 · When preservation forces the half, and when it fails

Here is the bridge between the two derivations. Represent the two squared crossings faithfully as projective transformations of two components in characteristic zero. To read them as two binary tests over the base field require both to split there. Over the complex numbers splitting follows automatically. This is a condition on the carrier. No relative position of the tests is given.

Normalize the nontrivial projective involutions to A² = B² = I. In a basis of the first two fixed lines,

    A = diag(1,−1)         B = [[a,b],[c,−a]]         a²+bc = 1.

Commutation of K and L gives ABA = kB. Since K and L are distinct and nonidentity, b or c is nonzero. Comparing off-diagonal entries gives k = −1. The diagonal then forces a = 0 and bc = 1. Thus the second two fixed lines are [b,1] and [−b,1], both new, and A exchanges them. The signed lift is forced to anticommute. This deduction uses only the four-element subgroup. No braid matrices have been imported.

With P = (I+A)/2 and Q = (I+B)/2 this gives

    PQP = P/2        QPQ = Q/2        (AB)² = −I.

Choosing either complementary outcome leaves the corresponding half identities true. Equivalently PBP = 0 because A fixes the P component and reverses B. The idempotents are algebraic tests. Probabilities require a further reading.

**This representation exists on the original carrier.** In §2 use A and the pullback B, giving a faithful representation of K,L. Match p,p′ with the two A lines and q,q′ with the two B lines. On those four labels K,L now act exactly as in §4. This is the same half obtained directly from the two fields. The full triple of fixed sets is realized after adjoining a square root of −1, since the third product has square −I. Its two fixed lines are then the third pair. In particular, the rational proof of the first two tests did not secretly use a third rational pair. The index labels of §4 cannot be obtained by reducing idempotents modulo two.

**Proof of the extension without Ising.** Over the complex numbers write the first two pairs as ∞,0 and 1,−1 using the derived basis and scaling. A projectivity fixing ∞ and 0 separately is z ↦ wz. Cycling the other four points as T forces w² = −1. Pick w = i, fixing the names e,f by Tq=e. For P = diag(1,0) and Q with all four entries 1/2, the matrices

    C = I + (i−1)P         H = I + (i−1)Q

act by conjugation on the six line projectors. Their projective actions give exactly T and U. The opposite phase corresponds to conjugate naming. The program regenerated the six projectors and both permutations from these formulas and matched every entry of the earlier [fusion table](../factor-01a2913b/readings.json). With the stored indices of that calculation, the only intertwiners for the two named generators are

    (0,2,3,5,4,1)         (2,0,5,3,1,4).

They differ by complementing every pair at once. Fixing the outcome of one axis fixes the rest. Under either map D becomes complex conjugation, while K and L are implemented by the two squared crossings. The common symmetry A of the original forms corresponds to K, not to D. This resolves a possible sign error in identifying the real and finite constructions.

The exact fusion readings of e,f both start at (½,½). T takes them to (½,0) and (½,1). The native quantum operation checks both with exact rational complex entries. On the four-state chart the same two scalar readings are h(y−z), h(x−y), where h(0)=1, h(2)=0 and h(1)=h(3)=½ modulo four. This follows from the table. It can also be deduced if one requests a normalized scalar test invariant under a crossing about its own pair, with opposite answers summing to one. The crossing cycles the other four replies, so their common value must be ½. Normalization and scalar addition enter this argument explicitly. The original equality sensor is a singleton indicator and does not return these fractional values.

**Two independent obstructions.**

* On six independent coordinates take the ordinary permutation matrices of the very same transformations. They are faithful, the two squares commute linearly, and their positive projectors both fix the all-ones vector. The half equation fails on it. In any dimension where normalized involutions commute projectively, their linear commutator sign is ±1. Exactly the negative sign gives both diagonal compressions of B equal to zero. In dimension two it follows from faithfulness. The six-state process alone does not impose that dimension.
* In two dimensions, retaining the original inputs while allowing additional oriented data or an arbitrary output rule admits Bₐ = [[a,1],[1−a²,−a]]. This squares to I. It gives PQₐP = (1+a)P/2. For a = 3/5 one obtains 4/5 even with a linked cross. The [earlier full collision](../gamma-half-01a2913b/Report.md) also fixes the unnormalized interior cross. Thus a fresh linked output alone cannot replace the relation between the two squared contacts.

Returning the **same** interior direction adds another equation. For §2 the new commutator is parallel to J precisely when t² = −j. The example J = [[0,−2],[1,0]], N = [[0,1],[0,0]] gives the half without that return. The claim of compulsory reproduction of J is false.

### A decisive experiment for the surviving sign

The [handoff study](../whole-map-1220/Bridge.md) derived the quaternion choice given a nontrivial commutator and a rotation of three charges. Here that rotation is already available. The word T followed by U conjugates (K,L,KL) by a three-cycle. We can also **drop the assumption of a nontrivial commutator** and classify both outcomes on this very action.

Suppose exactly one central sign z of order two lies over identity, and the three-cycle lifts to an automorphism. For lifts X,Y of K,L write

    X² = zⁱ        Y² = zʲ        YX = zᵏ XY.

The exponents of the squares over the three nonidentity elements are i,j,i+j+k modulo two. They are independent of the chosen lifts. The three-cycle forces them all equal, hence i=j=k. Both solutions exist. The study checked associativity for all eight choices and the possible cyclic lifts.

| Choice | Group over the four actions | Concrete realization |
|---|---|---|
| 000 | Three independent binary signs | In the literal modulo-four shear matrices take T², U² and −I. All eight square to I. |
| 111 | Quaternion group | On the two-component complex carrier take iA, iB and −I. All six noncentral elements square to −I. |

This is a classification of the eight-element preimage with its central sign, not of all extensions of the 24-element group. The real lifts A,B alone anticommute but have squares +I,+I,−I on the three axes. That eight-element real group does **not** admit the three-cycle on all axes. Multiplying both generators by i supplies it without changing their projective actions. The extra scalar domain matters.

**The discriminating experiment is to compare XY with YX against a shared sign reference.** A nontrivial order difference forces the quaternion case under the stated hypotheses. A trivial one forces the split case. The three-axis symmetry alone leaves this bit free. Neither the six classical labels nor measurements of the six projectors after either bare word can see a global sign. With coherent path control the two branches can be added and subtracted, so exactly one of their sum and difference vanishes on each nonzero input. A sign-sensitive read is an extra operation.

The [receiver calculation](../concordance-01a290db/Join.md) independently demonstrates why a carried bit has to be tested operationally. On its direct route a repeated triple gives the same successor but different readiness. On its detour, triple 211 has two successors and the same readiness. Accumulating the product of the two adjacent surface linking bits separates both collisions. Its bit is a concrete example of retained order information. Identifying it with this central sign would require an intertwiner of the operations and a matched sign reference, beyond agreement of the bit counts.

## 6 · How the earlier work connects

### What carries across a boundary

The four original investigations asked how to recognize a common relation, separate a physical change from a reporting effect, acquire information before its use is known, and preserve the ability to interact again. The [lineage](../recovery-20261219-1847/Lineage.md) traces the discontinuity to the parked v4 selection work and its divergence from v3's persistent record. The [original folders](../whole-board-01a290db/Works.md) and [steering turns](../whole-board-01a290db/origins/Report.md) make the distinction concrete. An interaction has to produce a record that another expression can actually encounter. The [signed network](../recovery-20261219-1847/Theorem.md) needs a way to test a fault independently of its report. Here e and f pass exactly the same current tests. One subsequent contact separates them. Discarding the difference treats two physically different options as one. Keeping every history also wastes information. Twelve reachable triples reduce exactly to six.

For ordered roles the [port calculation](../whole-board-01a290db/Ports.md) reconstructs the ordinary linked/shared test from both orderings of a pairing. The bosonic square and its fermionic bijections retain some of this structure in the finite reading. This is why the two orders NJ and JN must survive long enough to be compared. Keeping their commutator alone does not reconstruct a general second test. Keeping only one direction of use can also suppress the inverse incident edge.

The [spin-boundary calculation](../boundary-20261219-1910/Board.md) asks whether there is a common order-two Ramond shadow for further attachments. Its 45 boundary conditions give 44 single-label answer patterns across 113 reusable records. Intersection is the update there. Permutation is the update here. Both are instances of retaining exactly what can affect a later contact. The [seam experiment](../retain-01a2915b/Report.md) makes the danger of a missing sign sharper. A carried bit and a specific square give a 64-element extension with a nested linking sign. Feeding the whole fused label to the square leaves 32 transformations and loses that sign. A projective sign in §5 is a concrete candidate for a comparison one must retain. No theorem here identifies it with a fermion, a spin structure or the entire SymTFT. The [C76 junction study](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/junction-selection/README.md) likewise needs independent choices to be jointly admissible at full contacts. The two setpoints alone do not select the junction.

### What actually makes the next contact available

The [record intervention](../frontier-01a290db/Report.md) gets a cycle by letting the current record affect the selected contact. The [carry study](../selection-01a2913b/Report.md) shows that one-use cyclic updates can require environment dimension 2ⁿ while guaranteeing only the last parity as a readable history. Repeating the challenge can restore the spare. This separates required physical capacity from usable evidence. The [copy study](../five-01a290db/Report.md) and [wiring study](../wiring-01a290db/Report.md) make access explicit. Recurrent transfer of both copied labels on three sites forces both adjacent edges without extra storage, although alternative graphs can form the same outputs. Those are precisely the two positions required by §4. This is a conditional way to require the wiring, provided recurrent copying is a target and the operations are identified. The copying program also uses a noninvertible merge, so its entire state machine cannot be replaced by the six-state quotient.

The [three-record study](../weave-3e80-1220/Book.md) had already recovered primitive directions and the criterion for a six-cycle. Here the two crossing actions alone generate 24 permutations with **no** six-cycle. Adjoining D gives 48, with eight six-cycles, including the study's rerouting (x,y,z) ↦ (z,x,2x−y). The extra routing cannot be silently charged to the two crossings. In the two-component complex reading no unitary implements D on all six projectors. Any unitary fixing the first pair pointwise is diagonal, and fixing the second pair pointwise then forces it to be scalar. There is nevertheless a one-crossing discriminator for e,f. Universal recurrent arrival and the ability to distinguish one hidden pair are different requirements. The computations are Markovian throughout. Word length counts uses, never a background clock.

### What survives across the three mathematics studies

The [earlier three-way comparison](../three-01a2913b/Report.md) obtained the relation a+a′ = b+b′ = c+c′ from ordered port operators in the BSD-inspired calculation, four-sample endpoint incidences in the Riemann study and sign characters of fluid triads. It found 54 present sums for 64 switch patterns but all 64 future patterns under individual toggles. The [finite flow study](../riemann-flow-01a2913b/Report.md) separately has 14 current readings and 16 reusable classes from 128 preparations. These are exact finite reductions. They establish no conjecture about the underlying infinite systems.

Sections 3–5 give a mechanism for the same relation on the boundary side. Take the six columns of all normalized pair tests. Each pair sums to the all-ones column. Subtracting opposite test rows extracts each of three independent signed coordinates. Adding opposite rows gives a constant. Thus the rank is four and every integral dependence has equal coefficients within each opposite pair, with the three coefficients summing to zero. This gives exactly those two independent relations. Only after choosing the unit affine slice and a Euclidean representation does one see a regular octahedron.

There is a sharp falsification of a stronger unification. The translates of the original equality sensor are six singleton indicators, with rank six. The same future states and the same actions give a different additive geometry. This agrees with the [two geometries calculation](../weave-3e80-1220/Book.md). The common invariant before choosing scalar tests is the action and its three distinguished pairs. The rank-four relation requires the complementary additive reading. A shared integer relation alone does not transfer evolution equations or analytic estimates between the three problems.

## 7 · The remaining implication

The [existing language](../../obelisk-v8/SPEC.md) distinguishes pure substitution from access to occurrences, repeated use, superposition and physical updates. The new result narrows the missing step to a specific operational decision.

* For **definable questions** on a realized contact, substitution produces the exchange and comparison closes the two fresh fixed questions. In the rational pullback the two new directions and full common symmetry follow.
* For **mandatory predictive memory**, if an expression must continue to answer equality after either adjacent active contact, it must retain the six distinctions. It may implement them in any encoding. Dropping just the ability to separate a single opposite pair everywhere reduces this to three or fewer.
* For **an emitted binary test on the actual port carrier**, the system must make the derived contrast available there. One sufficient implementation is the reversible flow pair in §2. Another is a faithful split two-component realization of the two squared actions, aligned to the original split. Once that holds the common symmetry and the half law require no further choice. General permission to compose does not oblige the encounter to use either realization.

The immediate experimental discriminator is exact. Prepare the two incident alternatives, verify the current reading agrees, apply the same T and query equality again. The outcomes must differ. To test the half on a physical pair of linked traceless tests, compare the directions of ABw and BAw at one nonzero port as in the [earlier proof](../gamma-half-01a2913b/Report.md). The first test verifies recoverable contrast. The second tests the signed two-component realization. Passing the first and failing the second would directly falsify an identification that the finite quotient alone cannot justify.
