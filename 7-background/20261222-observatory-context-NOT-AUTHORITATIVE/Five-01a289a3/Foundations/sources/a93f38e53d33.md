# When is another encounter compulsory novelty?

## The Predictable Encounter Theorem

Use the earlier binary comparison model with alternating nondegenerate pairing B. Fix internal charge x and reference q with B(x,q)=1. There are two legal partners q and q+x. Both compare positively with x. Their readings against q are respectively 0 and 1. If a reference must be a distinct participant, give that participant a separate copy of the same classical label. A stream of such partners can carry any binary word. The encounter can replace the current report with this reading or shift it into a rolling register. We assume availability of the comparison, stream, and update. Only their logical consequences are at issue.

Present the two partners in strict alternation. At steady operation the previous answer determines the next by complementation. The partners really differ, the report changes every time, and switching the partner changes the answer. No novelty follows from difference or change alone. A ring shift of a word and a fixed reference gives a closed reversible implementation with the observer accessing a prescribed window of recently passed labels. Only the phases of the selected word are admitted as preparations. Enlarging that family can change prediction.

## The Compulsory Novelty Theorem

Let X be the admissible world states, F the same world step throughout, R the complete accessible state of the observer with K possible values, and H the consequence of the current encounter. Include accessible clocks and references in R. Assume R(Fx)=u(R(x),H(x)). Anything else needed to determine the next state must be accounted for. If the only observation of interest is the next report, take H=R∘F. K counts distinguishable states, not bits.

Call a step novel if some admissible y agrees on the present R but gives a different H. This is the two-realization test. It means ambiguity at the observer's present information, without requiring randomness or a wrong numerical guess. The observer is not given an external step number. A clock known to the observer belongs in R.

Suppose the K+1 report sequences beginning at times 0 through K are pairwise distinct as infinite words. At least one of the first K encounters must be novel. Indeed two of the K+1 starting reports coincide, say at i<j. If every encounter before j were predictable, each report on the segment i through j−1 would force its successor. Reentering that report at j would force a perpetual cycle, so the two tails would coincide. This contradiction even forces different next reports from the same current report. By the update law their encounter consequences must differ.

The argument works on any suffix. If the report sequence is never eventually periodic, or has least eventual period greater than K, a novel encounter occurs in every K consecutive steps. No prior assumption of independent bits or probability measure is needed. The long-tail condition is sufficient and is not automatic. Unobserved changes elsewhere in the universe need never affect the reports.

For K≥2 the cyclic word 1,2,...,K−1,0,0 attains the deadline. The first K−1 transitions are forced and the first zero has two possible successors. It has least period K+1 since the symbol 1 occurs just once per turn. K=1 cannot have distinct report tails. For a primitive periodic word of period N the tail condition holds for K<N. An observer with free access to an exact phase variable can predict everything.

## The Charge Orbit Theorem

In the binary model a simple microscopic sufficient condition can be checked without assuming particular report tails. Let the incoming charge advance as y → Uy under a comparison-preserving linear bijection U on finite V. Let the report include B(q,y) for a fixed internal reference q. Assume the orbit of y has period N>K and the span of U^(−j)q for j≥0 separates the orbit, meaning no difference of distinct orbit members is perpendicular to that span. Then two different phases must eventually give different readings, since B(q,U^j y)=B(U^(−j)q,y). The preceding theorem applies. The comparison here permits both answers. If positive eligibility is required, it can be supplied by a separate comparison as in the first example.

For an explicit positive-only realization take a binary plane with basis x,q pairing to one and a separate 2m-dimensional binary space with basis e_i indexed cyclically, pairing e_i only to e_(i+m). Take their orthogonal sum. A cyclic shift of e_i fixing x,q preserves all comparisons. Partners q+e_i all hit x. The observer reads against e_0, obtaining one pulse per 2m encounters. This has exact period 2m, so every observer with fewer than 2m internal states reporting that bit and satisfying the update law faces repeated novelty. A one-bit report is sufficient to observe the effect. The orbit, fixed reference and restriction to the stated readout are physical assumptions. An observer directly reading the full index i has at least 2m states.

## The Memory Threshold Theorem

For a cyclic word of least period N with a distinct letters, let p(k) count the distinct contiguous k-letter blocks, with wraparound. A rolling k-answer history predicts the next answer for every phase exactly when p(k)=N. If each block forced its next letter, equal blocks would give identical entire tails, impossible at distinct phases. Conversely a unique phase determines the next answer.

Before saturation at least one block has two extensions, so p(k+1)≥p(k)+1 and p(k)≥min(N,a+k−1). Thus at most N−a+1 consecutive readings suffice. For a≥2, one run of N−a+1 zeros followed by each of the other a−1 symbols once attains the bound. Every window containing a unique symbol determines its phase, while the shorter all-zero windows can have two successors. For the constant cycle the least period is one.

In the interactive example 00010111, p(1),p(2),p(3) are 2,4,8. Every block of length one or two can lead to either bit. All triples identify a phase. The plot's vertices are actual ordered triples. A line joins histories sharing the retained suffix but predicting different actual successors.

## The Two-Sided Novelty Theorem

Count for each k-block w the number d+(w) of possible following letters and d−(w) of possible preceding letters. On a cycle, or on any two-sided stream over a finite alphabet, counting (k+1)-blocks by prefix and suffix gives

    sum_w (d+(w)−1) = p(k+1)−p(k) = sum_w (d−(w)−1).

This is an exact equality of excess alternative counts. It does not assert equality of individual branch locations or probabilities. In the binary case it counts ambiguous histories exactly. It holds even for an asymmetric word.

A stronger obstruction is available for any finite closed reversible model with fixed observer R. The map from worlds to ordered report pairs is x ↦ (R(x),R(Fx)). Replacing F by its inverse transposes the support of the pair relation over the full invariant family. Subtracting the number of reports from the number of distinct ordered pairs gives the same total branching excess in each direction. Thus immediate novelty can coexist with complete microscopic reversibility and stationary memory use. It does not force archiving.

## Scope and verification

The observer may learn exactly what was absent at the previous step and forget some other distinction. The separate Internal Archive Theorem requires retaining every earlier report as well. Neither arbitrarily long observable orbits nor indefinite retention follows from charge and otherness alone. The comparison model and additional dynamical assumptions above are explicit examples.

Run ./check.sh /path/to/built/obelisk-v6. Novelty.lean checks the equal-window propagation argument, the deadline before an incompatible repeated window, the finite-code bound for nonperiodic reports and the K-state encounter theorem. The orbit, counting, sharp examples and time reversal arguments are paper deductions. Run python3 verify.py for exhaustive primitive binary words through length 12 and sharp deadlines K=2 through 49. Open novelty.html locally. The optional test.cjs checks both directions at two widths with Playwright and macOS Chrome.
