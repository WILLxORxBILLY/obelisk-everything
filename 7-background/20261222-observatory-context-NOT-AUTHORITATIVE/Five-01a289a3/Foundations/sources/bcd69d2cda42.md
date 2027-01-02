# Which encounter actually happened?

December 17 local cross-session review. This thread should study how an encounter can leave its own identifiable trace when the participants have no external recorder. The larger foundational question asks which possible comparisons actually occur and what makes that occurrence physically distinguishable.

## Evidence and scope

[Screen](SessionScreen.tsv) · [Scanner](session_screen.py) · [Verification](port.log) · [Figure](Compass.png)

672 local rollout segments including 331 compressed and 30 archived. Eight file IDs differ from their header IDs and one segment lacks a usable header. All 175 unique IDs in the local session_index.jsonl and all 649 IDs in thread_turns matched file names. I checked the exceptional embedded segment through the history database. The scan counted 3,938 final-answer records and 3,262 distinct texts after whitespace normalization, including unrelated work. A working directory or broad keyword hit is only a retrieval lead. Forks inherit messages. The scanner counts role messages with final_answer phase and user records, not every tool output or unfinished thought. The reading was targeted. Remote, deleted and unrecorded work is outside scope. I checked the v6 and v7 worktree lists and selected live sources. This is not a rebuild of all projects.

## Where the results meet

* [Primitive](../otherness/OTHERNESS.md) and [realization](../origin-survival/Identity.md). A symmetric irreflexive comparison and a positive pair supply neither an update nor an identification of possible with realized comparisons. Preserving the identity of all potential comparison profiles is a consequential additional demand.
* [Outside witness](../invariant-crosscheck/README.md) and [substitution](../witness-encounter/substitution/README.md). A distinguishing probe can exist mathematically even when its use is unavailable. A missing question has no Boolean answer supplied by its absence.
* [Pentagon](../anonymous-continuation/single-distinction/README.md) and [renewal](../admissible-operations/Renewal.md). One-step exclusion is stronger than counting each charge once. Supplying it can force exchange. An arrangement can store instructions under an action rule. Neither derives permission or selection from the original comparison alone.
* [Operational boundaries](../location-completion/operational.md) and [anonymous continuation](../anonymous-continuation/README.md). The roles in an equation, the ability to act at them and the ability to locate them are distinct.
* [Ancestry](../participation-trace/futures/README.md) and [reconstruction](../participation-trace/reconstruction/Reconstruction.lean). Under the specified graph law, the response table for possible interventions can recover shared participants. This table contains no marker of which intervention occurred. Mark-blind dynamics can forget ancestry while retaining all answers about possible continuations.
* [Fork](Fork.md) distinguishes possible histories from hidden determinism. It explicitly retains the newest bit. [Aperture](Aperture.md) requires prior recovery and a directed stream transfer. Those constructions establish possibility. They cannot explain why a physical encounter supplies its own receipt.
* [Quantum and geometry corrections](../../obelisk-v7/STATUS.md), [seven-mode entropy](../../obelisk-v7/research/v7/seven-mode-proof/README.md) and [joint memory review](../session-review-2026-12-16/Review.md). Keep their operator, dimension, symmetry and recovery assumptions. Neither a classical one-bit result nor a finite-mode entropy proof establishes the asymptotic quantum law or the gravitational dynamics.

## The Anonymous Bridge Theorem

[Port.lean](Port.lean) imports the earlier Fork proof. Preserve the two group identities. The six binary comparisons on four charges are equivalent to the three path bits p=AB, q=CD, b=BC, since all other answers are path XORs. Forget independently which member of each pair met. Swapping the left pair toggles b by p and swapping the right pair toggles b by q. The orbit calculation proves exact equivalence with retaining p,q and retaining b only if every unmarked pair is internally equal.

By Obelisk.recovery_iff_constant_on_fibres on that record targeting the named bridge, both endpoint identities suffice for uniform recovery. With neither identity, 8 named possibilities give 5 anonymous records. When either old pair is positive the two bridge extensions coincide anonymously. Exactly one extra bit is needed on each such fibre by Port.minimum and Port.enough. A distinguished surviving contact edge would already give the missing reference. The model deliberately erases that edge's special status.

## The Missing Contact Theorem

[Contact.lean](Contact.lean) directly imports Reconstruction.turn. In its Strong namespace let Q be the five-vertex complete graph minus BC. Toggle the recipient's links to the other neighbors of A. The two possible predecessors are Q with the A→B toggle undone and Q with the A→D toggle undone. They have 8 and 6 edges respectively. Both moves change the graph. Both return exactly Q, even with all five names. A has four neighbors in each predecessor. Its three neighbors besides the recipient trigger no birth in the [companion rule](../participation-trace/reconstruction/rule.py). Lean verifies the fixed-carrier turn and actor adjacency. The no-birth check is by inspection. Strong.common and Strong.initial give the same seven-edge preparation for both. Applying A→D then A→B gives 7 → 8 → 9 edges. A→B then A→D gives 7 → 6 → 9. All four moves have a universal actor. The toggles commute on these states. The two histories share the participants, multiset of moves, duration in steps and endpoint graph. Their intermediate graphs differ even up to renaming. If commuting orders are identified physically, this becomes a test of that identification, not a proof that a clock existed.

Directly by Obelisk.recovery_iff_constant_on_fibres, Strong.repair proves that for any function of the final table, recovering the prior edge count with a supplement succeeds iff the supplement separates the two cases. Thus a bit is necessary and sufficient on this pair. This includes a complete counterfactual response table if computed from the final graph alone. On larger history families it gives a lower bound only.

## Next test

Freeze the actual preparation, allowed contacts and observations. For each attainable final record collect the predecessor classes of admitted encounters. Test three targets separately, namely the old anonymous graph, the actual ordered contact up to symmetry and the future response profile. The present example already controls preparation and encounter count. Next test the same question after quotienting by commuting moves. Then require any repair to be generated by the same local encounter and available to a third charge. An externally supplied log or a rule deleting one predecessor changes the assumptions. Even success gives a recoverable encounter. A persistent time direction additionally needs an argument preventing recurrence or symmetric reversal.

Use ./check-port.sh in this folder. It reads the adjacent Reconstruction source and v7 Recovery, and writes only local build products. Lean 4.36.0, one job, warnings as errors. The figure uses Pillow with macOS Arial.
