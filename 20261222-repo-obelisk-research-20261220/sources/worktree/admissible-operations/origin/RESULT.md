# Does E require an unfinished encounter?

[Interactive replay](E.html) · [Lean proof](Probe.lean) · [Kernel log](check.log) · [Native replay](verify.log)

**No, in the eight-charge exchange model.** Even if every charge must have been prepared by legal exchanges, E is available independently of the proposed operation through A. A stronger requirement that the next contact must have just opened also permits distinct closed histories through E. There is a short interval in which an old distinction can affect another charge before it disappears.

## What is being asked

Retain the [preceding preparation](../dec18-synthesis/RESULT.md). Initial charges at positions 0 through 7 have masks 1,2,4,8,16,32,64,128. The alternating comparison has rows 102,121,193,130,34,211,167,108. At a positive contact i→j, add i to j by XOR. Nothing else changes. For a conditional attempt, a silent contact leaves the state unchanged. These are supplied dynamics. The counterexamples grant all this structure to the proposed derivation.

| Frame | Charges |
|---|---|
| A | 1, 2, 4, 10, 16, 32, **68**, 128 |
| X | 1, 2, 4, 10, 16, 32, **66**, 128 |
| E | 1, 2, 4, 10, 16, 32, **70**, 128 |

In the earlier conditional task, A should undergo a resolution of the competition at 3–5. A candidate controller starts with 1→6 and reaches E. Prepared separately, E has 16 complete arrangements, two containing 3–5, so the specified test would leave it unchanged. The controller and its intended behavior are choices. Being partway through that program is stronger than just having come from A. I test both the freedom to start and the concrete historical predicate “the last input was A.”

**The direct collision.** Let b distinguish a fresh launch at E from an unfinished visit immediately after A acts by 1→6. Both records are E. By Obelisk.recovery_iff_constant_on_fibres, an extra observation m permits recovery of b exactly when m(false) and m(true) differ. A constant fails. The identity bit attains the minimum with projection as decoder. This is startCost. The stronger constructions below remove the need to postulate an arbitrary fresh launch.

## Three meanings of beginning

1. **No possible predecessor.** A positive contact remains positive through its own exchange. Its inverse is the same operation, so an isolated point is the only kind of source. E has 34 directed predecessors, but the original seed also has predecessors. This criterion rules out every active beginning. See noSource.
2. **A legitimate place to start a run.** If a finite allowed history remains allowed upon deleting an initial segment, every intermediate state is an admissible starting state for the rest of the run. This holds for the plain positive-contact relation. See suffix. A condition imposed only on the first state or a distinguished global entrance would change the hypotheses. Declaring E independently inadmissible refers to exactly such extra structure.
3. **Attainable without the earlier operation.** Give both preparations the same nontrivial seed. Put p = 1→3, q = 2→6, r = 1→6. All six permutations work and give E. Only pqr and qpr encounter A. These commands use actors 1 and 2, which compare silently, and never alter either actor. So each command preserves the other two guards and their updates commute here.

Even banning 1–6 in both directions gives a bypass.

    0→6   1→0   0→6   1→0   1→3   2→6

The first four actions change slot 6 from 64 to 65 to 66, restoring slot 0. Slot 3 then becomes 10 and slot 6 becomes 70. In an associative multiplicative lift with involutions x and y at 0 and 1, the corresponding expression is (yx)(xz) = yz and y(yx) = x. This cancels even the temporary signed factor. No claim of route-independent sign for arbitrary lifts is needed.

[Exact search](origin.py) forbids A and the pair 1–6. There are 85 shortest six-step routes, and none shorter. The two radius-three frontiers first meet at 16 states. All 85 also avoid A's graph up to relabeling, checked separately. The stated minimum is the number of individual positive writes under those bans. [Routes](avoid.json) · [Search counts](origin.log).

## The encounter can supply the next contact and still forget its origin

Impose an extra rule. Each exchange must open the contact used immediately afterward. Either endpoint may act and this applies across a closed seam. The following lists give actors only. All receivers are position 6. Each loop starts at E.

