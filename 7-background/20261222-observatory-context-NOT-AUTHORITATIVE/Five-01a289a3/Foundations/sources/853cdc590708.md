# When a comparison becomes a return

[Main proof](Probe.lean) · [Biased fixed laws](Bias.lean) · [Exact enumeration](check.py) · [Earlier return and clock results](../elapsed/README.md)

**Result.** With a specified pairing rule, recursive comparison has an exact memory cost. With the earlier erasure condition, it has a unique output law. Forward recursion admits every interior source rate. Even requiring exact reproduction of the source at every level admits every interior first-letter rate once erasure is removed.

## What the interaction supplies

Start from the [three-position exchange](../actual/Native.lean). A path P permits no graph change, or a change to a triangle T. At T a change back to a path is compulsory. The current anonymous record consists of the possible raw suffixes. Returning to the original suffix language is equivalent to having a unique word in A = 0 and B = 11. This is [guardedReturn](Refinements.lean#L139), using the Obelisk future-memory theorem.

We use the previous comparison rule. From a chosen boundary, group *complete returns* into disjoint pairs. AA and BB emit nothing. AB emits A, BA emits B. Discard timing and apply the same operation to the emitted word. This supplies a phase, an order convention, a rule about ties and a way for one level to deliver a symbol to another. No independent preparations are required. No theorem here forces those conventions from bare otherness.

### Three states from future behavior

The empty history, A, and B are distinguishable by the outputs on the one-letter tests A and B. Their ordered responses are respectively (nothing, nothing), (nothing, A), (B, nothing). Every other history reduces to one of the three according to its pending first letter. This derives the states from the future tasks of the specified operation. Every possible output can itself be input. Encode each desired A as AB and each B as BA. Iterating this construction witnesses surjectivity at arbitrary finite depth. The repacked words are genuine legal returns with the same continuation language. See **step**, **onto**, **closed**.

### What can actually hold the memory

On the three-position path with center 0, choosing contact (1,0) spells A with no change. Choosing (0,1) twice spells B and exactly restores the same labeled table. Concatenation gives a legal schedule for every word, ending at that very table (**loops**). There is no universal autonomous decoder of the pending memory from this graph. These schedules are admissible witnesses, with no claim that the interaction selects them.

The same edge toggle on **four positions** supports a controlled implementation. An actor toggles the recipient's connections to its other neighbors. Begin with edges 01, 02, 03, 12. This is a triangle with one pendant edge. The first symbol selects a legal exchange.

| Stored state | Shape | Edges | How it is reached |
|---|---|---:|---|
| Empty | Triangle with pendant edge | 4 | Start or return |
| Holds A | Four-vertex path | 3 | 2 acts on 1 |
| Holds B | Complete graph | 6 | 0 acts on 3 |

Repeating the chosen contact restores the hub. The graph stores the first symbol through its shape alone, without a separate retained label. The fixed contacts use names. **Shape.cell** and **Shape.implements** check legality, graph updates and the output stream for every finite input. Independent enumeration checks every labeled graph on four vertices and all legal moves in the 25 representatives of these three shapes. After suppressing shape-preserving moves, the hub has precisely the two other shapes as successors. Each of those has just the hub. The extra position, hub preparation, port assignments, evaluation of the signal and delivery of the next input are supplied.

**A missing bit.** Even given the entire before table, chosen contact and after table of this implementation, both possible second symbols give identical motion. One pairing emits and the other stays silent. For a pending cell, a supplement works exactly when it distinguishes the two symbols. An empty cell requires no supplement for the current output. The attaining decoder uses the edge count and incoming bit. **portRepair** applies `Obelisk.recovery_iff_constant_on_fibres` directly. In the complete graph every ordered legal contact is also equivalent under relabeling, since any two ordered distinct pairs are related by a permutation preserving the complete graph. Thus even changing the return contact there cannot encode a second anonymous letter in a single isolated move. A larger interacting circuit could supply that distinction.

## Why the exact memory cost is 3ᵈ

**Record** — Current labeled three-position graph on the indicated schedules, all legal continuation questions and all past final emissions, with their times removed.

**Target** — The function sending every finite future word of complete returns to its *additional* final output. Internal emissions, their times and all intermediate graphs are hidden. **splitOut** shows this target agrees with continuing the original computation.

1. **Reach all stacks silently.** To load a desired tail stack, encode its loading word as mixed pairs at the preceding level. Then append the one desired pending letter there, if any. No extra letter reaches the tail. Induction loads every stack before any final emission. The full record agrees on all these histories (**reachable**, **loaded**, **resetView**).
2. **Separate phases.** A last letter cannot change the output when it is only the first of a pair. Starting in opposite phases ensures one of the two machines is silent on every possible last letter. If the future functions agreed they would be constant by deleting last letters, contradicting surjectivity. The same argument forbids any single prefix letter acting invisibly on all continuations (**singlePhase**, **noPrefix**).
3. **Separate pending values.** Suppose pending A and pending B, possibly over different tails, have identical future responses. Test with A followed by the encoding of an arbitrary word and then with B followed by such an encoding. Combining the equalities makes prefix AB invisible to one tail for every continuation (**shift**). This is impossible by induction. An empty head would make A invisible to its tail. A head holding B would make B invisible there by testing on B followed by an encoding. A head holding A would equate the two pending responses one level down, reducing the same obstruction to a shorter stack with BA. The zero-level reader is the identity (**noPair**). Equal heads can be canceled by surjectivity (**outInj**).
4. **Attain the bound.** For a reader at fixed depth, a tag works exactly when equality of tag and record implies equality of the entire stack. There are 3ᵈ distinct stacks in a single record fibre. Keep the stack and simulate it on the suffix. **exactRepair**, **lower**, **attain** and **collision** use the Obelisk fibre criterion and an explicit decoder. This counts states of memory, without asserting a lower bound of four vertices per cell.

The separate enumeration minimized the observable machines through depth seven. The shortest horizon distinguishing every pair was 1, 3, 7, 15, 31, 63, 127. The apparent general horizon formula is a finite observation only.

## Which law is forced

A law is a normalized, nonnegative, splitting assignment to finite raw prefixes, zero on illegal prefixes. Full support gives every legal prefix positive weight. Write U for the induced masses of complete return words. **Erasure** means inserting and summing any exhaustive finite return experiment before any suffix leaves its mass unchanged. [eraseExactly](Refinements.lean#L746) equates this to the adjacent AB/BA swap in every context. The hypothesis has probabilistic content.

Fix any positive depth d, any number n of input returns and any feasible output length k. Then

    P(final word = v | final length = k, n input returns) = 2⁻ᵏ      for every |v| = k.

Here n is a fixed window size. The theorem makes no random stopping or eventual emission assumption.

**Proof.** Given two final words v,w of equal length, change one into the other at the last comparison by rewriting the orientations of its mixed pairs. Preserve ties and any trailing unpaired letter. The replacement changes neither the length nor the counts of the input letters. Recursively lift that replacement through all preceding layers. Lifting back to v inverts the map. This gives a bijection between the two entire preimage sets of length n preserving each input multiset. Erasure makes each matched pair of histories equal in mass. All output fibres therefore have equal total mass. The denominator is exactly the sum of 2ᵏ such masses. See **transport**, **liftAll**, **uniform**, **conditional**. Full support and surjectivity give at least one feasible window for each k (**available**). Independence, an upper bound on relative weights and equal raw probabilities play no role.

**A law with an ancestor.** In **generated**, at each length k there must be one positive conditioning window shared by all words of that length whose normalized output distribution gives the proposed law. The window can vary with k. Even if the parent has a different law, a full-support erasing parent yields exactly the fair return law (**ancestor**). A source generated this way from itself satisfies precisely the prior calibration condition (**feedback**). Explicitly, in every return context h,

    U(hB) U(hAB) = U(hA) U(hBA).

The law on raw prefixes is then unique. At P both raw choices have probability 1/2, at T the compulsory change has probability 1. Equality on all complete returns fixes raw prefixes including unfinished excursions. Calibration has been deduced under distributional generation and erasure. Merely repeating the operation does not impose the distributional condition.

**A law with only descendants.** Take any independent-return source with P(B) = p strictly between zero and one. Give every later level the fair return law. Every transition satisfies the same generation rule, erasure and full support, even the stronger suffix-reuse check (**forward**). All these sources agree on the whole structural record, both clock functions and the entire sequence of normalized positive-level laws. The record excludes waiting and output-count probabilities and joint source-output samples. For instance the first pair emits with probability 2p(1−p), which can carry information lost here. **sourceRepair** applies `Obelisk.recovery_iff_constant_on_fibres` directly. A supplement must distinguish all rates, and the one real p attains recovery within this family.

## Biased full-support laws that reproduce themselves

This counterexample excludes an attempted shortcut through exact statistical recursion **alone**. Take any 0 < p < 1, write q = 1−p, and let m(A) = q and m(B) = p. Define an expansion of a parent stream. Independently at each pair position choose one of the following instructions.

| Instruction | Weight | Parent letters consumed |
|---|---:|---:|
| Write AA | q/2 | 0 |
| Write BB | p/2 | 0 |
| Take the next parent letter and write it followed by its opposite | 1/2 | 1 |

Comparison deletes every inserted tie and decodes every consumed parent letter. The issue is existence of a consistent source law equal to its own expansion. The following argument constructs one without circular sampling.

**Finite stabilization.** Write D for the expansion on prefix probabilities. For a singleton a the two possible completions give (Df)(a) = m(a) f(empty)/2 + f(a)/2. For a complete leading pair aa multiply the remaining expansion by m(a)/2. For a mixed pair starting in a use the parent masses f(a followed by y) in the remaining expansion, multiplied by 1/2. D preserves splitting, normalization and strict positivity. To evaluate up to 2k input letters one needs only k parent letters. Begin with independent m letters. The first expansion preserves lengths zero and one. Successive expansions then agree on lengths at least doubling each iteration. For each word x take the stable value F(x), reached for instance after |x| iterations. Taking a common iteration for a word and both children proves splitting. The same finite-dependence argument proves DF = F. All finite words have positive mass. A raw prefix is read by consuming a return letter whenever its next raw step starts at the path, skipping the compulsory step. Illegal prefixes receive zero. This also covers an unfinished excursion.

**Exact reproduction.** Fix a finite schedule s specifying every tie, including its value, and which pairs differ. Let k be the number of mixed pairs, and let write(s,x) fill their orientations with the k letters of x. The fixed law satisfies

    F(write(s,x)) = c(s) F(x),

where c(s) is the product of the three instruction weights. The factor is positive and independent of x. This identity is exact for all finite schedules, including ones with ties arbitrarily far apart. It is stronger than testing a favorable schedule. Its proof uses **scheduled**, **recursiveLaw** and **survives** in [Bias.lean](Bias.lean).

**From schedules to arbitrary depths** (written deduction). For any n, partition its complete pairs by s. An odd trailing letter sums out by splitting. For fixed output length k every summand is a schedule constant times F(x). Hence the conditional law is F restricted to length k. At the next depth partition each term again, multiplying the constants. Induction and summing over the possible intermediate lengths proves the same assertion at every finite depth. There is a feasible schedule for every k, since 2ᵈk initial symbols suffice with all mixed pairs. Thus the counterfamily satisfies even the all-window version of statistical reproduction. No conclusion about a compulsory physical sampler follows.

At p = 1/4 the ordered probabilities for AA, AB, BA, BB are 3/8, 3/8, 1/8, 1/8. The first B marginal is 1/4. Among emitted letters B still has probability 1/4. The law violates erasure since AB and BA differ in weight (**biasBreaksErasure**). The independent p = 1/4 source gives 9/16, 3/16, 3/16, 1/16 and produces a fair output. The first source reproduces its entire law and breaks erasure. The second obeys erasure and changes law. Requiring both properties leaves precisely the fair source.

## Scope and verification

- [Probe.lean](Probe.lean) and [Bias.lean](Bias.lean) contain separate kernel checks. The passage from the biased single-layer schedule identity to arbitrary finite depth above is a written induction. The positive uniformity theorem at arbitrary depth is formalized directly.
- [check.py](check.py) verifies the graph enumeration, independent minimization through depth seven, splitting and positive masses, and every feasible fixed-window conditional distribution for windows through 12 returns and depths one through three at both sample rates. [Exact results](arithmetic.log).
- Run `bash replay.sh` from this folder. It replays the earlier checks into this study only and runs one Lean file at a time with Lean 4.36.0, `-j1 -DwarningAsError=true`. [Main axioms](probe.log) · [Countermodel axioms](bias.log). No Lake build is used.
- The interaction diagrams show schedules chosen to isolate the final comparison. Dashed letters are future inputs or projected outputs for that example. The probability panel uses the law on all words independently of the example. In the recursive example the slider sets the first marginal, with the tie probability fixed at one half.
