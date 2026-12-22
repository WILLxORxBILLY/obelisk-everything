# What recursive otherness already gives Obelisk

Audit of the [language blueprint](../blueprint-01a288cc/README.md), [source thread](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123), [previous reduction](../foundations-01a289f0/README.md) and [local algebra](../local-01a289f0/README.md). [Independent calculations](check.py) · [Results](check.log) · [Coverage](coverage.log)

The shortest useful primitive here is a witnessed symmetric binary comparison with silent self-comparison, read recursively as open questions. This is a precise interpretation of the work. The [original wording](../axiom-backend/EVIDENCE.md) includes “1. positivity exists” and “the dualities emerge”. Mere nonemptiness allows a one-object silent world. If a distinction is already witnessed, two endpoints and two replies follow. In either reading there is a separate question of what can be done with a reply.

| What the blueprint can derive | What must still be specified |
|---|---|
| A comparison of replies, the zero question, disagreement, four local profiles and their pairing | A positive example, a shared argument, and permission to form open questions and compare by their answers |
| A canonical space of distinguishable questions with separation, addition, positive thirds, and a nondegenerate alternating form | Which questions have independent physical representatives, which probes can be accessed, and whether multiplicity matters |
| A distinguished permutation for each active profile and a unique way to pass an actor through another factor while keeping its total effect | Which descriptions are physically interchangeable and whether a passage happens |
| Quaternion composition on a three-place construction and a one-comparison detector for its sign | Ordered places and the allowed passages, plus a reference that survives if the sign is to be seen |
| A positive Gram form and a complex matrix model of the exchange signs in finite rank | The physical interpretation of signs, preparations and tests |
| The whole positive matrix state space and projective probabilities in two reconstruction cases | Operational assumptions about mixtures, controls, compatible readings and a sharp setting |
| A minimal predictive state and deterministic update by shifting continuations | The admissible continuations, their outcomes and any autonomous law selecting the next event |

## 1. The static reduction

Let D be Boolean, symmetric, with D(x,x)=0 and D(a,b)=1. On the pair a,b each reply r specifies a unique permutation moving either starting point to the endpoint at comparison r. These two permutations compose by XOR. Equivalently, comparing the endpoints reached from the same start compares the two replies. This removes the separate answer comparator in the earlier reduction. No orientation of the pair is required. Different unaligned starts can reverse the answer. [Unique return](../location-completion/applicability.md) · [Private alphabets](../minimum-recovery/common-terms/README.md)

A closed yes/no answer can stay binary forever. Leave the probe open, reuse it in the two questions, and identify questions agreeing at every probe. The [term calculation](../minimum-recovery/recursive-otherness/Terms.lean) gives exactly the finite XOR sums of rows r(x)=D(x,–). Call this space V. Comparing terms symmetrically by expanding either slot gives

    B(Σ r(xᵢ), Σ r(yⱼ)) = Σᵢⱼ D(xᵢ,yⱼ) mod 2.

A zero sum of rows vanishes at every original probe, so representation in the first slot is immaterial. Symmetry handles the second slot. Cross terms cancel on the diagonal. A vector pairing to zero with every generator is the zero row. Thus B is alternating and nondegenerate. Any realization preserving every term answer maps onto this quotient. Distinct rows require distinct records. These facts explain exactly where binary linearity comes from. The recursion used here is extensional and compares branches at a common probe.

A positive pair spans a plane with profiles 0, a, b, a+b and pairing u₁v₂ ⊕ u₂v₁. Perpendicular splitting along such planes shows finite rank is even. Rank 2m gives 2^(2m) profiles. A single pair alone gives rank two in its generated language. More directions require more independent answers. [Four-profile lower bound](../minimum-recovery/recursive-otherness/Cell.lean) · [General row space](../Otherness-Actuality/Completeness/README.md)

