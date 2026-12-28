# Cross-session reconciliation

The [file register](coverage.tsv) records 1,631 local rollout files from both session roots, including 468 compressed files and 34 archived files. Every file was streamed through its end as observed during the scan. Digests are over decoded bytes. This is a rolling snapshot, so an active transcript can have grown since then. Message and event text was searched, including archived and forked work. The immutable read-only database views and session index had no IDs absent from the filenames or metadata. This checks local coverage only. It does not recover deleted material or certify a live database transaction.

[Counts](scan.txt) · [Search logic](readback.py) · [Main-thread message positions and fingerprints](main.tsv) · [Topic hits](hits.json)

There were 6,688 final-answer records before deduplication. The topic screen hit 23 files including false matches. The principal thread spans the [original segment](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T03-21-19-01a2834e-58cd-7ca2-867e-e532748e250a.jsonl) and its [continuation](/Users/will/.codex/sessions/2026/12/20/rollout-2026-12-20T00-11-08-01a2834e-58cd-7ca2-867e-e532748e250a_01a29213-4f45-7760-8471-68ef60729314.jsonl). All 40 distinct final answers are mapped below. A and B refer to those two files and the following number is the original line. The 46 user message records include context and steering. The audit used programmatic reading and selected close reading of transcripts and sources. It did not independently verify every proof in every session.

## Earlier and parallel work

* The record-future thread 01a2820c-20ba, particularly lines 333 and 529, supplies the [original experiment](/Users/will/Developer/obelisk-v7/research/v7/record-future/Public.md). The prior [imperfect-readback study](/Users/will/Developer/obelisk-v7/research/v7/record-future/Imperfect.md) already contains the fixed-noise stabilizer limit.
* Integration thread 01a2826c-253b records the public-channel handoff at 6943–6950 and the shell compilation at 18448. The [import provenance](/Users/will/Developer/obelisk-v7/research/v7/public-record-channels/PROVENANCE.md) points back to this worktree. The imported LP checker and receipt are identical copies, so this is one source of evidence.
* The overview threads 01a266e7-3e80 and 01a281f5-850f connect the public witness to the earlier storage work. Thread 01a29253-4df5 at line 261 likewise distinguishes exponent from leading constant. General uses of signed incidence in LCS and signed prefixes in quaternion experiments were excluded as evidence for this Pauli norm.
* The [registered negative example](/Users/will/Developer/obelisk-v7/OPEN.md) at line 4232 concerns a Walsh family with a different commutation pattern. It does not contradict the doubled cube.

## Claim by claim