| Loop | Actors | Successive masks at 6 including the start |
|---|---|---|
| L | 0 3 1 0 3 1 | 70 71 77 79 78 **68** 70 |
| R | 0 3 7 2 0 3 7 2 | 70 71 77 205 201 200 194 **66** 70 |

Both loops return exactly to E. Both open the same next 0→6 contact. L passes through A. R never does and never uses 1–6. The seam allows **any concatenation**. Thus E is consistent with arbitrarily long, even periodically extended, histories avoiding the earlier operation. The loops do not require the recipient to be the next actor.

Compare LR and RL. One arrives from X and the other from A. Both use precisely the same multiset of directed exchanges, identical length 14, the same starting state, final state and pending contact. They are also two cuts of the same cyclic word. The recorded state can be extended by any identical sequence of future attempted exchanges. The full trajectories agree by ordinary substitution, including results of failed attempts. An adaptive protocol that only reads these trajectories has the same choices at every stage given the same external inputs. It cannot recover the history. The complete sets of just-opened links differ and providing those sets would add a change sensor.

**Exact minimum against Obelisk.recovery_iff_constant_on_fibres.** The Boolean last-arrival target requires one additional bit on this pair. For n consecutive 14-step blocks choose LR or RL independently. There are 2ⁿ possible lists of answers to “did the last write of this block come from A?” They end in the same frame with the same pending contact, duration and counts. Any record recovering the whole list therefore needs at least 2ⁿ distinct supplementary values. Retaining the list attains this. All blocks have the same length, and L and R differ at the third actor, so distinct lists produce distinct histories. This is a cost for reconstructing past facts. Continuing any common prescribed future needs zero extra bits on this family. See twoLoops, balanced, anyHistory, arbitraryFuture, minimum, fullCost and fullAttain. The native finite decoder checks six blocks and 64 histories independently.

**Signed control.** Represent generator i by a binary-sign word with X at i and Z at the lower-index neighbors of i. Its square is identity and the commutation table is the supplied pairing. Use left multiplication for a successful write. Four repetitions of L and three of R have equal duration and identical binary endpoints but differ in sign at 6. The stronger LR versus RL comparison survives the signed control. Both have the same phase shift of 2 at 6. Doubling either block restores every sign. In this lift the word for an entire block multiplies the target by the same central factor in either order, since all sources stay fixed. [Signed receipts](signed-receipt.json) · [Doubled control](signed2-receipt.json).

**A stricter rival.** Starting from the original seed, requiring a newly opened contact at each successor while avoiding A, a [13-step route](open0.json) reaches E. The [bounded search](fast.py) found no such route through 19 steps with the additional ban on 1–6. The latter question beyond 19 is open here. These bounds use the last or next directed edge at the meeting cut. For a step on a→b followed by a fresh pair b–c, the intermediate graph has the triangle a,b,c. Conversely this triangle makes b–c absent just before a→b. This gives both search directions. The extra requirement that the recipient must act next is stronger still. [Complete traversal](cycle.py) from E under that condition has 204 reachable frame and pending-edge states with no infinite branch. From A there are 290 and none infinite. So that condition plus infinite continuation discards the intended in-progress visit too. [Counts](cycle.log).

## A physical way to keep one distinction

Immediately before the final write from A or X, try 6→4 once. Then execute the original last write. Nothing reads a mark to decide whether the attempt succeeds.

| Prior frame | Prior 6–4 | Charge at 4 after the attempt | Charge at 6 after arrival | Can 4 act on 6 now? |
|---|---|---:|---:|---|
| A | silent | 16 | 70 | yes |
| X | positive | 16 XOR 66 = 82 | 70 | no |

The difference now changes which exchange is physically available. This is one extra conditional attempt using existing charges, leaving a record at 4. Both last writes remain legal. Zero extra attempts with the two prescribed trajectories yield a collision. One attains separation by Obelisk.recovery_iff_constant_on_fibres on the two histories. A probe applied only **after** arrival has identical input and behavior in both cases. The earlier placement is supplied, and preserving the fact changes one terminal frame. This does not extract evidence from two unchanged copies of E. See material and oneWrite.

