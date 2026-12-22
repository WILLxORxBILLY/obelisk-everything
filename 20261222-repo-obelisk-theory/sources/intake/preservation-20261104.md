# Preservation intake: 4 November 2026

This is a metadata-only handoff for OB-1, not a source catalog or a theory update. Three main-database views were readable; **none is established as a complete preservation capture**. The two journaled views have equal totals but different paths. Credential containers and research-document contents were not opened.

## What the records establish

Counts below describe visible `entries` rows, including directories and links—not verified payloads. The source paths, kinds, hashes and queries are retained in the [structured inventory](preservation-20261104.json) and [schema/hash evidence](../../.arkenos/runs/20261104-workspace-structure/intake/schema-and-hashes.json).

| Attachment under `/Volumes/Canonicle-Eval-Backup/` | Entries | Files | Directories | Links | Coverage / caveat |
| --- | ---: | ---: | ---: | ---: | --- |
| `Stopped-Isolated-Manifest-1793590917` | 233 | 174 | 59 | 0 | `obelisk-git`: historical repository `.git` only; no source-document payload inspected |
| `Stopped-Continuation-Manifest-1793587585` | 44,500 | 37,125 | 7,121 | 254 | `current-obelisk`: 44,498 entries at/below `.arkenos`, plus repository root and `.DS_Store`; journal present |
| `Stopped-Capture-Manifest-1793583810` | 44,500 | 37,121 | 7,125 | 254 | Same root scope; journal present; 24 logged errors |

The historical repository prefix is `/Users/agent/Library/Mobile Documents/com~apple~CloudDocs/mac-dump-20261101/Documents/obelisk/obelisk-repo`. These are recorded historical paths, not verified current source locations. The 44,500-row snapshots do **not** establish full repository coverage. Their `.arkenos` entries are dominated by `runs` (35,351 continuation / 35,352 capture), `envs` (6,430 each), and `handoffs` (2,358 / 2,357); `obelisk-notes` has 37 entries each. [Path coverage and comparison](../../.arkenos/runs/20261104-workspace-structure/intake/consistency-checks.json).

`GIT-ENTRIES.json` is a 232-row list of five-position tuples: 174 file and 58 directory entries. Its unique paths match the isolated SQLite entries except for the extra `.git` root directory in SQLite. This explains the 232/233 discrepancy without claiming that Git history or objects are usable. No Git commands were run.

## Stopped-state and error limits

All database connections used `/usr/bin/python3`, URI `mode=ro&immutable=1`, and `PRAGMA query_only=ON`. The `sqlite_master` schema and column types were inspected **before** entry-value queries. The `blobs` table exists but its rows were never selected; source hashes, signatures, targets and storage fields were not queried. No recovery, checkpoint, write, restore, unpack or installation was attempted.

`immutable=1` deliberately bypasses recovery. SQLite `quick_check` returns `ok` for each **unrecovered main-database view**, which is not proof of transaction consistency with its journal, capture completeness, payload availability or upstream authenticity. The journal bytes were fingerprinted but not decoded; whether a journal is hot and what recovery would change remain unknown.

Continuation and capture share 44,437 paths; each has **63 paths absent from the other**. No shared path changes recorded kind. Equal totals therefore do not mean identical coverage or successful continuation. The cause of the differences is not established. `ERRORS.jsonl` contains 24 parseable records, all with `[Errno 60]` (the local platform describes this as “Operation timed out”). Only path/category summaries were retained, not raw messages. The log does not establish whether errors were later resolved. [Derived error evidence](../../.arkenos/runs/20261104-workspace-structure/intake/targeted-leads.json).

## Supplied folder coverage

The following are immediate directory-name inventories, not recursive source audits. `.DS_Store` was listed but not opened. Limits were 60 immediate names per supplied child, 40 per selected research directory; none of these listings hit its cap. [Metadata coverage](../../.arkenos/runs/20261104-workspace-structure/intake/metadata-coverage.json).

| Child of `New Folder With Items` | Immediate entries | Status |
| --- | ---: | --- |
| `MERIDIAN` | 3 | `.obsidian`, `11.2.cli-sessions.md`, `POTENTIA.md`; contents unopened, session material potentially private |
| `obelisk-exp` | 6 | Three research directories plus tabled content-properties Markdown, policy text and `.DS_Store`; contents unopened |
| `RESET-AUDIT-EVIDENCE-20261101` | 28 | Operational/audit names only; neither preservation claims nor scripts inspected/executed |
| `Unique-Work-Supplement-20261101-d08b4824` | 5 | `MANIFEST.json`, `RESTORE.md`, `capture.jsonl`, `files/`, `.DS_Store`; no payload traversal, manifest read, restore or unpack |

## Targeted next-source leads

These are **candidate sources inferred from paths**, not findings about their contents. Absolute paths and specific follow-up checks are in the JSON. The [fundamentals map](../../.arkenos/research/obelisk-fundamentals-deep-pass.md) and [method map](../../.arkenos/research/obelisk-method-integration.md) were used to prioritize leads, not to infer what an unopened attachment says.

