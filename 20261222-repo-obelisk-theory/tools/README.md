# Dependency-free research tools

Current navigation and direction/readiness state: [CURRENT](../CURRENT.md), [operating state](../research/operating-state.json) and [session runbook](../research/operations.md). `python3 tools/operating_state.py render` regenerates CURRENT; `python3 tools/operating_state.py check` checks drift. The stock research check also validates this state. These controls check structural consistency, not semantic fidelity or production readiness.

Use the system Python; no installation, package rebuild, network or Git checkout is needed:

```sh
/usr/bin/python3 tools/research.py --help
/usr/bin/python3 tools/research.py list
/usr/bin/python3 tools/research.py check
/usr/bin/python3 tools/research.py run geometry-correspondence
/usr/bin/python3 tools/research.py run project-composition
/usr/bin/python3 tools/research.py run --all
/usr/bin/python3 -B -m unittest discover -s tests -v
```

[Fixture code](fixtures.py) is reusable and has no output side effects on import. Only the two curated IDs are executable; paths, dynamic imports and arbitrary commands are not accepted. Study contracts live under [studies](../studies/). Results are mathematical/instrument fixtures, not empirical validation or universal proofs.

`list` separates `instrument_fixtures` from `scientific_investigations` read from the parent's registry, including investigation status and question. It reports an unavailable registry explicitly without blocking runnable fixtures. Passing a fixture never closes or validates an investigation.

Each accepted invocation writes a unique `.arkenos/runs/research-*` directory, using exclusive creation: `config.json` (specs, seed=null, Python/platform and source SHA-256), `expected.json` before execution, streaming `events.jsonl`, `results.json`, `metrics.json`, optional `tests.log`, and a content-hash `manifest.json`. Successful or failed records are sealed read-only; no old run is modified. Identical successful study configurations reuse hash-verified recorded results and record `reused_from`; list/check always rerun. Source hashes cover Python/JSON/Markdown in tools/tests/studies. Timestamps/run IDs are attribution, not random seeds. Invalid arguments or unsafe preflight paths exit 2 before creating a record; execution/check failure exits 1 and records failure. Help exits 0 without a record. Study runs are tiny exact finite computations, no background infrastructure needed. Check subprocess timeout is 60 seconds; interruption is recorded as failure.

[Repository verification](verify_repository.py) checks root README, theory/research READMEs, catalog/registry schema version 1, source references, investigation spec paths (prose or JSON), linked instrument specs and required local file snapshot hashes. Investigation prose and its optional runnable instrument are distinct artifacts. Required sources must be workspace snapshots; optional absolute external roots produce warnings without inspection. Explicit authored `.arkenos/` links receive literal, workspace-local existence checks using no-follow directory descriptors: no content reading or enumeration, missing targets fail, symlinks and post-archive traversal fail. Other managed targets and workspace escapes remain refused, including mixed-case names. Canonical scan roots: README.md, theory, research, sources, studies, tools, tests and optional formal/models/papers; managed trees, dependency trees and bytecode caches are never scanned. `research/run-reports/` is run *output*, not canonical content, so it is not descended into — but its tracked files are still verified, and if version control cannot report what is tracked the scanner keeps scanning rather than risk hiding committed content.

Run as a script it verifies and exits 1 on any repository error, printing a per-file count of each error class; `--json` emits the full report. It previously had no `__main__` block, so the documented invocation exited 0 without verifying. Tests invoke it as a script so this cannot silently recur.

Local Markdown inline/image/reference-definition file links are checked after URL decoding (external URLs and fragments exempt; file URLs refused); fenced/inline code is ignored. This is a bounded dependency-free Markdown checker, not a full CommonMark parser: no heading-anchor validation, HTML links, or remote link checking. Credential-like files and private-key markers in canonical content fail conservatively, without printing matched content or credential filenames. Files over 8 MiB fail closed instead of being skipped. This is a safeguard, not a comprehensive secret audit. Source content is never copied into records. Only curated code/spec hashes and generated diagnostics are recorded.

Historical-link exception: every retained file under the exact catalog-declared `sources/primary/**` and `research/arkenos-reviews/**` corpora requires a matching SHA-256. Their original Markdown local links are historical and need not resolve in this layout. Relative targets are checked for safety without following them or reading managed archive content; workspace escapes, symlinks, unsafe managed paths and file URLs remain refused. New, unlisted or changed files fail rather than inheriting a blanket directory pass. This implements the [preservation policy](../sources/README.md); it does not validate historical claims.

The [unavailable-target ledger](../sources/README.md) handles exact Kant copies and individually declared dated historical/intake files outside those corpora. `unavailable_target_sources` in the catalog lists exact files, never directory-wide exemptions. Each record binds the source SHA-256, every full verbatim target including anchors, and its occurrence count. Missing, changed, newly unavailable or restored targets fail; unrelated broken and unsafe links are not suppressed. On 2026-11-08 the stock verifier reports 0 errors in 426 canonical files, 65 source entries and 1,764 local-link occurrences, while retaining 389 recorded unavailable occurrences and 602 historical-link occurrences. These are availability limits, not resolved evidence, semantic validation or external-source recovery. Other authored documents receive ordinary link checking.

The standalone unit suite uses synthetic repositories in temporary directories; it tests both successful and deliberately failing integration, invalid paths, archive-reference boundaries, record sealing and reuse. Canonical documents/catalogs are now present; future integrity or link changes can still fail verification. No installs or external writes are performed.