**Where closure is free.** On V every sum exists, including silent sums. In the original population the two-point example has rows 01 and 10, with neither 00 nor 11 represented. Even a positive third need not be an item. At finite rank 2m with q=2^m, more than (q+2)(q−1)/2 distinct nonzero original profiles force at least one internal positive sum. That sharp [participation threshold](../location-completion/participation.md) does not give every sum. Similarly a detector confined to the two-element panel may lose distinctions visible outside it.

**Three composition results.** Disagreement already composes questions. On the completed space the greatest profile silent wherever two inputs agree is uniquely their sum. Indeed a binary linear functional vanishing on the kernel of another is zero or that functional. Even a separately proposed commutative associative product covariant under the turns below must equal XOR everywhere if one positive pair has nonzero product. Identity and self-cancellation follow. [Relational definition](../Otherness-Actuality/Closure/README.md) · [Rigidity](../Otherness-Actuality/Rigidity/Rigidity.lean)

The [blueprint](../blueprint-01a288cc/README.md) also composes programs. Substituting terms, routing physical replies, and concatenating histories have separate semantics. In particular composing the two unary programs zero and identity realizes AND on their program labels. Ordinary XOR expressions on independent data bits stay linear. [Substitution](../minimum-recovery/emergence/README.md)

## 2. How much evolution is already in the comparison?

For each a in V put Tₐ(x)=x+B(a,x)a. This permutation is an involution preserving B, by expansion. For nonzero a it is the **only nonidentity comparison symmetry fixing every probe silent to a pointwise**. For such a symmetry S, the difference Sx+x is perpendicular to a-perp, so lies in the span of a. Two active x,y must either both shift or both stay since changing only one reverses B(x,y). Both possibilities exist. This proof also works directly with finite sums in infinite rank since the kernel in question has codimension one.

