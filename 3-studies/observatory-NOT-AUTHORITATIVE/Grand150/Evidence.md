# Verification and coverage · 20 December 2026

**The assignment count is complete. Verbatim reading is incomplete.** The local book contains seven chapters and 163 reader reports. [Ledger](Ledger.md) links each report. Use the chapter menu to search titles and notes, then open the original thread, extracted text, closing additions or executable case. Search covers the edition text. Raw source files are separate. Keep this directory with its neighboring studies and private to the workspace.

## What was read

* **Codex.** The [fixed roster](../ActiveObservatory/scope.json) has 150 distinct histories, 149 unarchived at roster selection plus one archived carryover. The 169 segments include 88 compressed and 81 plain files. Thirty-six forks include three nested forks. Four entries have inherited public material alone. Reusing a prefix preserves its place in each history and does not make it independent evidence.
* [Start](start.json) at 20:26:35.804 UTC captured 24,108 local public positions and 3,613 inherited appearances. [Review refresh](pre.json) at 21:09:27.118 added 42. [Integration close](close.json) at 21:14:41.352 reached 24,152 local and 3,613 inherited, or 27,765 appearances. Only [1](close-1), [2](close-2) and [3](close-3) grew, by 18, 12 and 14 respectively. Each closing file is cumulative from the start. Do not add the review refresh twice.
* Positions are exported user, assistant and progress messages, including corrections where present. Internal reasoning, tool streams, unexpanded attachments and absent historical content are outside that count. The extraction masked 2,197 Codex appearances including restricted material and sensitive strings. Sessions 18, 21, 22, 67, 133 and 136 received metadata-only treatment. No substantive claims are drawn from the withheld bodies. Blank, unavailable and negative evidence have distinct meanings.
* **Letta.** The search covered 3,400 local transcript files. The broad match found 428 candidates including administrative and unrelated hits. Nine conversations under the identified Obelisk agent received readers, L279 through L287, totaling 2,572 positions. [Search record](letta.json) · [Selection script](letta.py). The other candidates were screened for selection. This does not establish complete Letta coverage across all agents.
* **Hermes.** Four local histories supplied 197, 235, 138 and 166 positions to readers. The final pass added the [H1 retry](close-H1) and [H2 result](close-H2), bringing the total to 738. [Message index](hermes.json). Repeated bodies point to the first occurrence. Blank tool-only messages are excluded. Some attachments, summaries and process reports have placeholders. H2, H3 and H4 have substantive concluding reports. No database end markers were present. H1's retry had no subsequent public answer at capture.
* **Delegation.** One SOL 6.2 medium reader was assigned per history, followed by three integration readers covering algebra, machinery and science, then the final editorial and executable pass. [Reading instructions](TASK) · [Integration instructions](WEAVE). H1's written note consolidates the reader's returned account. Some long histories received abbreviated chronological screening and selected full passages, including portions of 5–13, 17, 19, 28, 29, 40, L287 and H3. The reviewers also differed in how much note text they read in full. The closing additions belong to the later passes. Neither extraction nor a passed timeline substitutes for reading or proof review.

## What was executed

The pinned [runtime wrapper](../house-29203/network/sovereign/kernel.py) checks the binary digest before each execution. No change to that executable, grammar or native rules was made. [Local replay](audit.json) compared 449 sources with saved receipts, all matching. [Late Hermes replay](bond.json) adds four distinct external programs.

|Family|Programs|Judgments|Meaning|
|---|---:|---:|---|
|[Timelines](timeline.json)|163|1,304|Recorded order and observable partitions|
|[Reader illustrations](casechecks.json)|99|228|Finite examples on stated rows|
|[Prior and loss tests](return.json)|62|3,593|1,980 inherited and 1,613 added|
|[Compiled states](compiled.json)|62|673|Computed outputs agree on admitted inputs|
|[Release groups](groups.json)|62|377|Ordered partition comparisons|
|[Encounter](Encounter.obl)|1|11|Permission, invocation and reply|
|[Dual bond](bond.json)|4|40|Signed products, sectors, contrasts and updates|
|Total|453|6,226|Includes expected refutations|

The [timeline compiler](trace.py) builds 31,075 positions including inherited appearances. Each final position repeats itself for this calculation. Thirty-five histories contain equal exported text with differing next text. This concerns recorded successors under that convention. The compiler uses opaque position-specific identities for masked bodies, resolves Hermes repeat pointers and computes a stable partition for future role and availability sequences. It cannot infer intent, causality or the next choice of an investigator.

A native judgment confirms the encoded statement on its cases. It does not authenticate the history, select the physically admissible cases or prove an unbounded theorem. The mathematical chapters identify written arguments and earlier formal runs. This pass did not rebuild every Lean project, repeat every empirical study or independently assess literature priority.

## Reproduce locally

From this directory with the original neighboring projects present, run the commands below. They regenerate derived files in this study. The first command compares against the saved receipts before regeneration. The source capture is frozen separately so this replay does not require polling live sessions.

    python3 -B audit.py
    REPLAY=1 python3 -B bond.py
    python3 -B trace.py close
    python3 -B verify.py
    python3 -B return.py
    python3 -B compile.py
    python3 -B groups.py
    python3 -B audit.py
    python3 -B build.py close
    node test.cjs

The [earlier edition](../Pass62/index.html), [prior Observatory](../ActiveObservatory/Grand.md), [founding mandate](../house-29203/Grand-Plan.md) and [translation register](../obl-reconciliation-20261220/Residuals.tsv) remain separately inspectable. Study numbers in the 62-bank experiment use the earlier numbering. The chapter links resolve the crosswalk.
