# Incremental intake

[Branch directory](registry/LANES.md) · [Pinned sources](registry/sources.json) · [Claim graph](registry/graph.json) · [Census](registry/census.json)

A source cut and a publication are different events. The snapshot records the UTC completion of the remote fetch. The integration commit and later branch advances belong to the next cut. Use a dedicated full-history clone, with sparse files if desired. A partial clone needs network access for missing blobs. Do not treat a SHA in this index as an independent backup of an object that is no longer hosted.

## Produce a candidate

From a clean isolated integration checkout with this tooling, run the following with a fresh directory each time.

```sh
stage="$(git rev-parse --absolute-git-dir)/intake-$(date -u +%Y%m%dT%H%M%SZ)"
python3 -B canonical/tools/stage.py "$stage"
cat "$stage/review.json"
head "$stage/pending.tsv"
python3 -B canonical/tools/catalog.py "$stage/registry" --check
```

The fetch stores all advertised heads and tags under a new local refs/intake namespace. It leaves other worktrees, branches, tags, the index and FETCH_HEAD alone. Git transfers missing objects. The snapshot rebuilds reachability and the lexical map so shared or moved files retain all aliases. Its queue marks new, removed, advanced and divergent refs and lists anchors for newly seen tip blobs. New refs, removals, divergence or scanning gaps require review. A nonzero exit leaves the candidate available for diagnosis. Protect the private working directory.

1. Compare the two pinned commits in each changed lane with `git diff --no-renames BEFORE AFTER` and inspect intervening history. Check renames, removals, edits to assumptions and retractions even when the blob was already present elsewhere. Stop on an unexpected change to main. Never rewrite a source to make its history fit.
2. For each new claim give a stable ID, aliases, hypotheses, quantifiers, status, proof or countermodel locator, source commit and blob, dependencies, exact replay and controls. Compare surviving earlier formulations and name any replacement. Keep disputed results separate. New code may require a separate pinned environment. Never execute code automatically on discovery.
3. Edit the candidate claims.psv and sources.json only for reviewed material. Update lanes.json for reviewed routes. Check every downstream uses edge after changing a hypothesis. Add the test and replay instructions to the integration branch. Regenerate with `python3 -B canonical/tools/catalog.py "$stage/registry"` and run its check. The compiler rejects duplicate aliases, missing upstream IDs, cycles, stale digests and changed source or import bytes. Pending rows stay outside the reviewed graph.
4. Review the candidate diff, including names and generated content, for public release. With a clean worktree copy only the reviewed registry files to canonical/registry. Run [local checks](REPLAY.md) and verify the immutable archive ref. Recheck the remote before publication. Preserve a cutoff and queue later changes. Use the permitted branch or PR workflow, normal fast-forward publication and remote readback. Never publish the custody directory. The intake command itself never pushes or schedules a process.

The compact verifier also needs the matching advances.json in the private registry to test history membership. Copy it beside manifest.json before running compact.py for this cut.

The [readback ledger](registry/advances.json) keeps the original census denominator fixed. To reproduce this supplement, copy advances.json into the private replay registry alongside its matching manifest and run `python3 -B canonical/tools/advance.py "$reg"` after building the release interpreter. Compare advance-native.json with the checked-in file. This verifies ancestry, trees, commit and path counts, all changed native blobs and their paired disagreements or numerical counterexamples. When advancing the full snapshot, absorb these pins into the new review and retire the two supplemental JSON files together, or rebuild both from a later readback. Do not transplant them to an unrelated base.

## File formats

