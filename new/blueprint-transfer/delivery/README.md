# Blueprint 24 · Verified release

[Replay ZIP](Obelisk-Transfer-24.zip) · [Illustrated report with interactive sign experiment](Report-24.html) · [Execution atlas](../visual/index.html) · [Native code explorer](../visual/causality.html) · [Eight plates](../visual/plates.pdf) · [Replay commands](../REPLAY.md)

The standalone archive is **2,394,969 bytes**. Its SHA-256 is `0d3226fa38921ea69edab338278f380c9834e243b7a3eb1f910a1245d866736e`. Building it from the independently fetched [source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4758c81186088737f97b01df222a7daf9d8444ce/new/blueprint-transfer) matched a second local build byte for byte. It includes 169 study files among 272 manifest-verified entries, the exact compiler archive, the Markdown sources, both offline HTML explorers and all 6,264 native inputs. The illustrated reading edition is an additional file in this delivery directory.

[The combined cold run](cold.log) covers the historical rebuild, occupied Rust and native executions, supplementary fault channels, corpus, offline browser checks and Lean. [Coverage](coverage.txt) records the unchanged replay inputs and additions made during the cold run. A separate [formal replay](formal.log) checked all 63 theorem receipts. The extracted release also passed [the supplement](supplement.log), including source reconciliation for the 12,672 live handoffs, the eight native code tables and all 2,000 permitted observations in the interactive companion. Tested using Rust 1.90.0, Python 3.12.14, Node 24.22.3 and Lean 4.36.0.

In a checkout use `python3 -B delivery/check.py` to verify the publication against the ZIP and every executed native source digest. Use `python3 -B delivery/reader.py` with Pandoc to regenerate the HTML edition. The [offline inspection](inspect.log) uses `python3 -B delivery/inspect_report.py` with Playwright and Chromium.

The source guarantee holds relative to the exclusively controlled Rust bank. The signed reference needs a protected sampling cut. The equal-value controls and early reference corruption are part of the release.
