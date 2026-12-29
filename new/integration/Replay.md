# Independent checks

Run from new/integration with Lean 4.36.0, rustc and Cargo 1.90.0, Python 3.12.14 and the pinned Git objects. Use a writable TMPDIR. The build scripts leave their isolated build directories available for inspection.

| Command | Result | Scope |
|---|---|---|
| `bash lean.sh` | [exit 0](logs/lean.txt) | Exact Orbit dependency and new simultaneous theorem. No sorry or custom axiom. |
| `python3 census.py` | [exit 0](logs/census.txt) | Every connected labelled simple graph with 2 through 5 vertices (771). Full turn group enumeration, positive closure, translation group, pulse sums and fibre sizes. Also restricted menus, disconnected, complement, character and weight controls. |
| `bash replay.sh --record` | [exit 0](logs/replay-2.txt) | Locked build, generated source comparison, native checks, raw failure and adapted success. Omit --record to compare to saved files without overwriting. |

The first replay [script](attempts/replay-1.txt) used a subdirectory-relative tree listing and [stopped](logs/replay-1.txt) after building the dictionary. The corrected script lists the whole tree with explicit path filters. The first native generation used `B=.../obelisk-lang python3 native.py --write` and [passed](logs/native-first.txt). Each replay checks exact source identity. The script uses [the 20 module manifest](cert/modules.txt) from a633699 new/shared-boundary, validating the content hashes against d92abba. The compiler is fundamental-9d56c052 with the consolidated obelisk-core stand-in for the absent original v8 crate. The replay log records exact build inputs and versions.

All 40 verdicts passed. Each single reversal returned 2 with only that index failing. [Native result](cert/Matrix.json). The [unaltered export](cert/raw/Matrix.lean) failed certification with exit 2 because StandardComplexity is outside the isolated dictionary build. Its source exists in the collection with further dependencies. The [adapted file](cert/adapted/Matrix.lean) drops only that unused import. Lean accepted all 427 printed declarations including 40 judgments with only standard dependencies. This establishes the emitted finite claims. The link from the generated tables to the family of words is by inspection of [the generator](native.py), not a general verified compiler.

The programming and discovery checks here use no automatic archive script execution. The generated artifacts and diagnostic files are retained separately from the proof source.