1. **Formalization:** `New Folder With Items/obelisk-exp/obelisk-formalization-20261011/` has 17 immediate entries including `README.md`, `GAPS.md`, `SECTION2-DRAFT.md`, `LEAN.md`, and `lean/`. A selected one-level listing of `lean/` finds six entries, including `Obelisk.lean`, `Obelisk/`, `lakefile.toml`, `lake-manifest.json`, and `lean-toolchain`. Start with README/GAPS and then selected statements; do not infer proved results or run a build from names. [Names inspected](../../.arkenos/runs/20261104-workspace-structure/intake/note-and-lean-paths.json).
2. **Experiments:** `obelisk-exp/obelisk-experiments-20261012/` has 10 immediate entries including `BRIEF.md`, `PROTOCOL.md`, `LESSONS.md`, `IDEAS.md`, and two topic directories. Read the brief/protocol before making claims about tests or results.
3. **Historical L3 framing:** `obelisk-exp/obelisk-l3-session-prompts-2026-09-23/` has three prompt files: `01-hydration.txt`, `02-collective-campaign.txt`, `03-feedback-collective-execution.txt`. Screen for private human information before reading/indexing; reconcile historical framing with the latest meaning map rather than adopting it as current theory.
4. **Manifest-indexed notes:** historical `.arkenos/obelisk-notes/2026-10-18-why-test-obelisk.md`, `methods.md`, and `IMAGINARY/axiom.md` are promising motivation/method/axiom leads. Only path/kind records were inspected. Availability and recoverable payloads are unverified.
5. **Revision provenance:** isolated `.git` metadata records refs, objects, logs and worktrees. This is a lead for later authorized history inspection, not inspected research content or proof that a usable repository survives.

No research-payload document was opened in this intake. Filename dates are labels, not independently verified creation dates. Operational metadata is not theory, a prompt is not an endorsed definition, and a file path is not evidence of a successful experiment.

## Exclusions and verification

`Original-Meridian-Key-20261101` and `Preservation-Key-20261101-134342-f6eb3b` are excluded sensitive categories named in the task. Their contents were **never opened, copied, hashed, searched or indexed**. No credential values were requested. Secret-like paths in broad derived lists were suppressed; `.obsidian`, session material, archives, blob payloads, source scripts and Git object contents were not ingested. Personal/session leads require a privacy check before any later use.

All inspected artifacts came directly from the named mounted paths. SHA-256 fingerprints identify the observed bytes, not their author or authenticity. The final [verification record](../../.arkenos/runs/20261104-workspace-structure/intake/verification.json) checks source hashes/sizes/mtimes and directory sidecars against the initial observation, count reconciliations, JSON validity, lead support and output exclusion checks. It does not certify unknown payloads or perform a secret-value comparison against unopened credentials.

Only the two requested intake files and the permitted evidence directory were authored. The shared board and source catalog were deliberately left untouched under OB-1's narrower ownership rule. No volume-wide scan was performed.

## Byte fingerprints

These SHA-256 hashes cover all bytes of each inspected manifest or accompanying metadata/journal file. Originals were not copied. Journal contents were hashed only.

| Attachment | File | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| `Stopped-Isolated-Manifest-1793590917` | `GIT-ENTRIES.json` | 72113 | `cd5985a0661958fef95ad84ec691d283f386c72ea93d824f208a0e24ad598f6f` |
| `Stopped-Isolated-Manifest-1793590917` | `MANIFEST.sqlite` | 4558848 | `9582dc98086f9156def582f4433acc9a614046975d1be7dfa6a5af888aea6b21` |
| `Stopped-Continuation-Manifest-1793587585` | `MANIFEST.sqlite` | 34697216 | `b56dd007348edc390e1e7a66b1fc7893dfa52229c24b9f8194363085288aff18` |
| `Stopped-Continuation-Manifest-1793587585` | `MANIFEST.sqlite-journal` | 829520 | `afbb4ee2e3d6f3be940db1c6f60383ec71bbc4ca41276d87a6ca8367a4e00dd7` |
| `Stopped-Capture-Manifest-1793583810` | `ERRORS.jsonl` | 5282 | `3bbe10ed591634b2035406635ce899bc733d6e39dc28d80b268c7d20235a360c` |
| `Stopped-Capture-Manifest-1793583810` | `MANIFEST.sqlite` | 34545664 | `bd3685b6047ddb47e8bc53567eff79758e3a2a3f2128c7cff2d5d6f2aae47848` |
| `Stopped-Capture-Manifest-1793583810` | `MANIFEST.sqlite-journal` | 833624 | `3fb9670b7c4aa13e4a44a187faad8057e6a5dbeef6fb50a4d3294098b4d802fe` |

## Reusable evidence

The [intake evidence directory](../../.arkenos/runs/20261104-workspace-structure/intake/) contains the exact bounded Python procedures and their derived JSON outputs. No copied source payloads or credential material are required to reproduce these metadata findings. Comment on the intake if a path needs a different privacy classification before integration.
