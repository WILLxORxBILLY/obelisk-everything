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

## Continuation

* [Final Lean run](logs/lean-all.txt) extends the same command to Readout, NoActivation and Loops, including unmodified Half and Relations dependencies. Those modules exit 0 with only propext, Quot.sound and Classical.choice or subsets. The earlier [comment scan](attempts/comment-check.txt) matched the English word “axiom” in a source comment after Lean succeeded. The current declaration scan and printed dependency reports resolve that diagnostic. Rejected drafts and lint outputs remain in attempts and logs.
* `python3 -B order.py` [exit 0](logs/order.txt). The counters count distinct orientations within action classes. They do not count all ordered pairs of words.
* With B set to the same built evaluator, `python3 -B -c 'from native import replay, Path; replay(Path("Activation.obl"))'` [exit 0](logs/activation.txt), five judgments and five isolated reversals. This second example uses native evaluation only.
* `bash sources.sh DIR` [exit 0](logs/sources.txt) separately rebuilt 15 source modules from four lanes with the 20-module build directory as DIR. That directory is the parent of w in the replay log. This checks the actual named declarations. It does not establish the surrounding written classifications or earlier historical narratives.

The [complete inventory at observation 10](pins/inventory.txt) covers the four new/ trees, with mode, object type, blob and source SHA for each file. Rebuild using `python3 inventory.py 10`. This is an inventory, not a reading or proof claim. [The refresh tool](refresh.py) records changed branch tips after comparing Git fetch with ls-remote. After publication, `bash verify-publication.sh` compares the entire recursive tree at every integration commit against an independent bare clone and requires no changes outside this directory.

[Fresh comparison replay](logs/replay-final.txt) ran `bash replay.sh` without recording, exit 0. It reproduced the saved Matrix receipt and both certificate files byte for byte, reran 45 judgments and all 45 individual reversals, and checked the adapted certificate. The first successful recording script is retained as attempts/replay-2.txt. Activation has no certificate claim.
The [observation 11 inventory](pins/latest.txt) is the result of `python3 inventory.py 11`. It retains the later five-role package alongside the earlier snapshot.

[Swap study](Swap.md) adds `Swap.lean` to `bash lean.sh` ([exit 0](logs/lean-swap.txt)). With the same B and Python as above, `python3 -B swapcheck.py` reproduced the [native log](logs/swap-native.txt), exit 0, and `python3 -B fixed.py` produced the [direct enumeration](logs/fixed.txt), exit 0. The swap example is a native evaluator test only.

[Listening](Listening.md) adds one Lean module to the existing loop. Two runs of bash lean.sh gave the [same log](logs/lean-listening.txt). With the same B, python3 -B listening.py and python3 -B cost.py each ran twice to identical logs ([events](logs/listening-test.txt), [cost](logs/cost.txt)). The [native receipt](logs/listening.json) also repeated exactly with "$B" run Listening.obl. Native inputs for named reports are explicit. There is no exported Lean certificate claim. The first Lean attempt retained a dependent induction hypothesis. The first Python attempt tested intermediate equality even on added columns, which fails. The second attempted a scalar record where derive requires a list of binary readings. Drafts and errors are preserved in attempts and logs.
