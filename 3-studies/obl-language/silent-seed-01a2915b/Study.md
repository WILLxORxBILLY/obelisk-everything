# A silent junction and a one-bit future

[Interactive experiments](index.html) · [Silent junction](port/Port.md) · [Current selector](Choose.obl) · [Coupled calculation](Coupled.obl) · [Binary spatial control](growth/Growth.md) · [Physical comparisons](physics/Bridges.md) · [Reproduction](Evidence.md)

## What the premises buy

The two fields and shared incidence do not force a unique transmission law. An admitted F19 crossing can move a pre-existing independent direction through an initially zero junction and restore the sender. This falsifies the claim that the zero alone forbids passage. There is an eight-contact autonomous realization with a single current membership test in addition to six pair comparisons. Coupling an event of this finite system to two exact projective directions gives a bounded initial description whose single binary reading has infinitely many necessary futures. Finite precision or an everywhere bounded number of state bits changes the conclusion.

These are three claims with different hypotheses. The last is a construction using the existing exchange realization and a supplied coupling. There is no inference from incidence to that particular coupling.

## 1. Which silence?

The previous [Boundary.obl](../endogenous-01a2915b/Boundary.obl) restricted access to the witness contribution through produce(Q,Y). On that restriction the old closure obstruction stands. Here the profile at Y starts at zero. That condition is stronger than silence to just one probe. A direction fixed by a projective transformation, an orthogonal profile, a zero charge and a zero output bit are four different predicates.

In [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), T_q(0)=0. In [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), the ordered pair (q,0) goes to (0,q). The unchanged target and the moved actor are different entries. A port constrained to carry zero at every cut cannot carry that q in its profile. The realized junction becomes active inside the word.

Use the [frozen two-field definitions](../../obelisk-v7/core/Obelisk/Primitives.lean) on one meridian. For depths a<b the exterior cell at (r,h)=(b,1−a) and its exchanged interior point (a,1−b) have common setpoints with roles reversed. The three pairs (.3,.4), (.4,.9), (.4,1) instantiate the star. Profiles travel on these attachments by a supplied action. Field exchange alone does not enact a charge permutation.

Write s and q for independent active charges with B(s,q)=1. In site order X,Y,Z,Q the following word takes (x,0,s,q) to (x,0,s+q,q) for both x=0 and x=s. Here + denotes F7 other.

    Q→Y   X→Y   Y→Z   Y→Q   Y→Z   Y→X   Y→Q   Y→Z

The donor, junction, X and original carrier placements return. The Z charge changes. The witness uses only F19 for payload motion. A reverse arrow on an edge implements the inverse passage. This is an ordered word of local rewrites. The star has no linear order making all three edges adjacent, so a global raw braid total has not been assumed. Contrast the two-edge path Q–Y–Z. Its ordered total T_Q T_Y T_Z is invariant. The proposed target changes this product on s. Thus even an adaptive choice of path arrows cannot attain it. The alternate word in [Port.obl](port/Port.obl) has the same first visit, same directed multiset, same eight movements and identity terminal effect. The [search](port/trace.json) finds minimum eight in the joint star test and no solution when both profiles must be unequal at every meeting. With x=0, even a case-specific route on distinct profiles cannot restore all carrier positions. Permitting only positive comparisons freezes the initial state.

The underlying F19 rule gives permission-sensitive answers to two questions. Can a silent contact **generate** an independent direction from a closed one-dimensional span? No. Can it **relay** a direction incident elsewhere? Yes, given admission of the contacts. The stronger claim that such passage must occur is refuted by the rival and the blocked rule. [Finite witnesses and all assumptions](port/Port.md).

## 2. Remove the externally chosen word

The new closed selector uses x=0. The four sites remain identifiable. Color the carriers originally occupying Y and Q by 1 and the others by 0. This is the original physical spoke's membership, transported with the carriers. Supply read access to that membership at Y. This is additional access even if the underlying implementation already keeps carrier identity. Without that accessible distinction a repeated full profile at two consecutive cuts precludes the required deterministic next action.

Write ij for the current comparison of profiles at sites i,j. Exactly one of the six pair comparisons is positive on the orbit. Let c be the current carrier color at Y. On the sixteen reachable states let

    h = c AND YQ
    p = h XOR c XOR ZQ XOR YZ
    e = YQ XOR h

Here e is the release event. The following are the five action flags.

| Contact | Flag |
|---|---|
| Q→Y | ZQ |
| X→Y | YZ |
| Y→Z | XZ XOR p XOR e |
| Y→Q | XY XOR h |
| Y→X | XQ XOR p |