| Segment and line | Source | Role in the combined argument |
|---|---|---|
| A188 | [public-record-magic-limit](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Unlimited stabilizer LP, BMS allocation and the comparison with Zamora. Exact basis readback. |
| A738 | [lean-ceiling](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../lean-ceiling/README.md) | The 91% witness strengthens the original 90% encoder. Distinguish the certified threshold from its attained value. |
| A1033 | [obelisk-ceiling-reduction](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Register-size collisions and marked commutator. The move to zero qubits requires allowing basis failures. |
| A1494 | [cocycle](../../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Paired-word signs determine the signed maximum. Clique size alone fails. |
| A1910 | [poly](../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Independent-set counts give a compact encoding. Efficient deterministic verification does not follow. |
| A2416 | [separation](../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Marked graphs allow constant vector value with vanishing operator value. |
| A3311 | [shell](../../../../../../../../../../../../../../../../../../../../../../../../../../shell/README.md) | Weight completion breaks the earlier family. The proposed universal extension is subsequently refuted. |
| A4037 | [complex-pair-shell](../../../../../../../../../../../../../../../../../../../../../../../../../../complex-pair-shell/README.md) | New doubled-cube comparison. Complex normalization is essential. Original vector floor strengthened here. |
| A4120 | [hypercube-rate](../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | The uniform incident product witness alone cannot bound an infimum from below. |
| A4190 | [hypercube-rate](../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | First polynomial optimized lower estimate. Superseded by the sharp exponent. |
| A4256 | [hypercube-rate](../../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Improved polynomial estimate. Superseded by the sharp exponent. |
| A4927 | [sharp](../../../../../../../../../../../../../../../../../../../../../../../../README.md) | Optimized exponent 1/2. Its sufficient finite separation threshold is superseded here. |
| A5828 | [leading](../../../../../../../../../../../../../../../../../../../../../../../README.md) | Uniform incident asymptotic optimality. Product optimum. New off-edge coefficient 12 replaces 20. |
| A6854 | [blocks](../../../../../../../../../../../../../../../../../../../../../../README.md) | Product over small blocks. Linear and polynomial block caps covered. Unrestricted states remain outside. |
| A8185 | [both](../../../../../../../../../../../../../../../../../../../../../README.md) | Full entanglement depth is dense in the relevant sense. Coherent-expansion bounds need extra structure. |
| A9435 | [extremal](../../../../../../../../../../../../../../../../../../../../README.md) | Odd real operator reduction and rotation ceiling. This audit splits the physical operator before binary inversion. |
| A10311 | [returns](../../../../../../../../../../../../../../../../../../../README.md) | Signed return coefficients can be negative. The ceiling was subsequently improved. |
| A11204 | [prefix](../../../../../../../../../../../../../../../../../../README.md) | Leading negative commuting contribution controlled. The positive contribution still needs an upper bound. |
| A11803 | [simultaneous](../../../../../../../../../../../../../../../../../README.md) | Sharp squared value for a restricted class of coherent superpositions. |
| A12427 | [prediction](../../../../../../../../../../../../../../../../README.md) | Global prediction shortcut fails. Two-basis uncertainty persists. |
| A13114 | [mixed](../../../../../../../../../../../../../../../README.md) | Necessary delocalization if there is a fixed advantage. |
| A13795 | [diagonal](../../../../../../../../../../../../../../README.md) | Sparse diagonal concentration and two-copy disagreement. A necessary condition. |
| A14560 | [positive](../../../../../../../../../../../../../README.md) | Bell spectral obstruction at the true prefix. Shorter powers need not meet it. |
| A15373 | [multiplicity](../../../../../../../../../../../../README.md) | Multiplicity and partition cost. Entropy alone leaves an uncontrolled factor. |
| A16022 | [conditioning](../../../../../../../../../../../README.md) | Nearly optimal energy does not supply the actual conditional coherence law. |
| A16823 | [pressure](../../../../../../../../../../README.md) | Positive pressure loss against the dimension baseline. It does not imply the conjectured norm. |
| A17561 | [filters](../../../../../../../../../README.md) | Short-filter barrier. Large powers probe the signed return rate. |
| A17713 | [conditional](../../../../../../../../README.md) | Worst-case input to the transfer restates a norm question. |
| A17811 | [conditional](../../../../../../../../README.md) | Using the actual prefix removes that extra quantifier. |
| A18004 | [conditional](../../../../../../../../README.md) | Counterexample to requiring cancellation at each extension. |
| A18115 | [conditional](../../../../../../../../README.md) | Full-block gain separates into products. A local cancellation proof would need more data. |
| B606 | [conditional](../../../../../../../../README.md) | Signed block comparison and the restriction on absolute-value estimates. |
| B1434 | [alignment](../../../../../../../README.md) | Retained endpoints and alignment. Re-pairing changes the signed sum to a squared coefficient norm. |
| B2023 | [pairing](../../../../../../README.md) | Conditional mean sign and per-letter decay have different crossover scales. |
| B2074 | [pairing](../../../../../../README.md) | Clarification of the scales. Additive estimates give no relative control near zero. |
| B2923 | [residual](../../../../../README.md) | Isolated swaps and signed pruning. Quadratic budget retained for the four-face proof. |
| B3251 | [character](../../../../README.md) | A dense histogram captures the rate at diverging multiplier. Fixed multiplier remains inadequate for that maximum. |
| B3605 | [shuffle](../../../README.md) | One prescribed middle layer also captures the rate. Its trace is unnormalized. |
| B4188 | [recheck](../../README.md) | Joint four-face bound and exact relaxed flat objective. The 1.60576 uniform endpoint survives. |
| B4590 | [rigidity](../README.md) | Uniform flat gap and entropy ceiling at low signed norm. The hypotheses differ from those of the Gram bound. |
