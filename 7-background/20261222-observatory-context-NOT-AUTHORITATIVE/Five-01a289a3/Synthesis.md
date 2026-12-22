# A price can stop changing long before the memory bill does

In COPY, two quantum experiments have the same price today. Each can be realized with local dimension four. Add the same five relationships to both and ask again. One still costs four. The other now costs sixteen. No choice of four or fewer additions could have exposed a difference between those two starts. The extra relationship had a consequence before there was a way to see it in the price. X012

Now turn that example around. Suppose a machine has learned **every distinction that could ever change the answer**. How much additional room does it need to go on updating what it knows?

| Number of additions allowed | Distinguishable forecasts | Minimum reversible dimension |
|---:|---:|---:|
| 0 | 3 | 3 |
| 1 | 475 | 572 |
| 5 | 23,713 | 265,345 |
| 8 | 23,713 | 2,183,441 |
| 20 | 23,713 | 3,219,740,635 |

**The forecast stops growing at five. The reversible memory keeps growing with eventual leading term (286 / 11!) T¹¹.** The apparent doubling in the first few rows eventually gives way to polynomial growth.

This is the strongest quantitative connection I found across the six investigations. The middle column comes from COPY. I derived the last column by extending the prior-art session's full-state recurrence to partially observed systems, using the joint-record session's reversibility argument and ONE BIT's distinction between a current answer and a usable future state. The construction uses COPY's existing two-cell price table. It asks for the exact price at any chosen stopping point, all starting menus, one fixed reversible transformation per allowed addition, and no discarded memory. The result counts states of the **machine forecasting the price**. The system whose price it forecasts still costs only 4, 8 or 16. [Derivation and checks](Copy.md) · [General proof](Reversible.md)

## The same question asked six ways

Two fields meet at a boundary. The dualities emerge. To turn that starting point into a deduction, say what each side can supply, what must emerge, and which further meetings must still be possible. The six sessions successively remove different assumptions about those three things.

| Study | What can be identified | What can still differ |
|---|---|---|
| [Otherness](readings/O.md) | All comparisons in the current language | A hidden partner, a missing probe, or the law of a named third |
| [Joint record](readings/J.md) | The complete final relational state | The past that produced it and the reserve needed to reverse it |
| [CLOCK](readings/C.md) | A command sequence or a permutation of sites | A carrier, an exchange square, or a phase on regrouping |
| [ONE BIT](readings/B.md) | The full clean probability law | Response to faults and precision at rare branches |
| [Prior art](readings/P.md) | Every permitted substitution into a recursive expression | Private copies, unobserved history and the probability assigned to it |
| [COPY](readings/X.md) | Today's optimum or the solution for one cut | Every future optimum, or a single realization that works on all cuts |

There is a common mathematical test. Let x be a possible past, r(x) the record that reaches a decision, c the evidence arriving there, and A(x,c) the set of acceptable answers. If the decision has no other access to x, a decoder exists exactly when

    for every record l and context c,
    the intersection of A(x,c) over all x with r(x)=l is nonempty.

Necessity follows because the decoder must give one answer. Sufficiency follows by choosing a member of each intersection. Impossible contexts impose no restriction. If several answers must be delivered by the same strategy, the object in the intersection must be a whole compatible strategy. This small change of quantifier explains a large part of the evidence. B013, J058, P033, X026

For unique answers to all common future tests, the coarsest possible record identifies two histories exactly when all those tests agree. Reuse requires the record to update under each allowed operation. The future quotient does this automatically when tests are closed under prefixing. For two inputs, substitution must work in each slot. For a finite deadline the classes change with the remaining time, and a stationary machine must pay for whichever distinctions it uses to keep track.

**How to compact.** On a common domain, merge questions when each answer recovers the other. Keep only the stronger one under one-way recovery. When neither suffices, take their joint record. To price the extra exact information, count the largest number of distinct second answers still possible at a fixed first answer. The allowed pairs 00, 01, 11 give two incomparable binary questions with only three joint possibilities. Four possibilities would permit free recombination. Statistical independence needs a distribution. Geometric orthogonality needs a pairing. These tests are different, and none follows from using different words for the questions.

## The first split is between invisible and absent

On three mutually other axes A, B, C, the recursive binary comparison identifies A with B+C, B with A+C, and C with A+B. All three pairs differ by the same silent vector A+B+C. The [native comparison](receipts/radical.json) recovers six masks and three profiles. Swapping each pair changes all six masks while leaving every allowed reading unchanged. P033

