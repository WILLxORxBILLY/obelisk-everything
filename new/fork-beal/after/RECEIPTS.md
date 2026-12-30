# Research receipts after rank saturation

[Main result](WIDTH.md) · [Uniform criterion](LISTS.md) · [Historical provenance](../PROVENANCE.md) · [Index](../INDEX.md)

The work continued on `codex/fork-beal-saturation-24d3d68` in the separate worktree at `/workspace/obelisk-saturation`, following `dbdcd1256390e8093b86835abd48675619e82fee`. Only `new/fork-beal/` changed. All pushes targeted this branch. The two protected remote tips observed at the comparison remained `243185caaf5a09a96cb0eba3c5782907bdcf5c40` on `main` and `d92abba426b55635cc47e15e88d22c280556e9bf` on `codex/consolidated-20261228`.

| Pushed commit | Increment |
|---|---|
| `390e31b163ee20b28eef73fed6e9109510377d9d` | Rank of simultaneous high-order signatures, matching omitted-factor construction, four .obl controls |
| `8635c76e04d1f4a3d00ab0d657b6f107f79c4b17` | Ordered CNF promise and forced isolation on activation cubes |
| `b217ca6f7edc8696e3b68ff8326f0dca561023e5` | Prefix recoding, exact support profile and covering criterion |
| `df5965e6b5621ef219c7972ac5bc6333a3408895` | Counterexample matching costs, all nonlinear output coefficients and every record size |
| `33f7bd0bb1ea1e0e0633989f3d9af320e62f9c73` | Fixed tests of tuples of one-bit formulas at every list length |
| `90e9c347729333e1909848a4945799c088711929` | Full records up to the last possible width for exponentially many shared changes in sign dimension, with a native width check |

The receipt commit contains the combined replay scripts and logs. Its hash is available from Git. All verification here was local.

## Reproduce the checks

Run in this directory with the [pinned environment](../INDEX.md). The first command uses only Lean and the pinned mathlib checkout. The second expects the [dictionary objects](../native/README.md) and the independently rebuilt [StandardReplay dependency](../standard/README.md#unedited-native-certificates) on `LEAN_PATH` for the unedited exports. Its first pass sets a separate dictionary-only search path.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u logs/verify.log -
python3 -IB native/check_all.py /path/to/obelisk-lang /path/to/dictionary | diff -u native/all.log -
```

* [verify.py](verify.py) builds all nine earlier dependencies from source and the 16 new modules in an empty directory, then imports all 25 together. [Log](logs/verify.log) includes 50 earlier and 76 new axiom reports. The scripts require warning-free builds and compare individual logs. The native companion proofs [Carry](native/Carry.lean) and [Evidence](native/Evidence.lean) run separately.
* [check_all.py](native/check_all.py) exercises all six programs. The [combined log](native/all.log) includes the raw certificate hashes. The first pass also checks each judgment's individual reversal and the Lean export after removing one unused import that is missing from the archived environment. The second pass uses the unmodified CLI, matches each full payload, compares each unmodified export to the first pass with the import restored, and checks its hash and axiom output. The dependency reconstruction is new work. Counts in these passes concern the same judgments.
* The class closure arguments for polynomial-time questions, cost order estimates and general wiring described in the linked proofs are by hand. Lean verifies the stated finite inequalities and conditional implications. The native programs are finite controls. No complexity separation is claimed.

## Comparison snapshot

[PINS.tsv](PINS.tsv) records the fetched snapshot at the closing comparison on December 30, 2026, around 15:40 UTC. Relative to the [eight recorded tips](../PINS.tsv), five Claude branches advanced by ancestry and three stayed fixed. `claude/finster-ten-words` was additional. The last three entries compare related Codex and research branches with earlier fetches in this continuation.

The overlap check used changed paths and commit subjects, plus inspection of likely matches. The [dimension cap](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9915235a37b14ec1f2b1f30b3ea8378522568b1f/new/integration/capacity/Dimension.md) concerns auxiliary quantum dimensions. The [prefix stream](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5f3479cefd6cd46dd2a9ed04f611ca6db95eeff3/new/blueprint-width/CHECKPOINT.md) concerns XORs of overlapping origins and last-stop information. Neither gives a full-record theorem for the unique-prefix CNF construction. This is a bounded overlap check. The arithmetic, sum-of-products model and original source citations remain tied to the pins in the [source audit](../PROVENANCE.md) and [program equivalence](../ALGORITHM.md).
