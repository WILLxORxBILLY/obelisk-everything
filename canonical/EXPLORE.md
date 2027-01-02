# Find claims, evidence and research lanes

From a checkout containing `canonical/`, run the commands below. The explorer needs Python 3.10 or newer and the published JSON under [registry](registry/graph.json). It reads local files and can run offline, including from a source ZIP.

```sh
python3 -I canonical/tools/explore.py
python3 -I canonical/tools/explore.py find cross-return
python3 -I canonical/tools/explore.py claim U04
python3 -I canonical/tools/explore.py claim U04 --transitive
python3 -I canonical/tools/explore.py impact F09
python3 -I canonical/tools/explore.py lane joint-acquisition
python3 -I canonical/tools/explore.py gaps
```

| Task | Where to start |
|---|---|
| Run the original language and its controls | [N04](registry/THEOREMS.md#n04), then [replay](REPLAY.md) |
| Trace what a record keeps or loses | [F09](registry/THEOREMS.md#f09) and [G02](registry/THEOREMS.md#g02) |
| Audit the access or cost assumptions | [K01](registry/THEOREMS.md#k01) and [the dependency atlas](ATLAS.md) |
| Compare a source-bound event with a symbolic account | [U04](registry/THEOREMS.md#u04) and its recorded upstream links |
| Compare versions before extending a result | [Branch directory](registry/LANES.md) and [variant lookup](AUDIT.md#reading-one-entry-across-versions) |
| Assess coverage and unresolved work | [Evidence audit](AUDIT.md) and [incremental intake](INTAKE.md) |

## Read the result

1. `find` matches each case-insensitive search term literally in the curated records. It looks at identifiers, aliases, evidence paths, source locators, hypotheses and statements. Use `--status open` to filter by recorded status or `--limit 40` to expand the list.
2. `claim` accepts an ID or exact alias and displays hypotheses, conclusion, status and a commit-pinned source link. Check the locator in that version and use the replay instructions for the evidence status. The command shows branch associations when the ledger selects the claim or pins the same reading.
3. `impact` follows recorded links from one entry to its downstream users. It shows one shortest path per entry. Add `--direct` to see immediate users. Links can also express historical context and comparisons. Read the hypotheses before changing a linked entry.
4. `lane` accepts an exact branch name or a substring and shows the published tip, the source cut or supplement, and any selected entries and reading. A selected reading may predate the pinned tip. Use `lane` without a filter for the full published ref list.
5. `gaps` lists explicitly unresolved curated entries and supplement records without selected entries. Find the scope of the broader corpus and the coverage limits in [the audit](AUDIT.md), [recovery notes](ORIGINS.md#recovery-limits) and [replay ledger](REPLAY.md#evidence-ledger).

Use [graph.json](registry/graph.json) directly for structured claim data and [manifest.json](registry/manifest.json) with [advances.json](registry/advances.json) for pinned refs. The bulk census and supplement use separate cutoffs. Update them through [intake](INTAKE.md) when reviewing newer work. A search hit retains the status and scope assigned by the registry.

## Look up a source by content

Copy the Blob value from a claim lookup or use `git hash-object` on a local source. For instance, `python3 -I canonical/tools/explore.py blob 64a2fbcb` locates the source for C85. The command accepts a unique Git blob prefix of at least seven hexadecimal digits. It separates branches where the content is at the tip from branches where it survives only in history. It lists direct claim anchors and the independent evaluator dispositions available for that content. A dash means no receipt in that column. The [current membership table](registry/current/coverage.tsv.gz) also covers sources without a curated claim. An unanchored file may still contain several unreviewed results.

## Inspect the proof queue

```sh
python3 -I canonical/tools/explore.py proofs
python3 -I canonical/tools/explore.py proofs --show retry-error --limit 5
python3 -I canonical/tools/explore.py proofs --show section-replay --limit 2
python3 -I canonical/tools/explore.py proofs --show fragment --limit 2
python3 -I canonical/tools/explore.py proofs --show remaining --limit 2
```

This joins the original failures and pending entries to the [recovery ledgers](RECOVERY.md) by Git blob. Successful declared-import runs take precedence over compatibility runs. Unresolved entries are separated into pending bodies, fragments with candidate enclosing modules, unsuccessful retries and sources without a completed retry. Use the printed blob with `explore.py blob` to see its branch placements. A containing module requires a separate [project build](MODULES.md).

Use `proofs --show remaining` to find unresolved sources across all original failure groups. The older reason labels describe the first retry. The [repair ledger](RECOVERY.md) distinguishes full sources, ports, contextual runs, native computation and rejection controls. Run `python3 -I canonical/tools/repair_status.py --show unresolved` for every remaining source URL.
