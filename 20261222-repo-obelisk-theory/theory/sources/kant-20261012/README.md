# Kant session sources (2026-10-12)

Session `20261012_211927_0b43bc` ("Okay kant"), Will's exploratory theory dialogue, and its reconciliation records.
Landed under Will, #hermes [1560188249614319697](https://discord.com/channels/1544765860248555600/1544765940355567696/1560188249614319697) because the placement map on [#116](https://github.com/canonicledaddy/canonicle/issues/116) (comments 6187015266-6187016450) lists them as MISSING (M1, M2, M9).
Will ordered the dialogue kept: "A summary must not replace the dialogue" (hermes:20261012_211927_0b43bc/m146798, m148050).

Files are exact copies. Source archives: `~/.hermes/cleanup-receipts/a3-20261014/exports/obelisk-reconciliation-handoff-20261013T201000Z.zip.tar.zst`
and `obelisk-reconciliation-20261013T203747Z.zip.tar.zst` (open with `zstd -d --long=31`, then unzip).

| Path here | Archive member | Map item |
|---|---|---|
| `dialogue/FULL-DIALOGUE.md`, `dialogue/VISIBLE-TURNS.jsonl`, `dialogue/ROW-CLASSIFICATION.json`, `dialogue/DUPLICATE-MAP.json` | handoff `dialogue/` | M1 |
| `CUTOFF.json`, `CONNECTION-INVENTORY.md` | handoff root | M1 |
| `reconciliation/CONNECTED-ACCOUNT.md`, `reconciliation/discussion-map.tsv`, `reconciliation/COVERAGE.md`, `reconciliation/COVERAGE.json` | 203747Z root (original edition) | M2, M3 |
| `checks/*-check*.json` (7) | handoff `research/citation-cache/` | M9 |

Not copied: `dialogue/ALL-EVENTS.jsonl` (8.4 MB of raw events, including tool events, beyond the visible dialogue) and `FULL-DIALOGUE.html` (the same text as `FULL-DIALOGUE.md`). They stay in the archive.

## Unavailable citation targets

The exact copies in `CONNECTION-INVENTORY.md`, `reconciliation/CONNECTED-ACCOUNT.md`, and `reconciliation/COVERAGE.md` contain **354** citations to locally unavailable targets. The separate [unavailable-target ledger](../../../sources/unavailable-targets.json) retains every verbatim target, including anchors, occurrence counts, source paths and source hashes. This records availability in this workspace on 2026-11-08; it does not claim the evidence never existed, negate the external archive references above, or validate the claims made in those documents. Do not rewrite the exact copies or their citation depths. Restoring a target requires reviewing and updating the ledger, not silently discarding the discrepancy.
Outside-source copies (M8) and the srajagopalan publication (M10) belong to the library; the #119 catalog session owns `oversight/advisors/library/`, so this change does not write them.

These files are evidence and source history. They are not approval carriers. The current theory is retrieved by claim: start at `program/README.md`.
