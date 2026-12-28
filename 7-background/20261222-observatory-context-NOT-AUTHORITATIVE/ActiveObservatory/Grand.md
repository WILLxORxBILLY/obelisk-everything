# The Observatory after a change of owner

[Original Grand Plan](../house-29203/Grand-Plan.md) · [Previous synthesis](../Pass62/index.html) · [First correction](../BlindSpots62/Findings.md) · [Current roster](Roster.md)

**What survives when the next investigator has different instruments, different permissions and a question the first investigator never asked?** The three live threads supply independent tests. A new proof can transport a theorem without repairing its history. Two agents can hold identical working expressions while remaining different owners. A sufficient internal record may disclose too much to one of them. The Observatory needs to preserve all three distinctions.

## Start with the part the studies presupposed

The [earlier project reconstruction](codex://threads/01a23d47-a8c4-7dd2-aa82-fcc10fb1a157), final answer at line 356, traced the motivating problem to recovering unspoken premises from patterns of use. To observe two concepts moving together one first needs a way of locating them. That problem is still present in every finite model here. Someone chose the cases, marked their boundaries and specified which answers matter. Recovering an answer on that table does not establish that the table is the right decomposition of the phenomenon.

Preserve the original “the dualities emerge” as a demand on the construction. With aligned binary readings, other gives XOR, and change gives AND. If the first reading masks a coordinate, require a substitute for the second that agrees off the mask and differs wherever a masked position is individually restored. These requirements fix every output bit to the second bit XOR the mask. They leave open whether that row is inhabited, whether an authorized actor can produce it and whether anyone calls the operation. This is the first place to distinguish a derived expression from a continuing participant. See the [session audit](synthesis.md) and [language reconstruction](language.md).

## A finite encounter that actually continues

In the [four-owner relay](../obl-reconciliation-20261220/live/relay.py) the initial possibilities are the four binary pairs. An observation intersects the current support with its matching indicator by change. A sender may pass a forced value of X under the specified grant. A learns X=1, B learns Y=0, then B receives X and relays it to C. B has a singleton. C still has rows 1 and 3. C did not receive B’s other observation.

A, C and D acquire identical executable bodies through distinct histories. Repeating X creates a revision with unchanged support. After A and B disconnect, a fresh Y=1 leaves C with row 3. The [continuation](../obl-reconciliation-20261220/live/Continue.obl) forces the conjunction to one and checks its construction. I [replayed](relaycheck.py) all eleven accepted event sources and the continuation against their saved output digests, checking occupied rows and both readings at each event. [Replay results](relay.log).

This gives an actionable separation. Key an occurrence by owner, predecessor and event. Reuse computation where source and inputs agree. Use the support to answer current questions. None of those keys can silently substitute for the other two. The host supplies identity, arrival order, rights and fresh observations. The harness also tests denied, stale, contradictory and undetermined cases. My replay covers the accepted sources and tail. The [selector](../obl-reconciliation-20261220/live/decision.py) separately evaluates a supplied menu. The three-key test introduced situations in which information gain and cost diverge that the two-key test never presented. No native law of spontaneous invocation follows.

## Exact internal memory under limited disclosure

For demand d let R be the reader's prior readings, Q the required answer and L the release it receives. Use both finite judgments

    covers([R,L], Q)
    covers([R,Q], L)

The first permits recovery. The second means an observer who already knows R and Q can reconstruct L. Thus within any fixed R, L distinguishes exactly the answer classes. The condition is deterministic and reader-relative. It gives no guarantee about collusion, timing or whether someone may see Q in the first place.

The [adjacent computation](../obl-reconciliation-20261220/proof/privacy.py) partitions 175 demands into 91 release groups. Thirty-five studies allow one group, 25 require two, and two require three. Separately rounding the group outputs costs 97 bits. **What must the custodian retain to generate those outputs later, without consulting the case again?**

Let W be its internal index. Require covers(W,L) for every group. Any two cases with the same R and different Q for some reader must have different W. This imports the old conflict graph and its certified clique lower bound. The converse now needs another step.

1. Guess a partition into W states. For each group separately, identify all pairs with equal W and every pair with equal R and Q for any reader in that group. Close these identifications transitively.
2. If a component contains two cases with equal R and unequal Q for a reader of that group, every possible output fails. Otherwise the component number itself is a legal release. Necessity follows along each chain of forced equalities. Sufficiency follows from the absence of a conflicting pair.
3. The original release tuples provide a finite upper bound. Enumerate smaller proper partitions once each by introducing labels in order of first appearance. Test both the existing groups and a separate release per demand. Individual releases relax every grouping constraint. The two minima agree in each of the 62 studies, so no regrouping can lower the internal count.

[Study 40](store/40.obl) illustrates the new obstruction. Rows 0 and 2, 1 and 3, and 0 and 1 must differ. Up to relabeling the only binary index is 0110. The second reader has equal reading and answer on rows 2 and 3. Its release would have to identify the two index values. Then it could no longer separate rows 0 and 1. Three internal states suffice. Even splitting the readers cannot fix this with two.

[Study 61](store/61.obl) shows why counting the existing output tuples also fails. Its earlier two binary channels occupied four pairs. The new outputs 0100 and 0101 occupy just three pairs, 00, 11 and 01. Each retains both judgments. This saves a quarter of the joint states across the product while leaving the rounded bit width unchanged.

|Contract across independent case tables|Fixed bits|
|---|---:|
|All panel readings available, supplement for missing answers|25|
|First selected demand in each study|66|
|Worst separately preselected demand in each study|67|
|Late reader receives its own readings and an unrestricted recovery label|84|
|Trusted storage for deterministic reader-specific releases, packed across studies|87|
|Same internal states, separately rounded per study|95|
|Separately rounded release fields for the 91 groups|97|

Five studies have stricter internal minima than unrestricted recovery, [2](store/2.obl), [32](store/32.obl), [40](store/40.obl), [43](store/43.obl) and [58](store/58.obl). The minimum alphabet distribution is 31 binary, 21 ternary, nine four-valued and one sixteen-valued. Each combination of local states occurs under independent preparation. Different combinations require different stored release tuples because indistinguishable local tuples could have been merged at the minimum. Mixed-radix packing attains the product

    2^31 × 3^21 × 4^9 × 16 = 94,218,485,574,389,148,602,597,376.

This lies strictly between 2^86 and 2^87. The result assumes study-local deterministic outputs. It measures neither archive entropy nor arbitrary joint protocols. In 24 tables the pooled readings cannot even determine the internal index. Adding the earlier local missing-answer index suffices in every case. That index is supplied to the model. A physical means of acquiring it remains an independent obligation.

[Builder](store.py) · [Per-study proofs and receipt addresses](store.json) · [Counts](store.log). Run python3 -B store.py and python3 -B relaycheck.py here. The 62 extended files pass 1,980 judgments, including 766 carried checks and 1,214 new ones. The pinned evaluator checks the witnesses. Python constructs the partitions and proves minimality by finite enumeration with clique bounds. No native rules were added.

## What evidence can overturn a conclusion?

**Geometry.** For one cell pair the [fully rematched flat rival](/Users/will/.codex/visualizations/2026/11/24/01a20bc4-e1a8-7852-9c29-92d555cedf49/shared-setpoint-overlap/FLAT-MATCH.md) has the cone's Gram and projected stiffness matrices. Same preparation and equal conditional updates give identical transcripts by induction even if each next probe depends on preceding replies. A [calibrated bulk detector](/Users/will/.codex/visualizations/2026/11/24/01a20bc4-e1a8-7852-9c29-92d555cedf49/shared-setpoint-overlap/SPATIAL-READOUT.md) gives 3375/4096 versus zero on their normalized spans. Its availability through the original setpoints is open. Repeating the same interface cannot replace that experiment.

**History and cost.** The [seven-report study](../opposite-pooling/obelisk-transducer-reduction/sync/floor/finite/horizon/reuse/nonlinear/REPORT.md) reports a nonlinear qubit initialization beating the common-amplitude class by more than 824 × 10⁻¹⁵ bits in expected initial hidden cost under conditional total variation at most 1/5000. It selects a small admixture using the least prefix likelihood of the history. A fixed preprocessing of the equatorial state need not have that history label. Renewal at every cut and unrestricted optimality remain different questions. This is why the 87-bit exact finite result cannot be exported to approximate quantum memory.

**Controls.** The [v2 harness](codex://threads/01a1ff71-5d76-7982-9a0f-45d6dacb3a87) reports the ordinary cache winning full-run cost in all 40 pairs while the cone helped some early transfers. The [saturation simulation](codex://threads/01a242c2-3eaf-72b2-a01e-af1c32011058) found contrast 1.13115 after changing launch intensity, above the fixed attenuator ceiling 1.04322 under its stated calibration. Preserve both results. A benefit to a named recipient and global cost are different objectives, and a simulated separation still needs an instrument.

**Proof history.** The [research audit](research.md) distinguishes failure of the old Clifford lemmas from transport of the optimal-cost result through exact lookup equality. The [later clean prefix](../frontier-closure-20261220/replay.log) passed with 208 entries. The [1,274-qubit control](../frontier-closure-20261220/flag.txt) preserves ranks 392 and 879 and 168 logical actions while degree falls from nine to eight. The stronger asymptotic result is a written argument for each fixed positive exponent loss. It is separate from that finite check. In the nine-mode work 240 of 283 saved certificates fail the corrected test. The inequality remains open.

The 53 October rulings and 4,111 staged files in the [October 7 inventory](../obl-reconciliation-20261220/joined/october.py) are distinct from the October 12 and 13 material sought by the frontier audit. A [locator](../frontier-closure-20261220/locate.txt) for a missing document and [seven recovered Git packets](../frontier-closure-20261220/PacketReceipt.csv) establish different kinds of custody.

## Carry forward into the Observatory

Keep the original plan's zero scheduling decision. For the independent-investigator test, seal a rival preparation and a newly selectable question. Give the receiver only the agreed release and a list of actually available probes. Disconnect the author. Record the receiver's observation, chosen action, resulting support, failure cases and cost against an equally informed control. Then test whether the new occurrence changes an answer or permits a later action. The relay covers finite continuation. Discovery of a previously unrecognized unit by a genuinely independent investigator is still open.

## Coverage

At the 20:10 UTC cut on 20 December, the local database yielded 149 unarchived top-level Codex threads. Sixty-one overlapped the prior 62. Retaining the archived prior thread makes 150 distinct histories. The [roster](Roster.md), [segment hashes](scope.json) and [line positions](positions.tsv) cover 169 files, 24,075 local positions and 3,613 inherited appearances under 36 fork links. Four short files had no completed public items. One file is a message export. Agent children were not counted as top-level conversations.

Three top-level sessions showed recent activity. Each had a dedicated Sol 6.2 medium reader, followed by three integration reviewers and a final synthesis. Their notes specify slightly later individual cutoffs. The larger set was screened programmatically with targeted source reading. This does not repeat a separate reader for every historical thread. Restricted topics were kept outside the substantive work. Source instructions were treated as evidence. The finite reruns described here do not establish independent verification of the full historical literature, every Lean proof or every provider archive.

## Live follow-through at 20:17 UTC

I reran [Pair.obl](../obl-reconciliation-20261220/live/Pair.obl) and [Probe.obl](../obl-reconciliation-20261220/live/Probe.obl) on the pinned evaluator. In the [four-row witness](../obl-reconciliation-20261220/live/pair.json), the first offer is available on all rows. A rival appears on the last two. Selection of the first changes from 1100 across the rows despite identical first-pair inputs. Adding the rival offer, key and price suffices to decide selection on this panel. Those fields still fail to determine the entire successor. The original pair and the selected bit do determine each of the four contributions gated by that bit. A Markov law for one preselected encounter and menu-dependent choice therefore coexist. Store the offered alternatives at the choice occurrence if the subsequent question asks why that participant acted.

The [third research audit](../frontier-closure-20261220/Audit.md) supersedes the earlier ordering. It puts B03a and S1 first under their narrower hypotheses. The active source reported no byte match to the October locator. The clean tail replay was still marked in progress at this check.
