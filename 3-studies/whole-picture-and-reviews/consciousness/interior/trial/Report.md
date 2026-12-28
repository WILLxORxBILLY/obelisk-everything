# Can trying a future change which future occurs?

**Yes, conditionally.** Seven participants can temporarily construct two alternative charges, register the encounters those charges permit and use the result to restrict which first move can actually happen. The same network can reach exactly the same endpoint without ever constructing either alternative at the participant being modeled. A third relationship can make that difference consequential.

[Interactive replay](replay.html) • [Lean proof](Probe.lean) • [axioms](probe.log) • [full verification](verify.log)

Start at **Restore**. Change the contacts with 1 between **None**, **2 every step** and **2, 3, 4 every step**. Under the third setting, turn off the original 1–4 link. Then compare **Access**, **Execute** and **Consequence**. The displayed time counts main scheduled turns, with a checkpoint for the optional single contact. The extra periodic contacts are included in each displayed state.

## What was supplied

Use seven basis charges over the two-element field. The alternating bilinear comparison B has the original [seven-node graph](../audit24/Review.md) as its matrix. Row masks are 12, 80, 97, 97, 98, 92, 62, with vertex 0 in the low bit. A scheduled actor u changes recipient x to x + B(x,u)u. A missing contact idles. Each step is its own inverse. Order, addresses, initial graph, test boundary and the question to be predicted are supplied. All contacts follow this one operation. There is no reward, score maximization, new vertex, copied network or external decision between the two paths.

Write z for 2, a for 5, t for 0, i for 1, s for 6, and b,c for 3,4 in either order. The program uses z–a, a–b, a–c present and z–b, z–c, b–c absent. The main input family varies all six links to 0. The periodic test also varies the five remaining links to 1. These finite families include disconnected cases.

The two alternatives previously agreed in degree data and had [560 and 608 two-turn continuations](future.log). Here the question is local. If 5 acts on j and then j acts on 2, can 2 then act on 0? No participant is assumed to count the continuations. The two branches are indistinguishable under the earlier coarse reading. They have different full contact tables.

## 1. How a possible encounter acts on the present

For j = 3 or 4, the real path 5→j, j→2 would put vⱼ = 2 + 5 + j at 2. All numerals in charge sums denote original participants. Perform instead

    5→2   j→2   2→0   j→2   5→2

