# What otherness forces us to keep

[Start with three histories in 3D](boundary.html) · [Test a merger](ladder.html) · [Compare the minima](index.html) · [Proof log](check.log) · [Prints](prints/)

**The invariant in partial evidence is which identifications would contradict a recorded difference.** Those constraints need not select a single partition. Even after every possible further merger has been ruled out, instruments of arbitrarily different sizes remain. Once the entire law of change is fixed, its smallest exact predictor follows without assuming economy.

## What enters the argument

A symmetric, irreflexive relation of otherness by itself has no dynamics, cost or bound on the size of its domain. For example, the relation “different” is available on every finite set. To test the stronger claim, keep the temporal experiment from the preceding Obelisk proof.

A trial begins at a specified start. A question produces a binary answer and then deterministically updates the state. Only changes between consecutive answers survive. Both 0100 and 1011 give 110. A history is a finite sequence of questions. Write ε for the empty history. Two histories have the **same future** in an instrument if every common continuation gives the same change record, counting only comparisons wholly inside the continuation. The old answers and the comparison across the cut are unavailable.

The nine supplied records are three trials of the form ii giving 0, and six trials of the form ijki giving 110, for every ordering of the three different names X, Z, Y. These are model inputs. They are checked against the [original instrument](input/Fifth.lean#L76). Immediate repetition everywhere is an extra condition, explicitly named wherever imposed. It says asking the same question twice in succession gives the same answer both times. The internal state may still move.

## The Cotransitivity Theorem

[Interactive proof](boundary.html) · [7,920 px print](prints/boundary.png) · [Criterion](Cotransitivity.lean#L48) · [Three histories](Cotransitivity.lean#L126)

Write D(u,v) if **every** instrument fitting the evidence gives u and v different futures. The distinguishing test may depend on the instrument. For any consistent set of change observations, a single instrument can realize every individually possible future merger exactly when

> D(u,w) implies D(u,v) or D(v,w), for every u, v, w.

This is cotransitivity. The order of the quantifiers matters. One of the two distinctions must hold across **all** compatible explanations. A different choice in each explanation is insufficient.

**Proof.** Possible equality is the complement of D. It already contains every self-pair, is symmetric, and survives appending any common question. Cotransitivity gives precisely its missing transitivity. Once it is transitive, it is closed under every consequence of deterministic identification. It cannot join opposite observations, since the pair at that conflict could never have been equal in any explanation. The construction below realizes it all at once. Conversely, if one instrument realizes every possible equality, those equalities are transitive. Its partition is unique and coarsest. Unobserved values can still vary.

The nine records give a three-history counterexample.

| History | Four-state rule | Five-state rule with a copy | Forced changes on ZYX |
|---|---|---|---|
| ε | 0 | 0 | 11 |
| XX | 0 | X′ | Either 11 or 10 is possible |
| X | X | X′ | 10 |

Read 11 from the first two changes of ZYXZ. Read 10 from the last two of XZYX. Thus **D(ε,X)**. In the four-state rule, question i exchanges 0 with i and swaps the other two names. Answer 1 only at an active name different from i. Here XX returns to 0. In the other rule X from 0 visits a copy X′. It answers like X, stays put on X, and behaves like X on the other questions. The ordinary X remains reachable via ZY. Both instruments repeat answers immediately and fit all nine trials.

So D(ε,XX) fails and D(XX,X) fails. No common coarsest partition exists. This conclusion survives imposing immediate repetition. It leaves open the separate question of the smallest **count**.

## The Conflicting Changes Theorem

[Closure](Merge.lean) · [Construction and converse](Conflict.lean#L91) · [Repetition](Conflict.lean#L144) · [Finite witnesses](Cotransitivity.lean#L67)

For any collection of proposed future equalities, take their equivalence closure, also appending the same question on both sides whenever two histories are equated. A compatible instrument exists **if and only if** no joined histories have opposing observed bits for the same ordered next pair. To test a single inevitable distinction, propose just that one equality.

For sufficiency, give each class and ordered pair the observed bit if supplied, and 0 otherwise. Call this table Δ. Begin with any row R of answers. After asking i, set each new answer by

> Rᵤᵢ(j) = Rᵤ(i) XOR Δᵤ(i,j).

The next comparison is exactly the selected bit. Identified histories keep the same table under all continuations. If immediate repetition is required, an observed 1 on ii is the only additional obstruction. Every failure uses a finite list of observations and proposed identities, even for infinite input. The proof is an existence result. An arbitrary infinite observation predicate need not be computable.

## The Parity Obstruction Theorem

[Criterion](Parity.lean#L151) · [All remaining choices](Parity.lean#L159) · [Finite witnesses](Parity.lean#L271)

For **internal state** identifications the answer rows must also agree. Make one vertex for the answer to i after u. Connect (u,i) to (ui,j) by the observed change bit. Connect (u,i) to (v,i) by 0 whenever u and v are joined by the deterministic closure.

The requested raw equalities can hold exactly when every closed walk has even parity. Going around a loop must restore the initial answer. Conversely, choose a bit in each connected component and propagate along paths. Even parity makes the result independent of path. The resulting instrument can have exactly the requested closed equality relation. The only remaining answer freedom is one common flip per component. A difference is forced precisely when a connecting path has that parity.

## The Incompatible Mergers Theorem

[Combine two explanations in 3D](mergers.html) · [Proof](Incompatible.lean#L60)

Use a second five-state example. Replace the ordinary return on a repeated active name by a transition to E, an absorbing state with answers 000. The four-state rule identifies ε with XX and XXX with X. The absorbing rule identifies XX with XXX. Combining them would identify ε with X. The ZYX records forbid that. Each partition is maximal on its own. Keeping its existing identifications, no further merger can still fit the nine trials, even if all answers are reassigned.

## The Unbounded Irreducibility Theorem

[Choose any pair in 3D](ladder.html) · [Construction](Ladder.lean#L51) · [No merger](Ladder.lean#L182) · [Incompatibility across sizes](Maximal.lean)

**Every integer size from four upward admits a repeatable solution in which no further pair can be identified.** All states are reachable and all have different futures. Four and five were just proved. For n ≥ 3 take positions 0, 1, …, n and two side states Z and Y. Call position 1 X. The total is n + 3.

| State | Answers X Z Y | Ask X | Ask Z | Ask Y |
|---|---|---|---|---|
| 0 | 000 | 1 | Z | Y |
| 1 | 011 | 2 | Y | Z |
| 2 through n−1 | 000 | Next position | 0 | 0 |
| n | 000 | n | Z | 0 |
| Z | 101 | Y | 0 | 1 |
| Y | 110 | Z | 1 | 0 |

For positions i < j, ask X exactly n−1−i times. They reach n−1 and n. Asking Z takes them to 0 and Z, which the evidence separates. For a position and a side state, ask X until they are at n and Z, then Y sends them to 0 and 1. For Z and Y ask Z directly. Every proposed merger would force the start to agree with a first state. The measured cycles forbid that for every name.

The claim concerns merging while retaining the instrument's existing history identifications. Redesigning the transitions can replace it with a smaller instrument. This family singles out X. A chosen question can erase a distinction even when the two earlier states cannot be identified in advance.

## The Canonical Future Theorem

[Exact prediction](Observer.lean#L106) · [Invisible copies](Observer.lean#L162)

Fix a complete law. Associate to history u the function returning the change on ij after any further word w. Two such functions agree precisely when their entire futures agree. Appending a question updates the function by prefixing that question to its argument. Reading it at the empty word predicts the next comparison.

Every reachable state of every exact predictor determines one such function. This assignment is unique, covers them all and respects updates and predictions. Thus the functions themselves attain the lower bound. A predictor with no duplicate functions is equivalent to this canonical predictor. An instrument can carry a counter invisible to every comparison, so even complete evidence cannot establish that the physical carrier has no extra memory.

## The Answer Row Theorem

[Exact capacity](Lift.lean#L165) · [Polarity](Lift.lean#L181)

To emit individual answers, fix the initial row. The XOR recurrence forces every later row. The reachable pairs of future and row are both sufficient and necessary. Every implementation maps onto them. For a finite menu we can minimize over initial rows. Changing the initial row flips later answers according to the choice on the first question of that history.

## The One-Future Theorem

[Lower bound and witness](OneFuture.lean)

On two questions let XZ always give 1 and let XX, ZX and ZZ always give 0, after every history. There is one observable future. For a row (x,z), X gives the new row (x,1−x) and Z gives (z,z). Along XZXZ the four successive rows exhaust all four binary pairs, whatever the start. Exactly four internal states are needed even with one future.

## The Two Minima Theorem

[Compare the machines in 3D](index.html) · [Four-state rule](input/Layer.lean#L131) · [Three futures](Three.lean#L66) · [Six-state bound](Price.lean#L56) · [Witness](Witness.lean)

| Objective for the nine records | Fewest reachable internal states | Observable futures at that optimum |
|---|---:|---:|
| Minimize internal states | 4 | 4 |
| First minimize futures, then internal states | 6 | 3 |
| Do the latter with immediate repetition everywhere | 11 | 3 |

The start and the three first states are distinct as internal states. When these exhaust the possibilities, the four-state rule follows up to renaming and a common answer flip. For different i,j the histories ε, j and ij already have three distinct futures. To get down to three, two first states i,j must agree as futures. Let k be the remaining question.

Both ik and jk must then reach new internal states. The only possible old destinations would be j and i respectively, contradicted by their required answers to i and j. If initial i and j answers differ, these two new states differ. If the initial answers agree, ii and ji are distinct internal states with a common future. Only k could be an old destination for either. If one is k, then ik has a different future from k and supplies the other new state. Either way the price is at least two extra states.

For equality, start with row 000 and go on i to Bᵢ, which answers 0 on i and 1 otherwise. Its next step goes to the constant sink whose bit is opposite the answer just emitted. There are six internal states and three futures, start, middle and constant. XXX gives 01 here and 00 in the four-state rule.

## The Repeatability Price Theorem

[Lower bound](Repeat.lean#L271) · [Eleven-state witness](Eleven.lean)

The six-state example fails immediate repetition after some histories. If every immediate repeat must agree, the [two possible arrangements](Three.lean#L150) of three futures force at least eleven distinct reachable combinations of future and answer row. The proof derives the required combinations in each arrangement, checks the eight starting rows and removes duplicates. An explicit eleven-state transition table attains the bound.

## The Three-Future Frontier Theorem

[Interactive census](frontier.html) · [Enumeration](verify.py) · [Counts](check.log)

A separate exhaustive calculation checks all 3⁹ labeled update tables, imposes the recorded bits, normalizes the two noninitial state names and fills six free diagonal bits. It checks reachability and distinguishability by closure. The resulting 2,304 laws each admit eight starting rows, giving 18,432 cost calculations. These counts come from enumeration. The sharp lower bounds above have independent Lean proofs.

| Effect of common continuations | Laws | Least internal cost | Repeatable laws | Least repeatable cost |
|---|---:|---:|---:|---:|
| Can reset all three futures | 2,176 | 6 | 34 | 11 |
| One nonconstant binary partition survives | 64 | 8 | 1 | 12 |
| No merger, cyclic action | 64 | 10 | 1 | 14 |

A surviving binary partition means each question preserves or exchanges its two parts. The three-cycle preserves distinctness without supporting such a partition. No three-future solution separates all futures by these binary comparisons.

## The Three-Name Exception Theorem

[Change the menu in 3D](names.html) · [Bounds](Larger.lean#L50) · [Loss](Larger.lean#L240)

Extend the same trial schema to every triple of different names on a finite menu of size q ≥ 4. Each crossing ij with i ≠ j must leave the start and first states. The minimum internal count is q + 2. At that size all futures are distinct and every crossing arrives at the same extra state. A shared question can therefore erase a previous distinction. Three futures instead cost q + 3. Global repetition is not imposed here.

## The Delayed Erasure Theorem

[Adjust the delay in 3D](depth.html) · [Agreement](Depth.lean#L118) · [First split](Depth.lean#L189) · [Shortest reset](Depth.lean#L292)

Allow m positive returns to the origin. Spend one on each return, absorbing at zero. This symmetric repeatable instrument has 4m + 1 distinct reachable futures. Every trial through length 2m + 1 agrees with the original rule. The first discrepancy occurs on 2m copies of X followed by XZ. The shortest common reset is m copies of XXZX. Each question can spend only one return across the four original starting positions, so 4m questions are necessary.

## The Unforced Identity Theorem

[Pairwise separation](Freedom.lean#L95) · [Bounded memory](Finite.lean#L64) · [Unrestricted delayed distinctions](Horizon.lean)

Take any repeatable reference with at least two questions. For each finite observation horizon and each chosen pair of different histories, a repeatable extension can agree through the horizon and later distinguish that pair. On a finite menu the pair-specific construction needs only finite reachable memory. Without repeatability, a single available question already allows arbitrarily many later distinctions.

## The Diagonal Separation Theorem

[Run a recognition test in 3D](freedom.html) · [One machine for all pairs](Diagonal.lean#L150)

Fix n and two different questions X,Z. A **single** repeatable instrument agrees with the repeatable reference through length n + 1 and distinguishes every finite history. Its memory is unbounded.

It stores the history. Before answering i, ignore trailing copies of i to select a branch. At trimmed length at most n use the reference answer on the full history. Beyond n answer 1 only for i = X when the trimmed history has the form r r X followed by n + 1 + |r| copies of Z. Repeating a question preserves the trimmed history and the reference also repeats. Thus both branches repeat.

To recognize u after any v, append u, then X, then n + 1 + |u| copies of Z, then XZ. The final Z run before X fixes the length of each required block. The two blocks must be identical, so the final change equals 1 exactly when v = u. This costs 2|u| + n + 4 questions. Distinct histories stay distinct under every common continuation by cancellation. No nonempty history can return to the initial future.

## Reproduction and scope

Run `./check.sh` here with the pinned Lean toolchain and Python 3. The [checker](check.sh) rebuilds all modules from source, rejects proof gaps and checks reported axiom dependencies. The twelve [inputs](input/) are snapshots from the preceding persistence package. In the original workspace, `./check.sh --workspace` compares them byte for byte. The [browser tests](test-viewers.cjs) use Node and Playwright. Run `node test-viewers.cjs` or set `ART=prints` to regenerate the full-resolution PNG and scalable SVG files. The [reader log](reader.log) records the tested dimensions. All eight interactive readers work locally. Keep laws.js alongside frontier.html.

These are statements about deterministic binary change records. They establish neither a physical law of least memory nor a complexity-class result. Assuming P = NP would not remove the explicit incompatible instruments. No inference here depends on that assumption.
