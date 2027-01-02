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

The first command checks the exact DAG and tip inventory. The other two process large verified packages without executing them. Compare the resulting historical.json and recovery.json to the checked-in copies. Only private indexes under the Git directory retain path aliases and nested member names. Use dedicated, access-controlled storage and the repository's approved custody process for restricted records. A local index is not a publicly accessible transcript.