Across **all 34 active predecessors plus a fresh E**, the same two-case test no longer suffices. Two raw comparison bits sampled before arrival, 0–6 and 4–6, identify A exactly when both are silent. No single position-pair query suffices. This is an exact cost for these 35 cases and this sensor, by Obelisk.recovery_iff_constant_on_fibres, rawOne, noSingle, rawTwo and rawAttain. For the fresh case E itself is the baseline. [Full table](all-entries.json). One arbitrary Boolean message reporting the answer would be a different sensor.

## Preserving the difference by exchanges across all 35 cases

**Exact replay and deduction.** Allow a fixed list of conditional attempts before the specified final arrival. For a fresh E, apply the same list with no subsequent arrival. Require that each of the 34 original incoming moves can still fire. The target is whether the original input was A. The observation is the resulting frame. The moves may change the frame, and we only preserve the availability of the prescribed incoming move. Nothing requires the other cases to finish at E.

| Extra attempts before arrival | Lists tried | Block an arrival | Same output for A and another case | Succeed |
|---|---:|---:|---:|---:|
| 0 | 1 | 0 | 1 | 0 |
| 1 | 56 | 53 | 3 | 0 |
| 2 | 3,136 | 3,061 | 73 | 2 |

The two solutions are **6→2 and 6→7, in either order**. Their common source and distinct targets make each guard and each update independent of the other. The companion attempt matters because 6→2 alone can disable the incoming 2→7. The [complete enumeration](preservation.json) records an illegal arrival or a specific equal-output pair for every failure. For every allowed shorter list those pairs violate Obelisk.recovery_iff_constant_on_fibres. For the two winners, position 2 equals 64 exactly in case A, which supplies an attaining decoder on the entire image. It equals 66 for fresh E. The minimum of two is for this family of fixed lists. The two orientations of the original tested pair 3–5 play no role in this construction.

**A contact itself can carry the answer.** On the two winning lists, every individual comparison after arrival still has a collision by Obelisk.recovery_iff_constant_on_fibres. Two comparisons suffice. Both 0–2 and 2–3 are positive exactly on the A case, while 0–3 is always positive. Attempt 2→0 once after arrival. The resulting 0–3 is its old value XOR the conjunction of those two comparisons, by bilinearity. Thus **0→3 is physically blocked precisely for A**. The decoder is negation of this one contact. With a single contact as output, zero further attempts fail and one attains recovery by the same theorem. No outside evaluation of the conjunction is needed. The choice of contacts and their placement before and after the original arrival are supplied. This keeps information in the existing charges and it alters the task if exact restoration of E is required.

[Enumeration and checks](preserve.py) · [Results](preserve.log) · [Native gate replay](flagtrace-receipt.json). The 70 cases include both orders. Each starts at E, undoes its designated arrival to prepare its input, then runs the test and the arrival. A silent pair pads the fresh case. The last attempted 0→3 tests the resulting permission. The finite search and the displayed deductions are separate from the kernel proofs.

## Scope and reproducibility

All files are in this study folder. Run bash baseline.sh for the preceding order and reentry controls. The earlier self-supply replay also matched its saved receipt. Run python3 -B origin.py, python3 -B cycle.py, python3 -B fast.py, python3 -B facts.py python3 -B native.py and python3 -B preserve.py. Run bash check.sh for Lean 4.36.0 with one job and warnings as errors. Run python3 -B verify.py to verify expected native digests and the printed axiom sets. The [native checks](native.log) cover all 255 nonzero profiles, signed words, Boolean gate replays and finite decoders. Search and graph traversals use Python. The kernel checks the explicit routes and loops, general concatenation, endpoint recovery obstructions and repairs. To regenerate the interactive artifact run python3 -B view.py and bash test-local.sh.

The remaining issue is whether the opportunity to preserve a difference can itself be forced before the two histories merge. Any rule waiting until the complete state agrees has already lost its input.
