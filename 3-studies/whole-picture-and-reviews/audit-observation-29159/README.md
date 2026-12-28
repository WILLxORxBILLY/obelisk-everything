# One bit in the Obelisk proofs

[Interactive replay](index.html) · [Lean declarations](Sources.log) · [Core and interpreter receipts](verified.json) · [32-word dictionary](../concord-29159/Lexicon.md) · [Session chronology](../concord-29159/Chain.md)

## Two preparations that separate the meanings

[Pair.obl](Pair.obl) uses the two actual profiles 10 and 11. The current profile controller reads a on both. A leaves the report a on both. B sends the profiles to 10 and 01 and the next report to a and b. Thus the present report does not cover that future observation. Adding y separates the two cases. [All seven judgments](Pair.json) include the hidden-pair test and the force tests.

On the law assigning mass p to 11 and 1−p to 10, conditional Shannon entropy of the report after B given the current report is h₂(p). For p=.01 this is 0.080793 bits. The opposite-pair entropy E is 1 for the whole declared domain, even at p=0, because the experiment defining E can place equal mass on both cases. Adding y reduces both to zero. Over this pair the current and next sign products have mean 1−2p. They are orthogonal in the weighted sign sense exactly at p=.5. These are three distinct assertions about the same two observations.

The same example is a test for stochastic postprocessing. The two identical present point masses cannot be taken by one stochastic matrix to distinct point masses. This concerns the channel from preparation to visible report. The underlying B turn is still invertible. [Earlier relay study](../memory-session-weave/Parent.md#L10490).

## Which theorem says what

* [Entropy.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L16) relates maximal binary entropy of disagreement to zero weighted sign correlation. Lines 52–62 recover entropy from independent disagreement 2p(1−p), losing the orientation between p and 1−p.
* [Calculus.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L60) requires equality of target values for every pair with the same readings. [Recovery.lean](../../obelisk-v7/core/Obelisk/Recovery.lean#L7) gives the decoder on the attained image. This is an existence statement.
* [PanelEntropy.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L46) defines Asymptotic.E by determination. The maximum theorem verifies its interpretation as the greatest conditional entropy attainable on a fair opposite-answer pair, with zero included. The decoder theorem is at line 67 and the exhausting-panel theorem at line 98.
* [Asymptotic.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/Asymptotic.lean#L18) allows each fixed question its own cutoff for eventual agreement. Exhaustion requires that each question be present at all sufficiently late stages. It does not require nested panels.
* [StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean#L1415) specializes the class statements. The entropy theorem at line 1456 assumes an NP-complete language and an exhausting P panel. It does not exhibit a zero stage or assert that every stage has value one. The sequence theorem at line 1436 is an equivalence. No class separation follows from importing either statement.
* [PanelCost.lean](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L69) uses a different E. At fixed finite arity it minimizes the score among encoders of a positive allowed width and a given product budget. The decoder is uncharged. The threshold and width-one results are at lines 107 and 128. Do not substitute a running generator's bit count for either E.

[Sources.lean](Sources.lean) uses the existing compiled Lean objects to inspect signatures and axiom dependencies. This is an import check. The original source modules were not rebuilt. Run bash inspect.sh here to reproduce it.

## Replaying the finite machines

The [previous derivation](../history-control-29159/README.md) gives the three interfaces, the four-block argument for nonperiodicity and the control law. The new runner supplies both final state wires on Profile, tests a dedicated [single tick](Tick.obl) returning the current action and both successor bits, and uses the verified Core output rows for every generator and controller transition. The earlier runner updated x,y independently in Python. Both pre-turn and post-turn storage are visible in the explorer.

For L positive the product counts remain 2L for the reusable profile and for terminal replay, and 1+2L for the original continuing three-state code. The first may change the action on 00. The second stops with no guaranteed reusable final code. The third returns the reusable historical code. These are construction costs. The minimum for an exact reusable three-state replay is not established.

The first countdown lane previously computed k₀ XOR 1 twice and multiplied one copy by the initial borrow 1. The new [cell](Seed3part0.obl) reuses the first result for both outputs. At width w the charged generator now has 3w−1 AND and 5w−1 XOR gates. The controller adds 2 AND and 4 XOR, including one current report. Unit and selectors inside the combined loop are wires. The rule that allocates two high bits on carry is part of the growing implementation. The tests charge allocated bits and writes separately from gates.

| 256 updates starting with 01 and two three-bit registers | Keep carry | Drop carry |
|---|---:|---:|
| AND | 3580 | 2560 |
| XOR | 6308 | 4608 |
| Initial → final persistent bits | 8 → 12 | 8 → 8 |
| Register reads | 2728 | 2048 |
| Register writes including allocation | 2732 | 2048 |
| Action writes | 256 | 256 |
| Added persistent bits | 4 | 0 |

A straight-line evaluation with one temporary per gate uses at most 8w+4 temporary bits per tick. This counts no reuse within a tick. The table excludes validation, plotting and allocator latency. Each old register is read once by the abstract update, with fan-out free. Both earlier trajectories are unchanged. [Run log](run.log). Reproduce with python3.12 -B run.py, python3.12 -B exhibit.py and node test.cjs.

## What grows and where

The [source proof](../seed-return-29159/Oscillator.lean) reaches (n,n) for every n. The first B from there occurs after n transitions, so distinct n require distinct future records. This is a bounded description with growing registers. The [controller proof](../history-control-29159/Control.lean) remains a two-bit supplied-selector implementation. The generator takes no fresh random input. At a fixed time the intact run has zero Shannon entropy given its seed. Unbounded reachable distinctions measure a different property. T ticks cost O(T log(T+2)) gate operations under the stated counter representation. Rule 8744 illustrates a different phenomenon, repeated deletion-sensitive contacts on a periodic intact orbit. [Session recovery](../concord-29078/Threads.md#L51).

## What the other experiments actually measure

The [five-velocity compass](../minimum-recovery/gravity/README.md) assumes a known Lorentzian inner product, calibrated relative boosts and instantaneous angular accelerations. Four velocities have rank at most 17, five listed velocities give 19 and one volume reading supplies the twentieth. [The wrapped clock study](../participation-trace/physical-clock/README.md) names the missed constant-curvature direction. The question is whether an observation splits a fibre. Counting real parameters is different from counting binary answers.

The [light inquiry](../Obelisk-light-and-cell/light-inquiry/INQUIRY.md) separates physical preparation from observation. [Backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md) needs an explicit coupling. In this machine the source drives the controller only. [Fusion](../boundary-20261219-1910/Board.md#L75) retains the intermediate charge in σ × σ = 1 ⊕ ψ. The [113-record calculation](../boundary-20261219-1910/Junction.md#L61) adds a common compatibility condition. Neither a noninvertible fusion law nor a spacetime metric is encoded by the two Boolean turns.
