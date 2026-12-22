# The last possible jump is at write 63

[Lean theorem](SixtyThree.lean) · [Audit](sixty-three.log) · [Replay](replay-63.sh) · [Previous bounds](FiniteGuards.md)

For every natural n, `Strip.sharpJoint63` proves

```
(∀ m, Pair m → ∀ x s, Saturated m x s true n) ↔ 63 ≤ n
```

The first key counts as write one. A legal continuation can use either of the two keys other than the last. The retained record includes the endpoint. The required output is the next menu and the mixed-contact trace. An auxiliary alphabet of size c must allow a common decoder and a common updater on all promised prefixes, with no external clock. The theorem compares feasibility at n with feasibility at every finite length, separately for each machine, start and budget. The equivalence to this online interpretation is `prefixCost`, which applies `Obelisk.recovery_iff_constant_on_fibres`.

The only extra assumption on the three total functions on the 16 states is that some two are injective. Call these P and Q, with R the remaining move. The proof applies even if all three are permutations. It does not require the visible shifts, square and order tests, triangle tests or endpoint composition.

## Why 64 and 65 are excluded

The lamp is the trace XOR the activity of the retained visible endpoint. For each of 32 endpoint and lamp pairs, the first last letter opens a slot, and a second distinct last letter opens a second slot. Together they enable every next move. A third answer changes the output cost but enables no new transition. This distinction is essential. The example attaining 63 has another answer arriving at 64.

* [TightSlots](TightSlots.lean) assumes failure of saturation at 63 and proves that each of the first 63 rounds must open a slot. A round gaining two slots puts the count one ahead. Once ahead only one new slot per round is possible. If there is no early surplus, both legal second moves must fix the first endpoint.
* [SpareMoves](SpareMoves.lean) proves that 63 open slots by write 62 force R to be constant under the failure hypothesis. Every point in the image of R has all three incoming labels. A missing answer there must be explained by a blocked predecessor. With just one slot absent there can be only one blocked move, with a single destination. A further lemma eliminates an apparent source of delay. If the only newly enabled move just recreates an answer already present, the process has reached a plateau.
* [ResetReturn](ResetReturn.lean) bounds a return to an R endpoint by 31 more alternating P and Q moves. A longer gap would require 33 different positions among the 32 oriented states. Both R lamps by 32 would therefore give all six answers by 63. If R is constant, all hits through 31 must have lamp determined by the bit change on resetting to that point. With 32 slots by 31 the entire consistent layer is full. A fresh inconsistent arrival at 32 would force two slot gains at 33. A self-loop is handled separately since its gain is the second slot.
* [ResetOnly](ResetOnly.lean) handles the constant case when the first move is P and Q and R fix the initial endpoint. Only 31 slots are guaranteed by 31. An edge violating the reset lamp assignment must enter the unique deficient state. The other reversible move from there must return to the initial endpoint, since any other destination would also be deficient. This gives the opposite P lamp early enough to complete all six answers.
* [FixedStart](FixedStart.lean) handles an R start with no surplus through 62. Induction shows both permutations must fix each reached state through write 33. On a newly visited state, either move leaving it would cause two gains, since injectivity prevents moving into an older fixed state. Then 33 slots force both lamps at some endpoint, and fixed moves complete its answers.
* [TwoLoops](TwoLoops.lean) and [SixtyThree](SixtyThree.lean) treat the remaining P start with nonconstant R. Let y be the first endpoint and u = P(y). The opposite lamp at y cannot be present by 61. Two slots there are missing, with a third blocked at the P predecessor of y. All other slots are forced. This suffices to supply all Q and R arrivals from outside y. To avoid a full fibre, R must fix u, and Q must also fix u to avoid a surplus at write four. The opposite P arrival at u is still blocked. The fixed-move plateau lemma now contradicts the required number of open slots.

For the lower bound `longJoint63` gives an actual five-symbol code through 62 and six distinct answers at the same endpoint by 63. The machine has identity P, a 16-cycle Q and R constant except at state 2. [The original rows and words](LongCycle.lean) and [the interactive example](prefix-guards.html) remain unchanged.

## Checking the sources

Run `./replay-63.sh` here. It checks the previous 49 source hashes and the text of [TightBase](TightBase.lean). The latter is a standalone dependency slice built by [slice-tight.py](slice-tight.py) from literal declarations in the preceding modules. It imports HandoffHorizons, which imports Probe. The slice avoids replaying the unrelated census and does not import the parallel copies of its own declarations. Use it as a separate import chain. The proof uses no solver or generated solver assumptions. The ten modules have 133 theorems including 43 new ones and 143 axiom reports including the ten recovery checks.
