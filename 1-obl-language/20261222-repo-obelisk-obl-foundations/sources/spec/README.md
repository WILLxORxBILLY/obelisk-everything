# Spec

One directory per author item. `text.md` is the author's text verbatim; never generate it from Lean. `status.yaml` is generated. `lean/` and `tests/` hold that item's Lean and conformance cases; one item is the unit an agent works in.

`ORDER.tsv` lists items in reading order with their layer; `_layers/<layer>.preamble.md` holds each layer's heading. Concatenating, per layer, the preamble then the items' `text.md` in ORDER gives the original layer file byte for byte (checked at the split, 2026-12-19). `archive/` holds rolled-back items (F23, F24). DICT.1–6 were removed: they came from the Codex export, not the author (now in `lab/candidates/dictionary-DICT/`).

Assumptions A1, A2, OF.1 are stated inside D7, F4, F12 for now; they get their own item directories when the author supplies them as items.