The calculation checks p = c AND XQ on this domain. Using two separate products would overcharge the selector. On these rows h+p=c+ZQ+YZ, so the bank shares one change. [Choose.obl](Choose.obl) refutes formation at zero and constructs it at one. This conclusion concerns the supplied comparison panel. The expanded update has its own cost.

| Completed contacts mod 8 | Sole positive pair | c | Next contact | e |
|---:|---|---:|---|---:|
| 0 | ZQ | 1 | Q→Y | 0 |
| 1 | YZ | 1 | X→Y | 0 |
| 2 | XZ | 0 | Y→Z | 0 |
| 3 | XY | 0 | Y→Q | 0 |
| 4 | XQ | 1 | Y→Z | 0 |
| 5 | XQ | 0 | Y→X | 0 |
| 6 | YQ | 1 | Y→Q | 0 |
| 7 | YQ | 0 | Y→Z | 1 |

The first column is for auditing. The selector never reads it. From the specified seed, evaluation reconstructs the eight-contact word, switches s to s+q, then restores s on the second traversal. [The orbit calculation](close.py) chooses every edge before comparing the resulting sequence with the witness. The .obl program checks the transition on the sorted inductive domain, with no action column as input. The profile and four color bits evolve on a cycle of 16. The comparison and action sequence has period eight. The [Core quotient](native/selection.receipt.json) has eight classes for the release observation.

**One bit is exact at this cut.** After contacts four and five the profiles are identical even if every profile is read. In one case the next arm is Z and in the other it is X. At least two tags are necessary. One middle bit suffices and the complete 16-coloring test leaves 0101, 0110 and their complements in site order. Reading this bit costs one binary observation. Representing its motion uses four binary slots with two ones, hence at most six color placements. The identity of the four individual carriers would permit 24 permutations. Carrier conservation, availability of the role test and permission to cross equal payloads all matter. The color is not a free hidden instruction pointer.

## 3. Two changing directions with a fixed shared port

[Prior expanding-return construction](../../obelisk-v7/research/v7/delta-20261217-morning/exchange-visibility/Capacity.md) uses three live rational registers, a fixed exchange word and a binary detector. Its checker was [replayed](proof/capacity.log). The construction below uses two changing addresses, two fixed reflections and equality-controlled selection. This trades one register for explicit branching. It makes no minimality claim against branchless words.

Take the rational projective reading of [the port law](../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean). Its [free progression](../../obelisk-v7/ObeliskV6/Analysis/Port/Derive.lean) uses that additional law and distinct anchors. In the affine chart, R₀(w)=−w and R₁(w)=2−w are harmonic exchanges about (∞,0) and (∞,1). Both fix ∞. The shift D=R₀R₁ subtracts two. Use the fractional linear change

    f(w) = 1/2 + 1/(8w+4),      I=f(∞)=1/2,    O=f(0)=3/4,    A=f(1)=7/12.

Every attained integer has f strictly between 0 and 1. The reference f(−1)=1/4 is R₀(A). These are coordinates on one explicit realization. The ordered depths of the two outside ends and I give two exterior cells and their two exchanged interior partners. Every committed state straddles I. The common port is fixed. The intermediate reflection computations are algebraic evaluations. Requiring each internal arithmetic node to be a physically committed cell would add an obligation.

This example also uses the exact involutions in [the physical chapter](physics/Bridges.md). In r=5w/8−1/2 the two actions become −r−1 and −r+1/4, induced respectively by the matrices A and B in that chapter. Their product shifts r by −5/4. This is the off-port motion of [SharedPortMemory](../../obelisk-v7/core/ObeliskV6/Bridges/SharedPortMemory.lean). A fixed common direction can coexist with motion that its own read never detects.

Start (u,v)=(−1,1) with signed odd u,v of opposite sign. One release commits F by the following exhaustive cases. Evaluate both outputs on the old pair.

| Condition | F(u,v) | Harmonic evaluations |
|---|---|---:|
| v=1 | (−1,2−u) | R₀(v), R₁(u) |
| u=1, v=−1 | (−1,1) | R₀ on each |
| u=1, v<−1 | (−v−2,−1) | D(R₀(v)), R₀(u) |
| Otherwise | (u−2,v−2) | D on each |

The third condition only needs u=1 and v≠−1 after the first two guards. All three tests are exact equalities. The map preserves the domain. For J(u,v)=(−u,−v), one has F J F = J. In the ordinary case both shifted arguments avoid the reverse boundary and the second shift cancels the first. The first and third cases exchange under J after a step. At the seam JF fixes (1,−1). Hence F⁻¹=JFJ on the full signed carrier. This reverser is constructed. It is distinct from assuming charge conjugation as a field operation.

