# How a witness happens (Dec 24)

Agent-written, 2026-12-24, after Billy adopted reading F2 as "a distinction has been witnessed" (`WHY-A-STEP.md`, section 7). Check: `../tools/witness_check.py` (log beside it), exhaustive on the four- and sixteen-point spaces. Quotes Q290 to Q298, all exact. Where a sentence is my reading, it says so.

## What "witness" means in the register

F15 already uses the word for a pair: "a pair in `Δq \ ΔR` is exactly the witness of `R ⊬ q`" (Q290). A witness is a pair of cases whose difference shows. F2's row is named "witnessed positivity" (Q275), and it is now read as performed.

## The derivation, step by step

1. **A comparison acts by a turn.** F18: T_a(x) = x + B(a,x)·a. If a and x are silent to each other, x stays; if they compare positively, x changes by a.

2. **The turned target is other to its former self, exactly by the comparison.** B(T_a x, x) = B(a, x). Proof: B(x + c·a, x) = B(x,x) + c·B(a,x) = c·B(a,x), with c = B(a,x), and B(x,x) = 0 by self-silence. Checked for every a and x. So the pair (before, after) is a witness pair in F15's sense exactly when the comparison was positive. Otherness between two items becomes otherness of one item to its own past. I did not find this identity stated in the collection.

3. **Who can see it.** A probe p's reading changes by B(p, T_a x) − B(p, x) = B(a, x)·B(p, a). Checked for every a, x, p. The change is a product of two comparisons: the actor must be other to the target, and the viewer must be other to the actor. The target is always one viewer, since B(x, a) = B(a, x). Nothing witnesses itself: T_a(a) = a.

4. **Why the state alone cannot hold it.** The turn undoes itself, and that "rests exactly on **self-silence** `B(a,a) = 0`" (Q293). Take a final state y. A history where the turn by a fired and a history where nothing happened both end at y exactly when B(a, y) = 1, which is half of all states for every a (checked: 2 of 4, 8 of 16). So the state shows that a turn could fire, never that it did. This is the frozen countermodel in one formula (my reading).

5. **What the witness is: one more bit, kept outside the reversible state.** Keep the fired bit m (or the before-state) with the final state, and every history is told apart: before-state and whether it fired (checked). The port study states the same bound in its model, under its assumptions: endpoint plus one fired bit is the exact memory (Q257, Q271). "Conversely this Boolean is itself an admissible port." (Q296), and "A particular port may discard the bit." (Q297). A crossing can be undone while the record stays: "a probe can change a preparation, expose a hidden relation and restore the preparation without erasing the transcript." (Q298).

## So a witness happens when

- a positive comparison acts as a turn;
- the target becomes other to its former self by exactly that bit; and
- a record that the reversible turns cannot undo keeps before and after apart. One bit is enough.

The first two are algebra already in the register. The third is the step F18 says is missing: "nothing so far says which turns may occur, when, or what record they leave." (Q291), and "Irreversible steps (recording, consumption, disclosure: ports) are still to be supplied." (Q292). Executing a turn "requires an admitted interaction." (Q294). The Actuality study gives the same condition in general form: "An observation that a record differs plus a justified account of its exclusive source can certify a performed discrimination without a clock." (Q295).

## What the adopted reading of F2 now commits to (my reading)

"A distinction has been witnessed" means a turn fired and its fired bit was kept. So the first witness is also the first irreversible record. Occurrence and memory start together, at one bit.

## The link to continuation (my reading, not yet tested)

The kept bit is a new distinction (fired or not), and the port study says it is "itself an admissible port" (Q296). So the record of a witness is something else can be compared with. If such records count as items of the same comparison space, each witness offers new positive comparisons, and the adopted reading reaches them too. That is the trace-as-new-item test (`WHY-A-STEP.md`, section 7).

## Limits

- One turn at a time, in the binary alternating space of V6.
- The record step (iii) is supplied, not derived. The port result is from a different model with its own two assumptions.