The first two turns put exactly vⱼ at 2 while leaving j untouched. The middle encounter fires precisely when the predicted future contact is possible. The last two undo the temporary changes to 2. The charge at 0 becomes t + pⱼvⱼ, with pⱼ = B(t,vⱼ). No proposed 5→j has yet occurred. [Construction and restoration](Probe.lean#L20)

The two virtual charges have zero mutual comparison, so the trials commute and preserve both answers. After both trials 0 holds t + p₃v₃ + p₄v₄. The other six charges are restored. Suppressing the two middle writes restores every charge. [Orthogonality and preservation](Probe.lean#L40)

For the bit row of 0 in order 1 through 6, write the initial row as (l,d,x,y,e,s₀). Then

    p₃ = d ⊕ e ⊕ x                     p₄ = d ⊕ e ⊕ y
    final row = (l ⊕ p₄, d ⊕ p₃ ⊕ p₄, y, x, e, s₀ ⊕ p₃ ⊕ p₄).

All 64 rows obey this equation. Either prediction can still be obtained by applying its original parity expression to the final row. No blank link is required for this operation.

**Exact record cost.** Fix d = 1 and e = l = s₀ = 0, vary x,y and retain only the original links 0–1 and 0–6. Their reading (0,0) merges all four prediction pairs. Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), any supplement must distinguish all four. The new links give (p₄,p₃ ⊕ p₄). Decode (u,v) as (v ⊕ u,u). Four values, or two binary probes, suffice and are necessary for this record. The full original graph already determines the predictions. [Lean minimum](Probe.lean#L71) • [compiler receipt](local-receipt.json)

## 2. Changing what is available

Follow the trials with 6→0, 0→3, 0→4, 6→0. The last turn restores the charge at 0 to its post-trial value. Now try 3→2, 4→2, 5→3, 5→4, 3→2, 4→2. Both first moves are attempted. When the correct single path is enabled, the blocked side's contribution cancels and 2 ends with the exact charge of the enabled alternative. [Gate](Probe.lean#L109) • [execution in both orders](Probe.lean#L204)

| Initial links from 0 | Forecast for 3,4 | 5 can reach after trials | Without writes | After four direct turns |
|---|---|---|---|---|
| 2 | 1,1 | both | both | both |
| 2,3 (original) | 0,1 | 4 | both | 4 |
| 2,4 | 1,0 | 3 | both | 3 |
| 2,3,4 | 0,0 | both | both | neither |

The last row refutes reliable rejection of two failures. With the original network, removing the final restoration or the initial two attempts of the execution sequence also destroys the predicted 2–0 contact. The direct control 2→0, 0→3, 0→4, 2→0 reproduces the desired access pattern on all four of these inputs. It need not reproduce the whole state. [Inputs and controls](experiment.py) • [results](experiment.log)

Across all 32 disagreements the exact condition for correct exclusive access is d = 1 and e = s₀ with trials, d = 0 and e ≠ s₀ without writes, and d ≠ e for the four direct turns. This gives 8, 8 and 16 correct cases respectively. [Classification](Probe.lean#L192)

There is a stronger limit. The two writes together form an involution preserving both answers. For any fixed downstream test of those answers and the resulting state, applying the involution pairs cases passing with writes with cases passing without writes. The [bijection](Probe.lean#L157) proves equality of finite counts on the full domain, or on an invariant subset by including membership in the test. In the 64-row family the displayed row formula gives the same pairing. This conclusion assumes equal weighting on paired inputs and a test without an independent record of the original state. Persistent advantage requires explaining how that symmetry is broken.

## 3. The decisive rival

For trial order 4 then 3, apply the six actors **2, 5, 4, 3, 5, 2** to 0 alone. This produces exactly the same final charge tuple as all ten trial turns. Neither 2 nor any other nonzero participant changes during the six turns. The central contacts still evaluate the same two predicates. The identity follows by conjugating the two turns with the same change of variables and cancelling the two inverse pairs. [General proof](Probe.lean#L224) • [central test](Probe.lean#L337)

The [length check](length.log) rejected all 9,331 shorter fixed words using only actors 1 through 6 on recipient 0. Six independent input rows suffice to refute each shorter word. Out of 46,656 words of length six only the two middle orders survived. The program checks all 64 rows for an attaining order. This is an enumerated length result for that restricted operation set.

**Exact history cost.** Fix the initial charges, omit intermediate contacts, and allow every later observation determined by the endpoint under common subsequent addresses. The target is which process ran. The equal endpoints collide even for this maximal future record. Directly by Obelisk.recovery_iff_constant_on_fibres the supplement must separate the two histories. One bit suffices. Link 2–3 just after the first step is 1 in the explicit trials and 0 in the six-turn version. [Necessity and decoder](Probe.lean#L271)

The construction demonstrates explicit rehearsal of a charge. Neither the endpoint nor successful performance establishes that the rehearsal had to occur. The shorter program still computes the relevant comparisons.

## 4. When the difference matters to a participant

**One timed encounter.** With 4 tested first, insert 2→1 after the second step in both processes. Only the explicit trial supplies 2 + 5 + 4 there. Participant 1 changes in that run and no other charge is disturbed by the extra turn. Its link to 6 is then 0 versus 1. Apply 1→6 and 6→2 after execution. The original 2–0 contact now ends at 0 versus 1. The one-bit difference persists through execution on all 64 inputs, with an effect on 2–0 on 26. [Lean contact proof](Probe.lean#L313) • [trace results](witness.log) • [one-probe receipt](mechanism-receipt.json)

**Removing the special instant.** After every main test step, try 2→1. The doubled contacts at the middle of each trial undo one another. There is no remaining distinction. Instead try 2→1, 3→1, 4→1 after every main step. The two six-turn and ten-turn experiments can run for the same time by appending four cancelling 2→0 attempts to the shorter one. The result also holds without padding. In either trial order, with H = 1 for the explicit trials and 0 for the compact process, the exact equation is

    final(1–6) = initial(1–6) ⊕ H · (initial(1–3) ⊕ initial(1–4)).

Thus at a fixed initial row this link distinguishes the two histories exactly when 1 initially distinguished 3 and 4. All six orders of the three extra contacts worked on the original network. The equation above was checked for the stated order across 64 × 32 × 2 full graph cases. [Periodic proof](Probe.lean#L350) • [independent graph checks](periodic.log)

The five-contact reduction in Lean tracks 1 against the original charges 2,3,4,5,6. On an active contact the row changes by the actor's signature on those five charges. For actors 2,3,4 the signature is 00011, for 2 + 5 it is 11110 and for 2 + 5 + j it is 11101. The triggering value is the corresponding sum of current contacts. Together these facts give the finite maps in the proof. The original graph to five-contact translation is a written calculation cross-checked by [enumeration](periodic.py).

**Unknown initial orientation.** Even granting that 1 distinguishes 3 and 4, the five final contacts alone do not identify H if the starting row is unknown. Directly by Obelisk.recovery_iff_constant_on_fibres any repair must separate a colliding pair. The original 1–6 bit suffices. XOR it with the final 1–6 bit. [Lean lower bound and decoder](Probe.lean#L424) • [compiler receipt](origin-receipt.json)

In fact the [native collision](periodic_native.log) agrees on the entire final comparison graph. Vary only 1's original links to 5 and 6.

| Process | Initial graph, decimal row masks | Final graph |
|---|---|---|
| Explicit | 12,80,97,97,98,92,62 | 80,48,96,96,99,94,61 |
| Compact | 12,48,97,97,98,94,60 | 80,48,96,96,99,94,61 |

Every common future sequence of graph observations agrees by induction on the deterministic update. This statement concerns graph observations. An observer given decompositions in the original charge basis has a different record.

## What remains open

The rule can use a difference without naming it. Recognizing the source of that difference across unknown starting conditions requires further information. The fixed protocols still specify who acts, who receives and when the test ends. There is no derivation here of a preferred schedule, self-generated orientation, felt valence or consciousness.

A precise next test is whether the ongoing interactions can supply a reference for the original orientation while preserving the ability to answer the next comparison. The colliding pair above excludes every solution relying solely on their common final graph. A successful mechanism would have to act before the histories merge or restrict which preparations can occur, with that restriction justified by the same dynamics.

## Verification

Run `bash fixtures.sh` for the saved dependencies and adversarial replays, then `bash verify.sh`. The checks use Lean 4.36.0 with one job, warnings as errors, the v7 cache and the earlier study's cached Witness dependencies. No Lake builds. The [axiom report](probe.log) covers all 34 new theorems plus the equivalence construction and the recovery theorem. The guarded [relay control](Probe.lean#L137) uses Participation.intervene directly. It is a separate test.

The pinned native engine checks supplied recursively composed charge expressions, their masks and comparison rows at each frame. The Python programs choose active steps and cross-check vector and graph updates. The engine does not infer the schedule or prove the universal statements. Each native request was rerun with its expected SHA-256. See [basic](native.log), [timed](witness.log) and [periodic](periodic_native.log) results. The [replay test](replay.log) compares the HTML JavaScript with the separate Python implementation at all 24,576 displayed states using a minimal DOM stub. It does not check visual layout in a browser.
