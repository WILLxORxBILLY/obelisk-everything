# Sources, verification and limits

## The six histories

The [manifest](data/manifest.json) fixes the snapshot at 2026-12-18 20:11:38 UTC. J has 66 user entries, O 70, P 41, COPY X 39, B 16 and C 42. These count 274 user entries across 270 runs. The reader preserves 1,774 progress messages and 260 final replies in sequence. A user entry is not necessarily a completed exchange. The extraction uses public message events. It excludes private reasoning, raw tool streams and duplicated context wrappers. The [turn table](Turns.tsv) gives a question, record, test, result and native receipt for each entry. The original message text remains independently searchable.

I checked the captured sequences against the preceding edition and found no change at this cutoff. Six session agents were assigned, followed by three cross-session reviews. Usage interruptions required retries. The J, O and P rereads completed on retry after the integration wave. B, C and X produced supplements but I cannot certify fresh uninterrupted end-to-end reading by those agents. Their earlier readings and the original messages remain in the volume. The integration essays are independent comparisons. The opening argument and additional theorems are my final pass.

## What Obelisk computed

[The compilation](atlas.py) assigns editorial topic memberships and a revision marker to the user entries. Its one action is advancing one entry in the same thread, stopping at its end. At depth zero there are 105 signatures. Replacing each signature by the pair of itself and its successor's signature yields 180, 220, 244, 262, 268, 271, 273 and finally 274 classes. Induction shows that depth $r$ compares exactly the first $r+1$ visible signatures with terminal repetition. The native executable reproduces the stable quotient and transition. For each entry a separate repair calculation tests whether its present signature already separates its final class or whether the supplied refined probe is needed. These probes are derived from the refinement itself. This checks the encoding and the calculation. It cannot establish that every topic assignment is right or that all mathematical results are independent.

## The archive gap

The earlier proof index missed material nested in linked archives. The [recovery register](Recovered.tsv) adds 532 distinct content hashes across the inspected formats. Of these, 120 had identical bytes on disk. The remainder included 88 Markdown manuscripts, 164 Lean files, four TeX sources, 21 PDFs, 87 SVGs, three GLBs and 45 HTML files. The HTML-only entries point to the containing archive. The reader keeps code, papers, media and archive membership distinct, so their counts overlap. Original source documents may have relative links that depend on their original directory layout. The book uses local supporting files and is intended to stay in this workspace.

The material is drawn from the six histories, their linked studies, the inherited repository chapters and recovered sources. The archive scan does not cover every unrelated worktree or every format. The declaration index is a text index. Historical Lean receipts retain their original scope. I did not rebuild all Lean projects or independently reprove every source claim.

## Checks in this edition

[Verification](verify.py) checks the recorded event prefixes, replays the native requests and verifies indexed file hashes. [The schedule and ray check](proofcheck.py) tests both archived schedules, the ten-ray subfamilies and the native repair examples. [The sharing check](sharing.py) constructs four pairs of Pauli families and the full seventeen-class example with binary arithmetic. It verifies incidence, radicals, block counts and strengths for those finite examples. The general bounds are proved in the chapters. [Reader checks](reader.log) test paths and navigation in a simulated DOM. [Equation checks](math.log) test typesetting in editorial chapters. Neither is a proof checker.

[Verification output](verify.log) · [Finite witnesses](numbers.log) · [Sharing examples](sharing.log) · [Return to the synthesis](#book/NewWhole)
