# Inventory of the Obelisk collection

Agent-written, 2026-12-22. The collection was sorted into topic folders after this inventory was made. Nothing collected was deleted, merged or changed. Places named below are the old ones; `where-things-moved.csv` gives the new ones. No script from the collected material was run and no proof was rechecked.

- `where-things-moved.csv`: all 800 moves, old place and new place
- `PROPOSED-LAYOUT.md`: the layout as it was proposed
- `original-checksums/`: the checksum lists that came with the collection. The paths in them are the old ones.
- `items.csv`: 1,062 rows, one per folder, study or zip, with topic, date, size and overlap
- `exact-duplicates.csv`: every group of files with identical content
- `tools/`: the scripts that made the lists, so they can be run again when more material arrives

## Setup checks

| Check | Result |
|---|---|
| Latest `main` | Pulled three times. The later pulls brought two newer sets of Codex recovery files (`3c7c332e`, `243185ca`). |
| Disk space | 53 GB free at the start, enough. |
| `./rejoin.sh` | All 6 files stored in pieces were rebuilt and passed. |
| Checksum lists | Every listed file that is here matches, including both lists that came inside the research and observatory repos. One listed file is absent on purpose: the older copy of the Codex zip in `drive-obelisk`. The files under `.git` in the research preview match under their new name, `dot-git`. |
| Zips | All opened in a scratch folder outside the repo, including zips inside zips. One Mac system leftover inside the Meridian zip could not be opened; it is not content. |

## Size

56,889 files, plus 53,567 more inside zips and other compressed files. Identical zips were opened once.

## What is here, newest first

"Newest date" is the last change recorded for the repo, or the newest date found inside or stored in the zip.

| Newest date | What | Where |
|---|---|---|
| Dec 22 | **Codex recovery.** Phone-screen recordings of Codex sessions from Dec 20 and 21, turned back into text, plus original files it matched. | `codex-recovery-master-drive-latest` with `codex-recovery-additions` (newer) |
| Dec 22 | **Survey of v6 to now, version 3.** An AI-made map of seven repos and the Drive folder. | `drive-obelisk` |
| Dec 21 to 22 | **Study dossiers.** About 20, mostly on outside open problems. Two are about the .obl language. | `drive-obelisk`, top level |
| Dec 20 | **The .obl language.** 14 stages from first blueprint to the direction study, with the conversation. | `repo-obelisk-obl-foundations` |
| Dec 20 | **Research portfolio.** 64 ranked programs, the audits behind them, and 524 study folders. | `repo-obelisk-research-20261220` |
| Dec 20 | **Observatory.** Background only. Billy says it is in many ways not the right interpretation. | `observatory-context-NOT-AUTHORITATIVE` |
| Dec 20 | **Notes from two exports.** 50 files. | `drive-exports-obelisk-parts` |
| Dec 17 | **v7 release package.** Nine papers and four Lean packages. | `repo-obelisk-v7-ship`, `repo-obelisk-palomar` |
| Dec 15 | **v6.** The main Lean proof repo. | `repo-obelisk-v6` |
| Dec 11 to 14 | **Working studies.** 89 folders and their zips. | `drive-obelisk/obelisk-v6-wt` |
| Dec 11 | **Five-paths work.** Six changes made on the MacBook on top of v6 as it was on Dec 10. | `this-mac/claude-science` |
| Dec 11, Dec 5, Dec 5 | **v4, v5, v3.** Each has some November material. | `repo-obelisk-v4`, `-v5`, `-v3` |
| Nov 24 and before | **Older versions.** quantum-obelisk, obelisk-theory, Meridian, oblsk3d, obelisk-public, Obelisk_real, and most of the MacBook notes. | `repo-*`, `this-mac/developer` |

`repo-oblsk` (Dec 18) is one line: "quantum reasoning language".

## By topic

Topics were assigned by folder names and titles, not by reading every study. Treat them as a first guess.

| Topic | Rows in `items.csv` |
|---|---|
| Exchange, witnesses and observers | 188 |
| Otherness and first principles | 139 |
| Outside open problems and papers | 127 |
| Earlier versions of the model | 114 |
| Memory, records and recovery of information | 95 |
| Gravity and charge | 59 |
| P vs NP and computation cost | 54 |
| .obl language | 45 |
| Whole-picture notes and reviews | 41 |
| Conversations and recovery | 41 |
| Observatory (background only) | 36 |
| Lean proof base (v6 to v7) | 25 |
| Apps and local tools | 18 |
| Meridian and wider ideas | 13 |
| Not sorted by topic yet | 67 |

## Exact duplicates

15,337 loose files are extra copies of another file here, in 8,811 groups. They take up only about 360 MB, so there is no need to delete anything to save space.

