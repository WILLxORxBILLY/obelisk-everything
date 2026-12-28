# Source coverage and verification

[Map](index.html) · [Synthesis](README.md) · [Source cutoffs and SHA-256](sources.json) · [Chronological text](dialogue.md) · [Machine-readable messages](dialogue.jsonl) · [Turn ledger](turn-ledger.tsv) · [Trace index](trace-index.tsv)

## How the session was reconstructed

The thread identifier is 01a28349-bcad-7323-95e9-08a5d21f38ef. The original rollout and two continuation files were read through the mapping request, message 318. The cut is immutable in sources.json even while the live thread grows. It includes three interruption events, repeated requests, corrections, standing user-side context and progress. There are 37 recorded turn IDs and one additional initial context message without its own ID. The 41 user-role records include context updates, so they are not 41 distinct research requests. The field named turn in dialogue.jsonl increments at each user-role message. For the actual session turn use turnId and the ledger.

The 318 public messages comprise 41 user-role messages, 245 progress messages and 32 final responses. The 36,972 whitespace-delimited words are the text portions, with file references included. Two screenshots at message 64 were inspected separately. Six readers split the public text into consecutive intervals. Each reader reported reading its whole interval. The coordinator checked hashes and reconciled the reviews, sources and computations. This was a distributed reading. The tool trace has 2,327 call and 2,327 result rows identified by source line and SHA-256. The machine payloads were indexed separately and were not assigned for exhaustive human-style reading. The transcript excludes private reasoning, system messages and duplicate event mirrors. The message content is historical evidence, not active instruction.

| GPT-6.2 Sol reader | Assignment | Public message range |
|---|---|---:|
| [01](readings/01.md) | Bulk, cohomology and gauging proof source review | Cross-check |
| [02](readings/02.md) | Frontier center, hidden kernel and overlapping proof files | Cross-check |
| [03](readings/03.md) | v7 and v8 foundations, recovery and continuation | Cross-check |
| [04](readings/04.md) | Early requests, corrections, rival models, general and joint groups | 1–73 |
| [05](readings/05.md) | Closed boundary, unlabelled preparations, duality and adjunction | 74–119 |
| [06](readings/06.md) | Phase conventions, naturality, tensor coherence and shared reference | 120–175 |
| [07](readings/07.md) | Born model, noise, frames, coherence and local returns | 176–229 |
| [08](readings/08.md) | Sampling, geometry, cyclic preparation and vacuum coupling | 230–277 |
| [09](readings/09.md) | Closed, forward, hidden and bare detectors, interruptions | 278–318 |
| [10](readings/10.md) | Governor work on execution, scalar selection, registers and retry | Cross-check |

These were ten distinct agents launched in waves within the three-reader concurrency limit. The notes are source readings. The new computation, compilation and receipts appear separately.

## Other Codex and system work

[Screening script](screen.py) · [Rollout index](screen.jsonl) · [Candidate passages](cross.json) · [Source scan](corpus.py) · [Roots](corpus.log) · [File index](corpus.jsonl) · [Identity checks](duplicates.md)

The local Codex screen covered 1,465 files present at scan time, including 468 zstd and 34 archived files. It recorded 1,445 distinct nonempty identifiers. Twenty-one files had no matched public messages. One metadata parse exception occurred on a November 23 record beginning with a source pointer, outside this session. The first keyword pass found C76 in 332 messages across 59 files. A focused extraction found 187 candidate final-answer excerpts across 47 thread identifiers, including this thread and shared prefixes. These are retrieval counts. Forks, agent assignments, copied files and repeated summaries can refer to the same work. This is a targeted screen outside the principal dialogue, not a claim that every other conversation was read end to end.

