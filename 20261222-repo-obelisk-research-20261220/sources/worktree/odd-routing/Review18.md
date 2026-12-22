# What one field can learn from the other

The most useful question for this thread is whether two encounters can establish a common assignment of the two fields, use it for one comparison, and return all borrowed resources. I would drop the requirement that persistent history alone list every possible next interaction. It excludes every reusable machine we were comparing.

[Lean study](Probe.lean) · [Kernel receipt](probe.log) · [Replay](probe.sh) · [Previous question](DerivedContinuation.md)

## The experiment

Fix the first mixed result and the initial persistent state. Start with two different active labels, one in each field. A strict handoff keeps one participant and replaces the other with their mixed result. Grant either choice at each step. This gives all nonempty, nonrepeating sequences with the fixed first result. Words here are chronological. Lean stores them in reverse.

Take two such histories from the **same ordered preparation**, ending with the same available results. Write their current live pairs as (L,R) and (L′,R′). Compare

    F(L,R′) = F(L′,R).

Use the original mixed table F, including F(a,a) = a on active labels. When the pairs agree the two crossed answers equal the common result. When they are reversed the crossed answers are the two different live labels. The comparison asks the same question as making the same side hand off in both runs and asking whether the two replies agree. Either side works. Simultaneously exchanging the sides of both runs preserves the answer.

