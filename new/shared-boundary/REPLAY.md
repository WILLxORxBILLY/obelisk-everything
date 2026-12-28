# Shared boundary verification

Source base [5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). [47 pinned files](inputs.sha256) include [20 Lean dependencies](modules.txt), the Rust evaluator, lockfile, reference receipts and programs, the collection's obelisk-core stand-in, and the bridge and interface sources. No archive or evaluator changes.

From new/shared-boundary with Lean 4.36.0, rustc and Cargo 1.90.0, Python 3.12 and the locked crates accessible, run the following command with a fresh directory. This was the exact successful command, exit 0.

```sh
python verify.py /workspace/scratch/obelisk/boundary/replay
```

[Verifier](verify.py) · [commands and exit codes](evidence/commands.log) · [results and digests](evidence/results.json) · [run log](evidence/verification.log)

The dictionary and five reference payloads matched. The 100 judgments in five programs passed. Reversing each verdict in isolation gave 100 exits of 2, each failing at exactly that index. The first four numerical tests in OnePort were compared with Scores. Raw certify returned 2 on each program because the isolated core lacks StandardComplexity. Following the repository's [check.py](../../obl-20261223/obl/check.py#L113), the verifier deletes just the one unused import. The [raw files](../receipts/shared-boundary/) and checked certificates are separate. All checked files returned 0. The earlier replay attempt stopped because a local script variable overwrote the Lean flags. That variable is now named verdicts. The completed run rebuilt from scratch.

| Native input | Judgments | Printed declarations |
|---|---:|---:|
| [OnePort](OnePort.obl) | 26 | [26](evidence/OnePort.log) |
| [Scores](Scores.obl) | 7 | [7](evidence/Scores.log) |
| [Window](Window.obl) | 29 | [42](evidence/Window.log) |
| [Stuck](Stuck.obl) | 8 | [12](evidence/Stuck.log) |
| [Star](Star.obl) | 30 | [43](evidence/Star.log) |

The five certificates contribute 130 printed declarations. The supplemental files contribute 91 more, including prior results and imported declarations. Of 221 dependency reports, 12 used no axioms. The rest used subsets of propext, Quot.sound and Classical.choice. No sorryAx was reported. Counts concern declarations, not individual discoveries. The verifier checks proof files and finite receipts. It does not establish correctness of the whole compiler or a deployed runtime.

[PortSource.lean](PortSource.lean) is checked byte for byte against [Obl.lean lines 344–404](../../obl-20261223/checks/Obl.lean#L344). [PairBridge](evidence/PairBridge.lean) adapts the finite bilinearity section of [OblBridge](../../framework-20261223/checks/OblBridge.lean) using the same method as the preservation replay. Principles and Ends are exact local copies from preservation and two-ends. See [the register](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec), [the expression and the meeting](../../obl-20261223/DERIVATION.md#L120), [the separate meanings of port](../../obl-20261223/DERIVATION.md#L591), and [the original statement of the outstanding bridge](../../obl-20261223/DERIVATION.md#L895). The archived [local update discussion](../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L2135) is context, not an extra primitive.
