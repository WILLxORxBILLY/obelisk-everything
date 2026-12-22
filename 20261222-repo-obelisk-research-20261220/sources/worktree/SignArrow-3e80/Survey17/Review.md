# What changes when a system reads its own order?
17 December 2026 · SignArrow · [Session ledger](coverage.tsv) · [Checks](audit.txt) · [Interactive experiment](index.html)

## The case for this thread

The [earlier six-cycle proof](../Internal/Proof.md) prices the memory for a visible trajectory. A trajectory does not specify what the same device does when a partner acts on its record. The following results separate the two questions.

* [Reciprocal relay](../../opposite-pooling/Quantum.md#3-visible-stochastic-processes) exhibits different divisibility verdicts for the same gate under different reading schedules. Its other gates show that measuring need not restore divisibility. The monitoring counterexamples also separate readability from divisibility.
* [Participant reconstruction](../../participation-trace/reconstruction/README.md) recovers a graph from alternative executable words up to length three under its own turn law. It assumes repeatable counterfactual queries. [Continuation readout](../../continuation-readout/synthesis/Review.md) asks which original-frame distinctions any internal comparison can actually expose. These are the right experimental questions for a quantum writer.
* [Reversible orientation](../../consciousness/interior/ORIENTATION.md) uses a third reference to certify a directed encounter. [Autonomous registration](../../frontier-compositional/research/first-return/probes/free/feedback/compose/crosscheck/registration/Results.md) builds a write from positive production using a specified witness and rule. Neither result supplies an inexhaustible fresh environment.
* [Origin and additive records](../../witness-encounter/compass/README.md) separates construction history from recoverable invariants. In the writer the first mover survives the missing stage. A phase can survive beyond the visible pair.
* [TwoBoundaryReadings](../../../obelisk-v7/core/ObeliskV6/Bridges/TwoBoundaryReadings.lean) compares equivalence relations on words under a reusable history, blindness, an odd central crossing and a shared order bit. Its two-reading criterion for regular Q₈ × C₂ and C76 does not apply automatically to the six-cycle. The relevant idea is to compare which histories each permitted experiment equates.
* [The entropy work](../../../obelisk-v7/ledgers/dec17.md) concerns a different optimization. A moment bound by itself says nothing about which interventions restore a phase. This thread has a smaller exact experiment available.

## The Visibility Budget Theorem

Use the [Even Memory Theorem](../Internal/Proof.md) contract. On every two-blank cycle let P swap the blanks, and let m_b(s) be the marked neighbor of s reached by first mover b. One autonomous equivariant unitary acts on the visible states and a fixed hidden register, initially pure and invariant. At each step j from 1 through N, starting at s, require the visible matrix on the ordered basis m_b(P^(j−1)s) to be

    ρ_j = ½ [ 1   c_j ]
            [ c_j  1  ]       0 ≤ c_j ≤ 1.

No interventions occur during this specification. All other visible entries vanish. Set p_j=(1+c_j)/2 and L=Σ p_j. The minimum hidden dimension is

    d = ⌈L⌉ + ⌈N−L⌉.

Thus d=N if L is integral, otherwise N+1. In the exchange-only hidden representation the complete feasible region for the even and odd dimensions is d₊≥⌈L⌉ and d₋≥⌈N−L⌉. In particular two half-visible steps need three dimensions, whereas both the fully coherent and the fully dephased two-step profiles need only two.

**Proof.** Fix a blank s and align the N endpoints by starting at P^(j−1)s at step zero for the jth experiment. These N joint vectors are mutually orthogonal. Cancelling common powers of the unitary pairs an initial blank with a positive-time marked state. A symmetry exchanging roles fixes s and Ps, and interchanges the two marked neighbors. Let R denote its hidden action. The vectors have the form

    (|m₀(s)⟩ a_j + |m₁(s)⟩ R a_j)/√2.

The a_j are orthonormal, R²a_j=a_j and ⟨a_j,R a_j⟩=c_j. Thus their squared projections onto the ±1 eigenspaces are p_j and 1−p_j. Summing yields the two dimension lower bounds by orthogonality. This still bounds total dimension if endpoint permutations act on memory too.

For attainment append ⌈L⌉−L to the p list only if the sum is fractional. There is a real orthogonal projection Π with this diagonal. To prove it, replace two fractional entries x,y by u=min(1,x+y), v=x+y−u. Induct on the number of fractional entries, starting with a zero-one diagonal. At least one replacement is an endpoint 0 or 1, so the corresponding off-diagonal entry of the projection vanishes, by Π²=Π. Rotate these two coordinates with squared cosine (x−v)/(u−v) to restore x,y. This proves the construction. Set R=2Π−I, let a_j be coordinate vectors, and choose an invariant initial vector e in the positive eigenspace. Endpoint permutations act trivially on memory.

Use the orthogonal branch slots

    q(j,s,b) = |m_b(P^(j−1)s)⟩ R^b a_j.

Different b have disjoint visible support, and equal b have orthogonal memory at different times. Their symmetric combinations cycle from blank with e through steps 1 to N and back. Their antisymmetric combinations cycle separately from 1 through N. Fix the unused complement. The resulting single unitary is equivariant and tracing memory gives the prescribed matrices. Extra sectors may be left idle. This argument establishes the result for arbitrary real profiles in [0,1]. It assumes unrestricted joint unitaries with the stated path outputs.

## The Hidden Return Theorem

Take N=2 and c₁=c₂=0. The least memory is a qubit, with exchange X and initial state |+⟩. For each blank s, put B±=|s⟩|±⟩ and q_j±=(q(j,s,0) ± q(j,s,1))/√2 with a₁=|0⟩, a₂=|1⟩. The following two writers have identical passive evolution on all coherent superpositions of initialized blanks for all times. Nevertheless a single intermediate order read and a visible blank check distinguish them.

| Sector | Writer I | Writer II |
|---|---|---|
| Symmetric | B+ → q₁+ → q₂+ → B+ | same |
| Antisymmetric | q₁− ↔ q₂−, B− fixed | B− → q₁− → q₂− → B− |

Use the same prescription on both blanks of every usable cycle. These are equivariant unitary permutations of orthonormal vectors, including the required sign on exchanged antisymmetric modes.

At step 1 or 2 project onto the two visible order sectors and ignore the result. The visible matrix at that instant does not change. Globally this operation converts q_j+ into an equal mixture of q_j+ and q_j−. On step 3 the symmetric part returns to B+. Writer I keeps the antisymmetric part marked. Writer II returns it to B−. Consequently

| Test at step 3 | I | II |
|---|---:|---:|
| Visible blank without read | 1 | 1 |
| Visible blank with read | 1/2 | 1 |
| Exact initial joint state with read | 1/2 | 1/2 |

The two machines are indistinguishable by any passive snapshot on the promised preparations. One intervention suffices, and zero cannot. The visible experiment separates distributions, without perfect single-shot identification. By **Obelisk.recovery_iff_constant_on_fibres** the post-read blank probability cannot be decoded from the full passive prediction table on this two-device family. One binary label repairs this failure by the same criterion.

**Sharp interval.** Replace the antisymmetric closing step by q₂− ↦ cos θ q₁− + sin θ B− and B− ↦ −sin θ q₁− + cos θ B−, keeping q₁− ↦ q₂−. The visible blank probability after one read is (1+sin² θ)/2. The full interval [1/2,1] is sharp even allowing other completions with perfect passive return. Half the read mixture is the original state and must return. The exact initial joint-state probability stays at 1/2 since the other component remains orthogonal.

**A way to run the test without discarding a meter.** At a marked step use the order bit to flip an initially |0⟩ meter for b=1. Exchange on the meter can be chosen to interchange the two pointer states if the write is specified as an isometry on its prepared sector. For a simple fully symmetric implementation use a three-state meter with invariant ready state and two exchanged pointer states. For branch b exchange ready with pointer b, leaving the other pointer unchanged. This controlled operation is reversible and equivariant. Isolate the meter through the final blank test. The same probabilities result. Undo the write immediately instead and the return is certain for both writers. The meter and the timing of the intervention are supplied resources. This does not yet give an autonomous native reader.

## What to prove next

Classify the minimum joint memory for the writer and a reader built from the two actual partners. Fix a single repeated gate. Make its read decision depend on a reachable internal condition. Specify what is accessible at each interface and whether a result has to survive reuse. Test three continuations, leaving the order alone, copying it into a retained register, and coherently erasing that copy. Determine the feasible return probabilities and the minimum additional carrier for these three tests together. In particular, can the operational difference above be exposed using only the two local matching triples and their permitted comparisons, without a preassigned joint order projector? A global order projector is a strong resource because one local triple alone has only 9/14 optimal success for the stated uniform ensemble.

## Scope and verification

Local screen on December 17 around 08:06 Chicago. The ledger lists active and archived rollout segments including compressed files. Its final count is a count of matching event records, with duplicates and inherited items possible. ID reconciliation includes filename continuation suffixes. One embedded transcript lacks ordinary event structure. Its contents are not counted as a separate verified result. Cross-session reports are leads, with targeted source inspection rather than a rebuild. The local v7 checkout was read at 3737f335.

[Exact writer checks](audit.py) use integer matrices and rational probabilities for both blanks and both read times. The projection construction has a floating-point check on 5,460 profiles in addition to the written proof. [Output](audit.txt). The earlier reduced Lean suite and route checks were replayed. These two new theorems are written proofs, not Lean formalizations.

## The Four Local Alternatives Theorem

A single partner can implement the disturbance in the return experiment **without knowing which order occurred**. The sharp local costs are 4, 9 and 10 for the three contracts below. These are additional pointer dimensions, separate from the writer's own hidden memory.

Require a nondemolition write |x⟩ → |x⟩|v_x⟩ on a partner's local triple alone, with no starting frame or stage supplied. The pointer begins uncorrelated. Demand the same dephasing as the two-route order read for every individual usable blank at either marked stage, on arbitrary superpositions of its two routes. Coherences between different experiments are outside the contract. The writer's hidden memory is untouched. Retain the pointer isolated or trace it out.

Join two triples whenever they occur as alternatives for the same blank and stage on that partner. The finite check in [local.py](local.py) obtains the same graph for both stages. Exchange gives the result for either partner. It has 360 vertices and 540 edges. Each closed neighborhood is a clique of four, and there are exactly 90 components. In particular every edge needs ⟨v_x,v_y⟩=0 since this inner product multiplies the joint off-diagonal block, including the hidden memory. Four orthogonal vectors in a component are necessary and sufficient if arbitrary frame choices are allowed. An independent numbering of each component realizes this. In classical language, given the component, **Obelisk.recovery_iff_constant_on_fibres** requires exactly four symbols to recover its vertex. This is distinct from recovering a globally named order from the triple alone, which is impossible on the uniform experiment.

**Exact vector covariance.** Require v_{gx}=R(g)v_x for one honest unitary representation of endpoint permutations. The group S₆ acts transitively on the components. At the displayed component in the visualization the stabilizer H has order eight. Its action swaps two pairs independently, distinguished by whether a triple has one or two shared edges counted over its three pairs of matchings. Thus its four-dimensional permutation module decomposes as 2 trivial + α + β where α and β are the signs of the respective swaps. The four orthonormal vectors exist precisely when the restriction of R contains these multiplicities. Necessity follows by taking their span. Sufficiency follows by transporting an isometric H-embedding to every component, well-defined because two transports differ by H.

Here is the short dimension certificate. For the eleven S₆ irreducibles in [this character ordering](../Order/Proof.md), the rows give degree and the three restriction multiplicities.

    degree     1 5 5 9 10 1 5 5 9 10 16
    trivial    1 1 2 3  0 0 1 0 0  1  2
    α          0 1 0 1  2 0 0 1 1  1  2
    β          0 0 1 1  1 0 1 0 1  2  2

The checker constructs virtual characters from the natural representation, the representation on matchings, exterior squares, products and sign twists. It checks their orthonormality and squared degrees summing to 720. Positive degree and norm one give genuine irreducibles, and the squared sum proves completeness. Averaging each character against the three signs over H gives the displayed entries. No representation below dimension nine contains both signs. The first degree-nine representation suffices. If the pointer must **also start in an invariant pure ready state** add a trivial representation, making ten necessary and sufficient. A covariant unitary write exists because the initial and target subspaces carry equivalent representations, hence so do their orthogonal complements. No orthogonality between ready and written vectors is required.

These 9 and 10 statements impose literal covariance of vectors, including relative phases. They do not prove the same bounds for ray-only covariance, mixed pointers, local operations with side information or two coordinated writers. Choosing a single partner also fixes a role. A completely exchange-symmetric implementation using both partners is a separate optimization.

### Revised priority

The local experiment above answers the dephasing part of the earlier question. The strongest next target is the **joint intervention problem**. Classify simultaneous local, exchange-symmetric implementations of leave, retain and undo, preserving coherences across distinct starts whenever a true binary order measurement would. A local write may leak which triple occurred even if it mimics the correct dephasing separately on each pair. Determine the additional communication, coherent memory or shared reference necessary to remove that leakage. This distinction separates an accidental loss of interference from an actual reusable measurement of order.

## The Signalling Rectangle Theorem

The exact joint version already has an obstruction stronger than a local dimension bound. In the marked sector the order observable contains this rectangle, found by [a parity search](parity.py) and checked against the enumerated routes. Rows are left triples and columns are right triples.

| | {1,5,7} | {9,11,15} |
|---|---:|---:|
| {1,6,9} | A | A |
| {1,4,11} | B | A |

Let Π_A and Π_B project onto the two order sectors. A clean nonselective order measurement is Δ(ρ)=Π_AρΠ_A+Π_BρΠ_B. It must preserve **all** coherences within either sector. Prepare the left register in an equal positive superposition of the two rows and the right in one chosen column. All four basis combinations are legal marked states. The first column makes the left output maximally mixed on its two-row subspace. The second leaves it pure. Thus the right partner can signal to the left through Δ. Exchanging the argument between rows and columns proves signalling in the other direction.

Every product of local trace-preserving operations with arbitrary pre-shared entanglement and no communication is non-signalling. Tracing the other party's output removes its entire local channel by trace preservation. Hence **no such implementation exists at any dimension**, even if the measurement result is thrown away. A one-directional protocol fails as well. The argument applies to arbitrary coherent inputs on the marked span, with no side register revealing the choice to the other partner. It does not apply to a promise restricting tests to one starting blank at a time.

The two possible left outputs differ by 1 in trace norm. Any non-signalling approximation gives the same marginal for both choices. By the triangle inequality and tracing out the right output, on at least one input the full output has trace norm error ≥1/2, equivalently trace distance ≥1/4. This is a lower bound, without an optimality claim. The same holds in reverse. A joint projector therefore incorporates an interaction resource which is invisible to the passive trajectory and to the separate two-route dephasing test.

**Next exact target.** Determine the minimum communication in each direction and the retained local quantum memory for coherent order extraction and erasure on this 10,080-state promise. Supply an explicit protocol and a matching converse, allowing pre-shared entanglement as a separate resource. Seek the sharp error if communication is forbidden. The rectangle gives a starting converse, not an exact capacity region.
