# Branch evidence and placed-gate test

[The gate calculation](Feedback.md) derives nine hit records on one historical 34-turn placement. This is an independent extension alongside the research snapshot.

- [tips.tsv](tips.tsv) records 51 remote-tracking heads observed on the initial clone, their commit subjects and one source checkpoint per head. A head is evidence of publication only. Subsequent work and unpublished sessions are outside the snapshot.
- [sources.tsv](sources.tsv) records 68 inspected source entries with commit, object ID, line ranges and the specific claim or provenance observation. Ranges are inclusive. Duplicate IDs pair a first source with its supplement. A range in an index covers those descriptions only. The archive section at a194077 was read through the last row, with repeated suffixes assigned dictionary keys. The feedback and hostile-referee pins were read in full.
- [graph.json](graph.json) contains 54 statement or explicit caveat nodes and 53 typed links. Five custody-only heads remain in the table. An unresolved bridge records an extra needed condition or a test, without asserting transfer. A source report is a scoped claim by that branch. Written proofs read here were inspected as text. Neither a mention of a Lean proof nor an archived execution log represents a rebuild.
- [replay.txt](replay.txt) is the actual local run. [Gate.obl](Gate.obl) is generated in native syntax. The two deliberately incorrect variants are generated in temporary space. The interpreter is the 698b9e12 Rust source using the repository comparison-core stand-in, as specified by the accompanying native build. No original missing Rust core or physical device is claimed.

From this directory with Lean 4.36.0 and an absolute path B to the built interpreter, run

```sh
python3 -I check.py --pins
lean Hit.lean
python3 -I feedback_obl.py "$B"
```

The pins check uses local Git object history, including the sibling research branches. For a portable run from an export, omit `--pins`. The exact controls use the Python standard library. To compare an emitted program against Gate.obl and its diagram against Gate.svg, add `--emit /path/to/fresh.obl --plate /path/to/fresh.svg` to the last command and use `cmp`.

For resumption, compare remote branch names and commit IDs against the first three columns of tips.tsv. Review the changed paths against the recorded parent, keeping both versions. Recheck the six unresolved p=7 lengths, the full versus restricted scheduler symmetries, and the conditions on fixed versus moving actors before promoting an earlier headline. Distinguish the 185-product controller's newer 998-XOR construction from the earlier 1,194-XOR benchmark. The newer hidden-return report attains the earlier infimum. A positive root timing theorem still needs productive acts.
