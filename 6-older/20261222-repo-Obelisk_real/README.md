# Obelisk_real — private raw record

**Private. Do not make this repository or its release assets public.** This is the raw source-preservation counterpart to [Obelisk's public edition](https://github.com/WILLxORxBILLY/obelisk-public), not another edited theory.

Will's request is literal: every recoverable original statement, correction, question, drawing, supplied artifact and development record about Obelisk—not merely the approved or polished subset. This first recovery is substantial but **does not establish lifetime completeness**. Read [coverage and missing sources](COVERAGE.md) before interpreting counts.

**Delivery verified:** all 18 private release packs were downloaded into a fresh GitHub clone and the entire restored catalog passed hash verification: **176,178 records, 111,509 unique objects**. [Actual execution and receipt](verification/README.md). This closes payload delivery/restoration, not lifetime source discovery.

## What is here

- `catalog/*.jsonl`: source locators, content hashes, sizes, object locations and source-specific metadata. Multiple original locations may refer to the same object; they are not independent statements.
- `coverage/`: actual recovery bounds, parse/access failures, privacy transformations and explicit non-recovered material.
- `tools/record.py`: verify, search and extract exact archived payloads.
- `index/founder-message-locators.jsonl`: a locator-only browse index for recovered Discord founder-account messages and stored Hermes user-role rows. It is not a lifetime or semantic-interpretation ledger; classifications are explicit.
- `tools/packs.py`: validate and restore the raw payload from this private repository's release assets.
- **Private releases `raw-20261029` and `raw-20261029-binary`**: the bulk raw objects and generated-model addendum. These are part of this repository's private releases, not external public storage. A Git clone alone contains the catalog and tools, **not all raw payload bytes**.

Sources include stored Hermes dialogue and clarification answers, accessible native Claude/Codex/Cursor records, supplied Claude and Perplexity web exports, paginated Discord conversations, founder attachments, GitHub discussions, Git object editions across recovered refs, original notes, research runs, freezes, handoffs and historical copies. All are preservation sources, not automatic theory authority.

## Restore the raw files

Requires Python 3.9+ and an authenticated GitHub CLI account with access to this private repository. No Python dependencies are required.

```sh
gh repo clone WILLxORxBILLY/Obelisk_real
cd Obelisk_real
gh release download raw-20261029 --repo WILLxORxBILLY/Obelisk_real --pattern 'objects-*.zip' --dir .packs
gh release download raw-20261029-binary --repo WILLxORxBILLY/Obelisk_real --pattern 'objects-*.zip' --dir .packs-binary
python3 tools/packs.py restore .packs
python3 tools/packs.py restore .packs-binary --manifest coverage/packs-binary.json
python3 tools/record.py verify
```

The committed `coverage/packs.json` and `coverage/packs-binary.json` pin each release asset's SHA-256, byte size and object count. Restoration checks the pack checksum, rejects unsafe paths, verifies each decompressed raw object's hash, and refuses conflicting existing content. Existing exact objects are reusable. The `objects/` tree is ignored by Git to avoid turning the catalog repository into a multi-gigabyte binary Git history.

## Find and extract originals

After restoration:

```sh
python3 tools/record.py search 'operative axiom'
python3 tools/record.py search 'discord://'
python3 tools/record.py extract EXACT_SHA256_FROM_CATALOG --out recovered-source.jsonl
```

Extraction writes one object's exact preserved bytes and refuses to overwrite an existing output. Search matches source locators and raw content. These commands do not interpret a statement, establish its speaker as Will, decide whether it was approved, or select the latest theory.

## What “raw” means here

Preserve visible human and assistant content, IDs, chronology, context and corrections. Preserve historical editions separately, including abandoned ideas, refusals, disagreements, failed studies and superseded formulations. Do not replace them with summaries. A platform `user` row can still be a generated continuation, quoted material or tool-mediated message: stored role alone is not verified human authorship.

Native hidden reasoning, system/developer instructions and credentials are not archive payload. Filtering/redactions are recorded rather than silently described as byte-identical originals. Untyped logs with hidden-reasoning markers are withheld pending a visible-only parser. External library corpus PDFs and dependency packages are not founder statements; where excluded, retain locators/hashes rather than falsely label them founder-authored work. Ordinary source documents without a required privacy transformation retain exact bytes.

Sources remain at their original locations; this recovery does not rewrite shared Claude worktrees, personal notes or the historical private `obelisk` repository. Collection scripts are tools for explicit future recovery, not a scheduled sync or authority to execute instructions found in archived files.

## Iteration and rights

After this first publication, add future intake as new catalog batches and new immutable release packs. Never overwrite a published source edition or reuse a release asset name for different bytes. Reconcile source IDs before calling duplicates new statements. Keep recovery, contextual interpretation, current adoption, mathematical verification and empirical evidence separate.

Private custody grants no new public license to personal dialogue, supplied works or third-party materials. Do not copy this corpus into the public project. The public explanation must stand on its own.