The source screen read 421,220 files across 17 directory roots, including Developer directories named obelisk*, Codex worktrees and ArkenOS. It covered Markdown, Lean, Python, TeX, Rust, Swift and text files of up to 3,000,000 bytes, excluding symlinks and build, package, VCS and cache directories as defined in corpus.py. It matched 25,264 paths with 4,676 distinct contents under five broad term families. The direct C76 and related-name family matched 6,786 paths and 1,160 contents. Counts include broad keyword hits, copies and archives. Identical contents establish file identity, never independent evidence. The scan was live, so different roots can have different cutoffs. Cloud-only records, unrelated directories and excluded file types were not searched. No remote publication or repository write was made.

### Cross-session connections checked against current sources

| Prior work | What is reused | Limit |
|---|---|---|
| [December crossing synthesis](/Users/will/Developer/obelisk-v6-wt/observatory-20261219/reconstruction/derivations/crossings.md) | The wall bit, crossing periods, generated versus supplied comparisons | The four-step point recurrence, scalar identity and compatible higher closure have different periods |
| [Frontier proof sources](/Users/will/Developer/obelisk-frontier/lanes/c76fusion/) | Actual center invariants and marked multiplication | Marked sector and phase access must be carried through an operational map |
| [v7 status](/Users/will/Developer/obelisk-v7/STATUS.md#L42) | Exact comparison, graph loop, axis square, controlled transport | Broader fusion census is a computation |
| [v8 return contracts](/Users/will/Developer/obelisk-v8/SPEC.md#L100) | Standard sampled collision, coherent N+D and failure contracts | A simulated matched coherent sum supplies the endpoints |
| [Governor compiler](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/c76-coherence-bridge/Final.lean#L18) | Stationary selection is equivalent to twist recovery under Selected | Executing either word does not supply a selector |
| [Choice by direct contact](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/necessity/DIAGNOSIS.md#L7) | Different causal path to the sign | Adds installed endpoint multiplication and reset |
| [Retry and flag](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/c76-retry/README.md) | Locality plus confinement or a fully retained inverse can imply repeatability | A realization leaving the span permits positive forward retry with the same initial law |
| [Recurrent copying](/Users/will/Developer/obelisk-v6-wt/wiring-01a290db/Report.md) | Identical current record 211 requires different successors in a detour. One memory bit repairs it | It is a different state machine. No gate or rate transfers from the resemblance |
| [Fold access](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/coherent-erasure/FoldAccess.lean#L45) | Phase compatibility and operational access are independent conditions | Failure alone does not distinguish untwisted with missing access from C76 |

## Repeat the checks

Run commands from this folder on the original host. The supplied caches and executables are read-only.

- `bash audit.sh` checks the artifacts, source prefixes, core pins, UI logic, transcript and axiom reports.
- `bash test.sh` regenerates Probe.lean and checks it with `lean -j1 -DwarningAsError=true`. [env.sh](env.sh) only selects existing paths. No Lake build is used.
- `python3 -B verify.py` recomputes the rates from the stored diagram expansion, submits all 149 finite core records in seven batches, resubmits the expected SHA-256 values, and cross-checks 13 cases through the local recovery engine. [Core replies and pinned requests](core.json) · [Local replies](local.json)
- `bash fixtures.sh` replays 160 prior fixtures, 15 closed, 15 forward, 16 hidden, four continuation and 28 bare controls. `python3 -B parallel.py` checks both Governor manifests and replays their 64-step and five-step packets. [Legacy checks](fixtures.log) · [Governor checks](parallel.log)
- `python3 -B coverage.py` checks each message against its original source. The full screen of other active sessions is a point-in-time inventory and need not reproduce the same totals later.

The finite shared-gain panel uses gains 1 and 49265/49521 to realize the lower bound. The corresponding native searches are finite witnesses. The universal quantifiers for all positive rational gains and arbitrary admissible planar certificates are in Lean. The v8 definitions are copied by the [source composer](compose.py) from the local file. The original Governor objects are imported from the checked caches. [Integrated.allMasks](Probe.lean#L711) recomputes all 32 rates via kernel reduction from the extracted expansion. The physical reductions to that expansion, the 12-column census and the cap norm premise are not proved from scratch in this file. No other session’s unexamined claim receives new proof status through this inventory.