* manifest.json maps refs to object, peeled commit, tree, commit time, common bases with snapshot main, distance and exclusive counts. In the gzip TSVs a hexadecimal mask has bit i set for each ref whose manifest bit is i. Equivalent tips share history. Exclusive means reachable from just one ref, including archival aliases.
* history.tsv.gz stores commit, tree, Unix commit time, mask and comma-separated parents. blobs.tsv.gz stores distinct **tip** blob and mask. Resolve paths privately with `git ls-tree -rz COMMIT`. Historical deleted files remain in the commit trees. A SHA identifies bytes, never theorem equivalence.
* anchors.tsv.gz stores blob, language, lexical category and one-based line numbers. Source rows give byte length. Scans cover regular .lean, .obl, .py, .rs and .md files up to 64 MB. Counts can include comments or examples. imports.tsv.gz stores importing blob, line, candidate target and resolution flag. Lean module suffix matches can be ambiguous. Only an actual build settles them. Source, import and claim counts are different.
* historical.tsv.gz preserves historical marker ID, commit, blob and line from checkpoint 1. [The metadata](registry/historical.json) includes the original archive pins. Neither candidate labels nor archive totals upgrade proof status. [Recovery](registry/recovery.json) lists verified package digests. All other historical payloads remain by reference to avoid redistributing private material, conflicting snapshots or unaudited build trees.
* claims.psv is pipe-delimited UTF-8. Read graph.json for structured hypotheses, aliases, statements and links. See [status semantics](REPLAY.md#evidence-ledger). The curated map is selective. It does not claim a proof audit of the entire corpus.

## Verify or rebuild

```sh
audit="$(git rev-parse --absolute-git-dir)/audit-$(date -u +%Y%m%dT%H%M%SZ)"
python3 -B canonical/tools/intake.py "$audit" --replay --custody
python3 -B canonical/tools/history.py "$audit"
python3 -B canonical/tools/archive.py "$audit"
```

The intake command checks the exact DAG and tip inventory. The other two process large verified packages without executing them. Compare the resulting historical.json and recovery.json to the checked-in copies. Only private indexes under the Git directory retain path aliases and nested member names. Use dedicated, access-controlled storage and the repository's approved custody process for restricted records. A local index is not a publicly accessible transcript.

## Rebuild the evidence ledgers

Use Linux with bubblewrap, util-linux prlimit, the pinned release interpreter from [Replay](REPLAY.md), and both Lean toolchains. Review new sources and scripts before executing anything. The 4.15 probe admits only bounded sources with restricted imports and filters metaprogramming. It uses a temporary filesystem and private namespaces. This does not replace manual code review for other project builds. Retain the private log directory and toolchain paths from the formal replay.

```sh
set -e
reg="$stage/registry"
lean415="$(elan toolchain list | grep -q 'v4.15.0' && ELAN_TOOLCHAIN=leanprover/lean4:v4.15.0 lean --print-prefix)"
python3 -B canonical/tools/lineage.py "$reg"
python3 -B canonical/tools/links.py "$reg"
python3 -B canonical/tools/variants.py "$reg"
python3 -B canonical/tools/banks.py "$reg" --jobs 2
python3 -B canonical/tools/retry.py "$reg"
python3 -B canonical/tools/evidence.py "$reg"
python3 -B canonical/tools/witnesses.py "$reg"
python3 -B canonical/tools/boundaries.py "$reg"
python3 -B canonical/tools/kernel.py "$lean415" "$reg" --jobs 2
python3 -B canonical/tools/earlier.py "$lean415" "$reg"
python3 -B canonical/tools/supplement.py "$reg"
python3 -B canonical/tools/compact.py "$reg"
python3 -B canonical/tools/prooflogs.py "$reg" "$tmp/basic.log" "$tmp/extended.log" \
  "$tmp/corners.log" "$tmp/framework.log"
python3 -B canonical/tools/audit.py "$reg"
python3 -B canonical/tools/catalog.py "$reg"
python3 -B canonical/tools/catalog.py "$reg" --check
```

For the published cutoff, use the replay inventory command in the preceding section instead of fetching a new candidate. Copy the published source pins, lanes, claims, historical and recovery files into that private replay directory, run census.py there, then set reg to the replay directory. Keep the local Git custody index produced with the same timestamp. A fresh partial clone may need a Git fetch of the listed blobs before a no-lazy-fetch scan. The intake staging command fetches missing current source blobs and the earlier command fetches older versions.

Versioned local caches under the Git build directory store per-blob results. A fresh isolated clone forces a cold build. Resource failures may vary. Compare each differing disposition with the previous receipt and review unexpected successes as well as failures. The exception tables are deliberately scoped to this corpus. A new unclassified rejection requires investigation and a new control. Never edit a source program to make the original outcome disappear.

[Evidence formats and example lookup](AUDIT.md#evidence-formats) describe the public numerical tables. Keep private logs, member lists and source windows displayed on demand out of the public registry. The [supplement](registry/supplement.json) records only aggregate checks and package digests.

## Refresh the complete branch history

Use a separate candidate worktree. Keep the earlier source census fixed when adding a supplemental interval. The [newest manifest](registry/current/manifest.json) combines the unchanged census refs with every updated tip and later archival alias. Verify each consecutive ancestry interval, record its endpoints and separate the retained source from the reviewed claim. A moving head can include a later handoff without changing the underlying theorem. Pin the original evidence and record the newer head in the readback ledger.

After fetching missing public Git objects, building the reviewed release evaluator and updating the claims, source pins and advances, run the following from the candidate root. The original supplemental ledger is the input to the independent replays. Keep it separate from the later intervals.

```sh
python3 -B canonical/tools/coverage.py inventory
python3 -B canonical/tools/extend.py
python3 -B canonical/tools/supplementary_blocks.py
python3 -B canonical/tools/audit.py
python3 -B canonical/tools/catalog.py
```

Rebuild the [independent fibre ledger](FIBRES.md) and [synthesis ledger](SYNTHESIS.md). Use their incremental options with the prior verified results and a separate output directory. Inspect errors and compare digest and disposition changes before promoting the new pair of tables and summaries. When the Mathlib population changes, use the [separate replay](REPLAY.md#standalone-mathlib-elaboration). Then run

```sh
python3 -B canonical/tools/module_routes.py --fetch-missing
python3 -B canonical/tools/continuations.py --controls
python3 -B canonical/tools/coverage.py link
python3 -B canonical/tools/coverage.py check
python3 -B canonical/tools/check.py
python3 -I canonical/tools/explore.py gaps
```

The compressed [membership table](registry/current/coverage.tsv.gz) gives the Git object, tip mask, history mask, observed formats, direct claim IDs, evaluator statuses, earlier Lean statuses and fresh Mathlib disposition. Bits use the sorted names from the current manifest, starting at bit zero. A dash indicates an empty field. The history mask includes the branches descending from a commit that introduced the object. It does not assert the object remains at the tip. The two masks and claim IDs support a review at any branch, even for a file deleted before publication. The raw private join, archive paths, correspondence and extracted texts stay outside the public checkout.

For fragments lacking model declarations run `python3 -B canonical/tools/fragments.py` after the native checks. A contiguous source occurrence gives context for the archived result. It supplies no provenance for a particular occurrence of an act. Keep every match and leave a fragment unresolved if there is no match.

### Add a research branch created after the census

For an absent branch that starts from an archived main, use a new entry in the changes map of [advances.json](registry/advances.json). Set `fork_ref` to the exact archive key in the preservation map and `base` to that commit. Verify the fork and the path history before adding the new tip, tree, counts and reviewed claim references. The example is `heads/research/native-signed-sections-0de3535d`. The [base check](tools/intake.py) binds existing names to their original census pin and the new name to the archived fork. The [delta check](tools/advance.py) separately verifies ancestry, tree, path changes and intermediate checkpoints. Keep other kinds of new branches in staging until their base and attribution are established. A new head is never just an extra alias for its fork.
