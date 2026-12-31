# How a witness happens (Dec 24)

Agent-written, 2026-12-24, on reading W: F2 read as "a distinction has been witnessed" (`WHY-A-STEP.md`, section 7). Billy's Dec 24 answer "Adopt that reading" is history; nothing here rests on it. (corrected Dec 28, audit M4a-25) Check: `../tools/witness_check.py` (log beside it), exhaustive on the four- and sixteen-point spaces. Quotes Q290 to Q298, all exact. Where a sentence is my reading, it says so.

## What "witness" means in the register

F15 already uses the word for a pair: "a pair in `Δq \ ΔR` is exactly the witness of `R ⊬ q`" (Q290). (Corrected Dec 25 after audit: a witness in F15 is a pair that the query needs separated and the record fails to separate. Version 38 read it backwards.) Here the F15 witness is the pair of histories "fired" and "frozen" that end in the same state: the final state fails to answer "did it fire". F2's row is named "witnessed positivity" (Q275); here it is read as performed (reading W). (corrected Dec 28, audit M4a-25)

## The derivation, step by step

1. **Suppose a performed comparison acts by a turn.** This is a session choice of act form. F18 gives the turn, T_a(x) = x + B(a,x)·a, but calls it "a candidate *ingredient* of the execution law (A1), but not yet a law". (corrected Dec 28, audit L1-08) If a and x are silent to each other, x stays; if they compare positively, x changes by a.

2. **The image T_a(x) is other to x, exactly by the comparison.** (corrected Dec 28, audit M4a-23) B(T_a x, x) = B(a, x). Proof: B(x + c·a, x) = B(x,x) + c·B(a,x) = c·B(a,x), with c = B(a,x), and B(x,x) = 0 by self-silence. Checked for every a and x. The image T_a(x) is other to x by exactly B(a, x). (corrected Dec 28, audit L1-10) (Corrected: version 38 said this identity was not in the collection. It is the case r = x of "B(T_q x,r)=B(x,T_q r)=B(x,r)\oplus B(x,q) B(q,r)." (Q331, `3-studies/whole-picture-and-reviews/consciousness/comparison/README.md`), and the other session wrote it out the same day (`beal-pickup-20261223/NEW-RESULTS.md`, section 10).)

3. **Who can see it.** A probe p's reading changes by B(p, T_a x) − B(p, x) = B(a, x)·B(p, a). Checked for every a, x, p. The change is a product of two comparisons: the actor must be other to the target, and the viewer must be other to the actor. The target is always one viewer, since B(x, a) = B(a, x). Nothing witnesses itself: T_a(a) = a.

4. **Why the state alone cannot hold it.** The turn undoes itself, and that "rests exactly on **self-silence** `B(a,a) = 0`" (Q293). Take a final state y. A history where the turn by a fired and a history where nothing happened both end at y exactly when B(a, y) = 1, which is half of all states for every a (checked: 2 of 4, 8 of 16). So the state shows that a turn could fire, never that it did. This is the frozen countermodel in one formula (my reading).

5. **What the witness is: one more bit, kept outside the reversible state.** Keep the fired bit m (or the before-state) with the final state, and, given the actor, every history is told apart: before-state and whether it fired (checked). Without the actor, up to 8 before-states share one final state and fired bit at N = 16 (checked, added after audit). The port study has an analogous one-bit result in its own model, under its two requirements (silent comparisons act as the identity on memory; every crossing is an equality of port updates) and for a fixed start: endpoint plus one fired bit is the exact memory (Q257, Q271). (corrected Dec 28, audit L1-11, M4a-26) "Conversely this Boolean is itself an admissible port." (Q296), and "A particular port may discard the bit." (Q297). Under the source's conditions (an authorized positive crossing, undone by two further repetitions, in an observation model that permits those replies), a crossing can be undone while the record stays (corrected Dec 28, audit L1-12): "a probe can change a preparation, expose a hidden relation and restore the preparation without erasing the transcript." (Q298).

## So a witness happens when

- a positive comparison acts as a turn (an assumed act form (corrected Dec 28, audit L1-09));
- the image T_a(x) is other to x by exactly that bit (corrected Dec 28, audit M4a-23); and
- a record that the reversible turns cannot undo keeps before and after apart. One bit is enough (Dec 31: for a binary occurred-or-skipped question at a known, once-used position, with the bit protected; `../BACKFILL-20261231.md` §3.3).

The second is algebra in the register. The first is an assumed act form (the turn), which F18 calls a candidate ingredient, not a law. (corrected Dec 28, audit L1-09) The third is the step F18 says is missing (F20 supplies a non-cancelling trace of enacted actions; what that trace shows, the view, belongs to the formulation (F21); and the kept fired bit is a session model, not F20 (corrected Dec 28, audit L1-14)): "nothing so far says which turns may occur, when, or what record they leave." (Q291), and "Irreversible steps (recording, consumption, disclosure: ports) are still to be supplied." (Q292). Executing the crossing rewrite "requires an admitted interaction." (F19, Q294). (corrected Dec 28, audit M4a-27) The Actuality study gives the same condition in general form: "An observation that a record differs plus a justified account of its exclusive source can certify a performed discrimination without a clock." (Q295).

## What reading W now commits to (my reading)

Withdrawn (corrected Dec 28, audit L1-13). This section claimed that reading W means a turn fired and its fired bit was kept, so occurrence and memory start together at one bit. Reading W says only that a comparison with outcome 1 was performed. The turn and the kept bit are session readings in the turn model. (corrected Dec 28, audit M4a-25)

## The link to continuation (my reading; tested below: no on the side of meaning) (corrected Dec 28, audit L1-15)

