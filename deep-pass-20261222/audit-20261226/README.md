# Third audit: versions 46 to 50 (Dec 26)

Agent-written, 2026-12-26 (UTC). One independent checker read the sections added in versions 46 to 50 against their sources (`BRIEF.md`, same error kinds as the second audit). It found 25 problems: 5 high, 11 medium, 9 low (`F.jsonl`). I re-checked the math ones by script: the trivial-record conjugacy, the reach of every basis, and the degenerate start. The fixes are in write-up version 52, `open-questions/SYMMETRY-PREMISE.md` (last section rewritten), `open-questions/BRIDGE.md` (rewritten), `open-questions/MEASURE-FROM-THE-PROCESS.md`, `STATE.md` and the check scripts.

The main kinds this time:
1. A theorem cited without its premises (A1 rigidity).
2. A class of policies said to force continuation when its members can stop (Echo, Seventh Participant).
3. A Lean limit result described as a history-reading selector (`memorylessReturn`).
4. "Not conjugate for any record" when one record (the trivial one) is conjugate.
5. Claims from one start stated for all starts (bases, uniform starts, the classification's span condition).
6. A decision of Billy's (2026-12-26) taken in another session and not yet recorded here.

## Fourth audit: versions 51 to 55 (Dec 26)

One more independent checker read versions 51 to 55 (`G.jsonl`, 14 findings: 1 high, 4 medium, 9 low). The fixes are in version 57.
- **High:** "two anchors make stops less rare" compared different kinds of law. Within the same kind, stops are rarer with two anchors.
- **Medium:** covariances were called correlations; the one-anchor counts depend on how a selected silent pair is counted; "the usual effect of a priority" was stated beyond what was tested; and the loop theorem needed the hypothesis that the law is a fixed function of the two profiles.
