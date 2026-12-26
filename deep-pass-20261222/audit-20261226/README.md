# Third audit: versions 46 to 50 (Dec 26)

Agent-written, 2026-12-26 (UTC). One independent checker read the sections added in versions 46 to 50 against their sources (`BRIEF.md`, same error kinds as the second audit). It found 25 problems: 5 high, 11 medium, 9 low (`F.jsonl`). I re-checked the math ones by script: the trivial-record conjugacy, the reach of every basis, and the degenerate start. The fixes are in write-up version 52, `open-questions/SYMMETRY-PREMISE.md` (last section rewritten), `open-questions/BRIDGE.md` (rewritten), `open-questions/MEASURE-FROM-THE-PROCESS.md`, `STATE.md` and the check scripts.

The main kinds this time:
1. A theorem cited without its premises (A1 rigidity).
2. A class of policies said to force continuation when its members can stop (Echo, Seventh Participant).
3. A Lean limit result described as a history-reading selector (`memorylessReturn`).
4. "Not conjugate for any record" when one record (the trivial one) is conjugate.
5. Claims from one start stated for all starts (bases, uniform starts, the classification's span condition).
6. A decision of Billy's (2026-12-26) taken in another session and not yet recorded here.
