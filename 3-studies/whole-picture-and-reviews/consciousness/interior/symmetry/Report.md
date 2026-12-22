# How an encounter acquires a direction

**Two participants can start without roles, act equally often, and acquire a lasting orientation.** The construction needs one event that distinguishes the two sides. Here it is the order of two active turns. Repetition alone cannot supply that event in a perfectly symmetric deterministic system.

The more discriminating result concerns what lasts. An encounter can leave one participant able to pass a test that the other fails, even when the entire current contact graph has lost the answer to “who moved first?” Either participant can run the same test. Its result can select who evaluates next.

[Kernel proofs](Probe.lean) · [Axiom audit](probe.log) · [Native checks](checks.log) · [Feedback checks](feedback.log) · [Replay audit](verify.log) · [Earlier reference problem](../reference/Report.md)

## What the roles mean

The comparison is an alternating bilinear form B on a binary vector space. Write uv for B(u,v) when there is no ambiguity. A turn u → v changes v to v + B(v,u)u. A zero contact idles. Each scheduled turn is an involution. The operational reading is the current symmetric contact table, with all future answers obtainable by common contact-based operations. Original basis decompositions are used to check the calculation. They are unavailable to the reader.

Call a the **source** whose effects on alternatives b and c are being evaluated. Call z the **evaluator** because its position is where those effects can be rehearsed before either alternative is changed. This is an operational convention for the question. The evaluation uses the larger relationship. No individual charge is asserted to have experience.

For either j in {b,c}, the actual path is a → j, j → z. The rehearsal is a → z, j → z. Both paths require two active turns and must agree on the charge at z. In this model the condition is exactly

    B(a,j) = B(a,z) = 1      B(z,j) = 0.