O039–O047 explain how much of such a difference can ever be read. In an alternating space the radical R is the set pairing to zero with everything in that space. Supply an extension and a family of new readouts. Restrict those readouts to R and include the ones obtained by pulling them back through permitted controls. If their span has rank k, exactly 2ᵏ classes of hidden displacements can be distinguished. A basis attains k binary readings on repeatable preparations. No old readout leaves rank zero by merely running more old controls. [Proof and controlled quantum realization](weaves/Structure.md)

A coherent experiment can expose a commutation sign by comparing the two orders against a phase reference. X007 and X017 show why this successful realization cannot be promoted to the optimum of every physical problem. A signed Pauli prediction of 32 can be realized in 16 unrestricted dimensions in the calibrated example. In a separate construction general operators achieve 64 where central commutators require 128. The signed equation family amplifies a related gap to 64ᵏ versus 128ᵏ. Dropping its signs admits the identity solution. X018–X024

The same distinction protects the original quantum memory problem. J001–J003 beat random discard by more than 7.8 percent in the leading **saving** for the tested Majorana observables under a shared physical cut. A low-rank filter that still preserves every occupation label cannot claim that saving. The reported variational characterization leaves the unrestricted coefficient unevaluated. A minimum exact reversible dimension for deterministic labels cannot answer an approximate channel question.

## A shared rule can fail even when every pair agrees

COPY's four-row example supplies the shortest bridge to Otherness. Label rows by two bits a,b. The questions a, b and a XOR b partition the rows into three different perfect matchings. On a two-row fibre a fair sign takes opposite values. So does a bit recovering the row. Any two matchings form a four-cycle and admit such a bit. All three together form the complete four-vertex graph and do not. This equivalence stops at larger fibres, where a balanced sign may leave many rows unidentified. X026

Now use the 82,944 actual square states in O059. Each of the 2,880 panels in its final restricted family leaves at most pairs. One panel-specific bit always suffices. Four states conflict pairwise across different panels, so a common code takes two bits. A common list of literal tests takes four. P036's example with triples is a different panel. There is no contradiction.

I asked how much the encoder must know about the question. Knowing the ZW mask suffices for one bit. Knowing only XY does not. Every pair of ZW masks admits one common bit across all XY choices. Yet a binary instruction based on ZW cannot select between two one-bit encoders for the entire family. **Forty-eight explicit triangles force inconsistent choices.** Native Obelisk counted zero assignments. Twenty choices suffice by construction. The minimum lies between three and twenty. [Proof, data and code](Square.md)

This is also why the end of COPY matters. X037 fulfilled 11,550 subset obligations in a single construction that still failed 485 full cuts. X038 correctly withdrew the common quadratic quotient as a new attack. Excluding the exceptional triangle cannot exclude all other nonlinear menus without a theorem forcing them into that branch. The unrestricted eleven-site problem remains open between 2³⁰ and 3·2²⁹ settings. Likewise the square minimum remains 27–29. Neither the shared-code result nor its partial-information extension closes the panel redesign problem.

## Once the forecast is fixed, what controls the cost?

J064 supplies the counterexample to unconditional conservation. A five-site graph rule deletes links between vertices that each have a missing neighbor. Two nonequivalent graphs converge to the same connected star. Forty-one named graphs can land there. If the graph is the entire state, there is nowhere else the lost difference has to go. If the same step is implemented reversibly and must look settled for T updates, each of the forty changing inputs at each positive age needs its own place behind the displayed star. Add the settled start. The exact count is 1+40T. Asking only whether settlement happened reduces the count over the settled answer to 1+T. Asking only about the unchanged hub reduces it to one.

P036 showed how to count when the whole state must remain visible. The generalization here also allows the observer's future questions to expire. At each layer partition states by the answers still due. For each destination compare the space already occupied with the space demanded by all predecessors of each single command. Take the maximum. One command must keep its predecessors apart, but different commands may reuse the same destinations. Extend the resulting partial permutations one layer at a time. Exact deterministic answers force orthogonal quantum supports whenever a common suffix separates them, so the same minimum holds for a fully charged unitary machine.

Three different growth regimes follow.

- **Permutation on the predictive classes.** One realization of the quotient works forever. C031's period-16 run can have just four distinct command futures. Exact transport information can require all sixteen.
- **Only additions.** A strict change can only climb the order of closed menus. Every arrival under a given addition lands at a fixed point of that addition. The count at a class increases by the largest incoming sum from strictly lower classes. Repeated summation raises the eventual polynomial degree by one for every strict level. The two-cell closure has a longest path of eleven such moves. The maximizing predecessor sums give weight 286 at the top.
- **Replacement.** Writing either zero or one to one visible bit also uses two individually idempotent maps. Each can undo the other's visible effect. The cost becomes 2^(T+1) despite just two predictive classes. With error ε below one half, the fully charged system still requires at least (T+1)(1−h₂(ε)) bits of log dimension, where h₂ is binary entropy. Conditioning on the later writes allows their reversal and tests each earlier bit. [Information bound](weaves/Resources.md)

