# Does generating the next permission force forward handoff?

No. Even a closed run in which every exchange makes the next exchange possible can overwrite the changed participant immediately. The distinction is between providing a necessary input and serving as the next actor.

Use eight independent binary charges with initial masks 1,2,4,8,16,32,64,128 and alternating comparison rows 102,121,193,130,34,211,167,108. Grant the rule that a positive pair can exchange in either orientation. The actor stays fixed and its charge is added to the target. No other position changes. The comparison B and the exchange rule are supplied. Neither the bare comparison nor the existence of a consistent cycle obliges anything to fire.

## Three readings of generating the conditions

An exchange cannot create its own present permission. The acted pair has the same comparison on both sides since B(x,y+x)=B(x,y). A nonempty preparation is supplied throughout.

A run can renew its own conditions around a cycle. Impose the stronger local requirement that every action is legal and the next action was illegal immediately before it, including across the seam. Thus skipping any one action makes its successor illegal. For a third position k the new comparison is B(y,k) XOR B(x,k). Every fresh contact touches the changed position. Its orientation remains open.

A still stronger condition requires every newly produced charge to act at its own position before the next overwrite. This concerns the particular occurrence, even if the same value occurs later. Given a fresh next contact, this condition is equivalent to forward handoff. If the changed position receives the next exchange, the output is already overwritten before acting. If it acts, it has already met the requirement. Without freshness, alternating 0→1 and 1→0 three times returns the whole preparation and uses every output immediately on an old contact.

## Both choices from the identical preparation

Only the contact between 1 and 2 opens after 0→1. From the shared charges [1,3,4,8,16,32,64,128] the original 72-step cycle takes 1→2. The sequence (0→1, 2→1, 6→1) repeated twice takes 2→1 and returns all charges. The values at position 1 are 2 → 3 → 7 → 71 → 70 → 66 → 2.

To make every carrier participate in both roles, prepend one such three-step detour to the original 24-step comparison lap and repeat that 27-step block six times. The resulting 162-step run returns all eight charges exactly. Each action creates the next contact. Every position changes, so both inputs to each action trace back to some production within the cyclic run. Yet 18 outputs are overwritten without acting. This construction permits repeated charges and triples. It tests whether self-supply forces the rule. It does not challenge the separate exclusion of the earlier alternative deck in [the order study](../orders/RESULT.md).

Directly by Obelisk.recovery_iff_constant_on_fibres, the full common state and new contact cannot recover the next orientation on the two proposed continuations. Any supplementary observation must distinguish them. A bit specifying whether the newly changed position acts suffices on that pair. This is a bound on prediction before a continuation is chosen.

## Accounting without a specified successor

In any finite cycle where every acting position also changes, there are as many intervals between consecutive writes at individual positions as there are actions. Each action is charged to the interval containing the actor's current value. Therefore the number of intervals with zero uses equals the total number of uses beyond the first in all other intervals. For fresh contacts the empty intervals count exactly the departures from forward handoff. In the 162-step example the independent replay counts 18 empty, 126 single-use and 18 double-use intervals.

Thus a prohibition on using an unchanged participant twice as actor, with all actors renewed, suffices under freshness. It makes the assignment from actor uses to writes injective, hence onto. The stronger earlier assumption of one use of each distinct acting charge per cycle entails that prohibition. Neither prohibition follows from the bare exchange.

[Probe.lean](Probe.lean) checks the local identity with the guarded crossing law, incidence, use equivalence, finite counting lemma, two-option recovery and the exact runs using the Lean kernel. The interval argument is a written deduction. [Replay](replay.py) checks the charge comparisons via the native engine and counts intervals separately. Its [request](request.json), [receipt](receipt.json) and [counts](summary.json) are saved. Run bash check.sh and python3 -B replay.py here. The earlier fixed-target and uniform controls in Onset.py matched onset.log. The previous inventory and 30-start forward checks were replayed as controls.