Then both produce z+a+j. The rehearsal can be reversed after testing the resulting charge against t. This is the [existing criterion](Reference.lean#L15) and [charge equality](previous/Trial.lean#L20). Once this pattern is present, interchanging a and z fails the very first actual turn. This gives operational content to the direction.

## Why a deterministic tie cannot resolve itself

Let S exchange the participants, including their memories, clocks, ports and any history used by the rule. Let F satisfy F(Su)=S(Fu). If S fixes the initial state, induction shows it fixes every Fⁿ(u). Any anonymous readout returning X, Y or undecided must therefore return undecided at every step. A stopping rule using that same history cannot help. [noElection](Probe.lean#L10)

An exchange-invariant set of possible histories is a different premise. Two expressly permitted histories may exchange with one another while neither history individually stays fixed. The argument below makes no probability assumption. It does not derive the occurrence or order of events from symmetry.

## Birth of the two roles

Start with X and Y linked to one another. Every other participant sees them identically. In particular each alternative j sees both. Neither assignment passes the criterion. The two charges are distinct, and their names have no privileged status in the contact table.

Let each act on the other once, using the updated charge on the second turn. If X goes first, the charges at (X,Y) evolve as

    (x,y)  →  (x,x+y)  →  (y,x+y).

The two turns are active. Every shared external contact becomes (1,0), since B(y,j)=1 and B(x+y,j)=0. X becomes source and Y evaluator. Reversing the order exchanges these conclusions. Both orders use the same rule and each participant acts once. The first directed turn already splits the contacts. The second establishes equal participation. [serial and orient](Probe.lean#L97)

**This effect can disappear.** On the pair of external contact bits (u,v), one balanced round acts as L(u,v)=(v,u⊕v) or R(u,v)=(u⊕v,u). They are inverses and both have order three. For a shared contact, repeating L gives 11 → 10 → 01 → 11. Reversing the order on the second round restores the entire original pair of charges. At a split, the unique order keeping that contact split on the next round starts with the linked participant and exchanges the roles. Choosing to keep the split is an extra premise. [laws and controlled](Probe.lean#L32)

## Reusing the earlier evaluation without fixed starting roles

Here is the exact seven-charge domain. The positions are t=0, i=1, X=2, b=3, c=4, Y=5 and s=6. The monitor i and reference s are existing participants. Their initial contact r is unrestricted. No additional charge stores the past.

* Among X,Y,b,c,s include XY and both links from X,Y to each of b,c,s. All three links among b,c,s are absent.
* The two contacts iX and iY have a common, freely chosen value f. Exactly one of ib and ic is open, so D=ib⊕ic=1. This distinguishes the two alternatives at i. It gives neither X nor Y a prior advantage.
* tX=tY. The contacts ti, tb, tc and ts are free. Together there are eight free bits and 256 starting graphs.
* Apply either balanced order. Now exactly one of X,Y sees s. Let that participant act once on s. The new s sees both participants and both alternatives. This attachment uses the current contact and does not consult the order log. [attach and seedReference](Probe.lean#L117)

The old failure involved arbitrary starting role assignments in the earlier trial domain. The [replayed counterexample](previous/recurrence.check) still holds. This experiment restricts entry to the image of a symmetric start followed by the three turns above. It also changes the reference target to the link **before** those turns. Recovering that value does not license reconstructing the unrestricted older input.

At each boundary recompute a as the participant connected to both alternatives, and z as its partner. For each alternative j, use one of the following two blocks and then monitor with b → i, c → i repeated three times. Use the same procedure for both alternatives. Both alternative orders were checked.

| Procedure | Six turns before monitoring |
|---|---|
| Rehearsal, h=1 | a → z, j → z, z → t, j → z, z → j, a → z |
| Compact, h=0 | z → t, a → t, j → t, a → t, z → j, z → t |

The two procedures compute the same alternative action on t at each fixed input. Rehearsal transfers the two actual candidate charges to the alternatives. Compact evaluation leaves both alternatives in place. Thus “compact” describes which representation is used. Both routines have 24 scheduled turns including the monitor. The two candidate charges have zero mutual contact. [Forecast theorem](Reference.lean#L52) · [monitor theorem](Probe.lean#L136)

## What lasts when the evaluator changes

Use three current bits at an evaluation boundary.

| Bit | Reading |
|---|---|
| θ | X is the source, measured by Xb |
| P | iX ⊕ iY, whether the monitor sees the participants differently |
| L | B(i,s), the live contact between i and s |

Let q=1 if X moved first. Immediately after attachment the triple is (q,f,r⊕f). For a complete evaluation, the transfer exchanges the participants' access to the alternatives precisely when h=1. In the old role coordinates the monitor changes B(i,z) and B(i,s) by hD, keeps B(i,a) fixed and preserves D. Thus for D=1

    (θ,P,L)  →  (θ⊕h, P⊕h, L⊕h).

This is a boundary law. Individual intermediate contacts may differ. The kernel proves the single-step bilinear identities and [arbitrary finite histories of the reduced law](Probe.lean#L185). [Exact graph enumeration](explore.py) independently checks the reduction and closure on every reachable graph.

Two answers survive any sequence, even one chosen in response to earlier readings.

    C = 1 ⊕ θ ⊕ P = 1 ⊕ q ⊕ f
    R = L ⊕ P     = r.

C=1 means X passes the local test below. C=0 means Y passes. With f=1 the first actor passes. With f=0 the second actor passes. There is no need to know f to identify who passes now. R gives the original reference link despite the working roles changing and the live link toggling.

**Completeness on this record.** All eight triples occur. Rehearsal goes to the opposite corner of the cube, and compact evaluation stays put. Two triples have identical (C,R) exactly when they are equal or opposite. Every invariant of these two updates on this triple therefore factors through (C,R), by [Obelisk.recovery_iff_constant_on_fibres applied in complete](Probe.lean#L430). The four diagonals exhaust the stable distinctions in this record. The full graph may have others. The figure uses the ordinary three real coordinate axes to show the bits. The crossing at the centre is no state or extra encounter.

## Reading a direction from the inside

Either participant u may run the same experiment. Let v be its partner. Propose u → i, b → i, c → i. Test the resulting i against v. Its contact is

    B(i,v) ⊕ B(i,u) ⊕ B(b,v) = P ⊕ (1 ⊕ B(u,b)).

The two alternative contributions reduce to B(b,v) because b and c are unlinked, have equal contacts to each participant and D=1. The expression gives C for X and its complement for Y. Both queries are available separately, with reversal before another evaluation. One succeeds and one fails. The test is an actual condition for a further turn. It requires access to i and the two alternatives. It asserts no private knowledge inside an isolated participant. [localTest](Probe.lean#L163)

For an independent check of the old reference, choose either participant u, with partner v. Run i → u, u → v, i → u, v → u, u → i. Then the live contact B(i,s) equals R. Reversing that word restores the starting state. This needs only the triangle on u,v,s. [restoreReference](Probe.lean#L353)

## Making the orientation consequential

A supplied feedback rule runs one test, chooses rehearsal if it passes and compact evaluation otherwise, and restores the probed contacts before the chosen evaluation. Querying the current source gives h=P. The next P is zero. The positive participant is now the evaluator and stays there. Querying the current evaluator gives h=1⊕P. The next P is one. The other participant evaluates thereafter. Both rules commute with exchanging X and Y. They disagree about which side should evaluate.

There is a precise conditional uniqueness. Of all stationary Boolean functions of P alone, the identity is the only one aligning the next evaluator with C for every input. Requiring that alignment supplies the aim. Neither the aim nor a preference for one polarity follows from exchange symmetry. [align, stable and uniqueRule](Probe.lean#L394)

Each fixed word reverses. The controller branches on a readout, so the combined update need not reverse. In fact each feedback rule maps 1,792 graphs to 896. The protocol assumes conditional routing across the undo step. The construction of C and R needs no such controller. A single fixed reversible word implementing that conditional routing without retained branch information has not been shown.

## Collisions and exact repairs

Every bound here uses [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean). A repair must distinguish inputs on the same reading fibre whenever their targets differ. The displayed decoders attain the bounds.

1. **Two raw rounds in reverse order.** LR and RL restore the same pair while opposite first participants were linked after the first round. Their earlier test profiles differ by the guarded continuation theorem ObeliskSearch.memory_iff. By Obelisk.recovery_iff_constant_on_fibres, any tag must separate the two histories. One bit recording the intermediate X contact attains the minimum. [minimum and attaining](Probe.lean#L73)
2. **The first actor from the entire present graph.** The following two legal histories have opposite first actors, the same duration and equal final graphs. Rows are seven-bit integers with bit j indicating contact to j. The initial link r is zero in both histories.

       X first, f=0, rehearsal   (44,16,121,37,38,93,36)
       Y first, f=1, compact     (44,52,123,37,38,95,36)
       common endpoint           (52,112,97,96,99,95,62)

   Equal graphs answer every common future contact procedure identically by induction. Y passes in both. By Obelisk.recovery_iff_constant_on_fibres, any successful auxiliary tag must distinguish these two inputs. One bit f suffices throughout the family via q=θ⊕P⊕f. This bound assumes that the earlier procedure choices are unavailable to the reader. The complete charge decompositions need not coincide. [Packed graph equality](Probe.lean#L247) · [exactCollision](Probe.lean#L337) · [arbitrary histories and decoder](Probe.lean#L204)
3. **Both stable answers from L alone.** At fixed L=0 all four pairs (C,R) occur. By Obelisk.recovery_iff_constant_on_fibres, any successful tag takes at least four values. Adding θ and P attains the bound by the two displayed formulas. From the whole triple no auxiliary information is required. [twoBitMinimum](Probe.lean#L441) · [native finite check](both-stable-receipt.json)

## Evidence and limits

* [Predecessors](replay.log) matched saved trials, reference collisions, orientation and perspective examples, and the detailed-balance check. Both original checkouts and native packages remained read-only.
* Lean 4.36.0 checked 30 new theorems with one job and warnings as errors. The [axiom report](probe.log) includes recovery and guarded continuation. The kernel covers the exchange obstruction, turn identities, local probes, compressed recurrence, feedback laws, concrete packed collision and minimum repairs. The mapping of the entire executable seven-charge domain to the recurrence was checked by enumeration.
* [Exhaustive replay](checks.log) started from 512 ordered encounters. After one complete evaluation there are 1,024 histories, 896 distinct endpoints and 128 endpoints with opposite first actors. Closure under both evaluations and both alternative orders contains 1,792 graphs and 7,168 tested transitions. Each reachable graph was probed from both sides.
* The native engine checked [12 fixed words](receipt.json) and [8 feedback traces](feedback-receipt.json) with expected SHA-256 requests. Every mask and comparison row matched over 1,424 frames. The controller chooses addresses outside the engine. The local compiler checks supplied probe columns. Lower bounds for arbitrary tags come from the proofs.
* [Display checks](display.log) compare all role paths, the two complete collision traces and all eight corners with the executable model. The role paths use inputs 29 and 31. The collision uses 25 and 27. [Bounded search](both.py) found no common fixed word of at most five turns on positions 1–6 exposing the two specified complementary contacts together across its 32 cases. The two separate three-turn tests suffice for the stated claim.
* To reproduce here, run `bash replay.sh >replay.log 2>&1` followed by `bash verify.sh`. The scripts use the shared read-only Lean cache. No Lake build is involved.

The result identifies a durable, usable distinction inside one interaction model. Whether such a distinction matters to the relationship, or is accompanied by experience, is a separate question.