**Theorem.** For each fixed first label and preparation of a reusable v7 machine, the two persistent endpoints suffice to answer this question on all matched pairs of histories through five results if and only if the machine has the marked regular action of Q₈ × C₂. The decoder gets neither the common available labels nor the initial ordering nor a clock. Matching is a promise about the pair of inputs. The common order can vary from one experiment to the next. See [relative and pairedIff](Probe.lean#L495), [crossLaw and crossIff](Probe.lean#L597).

The two runs need not have equal lengths. With equal lengths only, the test would always give agreement. The theorem is about recovering an answer defined on matched trials. It does not supply simultaneous access to two live pairs or a physical copying procedure.

### A concrete difference

In the asymmetric v7 control, prepare (B,C) and persistent state (0,0). The following two histories reach exactly the same persistent state.

| Results | Current pair | Available next | Replace left | Replace right |
|---|---|---|---|---|
| ACB | (C,A) | A or C | C | A |
| ABAB | (A,C) | A or C | A | C |

Compare ACB with itself and then with ABAB. The two endpoint records supplied to the decoder agree across these trials. The crossed answers are B and B for the first trial, C and A for the second. See [examplePair](Probe.lean#L270) and [fieldPair](Probe.lean#L372). Repeating a handoff on the same side restores the two visible labels. This makes no claim that further persistent writes have been undone.

### Why it works

1. For any current result there are two ordered arrangements of the complementary labels. Each strict handoff flips the ordering in a cyclic listing of the three labels. This is proved for the actual updates in [moveLaw and liveLaw](Probe.lean#L311). Reversing the listing flips both descriptions and preserves agreement. On matched trials agreement is exactly equality of the two word parities.
2. The regular machine already reads word parity for all words. Conversely, in a nonregular reusable machine some singleton i has the same action as the other two letters in one order, say k then j. Prepend a common legal prefix ending at j. It takes at most two results. After the two alternatives append k to both. This is legal, preserves equality of endpoints and gives both histories the same last result. Their parities differ. See [withMenuIff](Probe.lean#L210). Comparing one history with itself and then with the other forces a failure of the paired test.
3. For the single-run question with the current available labels and a fixed initial ordering given, five is a sharp uniform horizon. A nonregular control starting at B succeeds through four. See [sideIff and sideSharp](Probe.lean#L363). I have not used this sharpness claim for the paired test with endpoint inputs alone.
4. [pairRepair](Probe.lean#L550) gives the exact extra information for a nonregular machine on these trials. One bit giving the XOR of the two result-count parities suffices, and every repair must separate a colliding pair of trials. This is the cost per comparison. [repair](Probe.lean#L393) uses the parity of mixed writes into the persistent record for the single-run task. A mixed write in that sense has nonzero visible values at both ends. Its parity equals word parity XOR the initial and final activity flags, by [telescope](../../obelisk-v7/core/ObeliskV6/Bridges/ContactRoutes.lean#L197).
5. Allow the second run's initial assignment to flip independently. Even two one-letter histories now have fixed endpoints and opposite possible comparison answers. [independent](Probe.lean#L611) proves an exact binary repair on that family. A common alignment matters even though an absolute orientation drops out.

All recovery, collision and minimum-repair claims use [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L8). The extra bit results concern the number of possible supplementary answers. They give no free physical memory.

## Correction to the earlier direction

The earlier implication that recovering the full menu through four results forces regularity is valid. Its premise is impossible in this class. In the regular case ABCA and ACAB have identical endpoints at every preparation. The first allows B or C and the second A or C. [impossible](Probe.lean#L49) includes the exclusion of the nonregular cases. In the regular case the endpoint suffices through three results. A two-valued supplement is necessary and sufficient through four. From five onward three values are necessary and sufficient for a single readout. ABABA, ACBCB and ABCBC already end at a common endpoint with three different last labels. See [throughThree, oneBit and threeAnswers](Probe.lean#L90).

[backwards](Probe.lean#L149) applies beyond the group models. Suppose each fixed result gives an injective update on legal predecessors and all nonempty prefixes admit an exact next-menu decoder. An equal record identifies the same last result, so cancel it and repeat. This separates every pair of distinct equal-length histories. Counting the two available choices after the fixed first label gives at least 2^(n−1) states at length n. This counting step is a written corollary. The argument permits a finite system following one prescribed orbit, or a system that overwrites the last label irreversibly. It rules out finite reversible storage under unrestricted branching with that decoder.

## What changed across sessions

* [Formation](../../obelisk-v7/research/v7/topological-twist/Formation.md) derives cancellation from composition, visible XOR, repeat and triangle comparisons on a supplied 16-state carrier. [rawIff](Probe.lean#L525) takes those hypotheses and the two other order comparisons directly, with no assumed inverse. The [parallel synthesis](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) also reported a 48-versus-96 computational separation for the ordered pairs. This study proves the matched comparison criterion independently of the enumeration. The exact all-length state counts remain separate.
* [Transferred memory](../frontier-compositional/research/first-return/probes/free/feedback/compose/crosscheck/registration/internal/decision/anonymity/coupling/locality/memory/Results.md) shows how to move a live distinction while its original carrier returns. Its positive-only product is zero on the diagonal. Its supplied encoding and seven writes cannot be imported unchanged into this crossed test.
* [Actor return](../witness-encounter/boundary/actor/README.md) independently derives a cancellation bound under a different start convention. It also separates restoring the active participants from restoring every profile. [Shared participation](../origin-survival/synthesis/Shared.md) shows exactly where aligned probes provide more information than anonymous access.
* [Continuation after erasure](../continuation-readout/sharing/README.md) separates agreement of possible futures from equality of responses. [Contact roles](../participation-trace/exhaustion/README.md) identifies what a current role must retain to answer partner questions. Neither gives persistent history all the information in the live configuration.

The next test should generate two comparable live pairs from a single encounter using only the two fields, arrange the cross-comparison, and restore the loans. The key control is a relative swap of just one pair. If it is still available with all allowed records fixed, the comparison needs an extra distinction. The group criterion is conditional on the experiment. Two fields alone have yet to compel access to it or preservation of its answer.

## Coverage and checks

I screened the local 24 hours ending December 18, 2026 at 01:16:54 CST. I checked the thread index, raw sessions, compressed logs, archived sessions, separate continuation files and projected message history. Of 700 rollout files in the initial inventory, 330 were compressed and 30 were archived. All indexed IDs were present. There were 64 files with timed activity, two with only a settings event. Raw and projected history agreed on the 62 records with messages, including this one and 27 delegated runs. Inherited messages can repeat across forks. The screen included all projects. I followed the relevant proofs and witnesses and checked later replies during the review. This was selective proof verification.

The earlier participation replay matched its receipt. Run **sh probe.sh** here for the new proofs. Lean 4.36.0 checked them with one job, warnings as errors and the read-only v7 cache. This is a local side study outside the v7 registry. No Lake build was run.
