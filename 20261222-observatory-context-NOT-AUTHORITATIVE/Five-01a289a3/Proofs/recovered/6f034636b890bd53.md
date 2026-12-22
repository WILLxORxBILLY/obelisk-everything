# Obelisk across Codex sessions

## What composes

Obelisk's deterministic recovery theorem is the common interface. Fix a record \(R\) and a demanded answer \(A\). Recovery exists on the attained records exactly when \(R(x)=R(y)\) implies \(A(x)=A(y)\). The domain, record and demanded answer are inputs to the theorem. Reusing the criterion across studies does not identify their domains, records or observation laws.

~~~mermaid
flowchart TD
    C["Binary comparison and recursive questions"] --> R["Recovery from equal records"]
    R --> P["Which profiles have representatives?"]
    R --> E["Which plan was executed?"]
    R --> S["Which comparisons occurred together?"]
    R --> M["Which distinctions survive a continuation?"]
    P -->|"Access to supplied names"| N["Presence and probe thresholds"]
    E -->|"Supply trace bits"| J["Persistent join on tagged records"]
    S -->|"Keep common-row links"| T["Joint occurrence"]
    M -->|"Specify allowed controls"| D["Memory and propagation"]
    C -->|"Calibration and probability assumptions"| Q["Quantum response"]
    C -->|"Incidence interpretation and transport assumptions"| G["Geometry and focusing"]
    classDef core fill:#143e56,stroke:#67bed7,color:#fff
    classDef record fill:#244d42,stroke:#69c29d,color:#fff
    classDef conditional fill:#533674,stroke:#bb98e1,color:#fff
    class C,R core
    class P,E,S,M record
    class N,J,T,D,Q,G conditional
~~~

| Interface | Result of the check | Hypothesis or data that must travel with it |
| --- | --- | --- |
| Recursive questions → conservative extensions → visibility | Old answers are preserved when an added name is interpreted by its recipe. A presence test may depend on which names are supplied. The fixed witness's three-probe histogram result has a separate supply and counting model. [Presence](../minimum-recovery/presence/Presence.lean) · [Visibility](../minimum-recovery/visibility/README.md) | The original comparison and the admissible recipe extensions. Histograms require shared supplied objects across probes. |
| Recovery → occurrence → persistent join | Equal extensional answers remain equal after arbitrary static postprocessing. The joint Lean build proves this and shows the join recovers the OR of two supplied trace bits. The join also survives conservative extension of the original edge. [Interface proofs](Interfaces.lean) | The edge is positive. The tagged recovery theorem receives the two execution-plan trace coordinates. Its output has the same information as their Boolean join. |
| Pair views → support | Two collections have the same complete pair tables and distinct three-slot support. This also holds within the stated renaming and two-label coverage restrictions. [Lean](../minimum-recovery/realization/PairViews.lean) | Join readouts from the same original row require a row link. Static support, plan execution and original representability are three different targets. |
| Recovery failure → Cohen traces | A single collision gives agreement and disagreement among pairs with the same record. The Cohen construction then uses independently selectable copies and the specified countable dense requirements. [Cohen proof](../forcing/Cohen.lean) · [Coupled-copy counterexample](../minimum-recovery/falsification/reviews/04.md) | The collision theorem alone does not give a physical source of independent copies. Reusing one hidden preparation can make every repeated reading agree or every reading disagree. |
| Recovery → memory → propagation | A quotient works after right-congruence is established. The common-cut theorem applies with a prescribed context library. In the nondegenerate paired space, equivariant deterministic rules are confined to the span of their supplied inputs. An equivariant response different from zero and both inputs on one positive pair gives a three-cycle. [Memory](../memory-from-composition/Core.lean) · [Cuts](../memory-without-readout/Cuts.lean) · [Propagation](../Otherness-Propagation/README.md) | A context menu, a selected response, and a universal schedule are different premises. A reversible joint record can coexist with loss in a marginal. |
| Orthogonality → entropy → direct observation | Weighted sign orthogonality gives maximal entropy of the specified binary disagreement. A smooth detector can still pass sharp coordinate calibrations and all unmixed ties while violating the Born law. The randomized tie criterion and the calibrated unit-ball argument have their own premises. [Entropy](../minimum-recovery/entropy/README.md) · [Detector counterexample](../minimum-recovery/falsification/README.md) | Sampling weights and the identity of the measured bit enter the entropy deduction. A Born-rule reconstruction requires its own calibration and preparation assumptions. |
| Comparison geometry → physical evolution | Phase-exact incidence and the specified transport models support the restricted geometry. The preserved static readings admit different physical metrics and focusing laws. [Geometry](../minimum-recovery/geometry/README.md) · [Counterexamples](../minimum-recovery/falsification/README.md) | Exact phase, geometric identification and transport covariance carry information. A cycle reconstructed from anonymous records supplies neither elapsed duration nor a physical direction of time. |