The controlling distinction is whether commands can repeatedly replace one another's results. Idempotence of the individual commands cannot decide that. The four-phase experiment in the reader lets this distinction vary while leaving every initial forecast class unchanged. External control of k out of four phases gives k/4 bits per update of asymptotic capacity growth. The completely fixed schedule still incurs linear growth in dimension. This is a constructed test using the 0011 pattern, separate from CLOCK's quaternion derivation.

## A direction can stay fixed while precision changes

ONE BIT's clean five-command experiment already has full linear predictive rank three after one report. Its coordinates can be taken as 1, cos 2θ and sin 2θ. All longer clean effects remain real symmetric two-by-two matrices. A continuum of rays, three linear coordinates, and a two-level quantum realization describe the same experiment. B012–B013

Nevertheless a selected continuation of m filters amplifies a likelihood ratio on the scale of 1005.04ᵐ. Under the stated exact joint accounting the peak deficit P and dark population suppression b satisfy b+P ≥ m log₂(1005.04…) using the unrounded rate. Devices can agree on all clean trajectories and disagree on physical faults even when the permitted preparations collectively occupy the full space. New tests can change the required precision without enlarging the clean linear span.

Even the settled flag changes character under error. With an exactly fixed settled ray and a single terminal read at any chosen age, exact settlement of a binary flag needs T+1 hidden levels. Fixed positive error below half permits and requires order log T levels. The construction disperses return amplitude over phases. Finite-dimensional recurrence supplies the converse. Repeated monitoring or answering arbitrary overwrite commands has different obligations. [Derivation](weaves/Dynamics.md)

## Which distinctions belong in the construction?

CLOCK's last turn reverses the interpretation of six earlier cases. Each failed to do the job of a full controller. Each is exactly a pairwise intersection of two quaternion graph boundaries. The four graphs meet in six cyclic order-four pairs and share a central order-two subgroup on each triple. A distinction can be insufficient for one role and necessary for another. C032–C033

On the specified composite, both twists give two sites and four simple endomorphism lines. In the untwisted case both exchanging lines square to identity. With C76 both square to the central sign. **The same visible permutation has two different laws of composition.** A coherent Pauli order sign alone cannot force this higher law. Ordinary Pauli multiplication is associative.

The 15,360 reported bracketings agree on object multiplicities. That leaves the maps comparing the decompositions. In the four-site, one-dimensional-per-site model, respecting both marked exchanges reduces the possible permutations to four translations. The two phase ratios must cancel on backtracks and agree around every square. When they do, fixing one phase fixes the rest. This is an exact reduced test for candidate maps. It still leaves a scalar per connected sector and does not construct the categorical pentagonator. [Proof and finite check](Coherence.md)

## What the premise leaves open

A distinction may be definable without a permitted operation that reads it. A legal operation may never occur. A returned share may certify every recruited participant while missing a participant who was never recruited. A controller may generate its own instructions while synchronized copies reproduce every observation. A five-step compatibility cycle does not assign seconds to its edges. O020–O022, J055–J063, C031, X025

Even perfect future agreement does not assign historical weights. In the path–triangle example p and 1−p give the same pooled endpoint probability p(1−p) while assigning different weights to pasts. The stronger fair-law result requires recursive reproduction, full support and finite global predictive rank. A three-state local repertoire can support unbounded stacks, defeating the inference from finite local rules to finite global rank. P020–P030. Likewise the geometric work needs additional conditions on flux, reference access and coupling. J010–J018 do not derive a physical clock, gravity or a compulsory arrow of time from comparison alone.

The practical rule I would carry forward is to require a separating continuation before declaring a new observable distinction, a shared implementation before declaring a family realizable, and a stated physical constraint before assigning its cost. The six sessions show how each step can fail. They also show how to tell when it succeeds.

## How to audit this synthesis

The six readings preserve the chronological claims and corrections. The three cross-session reports develop [structure](weaves/Structure.md), [dynamics](weaves/Dynamics.md) and [physical resources](weaves/Resources.md). The [coverage note](Coverage.md) documents all 243 entries, the three in-flight completions, the limits of the native computation and the independent checks. The annotated continuation audit itself merged X037 with X038 until the retraction was retained. That is why both turns are here.

New general arguments in this study are written proofs with computational checks. Historical Lean results are attributed to their sessions. No external priority conclusion is claimed.
