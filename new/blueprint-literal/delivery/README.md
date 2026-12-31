# Report 11 · Verified literal-tree delivery

[Replay ZIP](Obelisk-Literal-11.zip) · [Report and physical ledger](Report-11.html) · [Explorer](../visual/index.html) · [Commands](../REPLAY.md)

The ZIP is **15,285,432 bytes**, SHA-256 `66b63d8ec19e82f40a8204d3ffad2bd22a9bfc8c40dadfb32d48e2a25874fbda`.

The five source checkpoints descend from `a93647c078e4406953ddc13e5c281759edb23423` through `381bf6b68d39024e61f5dcd431e1ef8c8cb71967` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. An independent fetch supplied all 112 new study paths. This later delivery directory supplies the ZIP, its checker, a combined reading edition of the three Markdown reports with inline SVG and MathML, and verification receipts. The ZIP includes the original reports and interactive explorer. The standalone reading edition can be regenerated with Pandoc using `reader.py`.

From this directory in the research checkout run

```sh
sha256sum -c SHA256SUMS
python3 -B check.py
```

The checker verifies the ZIP against the adjacent source files, 119 earlier pinned inputs, the 1,066-entry manifest and the twelve decompressed physical programs. It also checks receipt inventories. The [recomputed ledger run](recomputed.log) and [extracted snapshot run](extracted.log) exercise Rust, Lean, atlas interactions and saved evidence. The [77-program baseline](archive.tsv) came from running the extracted evaluator sources. The archived dictionary and all original compiler files matched. [Physical replay](cold.log) identifies the single-file Stride jobs rerun with the clean build. The [full run ledger](../evidence/whole.log) covers all twelve earlier direct executions. Build products can have different digests in different build directories. The equality checks concern source bytes, dictionary, native results and all specified rail values.
