# How a witness happens (Dec 24)

Agent-written, 2026-12-24, after Billy adopted reading F2 as "a distinction has been witnessed" (`WHY-A-STEP.md`, section 7). Check: `../tools/witness_check.py` (log beside it), exhaustive on the four- and sixteen-point spaces. Quotes Q290 to Q298, all exact. Where a sentence is my reading, it says so.

## What "witness" means in the register

F15 already uses the word for a pair: "a pair in `Δq \ ΔR` is exactly the witness of `R ⊬ q`" (Q290). (Corrected Dec 25 after audit: a witness in F15 is a pair that the query needs separated and the record fails to separate. Version 38 read it backwards.) Here the F15 witness is the pair of histories "fired" and "frozen" that end in the same state: the final state fails to answer "did it fire". F2's row is named "witnessed positivity" (Q275), and it is now read as performed.

## The derivation, step by step

1. **A comparison acts by a turn.** F18: T_a(x) = x + B(a,x)·a. If a and x are silent to each other, x stays; if they compare positively, x changes by a.

2. **The turned target is other to its former self, exactly by the comparison.** B(T_a x, x) = B(a, x). Proof: B(x + c·a, x) = B(x,x) + c·B(a,x) = c·B(a,x), with c = B(a,x), and B(x,x) = 0 by self-silence. Checked for every a and x. Otherness between two items becomes otherness of one item to its own past. (Corrected: version 38 said this identity was not in the collection. It is the case r = x of "B(T_q x,r)=B(x,T_q r)=B(x,r)\oplus B(x,q) B(q,r)." (Q331, `3-studies/whole-picture-and-reviews/consciousness/comparison/README.md`), and the other session wrote it out the same day (`beal-pickup-20261223/NEW-RESULTS.md`, section 10).)

3. **Who can see it.** A probe p's reading changes by B(p, T_a x) − B(p, x) = B(a, x)·B(p, a). Checked for every a, x, p. The change is a product of two comparisons: the actor must be other to the target, and the viewer must be other to the actor. The target is always one viewer, since B(x, a) = B(a, x). Nothing witnesses itself: T_a(a) = a.

4. **Why the state alone cannot hold it.** The turn undoes itself, and that "rests exactly on **self-silence** `B(a,a) = 0`" (Q293). Take a final state y. A history where the turn by a fired and a history where nothing happened both end at y exactly when B(a, y) = 1, which is half of all states for every a (checked: 2 of 4, 8 of 16). So the state shows that a turn could fire, never that it did. This is the frozen countermodel in one formula (my reading).

5. **What the witness is: one more bit, kept outside the reversible state.** Keep the fired bit m (or the before-state) with the final state, and, given the actor, every history is told apart: before-state and whether it fired (checked). Without the actor, up to 8 before-states share one final state and fired bit at N = 16 (checked, added after audit). The port study states the same bound in its model, under its assumptions: endpoint plus one fired bit is the exact memory (Q257, Q271). "Conversely this Boolean is itself an admissible port." (Q296), and "A particular port may discard the bit." (Q297). A crossing can be undone while the record stays: "a probe can change a preparation, expose a hidden relation and restore the preparation without erasing the transcript." (Q298).

## So a witness happens when

- a positive comparison acts as a turn;
- the target becomes other to its former self by exactly that bit; and
- a record that the reversible turns cannot undo keeps before and after apart. One bit is enough.

The first two are algebra already in the register. The third is the step F18 says is missing (corrected in `ROOTS.md`: F20 gives it, since a trace is the record of enacted interactions and never cancels): "nothing so far says which turns may occur, when, or what record they leave." (Q291), and "Irreversible steps (recording, consumption, disclosure: ports) are still to be supplied." (Q292). Executing a turn "requires an admitted interaction." (Q294). The Actuality study gives the same condition in general form: "An observation that a record differs plus a justified account of its exclusive source can certify a performed discrimination without a clock." (Q295).

## What the adopted reading of F2 now commits to (my reading)

"A distinction has been witnessed" means a turn fired and its fired bit was kept. So the first witness is also the first irreversible record. Occurrence and memory start together, at one bit.

## The link to continuation (my reading, not yet tested)

The kept bit is a new distinction (fired or not), and the port study says it is "itself an admissible port" (Q296). So the record of a witness is something else can be compared with. If such records count as items of the same comparison space, each witness offers new positive comparisons, and the adopted reading reaches them too. That is the trace-as-new-item test (`WHY-A-STEP.md`, section 7).

## Limits

- One turn at a time, in the binary alternating space of V6.
- The record step (iii): corrected in `ROOTS.md`, since F20 gives the trace as the record of enacted interactions; that an interaction is enacted is decision 1. The port result is from a different model with its own two assumptions.

## Test: do kept witnesses count as new items? (Dec 24)

Check: `../tools/witness_item_check.py` (log beside it), exhaustive at N = 4 and 16. Quotes Q299 to Q305.

An item is fixed by its relationships: "Items have no required internal representation; they may be specified entirely by their relationships." (Q299). So a kept witness, as an item, is what it shows each probe: the change in that probe's reading.

**Result: no, on the side of meaning.**
- A kept witness shows every probe exactly what its actor shows. If the turn did not fire, it shows nothing. In formula: B(p, x) + B(p, T_a x) = m·B(p, a). Checked for every a, x, p. So as an item, the witness of a turn by a is a copy of a, or zero.
- Closing the items under witnesses, three rounds, adds no new item (4 and 16 profiles stay 4 and 16) and no new positive comparison (3 and 60 stay 3 and 60).
- The fired bit is fixed by the actor and the before-state (it is B(a, x)). It is new only against the final state.
- The register combines profiles by XOR, and "Self-cancelling: `other(p,p)` is the constant-0 query." So two witnesses of the same actor combine to nothing; only their parity survives.
- F22 merges traces into states by identical futures. In the turn system with one fixed probe as the view, 3,616 traces of length up to 3 fall into 15 states at N = 16. The merged record does not grow.

**Result: yes, on the side of traces.** "A trace is an ordered collection of enacted interactions" (Q300), and "Traces form the free monoid over admitted actions (concatenation, identity ε)." (Q301). Concatenation does not cancel: the trace "a then a" is not the empty trace. Raw traces grow without bound (15, 225, 3,375 at N = 16), while their witnesses' profiles stay among the same 16.

**So the Multiplicity premise is answered two ways in the register (my reading).** The study's open point is "The remaining premise is whether each occurrence must contribute separately." (Q304), and "Without a reason to exclude projection onto represented charges, the algebra admits a repetition-insensitive model." (Q305). On the trace side, F20 already makes each occurrence count separately. On the profile side, D2's self-cancelling makes repeats cancel. Witnesses are new only on the trace side.

**What this means for continuation (withdrawn Dec 24, see `ROOTS.md`; it holds only under reading E).** Under the adopted reading, witnessing alone does not force more steps: everything comparison can see (profiles, F21 queries, F22 states) stays finite. The growing thing is the raw trace, and comparison does not see it in the pure fragment: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace." (Q303). F13 says when it starts to matter: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). And F20 says what A1 decides: which "actions may extend h (execution law A1, presumably `𝒜` as a function of h)" (Q302).

**Withdrawn (Dec 24, see `ROOTS.md`):** the position below held only under reading E. Billy adopted reading I in another session, and under it the equality of rows found above is what forces the next step.

**My position (withdrawn).** Continuation cannot come from the witness itself. It has to come from A1: interactions whose admission depends on the trace (what has been consumed, disclosed or permitted). Then the growing trace bears on what can happen next, and comparison sees it through what is admitted. This is the place the register itself names, and it is the next thing to test.
