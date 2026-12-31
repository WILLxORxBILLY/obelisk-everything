# Publication · Blueprint 14

[Illustrated report](Report-14.html) · [Execution atlas](../visual/index.html) · [Four print plates](Plates-14.pdf) · [Replay archive](Obelisk-Sparse-14.zip) · [Digest](SHA256SUMS)

The archive represents source checkpoint `88bb7833d591b8f4efd91ba8afa5201b40b8cf69` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. Its five source checkpoints follow `4612506b8e35fbcd73c82e186bb8be203c27221f`. This delivery directory follows the snapshot, so the archive never contains itself.

|Item|Value|
|---|---|
|Archive size|38,328,688 bytes|
|SHA-256|`1451aed5f9f0287c7562806becdfcbcae31533f72bd87f253d3dee5fac181766`|
|Entries|1,366 including 75 study paths and the manifest|
|Native controls|24 programs, 1,274,831 scored bits and 52 separately inverted judgments|

Run `python3 -B delivery/check.py` from the study directory to validate this snapshot against the checkout. It checks the outer hash, path and content invariants, the 119 pinned historical inputs, the report and plates, all archived program digests, their judgment counts and the two register tapes. The archive preserves earlier studies from the verified Blueprint 13 archive. Toolchains, external packages and caches are excluded.

[Full historical interpreter log](../evidence/recomputed.log) · [Additional integrated register test](../evidence/installed.log) · [Clean extraction](extracted.log) · [Replay instructions](../REPLAY.md)

The clean extraction repeats the Rust, Lean, generated source, byte and browser checks in receipt mode. The full native run is recorded separately. The final display correction counts 1,020 accumulator writes per version, 2,040 per scan. It now checks that number from the instruction tape at build time. Source bytes of the executed programs and both register tapes were unchanged. The reading edition uses Pandoc via `reader.py`. The print edition is the four-page output of `visual/check.py --browser --snapshots DIRECTORY` from the study directory.

