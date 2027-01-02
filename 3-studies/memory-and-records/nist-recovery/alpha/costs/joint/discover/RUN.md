# Replay

Open Discovery.html in a browser. The default shows paired tomography mixtures at B. Choose C to see them separate. Select Transducers and compare A with B. The Pivots and Two probes buttons show the discovery and the resulting policy on the same data. Click the context menu for any of 777 contexts. All arrays are embedded.

The archive root contains nist-recovery. From nist-recovery/alpha/costs/joint/discover run the following with standard Python 3.9 or later. The audit reads raw data and stored receipts without a native installation. The two input paths above this folder in the archive match their original relative positions.

```sh
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c manifest.sha
python3 -B audit.py
python3 -B certify.py
python3 -B witnesses.py
```

The integrity check is read-only. The last two scripts reproduce local certificate and witness files, so use an extracted copy. For a complete native rerun, place a clean copy alongside the matching read-only obelisk-core and obelisk-local packages in the original study layout. Use Apple silicon, the v7 shared Lean cache and the versions in environment.log. All builds and generated evidence stay in the study folder. Neither native package nor any Lake target is rebuilt. Keep the original archive to compare fresh timings. Do not expect identical clock readings, gzip metadata or browser rasterization.

```sh
export PYTHONDONTWRITEBYTECODE=1
runtime=../../../../../obelisk-local/.runtime/bin/python
bash env.sh
python3 -B oracle.py
python3 -B native.py
"$runtime" -B basis.py
shasum -a 256 -c commit.sha
python3 -B certify.py
python3 -B witnesses.py
"$runtime" -B repairs.py
python3 -B audit.py
bash build.sh
python3 -B timeids.py
clang++ -std=c++17 -O3 -dynamiclib gram.cpp -o gram.dylib
"$runtime" -B timerank.py
"$runtime" -B adaptive.py
"$runtime" -B deploy.py
bash check.sh
"$runtime" -B scene.py
node test.cjs
node plates.cjs
```

The two Node scripts use the pre-existing testing/node_modules/playwright-core under nist-recovery and locally installed Chrome. For a fresh checkout supply those dependencies separately. The scene compiler only needs NumPy and standard Python. The archive omits machine executables, copied native source builds and browser dependencies. Time-intensive measurements use thread CPU and separate allocation trials. The on-demand driver uses Python 3.12, including integer bit_count. Parent control inputs, current study code, models, native receipts and raw data are covered by manifest.sha. The source digest paths in sources.sha refer to the earlier joint experiment's scratch prefix for byte comparison during build.sh. The logged environment gives the library and binary digests.

## Indexing and interpretation

The hidden data file stores the laboratory environment, including the targets. It is isolated by the input interface, not a security boundary. order maps each shuffled candidate position to its original zero-based index. The oracle, ids and basis files use shuffled order. The cert, repairs and examples files use original order. Each cert file is indexed by schedule then context. In each certificate, p contains loss, first mask, no-side mask, yes-side mask and four predicted bytes. A set bit in a query means yes. Prediction bit zero is the first target. A dummy query has mask 0. Empty leaves have zero loss. Class IDs have only within-context significance.

Each repairs file lists the selected common rows as [stage, candidate] and three sequential upgrades. An upgrade contains the extra rows. For a positive gap it also stores two multiplicity vectors, the candidate and count to append to both and the two different resulting losses. The rank increase proves the minimum beyond the single collision. The saved examples provide shorter collisions where two pairs already suffice. The 38 compressed files in pinned contain full request, response and digest-checked repeat. Full finite replay uses the supplied pinned engine. The saved audit checks correspondence and equality of those results.