The supplied coupling is e=1 enacts F and e=0 retains the two addresses. It has no time, schedule index, random bit or external input. The finite star acts independently of the address pair. The full step is invertible on the stated domain by recovering the preceding star, reading its release bit and undoing F if necessary. This is one-way coupling. Feedback from the two growing addresses into the selector has not been assumed. [Coupled.obl](Coupled.obl) combines the actual decision with both register updates. [Transfer.obl](Transfer.obl) separately checks both release laws and reversals. Native Core evaluated reflection words on exact rational ports, with 3,200 placements checked under both laws. The unbounded theorem is the induction below. The finite evaluator has finite arithmetic limits.

## 4. A one-bit response of unbounded rank

In the forward component put u=−2x−1 and v=2y+1. One release sends (x,y) to (x+1,y−1) for y>0 and to (0,x+1) for y=0. Read only [v=1] immediately before each release. These are local events. Integer indices below count events retrospectively.

Starting at (0,0), row i visits (0,i),(1,i−1),…,(i,0). The row contains i+1 configurations. Thus its last configuration is at release index

    tᵢ = i(i+3)/2,       tᵢ₊₁ − tᵢ = i+2.

The hits are 0,2,5,9,14,20,27,… . At contact resolution the reading e AND [v=1] hits at zero-based indices 8tᵢ+7. The first contact has bit zero. All indices are audit coordinates. No comparison with the index drives the rule.

**Necessity.** Equal full futures at two ages would make the intervening shift an eventual period. Recurring ones with strictly increasing gaps exclude any such period. Thus the first N ages need exactly N predictive labels for their full futures. The lower bound holds even for a decoder of unlimited computational power. Indexing those N possibilities attains the finite-set bound, with no claim that acquiring the index is free.

**A stronger finite obstruction.** Fix any n. Choose a hit t with the two neighboring gaps greater than n. For i,j=1,…,n start at t−i and ask the bit j releases later. The response is [i=j]. All current outputs are zero. This is an identity submatrix of the matrix of continuation answers. Thus no fixed finite linear realization can generate the exact sequence. A hidden Markov model with d states factors that matrix through d coordinates. A fixed d-dimensional quantum channel factors probabilities through at most d² real operator coordinates. Both bounds fail for large n. This argument concerns one homogeneous evolution and fixed readout. It does not exclude nonlinear analog state spaces.

Even approximation by uniformly accurate finite stochastic state models has an obstruction. If every hit probability is at least 1−ε and every miss at most ε, ε<1/2, the predictive probability vectors for those n preparations must be pairwise at total variation distance at least 1−2ε. A common stochastic continuation cannot increase total variation. A finite-dimensional probability simplex is compact and has a finite packing number at that separation. This rules out uniform accuracy across all ages and delays. Finite-horizon fits and average error are different targets.

**Exact window count.** For h≥1 the number of length-h release words on this one-sided orbit is

    P(h)=1+h+Σᵢ≥0 max(0,min(i+1,h−i−2))=1+floor((h+1)²/4).

Zero and each singleton occur late. A window with at least two ones identifies its first hit i from the gap i+2. Its first hit offset can run from zero to min(i,h−i−3), constrained by the preceding hit and by fitting the next one. These possibilities are disjoint. Summing the increasing then decreasing run gives the formula, checked through h=128. Predictive classes are unbounded while log₂(P(h))/h tends to zero.

## 5. Controls and costs