That is a canonical operation one can construct. Here is a different, operational uniqueness result from [the transformation study](../wave-function-01a288f9/transformation/Result.md#L31). On V, suppose a deterministic response F(a,x) respects simultaneous relabeling and each change compares positively to the old target. If a and x are silent, Tₓ fixes both inputs so fixes the output, which must then remain x. On an active pair all T_w for w perpendicular to both fix the output. It lies in their plane. Zero is excluded by positive change. The only choices are x, a and x+a. All ordered positive pairs are equivalent under the symmetries. For example T_(u+v) swaps neighbors u,v. Two nonadjacent nonzero vertices have a common neighbor. Within the neighbors of a, a silent pair can first be made adjacent by applying Tₐ to one of them. These swaps give transitivity. Exclude merger into a and require one genuine change. The whole law is Tₐ, including locality and reversibility.

Without a marked actor an equivariant F(x) is fixed by Tₓ. It cannot move positively. With an actor but without activity the identity works. Without the no-merger premise copying the actor on active inputs works. Even one observed move need not select a repeatable global motion. On the fifteen pairs of six marks, requiring every changed edge to share a mark with its old value allows 56 mark permutations, five extending 01 → 02 with five different next answers. [Calculation](check.log)

### A shorter bridge to the signed composition

Here is a deduction combining [naturality](../origin-survival/synthesis/Fixed.md), [closure by turns](../Otherness-Actuality/Completeness/README.md) and the [three-place calculation](../encounter-to-closure-dec18/Bridge.md). Write products of functions rightmost first. Label a factor by its canonical permutation Tₐ. The labeling is injective since the difference between any moved input and its image is the factor label. Only zero gives identity.

**Move the left factor a one place to the right unchanged and keep the same composite reply on every probe.** What can occupy the vacated place?

    Tₐ Tₓ = Tᵧ Tₐ   iff   Tᵧ = Tₐ Tₓ Tₐ = T_(Tₐ x)   iff   y = Tₐ x.

The middle equality is conjugation of a comparison-defined operation by a comparison symmetry. Thus the unique rewrite is R(a,x)=(Tₐ x,a). This route needs neither the positive-change nor the no-merger axiom. It starts with a particular, mathematically defined task. The crossing direction and demand to preserve the full effect are explicit. The opposite crossing is its inverse. Leaving the factors alone preserves the product too.

On the three active labels Tₐ fixes a and swaps the other two. Temporarily name the active labels by the elements of the field with three elements, keeping the silent profile outside that naming. Then R(x,y)=(2x−y,x). The relation T_(Tₐ x) Tₐ = Tₐ Tₓ implies the braid identity by applying both routes to a third input. The old [successful triangle trial](../higher-frontier-dec18/encounter/Pair.md) is now predicted for this rewrite. In the other direction that observed trial can select the law without assuming factor passage.

On three places use L and R for the first and second adjacent crossings. Read schedules chronologically. Set P=LRR, Q=RRL. The total action Tₓ Tᵧ T_z is reflection about k=x−y+z, unchanged by either crossing. On row differences (x−y,y−z) the two schedules have matrices

    P = [2 1]    Q = [1 1]    over the field of three elements.
        [1 1]        [1 2]

They square to −I and PQ=−QP. Hence they generate the eight quaternion actions. The central square fixes k and negates the two differences. Equivalently **it applies the conserved total reflection Tₖ to each of the three entries**. Thus the same comparison symmetry accounts for both conservation of the whole action and the hidden sign of its factorizations. The eight actions are on triples. The total external product alone cannot see which factorization occurred.

Start with (a,a,b). The square sends it to (c,c,b), where c is the third active label. Every internal comparison agrees, even after any common subsequent crossing schedule, by relabeling symmetry. One retained test D(original a, current first) reads 0 versus 1. It distinguishes all eight futures with suitable continuations. Indeed if two group actions were indistinguishable, cancel the first with a common suffix. The subgroup of actions invisible against all suffixes would then contain a nonidentity element and therefore its central involution, which the test detects. [The general future criterion](../higher-frontier-dec18/foundation/README.md) also derives persistence and reusable composition from common doubles after every prefix, return after a double, and one detectable double.

I checked all 27 active triples. Internal comparisons give four futures. One anchored comparison gives eight. Keeping the actor in place via (a,Tₐ x) instead gives only two actions for these same two schedules. This control violates the factor passage specification. It demonstrates why the slot convention matters. This derivation is about permitted rewrites, with no autonomous obligation to perform one.

## 3. Three meanings of positivity

**A witness.** A positive entry in D gives a distinction. Self-silence gives the negative reply. If the premise is only nonemptiness, the one-point counterexample remains. Calling a matrix positive later does not supply this witness.

**An inner product and a positive trace.** For finite V use the real functions χₓ(t)=(−1)^B(x,t). With uniform counting average their Gram matrix is identity. For unequal x,y, translate the probe by any w seeing x+y. This pairs opposite terms in the sum. Thus the complete comparison table gives an orthogonal realization once read as signs. The signed table itself can have negative eigenvalues. Positivity belongs to its Gram matrix. The averaging here is a mathematical construction, without a sampling hypothesis. [Earlier Walsh calculation](../wave-function-01a288f9/unified/Lineage.md#L39)

There is also a direct operator realization for *every* finite rank 2m. Choose a symplectic basis and write labels as (p,q). On the complex vector space with basis indexed by m-bit strings let Xᵖ translate by p and Zᑫ multiply by the character (−1)^(q·t). Then

    W(p,q) = i^(integer overlap of p and q) Xᵖ Zᑫ
    Wᵤ Wᵥ = (−1)^B(u,v) Wᵥ Wᵤ.

The W are Hermitian involutions. Each nonidentity W has trace zero by translation or sign cancellation. They form an orthonormal basis of the full matrix algebra in dimension d=2^m under normalized trace. In particular τ(A* A)=Σ |cᵤ|² for A=Σ cᵤWᵤ. Any normalized linear functional invariant under conjugation by every W is this trace, since each nonidentity basis element is negated by some conjugation. This removes the need to **postulate existence** of a positive complex representation of the signs. Complex operators, the interpretation of comparison as commutator sign and the operational choice of preparations remain choices. The positive invariant trace alone gives just a single state.

Even at rank two the pairing has four quadratic refinements. If the square law is required to treat the three active labels equally, polarization forces 111. The 001 word convention retains the commutator and changes the squares. [No preferred charge](../../obelisk-v7/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L800) · [Independent count](check.log)

**All physical states.** The [signed comparison reconstruction](../wave-function-01a288f9/unified/Proof.md) gives more in binary dimensions four and eight. Its inputs are complete convex binary expectation records with calibrated ±axes and shared marginals, freely composable continuous reversible affine controls fixing zero and silent readings, commutation with the specified spectator sign changes, motion on every active plane, and joint commuting triples with state-independent product. It needs a sharp joint setting on one maximal commuting subspace. For d=4 this is a line. For d=16 it involves 15 nonzero labels. The dimensions and availability of these experiments are material.

The controls split into planes b,b+a by the spectator signs. Bounded two-sided motion and calibrated axes force rotations. Sharp line outcomes fix relative signed rates. After aligning answer signs, the Pauli realization above matches every generator up to one signed rate per actor. Their span yields all special unitary rotations. A maximal joint outcome is represented by a rank-one projector. Its transported probabilities are v*ρv for every unit vector v, forcing ρ positive semidefinite. The sharp preparation gives a ray, and rotations and mixtures give the entire trace-one positive body. This derives matrix positivity and projective Born probabilities from operational probability constraints. It leaves the post-measurement operation and subsystem split open.

**Independent check of the sign step.** I regenerated the lines and used rate relations directly, with no archived constraint matrices. For each actor a choose one representative per active plane. For representatives b,c put t=B(b,c), f=c+t a. The sign bit of the rate ratio is

    σ(b,f) ⊕ σ(a+b,a+f) ⊕ t,

where σ counts a negative product on the indicated commuting line. Swapping the representative of c reverses the oriented rate, giving the last bit. XOR around any triangle of planes vanishes. Triangles through a single root suffice since they express every ratio in terms of the root. Flipping any individual label preserves the equations because the corresponding rate signs occur evenly on a cycle. A Pauli solution exists by direct product calculation. The ranks of the homogeneous system and the label-flip subspace sum to the number of columns.

| Binary dimension | Lines | Independent cycle equations | Independent label flips | Extra free signs |
|---|---:|---:|---:|---:|
| 4 | 15 | 5 | 10 | 0 |
| 8 | 5,355 | 5,109 | 246 | 0 |

[Python source](check.py) · [Run log](check.log). This verifies the discrete sign inference. It uses the analytic derivation of the rate relations as an input.

**Why three-way tests alone can fail.** In dimension 16 use ρ=(I−2|ψ⟩⟨ψ|)/14. It has trace one and value −1/14 on ψ. Every joint outcome projector of an independent commuting pair has rank four, giving probability at least (4−2)/14=1/7, even after arbitrary unitary rotations. Include its full orbit with all ordinary density matrices and take their convex hull. This still permits sharp line preparations and the same controls. The maximal joint test is what rules the larger body out in this construction.

There are other sufficient routes. The [three-bias result](../minimum-recovery/from-otherness/README.md) obtains the qubit ball from closed convex calibrated records, the signed symmetries and one affine symmetry outside signed permutations. Sharp affine tests then give the qubit Born formula. The [v7 spectral theorem](../../obelisk-v7/ObeliskV6/Analysis/Substrate/OperationalReconstruction.lean) derives a center and positive tangent pairing after reciprocal bilinear, nonnegative transition, convex spectral and interior hypotheses. [Formal reality](../../obelisk-v7/ObeliskV6/Analysis/Substrate/FormalReality.lean) is a separate route. Combining their conclusions while dropping each route's premises would be circular.

## 4. Consequences for the blueprint

* **Local algebra and fermions.** Even Majorana strings realize B by overlap parity. A classical binary model also realizes it. Fermionic exchange of physical particles, a preferred phase convention and the whole odd algebra do not follow. For the four-site even-mask quotient, complementary representatives agree on a global probe precisely when it meets the block evenly. Probe 15 separates 12 from 34. Keep one extra representative bit when such probes are legal. For a sequential program apply the test to future probes as well. [Local calculation](../local-01a289f0/README.md)
* **Cone and cylinder.** On a normalized two-direction positive matrix slice the remainder has eigenvalues (1−h±r)/2. Its interface is r=1−h and positivity of the initial state gives r≤1. A second derivation uses the setpoint (r,1−r) landing on a finite closed cone. The admissible exterior below the apex is exactly 1−h≤r≤1, including the interface. The normalized chart, radial interpretation and admissible heights matter. On the locked geometric route the unit profile is already present. [Chart](../../obelisk-v7/core/ObeliskV6/Bridges/ChartForced.lean) · [Envelope](../../obelisk-v7/core/Obelisk/ImpliedBoundary.lean)
* **Markov property.** Given continuations and a reading d, F(h)(t)=d(ht) has update F(ha)(t)=F(h)(at). This gives the minimal deterministic predictive state for that menu. It can be infinite. Include permissions when relevant. A record of current charge alone needs a separate sufficiency proof. A product on history classes additionally needs stability under prepending. For stochastic transitions the retained classes must receive the same next-class probabilities from equivalent inputs to work for all initial laws. [Shift and minimality](../foundations-01a289f0/Foundations.lean#L25) · [History product](../higher-frontier-dec18/foundation/README.md) · [Temporal closure](../continuation-readout/whole-theory/O.md)
* **Time and composition of systems.** The [Hamiltonian derivation](../forcing/dynamics/README.md) uses differentiable additive time acting linearly and preserving the signed products. The [orientation audit](../forcing/third-pass-01a28920/Study.md) identifies an earlier equation that already chose the disputed direction. The [formative steering record](../../turn-master-1/history/STEERING_SESSION/record/transcript_verbatim.md) uses declared dynamics, sampling and detection for acquisition. Neither tensor independence nor a scheduler is supplied by a shared comparison. Keeping exactly the same comparison and all its mathematical symmetries while taking either an empty event relation or an enacted crossing settles the logical gap. [Enactment](../encounter-bridge/enactment/README.md)

**Proposed reduction.** Generate the extensional question space, its comparison symmetries and their exact factor rewrites. Treat an enacted crossing, an independent participant, a surviving reference, a measured probability and an autonomous selection rule as separate statements requiring evidence. Derive each more structured law only when its antecedent is available. This retains the signed and quantum results without putting their conclusions in the primitive.

## Coverage and limits

The snapshot covers 932 Codex rollout files across 920 IDs, matching every thread in the local index at the check, including 329 compressed files and 30 archived files. Also screened 1,639 local Claude JSONL files including subagents, excluding paths marked new-western. Twenty-two Codex and 37 Claude files yielded no qualifying user or assistant text. The scanner matches the first 120,000 characters per extracted message, excluding setup, tool results and private reasoning. It indexes pointers, not message bodies. Segments or inherited messages can overlap. Ongoing additions after the snapshots are outside these counts. [Scanner](sessions.py) · [Counts](coverage.log)

Across [44 roots](roots.tsv) the [source scan](files.py) examined 506,156 files by extension, 59,295 distinct by content. It skipped generated/dependency directories, symlinks and 155 oversized files outside Markdown and Lean. The [separate all-extension scan](tracked.py) covered all 29,366 tracked regular files of v7 at a876894371a9f56a1a0670d20734fbb2b49933cf and accounted for 25 resolving links. [Tracked report](tracked.log). The v8 workspace was empty. This is a working-tree and local-session screen with close reading of the relevant proofs. It does not cover every deleted Git revision, external archive, attachment or tool output. I did not rebuild the Lean projects or replay old fixtures. The fresh checks in this folder run with `python3.12 check.py`.