## Joint import repair

The individually compiling plan and pair-view packages each supplied their own `Occurrence.opposite` and `Occurrence.first`. The [first joint import](first-import.log) rejected the duplicate declaration. The plan helpers are now `askNegated` and `firstQuery`. The pair-view names and mathematical statements keep their earlier meanings. A joint environment of 37 modules passed against both [the pinned checkout](interfaces.log) and [the current main commit](interfaces-latest.log). [Reproduction script](interfaces.sh)

The script also checks that the copies of `Terms.lean`, `Identity.lean` and `Origin.lean` bundled with the memory study match their counterparts in minimum recovery byte for byte. The [input manifest](interface-inputs.sha256) identifies the 37 sources. Other historical packages may use the same module name for different source. The volume checkers keep their frozen import groups separate for that reason.

## Scope of the session review

The [fresh scan](session-scan.log) is an indexed census of local Codex rollouts through 07:21:05 Chicago time on December 13, 2026. It reads active and archived files, including Zstandard-compressed files. The project-workspace index contains 605 distinct thread IDs. Another 16 threads mention Obelisk from other workspaces and are tracked separately because a mention can be incidental. The scan leaves unrelated records out of the published index.

I cross-checked the desktop's paginated active and archived history against the local files. All 84 visible Obelisk thread IDs have a local record. One is a historical duplicate export with a different header format, so it appears in the [exception list](segment-exceptions.tsv) and [registry gap list](session-gaps.tsv). Its 21 indexed messages matched the canonical thread in the [legacy replay](historical-replay.log). No other project registry ID lacked a standard rollout header in this scan. The index also covers every registry descendant of a project-workspace thread. This audit covers the local host. It cannot establish coverage of deleted or inaccessible sessions.

The [recent index](recent-messages.tsv) locates 100 user and final-answer records after the previous audit cutoff of December 12 at 23:07 Chicago time. There are 61 final records, 56 with distinct text hashes. I traced the recent main answers and principal mathematical interfaces to their sources. Historical coverage comes from the full census, the existing four-volume reviews and their verified records. This is an indexed review with targeted source reading, rather than an individual proof audit of each sentence in the transcripts.

## Verification records

- Native v6 full gate on [pinned source `b52ee004`](native-b52ee004.log) and [remote main `bccd86d3`](native-bccd86d3.log). The latter ran in a detached worktree. The [remote heads](v6-remote-heads.tsv) and [worktree snapshot](v6-worktrees.txt) identify the other visible refs. No branch was advanced.
- [First-volume selected checkers](volume-I.tsv) rebuild the block, general threshold, loop and sensor packages. The earlier broad historical replay is retained in the [first volume's verification ledger](../Obeliskal-Theory/Verification.md).
- [Fourth-volume rebuild](volume-IV.log) for 20 isolated proof groups, including the fresh kernel pass above the pinned external imports. [Pinned source and record checks](prior-provenance.log)
- [Second-volume rebuild](volume-II.log) and [third-volume rebuild](volume-III.log) from copies of the frozen inputs. These two and the fourth volume account for 63 checked groups and 592 module occurrences. Shared dependencies and copies can occur in more than one group.
- [Consolidated replay ledger](verification.tsv) records 78 successful entry points across the workspace and session packages. The first attempt at joint-record memory used a nonexistent shell entry point. Its actual Python checker passed on follow-up. The ledger retains both rows. Finite or numerical checks have the scope of the program that ran.
- [Session-artifact replays](session-artifacts.tsv) cover five separate packages outside the repository. They exercise the available proof and numerical entry points for quantum coexistence, comparison geometry, transport, exchange backreaction and trace selection.
- [Archive integrity](archives.tsv), covering 116 top-level ZIP archives. ZIP integrity checks container members. The replay ledgers record actual compilation and tests.

Some published arguments remain written proofs with exact calculations. Full kernel replay of every historical statement, including independently compiled exploratory branches, is outside this scan. The project's CI export replays are distinct from the local core, root and guard build.