The kept bit is a new distinction (fired or not), and the port study says it is "itself an admissible port" (Q296). So the record of a witness is something else can be compared with. If such records count as items of the same comparison space, each witness offers new positive comparisons. Reading W alone asks for one performed comparison. With nothing adopted, whether they are all performed is Free. Further ingredients would perform them all: the symmetry premise with the Blueprint line read as "perform the whole invariant set", or a fair selection with an obligation to act (`OBL-TIEBREAK.md`). (corrected Dec 28, audit L1-05, M4a-25) The test below is about kept witnesses. They differ from the reading-I trace items (`ROOTS.md`, level 4), so it is not the trace-as-new-item test of `WHY-A-STEP.md`, section 7. (corrected Dec 28, audit M4a-21)

## Limits

- One turn at a time, in the binary alternating space of V6.
- The record step (iii): F20 gives a non-cancelling trace of enacted actions, not the kept fired bit; the fired bit is a session model. That some comparison with outcome 1 is performed is reading W, a reading that nothing forces. (corrected Dec 28, audit L1-14, M4a-25) The port result is from a different model with its own two assumptions.

## Test: do kept witnesses count as new items? (Dec 24)

Check: `../tools/witness_item_check.py` (log beside it), exhaustive at N = 4 and 16. Quotes Q299 to Q305.

Here an item is read as fixed by its relationships, so that items with one row are one item (reading E; my reading). F1 says less: "Items have no required internal representation; they may be specified entirely by their relationships." (Q299). (corrected Dec 28, audit M4a-28) On that reading a kept witness, as an item, is what it shows each probe: the change in that probe's reading.

**Result: no, on the side of meaning.**
- A kept witness shows every probe exactly what its actor shows. If the turn did not fire, it shows nothing. In formula: B(p, x) + B(p, T_a x) = m·B(p, a). Checked for every a, x, p. So as an item, the witness of a turn by a is a copy of a, or zero.
- So closing items under witnesses adds no new profile and no new positive comparison. This follows from the line above (a witness item is its actor or zero); it is not a separate finding, and it cannot fail for any start set. The script prints it as a note, not a test, for 15 start sets at N = 4 (14 smaller than V) and 560 at N = 16. Closing the same sets under produce (x + y) adds new profiles from 6 and 480 of them; that only shows that the closure routine can find new profiles. (corrected Dec 28, audit L1-16, M4a-11, M5-10)
- The fired bit is fixed by the actor and the before-state (it is B(a, x)). It is new only against the final state.
- The register combines profiles by XOR, and "Self-cancelling: `other(p,p)` is the constant-0 query." So two witnesses of the same actor combine to nothing; only their parity survives.
- F22 merges traces into states by identical futures. For a finite deterministic turn machine with a supplied view (one fixed probe) and a supplied start, F22 states are at most N by construction: 3,616 traces of length up to 3 fall into 15 states at N = 16. This is not a finding about growth; F21 puts the view in the formulation. (corrected Dec 28, audit L1-17)

**Result: yes, on the side of traces.** "A trace is an ordered collection of enacted interactions" (Q300), and "Traces form the free monoid over admitted actions (concatenation, identity ε)." (Q301). Concatenation does not cancel: the trace "a then a" is not the empty trace. Raw traces grow without bound: there are 15^L sequences of L turns by nonzero actors (15, 225, 3,375 at N = 16). Every witness profile lies in V, which has 16 elements; that is true by definition, not a computed result. (corrected Dec 28, audit M4a-24)

**So the Multiplicity premise is answered two ways in the register (my reading).** The study's open point is "The remaining premise is whether each occurrence must contribute separately." (Q304), and "Without a reason to exclude projection onto represented charges, the algebra admits a repetition-insensitive model." (Q305). On the trace side, F20 already makes each occurrence count separately. On the profile side, D2's self-cancelling makes repeats cancel. Witnesses are new only on the trace side.

**What this means for continuation (withdrawn Dec 24, see `ROOTS.md`; it holds only under reading E).** Under reading W, witnessing alone does not force more steps: everything comparison can see (profiles, F21 queries, F22 states) stays finite. (corrected Dec 28, audit M4a-25) The growing thing is the raw trace, and comparison does not see it in the pure fragment: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace." (Q303). F13 says when it starts to matter: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). And F20 says what A1 decides: which "actions may extend h (execution law A1, presumably `𝒜` as a function of h)" (Q302).

**Withdrawn (Dec 24, see `ROOTS.md`):** the position below held only under reading E. (Billy's Dec 24 answer "Adopt reading I" is history.) Under reading I, with P1, premise P2, the Blueprint line read as performing the whole invariant set, and a session-built round law, the equality of rows forces a next round. (corrected Dec 28, audit L1-18, M4a-25) With nothing adopted, execution is Free (D6). Under the session rule of `SEQUENTIAL-TRACES.md` (ordered single acts), 66 of 202 starts force a step, and 52 of those never stop, each repeating one act. (corrected Dec 28, audit M4a-05) So the conclusion of the paragraph above, that witnessing alone forces no further step, is true, but for another reason: without a law, nothing about execution is forced (D6). Its own reason, that everything comparison sees stays finite, holds only under reading E. "Never stops" needs a law of enactment (A1), a selection with D7's fixed tie-break, and a progress obligation. The specific proposal below (admission that depends on the trace) is one option and is untested. (corrected Dec 28, audit M4a-05)

**My position (withdrawn).** Continuation cannot come from the witness itself. It has to come from A1: interactions whose admission depends on the trace (what has been consumed, disclosed or permitted). Then the growing trace bears on what can happen next, and comparison sees it through what is admitted. This is the place the register itself names, and it is the next thing to test.
