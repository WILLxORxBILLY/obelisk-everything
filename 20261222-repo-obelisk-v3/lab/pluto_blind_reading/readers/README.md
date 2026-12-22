# Frozen blind Pluto readers, v1

**Run at the repository root in a fresh project Python interpreter.** `OUT` must not exist. Verify the externally announced SHA-256 of `SHA256SUMS` first. Predictions require only the unlabeled JSONL and the frozen local dependencies; no network, training, random seed, historical passage loader, or key is used.

```sh
D=lab/pluto_blind_reading/readers
shasum -a 256 "$D/SHA256SUMS"
shasum -a 256 -c "$D/SHA256SUMS"
.venv/bin/python -m lab.pluto_blind_reading.readers.run --packet "$PACKET" --out "$OUT"
# Safe fixture-only verification:
.venv/bin/python -m unittest -v lab.pluto_blind_reading.readers.test_readers
```

Input is UTF-8, one object per line, exactly `id,group,order,text,context`; nonempty string ID/group/text, string context, integer order. Unique IDs, contiguous groups, strictly increasing order *within* group; numeric gaps are allowed and never rescaled. Malformed input aborts without publishing a partial directory. The canonical names for scorer keyword/text/state are `keyword.jsonl`, `context.jsonl`, `lag.jsonl`. Each has exactly `id,role,speaker,span,confidence`; `span` is the verbatim target (trimmed by the text readers). `audit.jsonl` records rule, pre-write lexical address, predicted native quadratures, matched neutral role, changed-role flag and actual postdecision operation. `summary.json` reports input hash, release hash, runtime, actual changed IDs, role changes vs neutral, confidence-only changes and writes. Rank confidence is heuristic, not calibrated probability.

**Three arms.** Keyword affirms if Pluto + ordinal nine + planet occur anywhere in target, otherwise other. It ignores context/tense/negation. The deterministic English reader gates the full proposition, allows limited preceding-context coreference or short answers, tests question, attribution, history, qualification and present polarity, and leaves an unresolved full-reference fragment unclear. Limited names, syntax, ellipses and multi-clause scope can fail; some implicit denials and paraphrases will be missed. If context contains the exact target, only the preceding portion is used; otherwise only its last sentence is consulted. Explicit context may include surrounding language supplied with that row, not future rows. No model learns from correctness, confidence, or labels.

**Only difference in lag arm.** The same `contextual()` function receives prior native phase readings instead of zeros. A routed, tenseless full-A fragment may be resolved to affirm or past if its positive signed native prediction is ≥0.10 and exceeds the other by ≥0.04 (clipped at 1). This is a stipulated discourse-continuity hypothesis, not a measurement of the source's stance. No vote table, previous text, role counter, ID, article name or gold enters the tie-break. Attribution, negation, incomplete references and explicit tense are not overwritten. A prior-based resolution can introduce a false endorsement; report zero differences or harm as observed. A context-only role is the exact neutral-readout control; it is not a no-evolution replay.

**Shared native law for replay.** Import `NativeStream` from `lab.pluto_blind_reading.readers.native`. For every row call `begin(reset=first_in_group)`, optionally `readings(target_text)`, then `observe(id,target_text,role)` **once**. Read `.system` for postdecision measurements. `role=None` means omit (including disagreement); `other`/`unclear` also do not write. The adapter uses historical `simulate.make_system(fit,0.)` with the eight checked cells from `load_frozen_placement`, `prepare`, `evolve`, `condition`, and `placement.transform` on the target, not context. First row uses fresh circular prior, later rows one endogenous tick before reading; no calendar intervals. Reads use the active footprint sum with the same normalized lexical weights as the writer. Outputs are the engine's signed `y_pred` at phase 0, π/2, π, not truth scores. The current role is predicted **before** observing that role, and only the lag arm's own role is written. Watches for actual state effects must compare measured outputs, not merely operation counts.

| Role | Applied phase or operation |
|---|---|
| affirm / qualified | 0 (historical assertion / qualified assertion) |
| past | π/2 (historical report) |
| quote | 3π/4 (quotation) |
| question | π/3 (attributed question) |
| deny | π; **new benchmark antipode**, not a historical Pluto rule |
| other / unclear / omitted | no write |

Only lexical routes that pass historical gates can write. The inherited unit target, variance, exterior activity gate, cutoff, α=0 apex, mixed-cell prior and native dynamics are unchanged. Unlike historical Pluto, admission here uses the supplied role stream instead of a historical event/repetition ledger, there is no semantic deduplication, no calendar gap segmentation or observed edit clock, no extra α branch, and no claim about past belief or physical magnitudes. The scorer/replay and held-out inputs are outside this release. Tests are invented behavioral checks only, not evidence of held-out accuracy.

`SHA256SUMS` pins reader sources, this provenance, protocol, invented fixture, frozen fit/manifest and project-local Python imports observed on the fixture run. It does not pin the OS, interpreter or numeric binaries. The CLI uses the project environment, records Python/NumPy/SciPy and loaded thread pools; use the same environment for bitwise comparison. `make_manifest.py` can independently list the entries; do not regenerate the lock to bypass a mismatch. Fixture run evidence resides in `.arkenos/runs/pluto-blind-reading/readers/`.