- **`repo-obelisk-palomar`** is fully contained in `repo-obelisk-v7-ship/palomar`.
- **`repo-oblsk3d`**: 293 of its 306 different files are also in `repo-obelisk-theory`.
- **Observatory and research portfolio** share 3,352 files. `BlindSpots62` is the same in both. `Pass62` is the same except for two extra files in the research copy.
- **Eight dossier zips in `drive-obelisk`** are also inside the Codex recovery zip.
- **Two zip pairs in `obelisk-v6-wt`** are the same file under two names: `Obelisk-light-inquiry` and `Obelisk-light-and-cell`; `Obelisk-Core-1.0.0-arm64` and `Obelisk-Core-Frozen-1.0.0-arm64`.
- **36 study folders ending in " 2"** match the folder without the number.
- **`five-paths/HANDOFF`** is a copy of `claude-science/HANDOFF`.

## Older and newer versions of the same thing

For this effort the latest counts as the greatest.

| Newer | Older |
|---|---|
| `new-in-3.26GB-version.zip`, read together with the other two recovery zips | the 1.69 GB additions, then the 1.4 GB zip. Each time only three index files changed; the rest is new. |
| Survey version 3 | versions 1 and 2 |
| `repo-obelisk-v6` (Dec 15) | the MacBook's v6 (Dec 10): 1,434 of its 1,550 files are the same, 116 changed later, none is missing from the newer copy |
| `repo-obelisk-theory` (Nov 18) | `obelisk-theory-main.zip` on the MacBook, which still has 98 files found nowhere else |
| `Obelisk-Memory-from-Composition-v3` | `-v2` |
| .obl direction and force studies, and the unified edition | the earlier .obl stages, in the order given in that repo's `EDITIONS.md` |
| v7 package, then v6 | v5, v4, v3, theory, public |

Three cautions:

- **Newer is not always fuller.** 80 working studies are in both `obelisk-v6-wt` (Dec 14) and the research portfolio (Dec 20). In 66 of them the Drive folder has everything the portfolio has, and usually more. Keep both.
- **A number in a name does not always mean a version.** `minimum-recovery 3` to `10`, `pair-memory 2` and `gravity-identity 2` hold different files from the folder without the number.
- **Five-paths is mostly in v6 already.** Of the 17 files it added or changed, 11 are identical in the Dec 15 copy and 6 differ. Those 6 were not compared by meaning.

## Missing or cut off

**Missing from this collection**

- **Most of the October raw record.** `repo-Obelisk_real` here is only the catalog. The record itself (176,178 entries by its own count) is in 18 download files, about 8 GB, attached to that GitHub repo, and those were not copied. This was not in the collection log.
- **On the Mac mini:** v8, most of the v7 source, `obelisk-core-frozen`, `qntm-oblsk`, the working folders and `open-probs`. Partial v7 copies are in the research portfolio and the observatory.
- **On the MacBook only:** `obelisk-v2`, the full 1.69 GB and 3.26 GB recovery zips (their contents are all here), and the two older zips.
- **On GitHub only:** repo history, other branches, and the archived `obelisk` repo.
- **Seven app zips:** `Obelisk-Local` 1.0.0 to 1.6.0. Only their checksum files are here.
- **226 sources the research portfolio lists but did not copy.** 102 are Codex session files.
- **The phone recordings behind the Codex recovery.** Its notes say they are saved in the ChatGPT Library.

**Cut off or incomplete**

- **Codex recovery:** 177 of 891 breaks between screens are still open, by its own count (version of 08:42 CST, Dec 22; it was 329 an hour earlier). Its earlier notes also say the 114-page Living Expression and later 179-, 243- and 271-page reports were not recovered.
- **.obl and portfolio conversations** stop at about 6:40 PM Central on Dec 20.
- **Two outside papers are cut-off PDFs:** `2609.37699.pdf` and `2612.02613.pdf`, in the portfolio's `obelisk-alpha-trajectory-20261220/sources`.
- **Five Google Docs shortcuts** hold no text. The text versions are in the matching zip.

**Not missing after all:** the Codex recovery lists seven files it could not get from the .obl repo. All seven are here and match.

**Log correction:** `repo-obelisk-research-20261220` is here (15,974 files) but has no row in `COLLECTION-LOG.md`. The log was left unchanged.

## Limits

- Dates found inside a file can belong to something it cites or plans, so they were capped at the repo's last change or the zip's own dates. `items.csv` says where each date comes from. 421 rows have only a "no later than" date, and 6 have none.
- The check for cut-off files covered PDF, PNG and JSON files only.
- Counts such as "breaks still open" come from the collected documents and were not rechecked.