| Resource | Charge or result |
|---|---|
| Seed | Two initial independent charges, zero profiles at X,Y, three star arms, a specified two-color role assignment, three projective references I,O,A and two initial directions derived from them. Fixed rule description and coupling. |
| Current observations | Six pair comparisons plus one membership read for the star. On the projective side compare v=A, u=A, v=R₀(A). Labels X,Y,Z,Q are fixed physical roles. |
| Contact | One selected F19 movement per evaluation. Eight movements per release. A straight evaluation makes 48 pair queries and eight tag reads per release. Six binary-plane comparisons take up to twelve products per contact if implemented with two-coordinate Boolean forms. |
| Gate accounting | One shared change for choosing the partner and release from the observation bank. The explicit expanded binary update uses 11 changes and 30 branches including selection, excluding audit columns. Each branch costs at most one further product. This is an upper bound, separate from primitive F19 accounting. |
| Projective update | Four reflections on an ordinary forward transfer, two on return. Through N releases, the total is 4N−2·#{i : tᵢ<N}. Holding the registers between releases also needs the coupling test. |
| Binary realization | Width w per signed address. The supplied unoptimized forward candidate uses 3w products for equality, one for the seam, 4(w−2) carry products and 5w branch products. The release mux adds 2w. The pulse AND costs one. At w=6 the full Coupled source uses 37 changes and 42 branches including the selector, excluding audit expressions. A reusable register implementation additionally needs two current w-bit slots and either scratch or an in-place schedule. |
| Address growth | At release N the row i is Θ(√N). The two signed integer lengths are O(log N) bits together, with worst-case lower bound Ω(log N) already forced by predictive classes. The rational depths have numerators and denominators O(√N). Consecutive same-side addresses approach within Θ(1/N). Fixed absolute resolution cannot distinguish the entire orbit. |
| Time and space | In signed progression coordinates, equality and a constant number of unit shifts cost O(log N) bit work per release, O(N log(N+2)) sequentially, O(log(N+2)) working storage, excluding retained output. With binary N, that sequential bound is not polynomial in the input length. A direct bit query tests whether 8N+9 is an odd square ≥9 by integer bisection, polynomial in log(N+2). This decoder receives N externally as a mathematical query. The machine never reads it. |
| Observation and repair | Twelve quiet starting ages give minimum eleven individual future probes or four preformed XOR pools, via both Core and the local suite. Four output wires do not mean four physical looks. A streaming observer can collect the twelve successive answers in twelve releases. The literal pools use 20 input occurrences and 16 binary XORs by direct separate folding after removing zero terms. A stored four-bit output still has to be formed. |

**One-way controls.** Hold the same addresses and seed but replace R₁(u) by R₀(u) on forward returns. Use the reflected rule on the reverse component. This fixed-size control has one forward configuration from that seed and emits a one at every release. The growing rule alone creates new necessary futures. The passive no-growth control changes only one reflection at each forward return. Removing the positive charge comparison leaves no selected contact under the stated flags.

**Matched Shannon experiment.** Wrap the first m rows into a cycle of N=m(m+1)/2 phases, odd m≥3. This deliberate finite periodic model is separate from the infinite trajectory. Assign uniform unknown phase. The ramp and an equally spaced control each have m positive positions, the same transition permutation, N phases and one bit of readout capacity. Both have instantaneous Shannon entropy h₂(2/(m+1)). The regular word has period (m+1)/2. The ramp's single unit gap at the wrap forces primitive period N. Their predictive class counts differ by m. Native Core verified all 15 pairs through m=31. Fixed known initialization has zero ensemble entropy. Unknown uniform phase is a supplied distribution. A binary observation need not carry one full bit on average.

At m=3 both output entropies are exactly one bit. The six-state ramp has six predictive classes and the regular control two. With uniform lift within each present answer the difference between the two columns' probabilities of a one is −1/3 at lag five and 1 at lag six for the ramp. No stochastic postprocessor can do that, since total variation contracts. Both microscopic evolutions are permutations. A nonzero composition defect alone would only disprove the specified semigroup, so this stronger test matters. [Exact dynamics](native/shadow.receipt.json).

## 6. Where the other research meets this proof

[Session lineage through the original fourteen reductions](../overlap-order-01a2915b/Concordance.md) · [Previous endogenous law](../endogenous-01a2915b/Boundary.obl) · [All 32 definitions](../overlap-order-01a2915b/Words.md) · [Complexity definitions](../overlap-order-01a2915b/Complexity.md)

The shared test is whether a present equivalence survives the actual allowed future. The original electric and magnetic loops, phase obstruction, 64-class retained representations and complete fusion returns required different questions about hidden signs and ordered transformations. A classical tag on this star gives neither a coherent phase reference nor equivalence to that signed representation. F19 provides a passage. F20 still distinguishes a permitted interaction from a selected occurrence. F21–F22 make a later separating answer decisive. The present tag makes one instance of selection executable. Repeated finite selection alone is periodic. Unbounded growth enters through the range of the attached directions.

The [physical comparisons](physics/Bridges.md) work out the common-port transport, indivisibility, Kramers–Wannier non-invertible defect, curvature after redistribution, light, orthogonality, angular gravity and the stress comparison. The [binary-line calculation](growth/Growth.md) pays with growing spatial support instead of fine rational precision. It uses synchronous layers and is a separate control. The two-register construction requires no global time coordinate. It supplies the causal dependency from the star to the address transfer.

There is no deduction of a metric, quantum coherence or a gravitational field equation from the bit count. The unifying statement is operational. A quotient is a sufficient state only if its hidden differences stay hidden under every granted continuation, including accessible changes of the comparison frame. Which contacts are physically available, which carrier roles travel with them, and which projective outputs are actually fed back are the outstanding admission questions.
