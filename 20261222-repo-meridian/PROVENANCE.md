# Provenance

Everything here is a **copy**. Originals remain where they were, with the recorded
exceptions at the bottom. Built 2026-11-05 by Kassad on Will's Mini.

| Item | Source | Verification |
|---|---|---|
| `MERIDIAN.md` | `~/Developer/knowledge/meridian-core-extract/MERIDIAN.md` | Byte-identical to the copies in `meridian-source-extract/` and the flat pile |
| `notes/` (17 notes) | Tiles of `~/Documents/out/mixed-MERIDIAN-desktop/` mapped by its `SOURCE-NOTES.md` | Tiles are SHA-256-named occurrences with `PROVENANCE.jsonl` in the pile |
| `notes/causarum-cognito-split/` | `~/Developer/knowledge/icloud-CAUSARUM-COGNITO/` (iCloud) | Same note text, split philosophical/technical — the separation gesture itself |
| `axiom/meridian-von-personal-note-20261019/` | `collection/MERIDIAN-READY/files/` (three hash-named members) | Collection MANIFEST hashes; original path `/Users/agent/canonicle/oversight/experiments/exploratory/agentic-os/sources/meridian-von-personal-note-20261019/` |
| `board/` | `~/Developer/knowledge/meridian-source-recovery/` | — |
| `deliberation/` | `~/Developer/knowledge/meridian-source-recovery/meridian-deliberation-20261010/` (from `/Users/founder/exports/.retained-20261014/`) | — |
| `collection/MERIDIAN-READY/` | `founder-MERIDIAN-READY.zip.age`, decrypted with `/Volumes/Mini-Dump/preservation.agekey` | **SHA-256 of decrypted zip matches `meridian-candidate-receipt.json` exactly** (`019eae36…cf5e`); 2,539 members; ERRORS.json empty |
| `runs/recovered-meridian-*` | `~/Developer/obelisk/` recovery staging | — |
| `runs/arkenos-meridian-build/`, `runs/p10-meridian/` | `~/Developer/knowledge/meridian-source-recovery/` | — |
| `obelisk-interface/` (3 files) | `~/obelisk-meridian-corral/sources/primary/` | Copies; corral not modified |
| `sessions/11.2.cli-sessions.md` | `~/Documents/out/mixed-meridian-vault-session/` | — |
| `research/interactive/` | `~/Developer/knowledge/adhoc-interactive-research-20261104/` | — |
| `_intake/` | Decryptions performed this session | EMERGENCY tar contained an empty manifest (`[]`) — a placeholder, not lost data |

## Still locked

- `~/Documents/out/mixed-MERIDIAN-desktop/ARCHIVE-history-*.agepart` (194 MB, original git
  history + canonical inventory) — needs `meridian.agekey` + `recovery.json`
  (MacBook: `/Users/agent/Documents/MERIDIAN-recovery-20261101/`). Not found on this machine
  or Mini-Dump.
- `~/Developer/obelisk/encrypted-repo-preservation/obelisk-repo-full.tar.age` — Obelisk
  scope, not Meridian; decryptable with the same preservation key on demand.

## Deletions this session (Will's rule: verified duplicates, no dependencies)

- `~/Documents/out/active-corral-snapshot-20261104-0233/` — 962 of 966 files byte-identical
  to the live corral (hash-verified). The 4 unique files preserved at
  `~/Documents/out/snapshot-unique-files-20261105/`.
- `~/Documents/out/corral-workspace-preservation-20261104-0827/` — 1458 of 1462 identical.
  Same 4 unique files preserved alongside.
- `__MACOSX` zip junk inside `_intake/`.

## Known remaining duplicates (kept deliberately)

- The flat pile at `~/Documents/out/mixed-MERIDIAN-desktop/` (2 GB) is the byte-preserved
  occurrence set and its own git repo. `notes/` draws from it; both stay.
- `~/Developer/knowledge/recovered-source-notes/` and `adhoc-download-notes-20261104/`
  ("\* 2.md") are working/iCloud occurrences of the same notes. Small; left as evidence of
  the recovery path.
- The Obelisk corral keeps its own copies of the three `meridian-*` primaries.

---

## Dedupe log (2026-11-05, second pass)

Verified byte-identical by hash, canonical copy kept, duplicate removed:

| Removed | Kept | Note |
|---|---|---|
| `_intake/founder-MERIDIAN-READY/MERIDIAN-READY/` (1,269 files) | `collection/MERIDIAN-READY/` | diff -rq clean; original zip + receipts retained in `_intake/` |
| `_intake/founder-MERIDIAN-READY/__MACOSX/` | — | macOS resource-fork junk |
| `obelisk-interface/meridian-axiom.md` | `notes/axiom.md` | sha256 match |
| `obelisk-interface/meridian-methods.md` | `notes/methods.md` | sha256 match (empty stub) |
| `obelisk-interface/meridian-why-test-obelisk.md` | `notes/2026-10-18-why-test-obelisk.md` | sha256 match |

Deliberately **not** deduped: `notes/causarum-cognito-split/` (byte-identity is the
classificatory gesture itself — see MEANING.md §3); `collection/` vs `deliberation/`
overlap (collection is the sealed evidence snapshot, kept manifest-intact); zero-byte
stubs and logs that collide on hash; `runs/` artifacts.

Added: `analysis/` — the two 2026-11-05 swarm waves (letta/auto-fast; 9 + 5 agents),
extracted whole from the workflow journals, prompts included. wave2-adoption-hunter timed
out (10 min) and is marked incomplete.

Version note: the repo's `notes/axiom.md` is the latest edit (with `[[Transcendentalia]]`
wikilink brackets). Older byte-variants exist at `out/icloud-apps-and-root/CANONICBLISKAL/
HUMAN_HERE/self/axiom.md` (no brackets, Oct 31 21:18) and `Developer/knowledge/adhoc-
download-notes-20261104/axiom 2.md`; `alpha.md` has a Capacities export twin at
`out/desktop-recovery-20261104/Shia Alpha.md` (same essay, export formatting). All
variants left in place outside this repo.
