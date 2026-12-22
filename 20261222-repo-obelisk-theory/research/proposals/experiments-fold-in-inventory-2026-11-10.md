# Experiment fold-in inventory

Inspected 2026-11-09 evening local time (2026-11-10 UTC). Read-only. Nothing was moved, deleted, or committed. Counts below were taken with directory walks on this machine: regular-file counts and summed file sizes (`st_size`), not an inherited `du` figure. A symlink is not counted as a file. `.DS_Store` is called out because it is the only thing that makes the big copies disagree.

Two premises in the task do not hold, and they change what a fold-in has to copy.

The nine names are not one export. `fed-dual-mandate` and `enterprise-ai-fde` live in `obelisk-experiments-20261012`. `blm`, `kibbutz`, `waco`, `fbi`, `church`, `board`, and `brands` live in a separate system-cycle packet, `3d-snapshot/research`. That packet is not inside the export. Copying the export alone repeats the miss.

The provenance page's "two external copies" is stale. `/Users/will/Developer/obelisk/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012/` is absent. The directory was relocated. Seven full trees are on disk. Two of them are the original 2026-11-04 directories, still carrying the inodes recorded in `research/arkenos-reviews/experiment-path-provenance.md`: inode `1159546` (the then-primary tree) and inode `1263336` (the then-archive tree), both on device `16777229`.

`/Volumes/Mini-Dump` is mounted. `~/.hermes`, `~/exports`, `/Users/founder`, `/Users/founder/.hermes`, and `/Users/founder/exports` are absent. The dossier README's original run path, `/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/`, is absent with that home. `/Volumes/Seagate` and `~/Downloads` are present and not readable from this session (permission denied), so this inventory does not cover them. Desktop, Developer, Documents/Archives, Mini-Dump, and Canonicle-Eval-Backup were walked.

The phrase "conditional research specification, not theory adoption" does not occur in the BLM files. The nearest self-flags are quoted under that case. Do not invent the missing sentence as the file's status line.

Whole-tree SHA-256 of the 23 GB export was not recomputed. What was checked: every relative path and size, excluding `.DS_Store`, across all seven trees (zero mismatches), and SHA-256 of the 22 files in the provenance mapping (identical in all seven, and identical to the hashes printed in that page, P08–P29). Rollup of those 22 digests: `e37c30ec5bc79f2ee8c6976a3efb721f4e77c49195ee2f9794733ee7b7bee505`.

## Complete experiment list

Nothing in this list is in the repo. The live checkout has no `experiments/` directory, no `research/runs/`, and no `research/sealed-20260923/`. `/.arkenos/artifacts` in the checkout exists and is empty. "Cited" means a tracked file names the case or a file inside it. "Missing" means the bytes are not in the checkout.

### The export container

`obelisk-experiments-20261012` is the 2026-10-12 application export. Its own `BRIEF.md` says the folder is `~/exports/obelisk-experiments-20261012/` and that nothing in it goes to a repository until ordered. That home is gone. The tree survived.

Content identity, excluding `.DS_Store`: **68,996 regular files, 23,029,694,536 bytes** (21.45 GiB), the same path-and-size manifest in every copy below. Each full tree also has **9,552 directories, 64 symlinks (55 broken, 9 live)**. The 55 broken links point at `/Users/founder/exports/...`. The 9 live links are `python3` interpreters. There are **1,774 zero-byte regular files**, mostly launcher logs. They are present and empty, not absent.

| Copy | Path | Inode | Files including `.DS_Store` | Bytes including `.DS_Store` | 22 cited files |
| --- | --- | --- | --- | --- | --- |
| Documents eval-backup (the path named in the task) | `/Users/will/Documents/Archives/Obelisk/eval-backup-experiments/obelisk-experiments-20261012` | 2026140 | 69,004 | 23,029,723,224 | 22/22 |
| Original-desktop relocation | `/Users/will/Documents/Archives/Obelisk/recovery-collection/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012` | 578640 | 69,004 | 23,029,723,224 | 22/22 |
| 2026-11-04 primary (`E`) | `/Users/will/Documents/Archives/Obelisk/recovery-collection/corralled-material/experiments/obelisk-experiments-20261012` | **1159546** | 69,004 | 23,029,723,224 | 22/22 |
| Canonicle-Eval-Backup `exports/` | `/Volumes/Canonicle-Eval-Backup/exports/obelisk-experiments-20261012` | 919691 | 68,998 | 23,029,708,880 | 22/22 |
| 2026-11-04 archive (`A`), nested one level down | `/Users/will/Documents/Archives/Obelisk/recovery-collection/corralled-eval-exports/obelisk-experiments-20261012/obelisk-experiments-20261012` | **1263336** | 68,998 | 23,029,708,880 | 22/22 |
| Mini-Dump offload | `/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports/obelisk-experiments-20261012` | 631417 | 69,014 | 23,029,815,440 | 22/22 |
| Canonicle `obelisk-exp` | `/Volumes/Canonicle-Eval-Backup/New Folder With Items/obelisk-exp/obelisk-experiments-20261012` | 675175 | 69,016 | 23,029,821,592 | 22/22 |

The parent `corralled-eval-exports/obelisk-experiments-20261012/` also contains empty `fed-dual-mandate/` and `enterprise-ai-fde/` directories (0 files). Those are shells. The real tree is the nested directory with inode 1263336. Do not fold the shells.

Shared files at the export root, present in every full copy: `BRIEF.md` (4,296), `IDEAS.md` (12,733), `LESSONS.md` (14,311), `PROTOCOL.md` (3,176), `REPO-ARCHITECTURE.md` (5,130), `REPO-PLAN.md` (4,257), and `history/` (3 files, 18,315 bytes: the pre-sources design, plan, and `declarations.yaml`). `PROTOCOL.md` is labeled **PROPOSED**. `LESSONS.md` and `PROTOCOL.md` are cited. The repo does not contain them.

`history/` is archived, cited only as "the pre-edit copy" from the Fed design, and missing from the repo.

### fed-dual-mandate

Archived. Cited. Missing from the repo.

On the Documents eval-backup copy: **68,991 regular files, 23,029,632,106 bytes**, inside `fed-dual-mandate/`. Same content manifest as the other six full trees. Top of the case is the design layer (`EXPERIMENT-DESIGN.md`, `DECISIONS.md`, `declarations.yaml`, `SOURCES.md`, `MEASURABLES.md`, `ADVICE-20261013.md`, `HERMES-PROMPT-deep-research.md`) plus `deep-research/`.

`deep-research/` is where the bulk is. Largest children:

| Child | Files | Bytes |
| --- | ---: | ---: |
| `real-data-v2/` | 48,014 | 21,223,290,840 |
| `stage1a-run/` | 4,545 | 885,459,947 |
| `real-data-v1/` | 9,735 | 602,226,458 |
| `preparation-v2/` | 3,038 | 156,595,441 |
| `preparation/` | 3,075 | 125,456,184 |
| `toolkit-repair/` | 152 | 9,425,943 |
| `wave3/` | 82 | 9,169,601 |
| `wave2/` | 83 | 9,060,324 |

Inside `real-data-v2/`, two directories are most of the disk: `run-pan/` (5,231 files, 10,264,879,933 bytes) and `raw/` (4,362 files, 9,015,827,481 bytes). The cited run files are small by comparison. `run1/REPORT.md` is 21,099 bytes. `run1/RESULT.json` is 375,827 bytes.

Status, from the files, not from this inventory: `EXPERIMENT-DESIGN.md` opens **DRAFT**, every declaration PROPOSED until Will approves it, and "an application, not theory." `DECISIONS.md` records some application declarations as **DECIDED** by Will's words (D1, D3a, D3b) and leaves others PROPOSED. It also says the later ledger is `deep-research/DECISIONS-AFTER-RESEARCH.md`. `design/PROGRAM-DESIGN.md` line 42 and `design/PROGRAM-DESIGN-SOURCES.md` line 42 call the real-data run **held, not released**. That design file is itself a proposal ("PROPOSAL, not ruled"). The held label is the one the repo already uses. The tree on disk is larger than run 1: v2 runs, stage-1a, and preparation are in the archive and are not released by that sentence.

The 20 Fed files in the 22-file mapping are all present as regular files in every full copy. Their hashes match the provenance page.

### enterprise-ai-fde

Archived. Cited. Missing from the repo.

**3 files, 18,656 bytes** in every full copy: `APPLICATION-DESIGN.md` (4,933), `BRIEF.md` (6,013), `DECISIONS.md` (7,710). No data directory.

`APPLICATION-DESIGN.md` opens **DRAFT. Every declaration is PROPOSED until Will says yes.** It says no data has been read and no tooling has been built, and that it is an application, not theory. The repo cites `APPLICATION-DESIGN.md` (empirical audit and the provenance mapping) and, separately, `DECISIONS.md` lines 45–60 in `sources/intake/backup-content-review-20261104.md`, as a proposed reading awaiting confirmation. A one-file fragment, `DECISIONS.md` only (7,710 bytes), also sits at `/Volumes/Canonicle-Eval-Backup/exports/morning-roadmap-20261014/evidence/sources/applications/enterprise-ai-fde/`. That fragment is not the case.

### The seven system-cycle dossiers

These seven are one packet, not seven exports. The packet README calls it a story-and-mapping research packet with illustrative branches, not a historically calibrated dataset, a causal model, or a viewer simulation. Frozen theory source named in that README: `55269c9d77cdb2b30f4317445f35c5265f4f9b50`. The README says the downloaded bundle excludes native launch machinery, and that the original full run was at the absent founder Hermes path above.

Five copies. Each is **419 regular files, 8,830,339 bytes**. README SHA-256 prefix `ad7763bbbdca18fb` and `BUNDLE-MANIFEST.json` prefix `3f4e53931abbc1c7` match across all five. Not on Mini-Dump. Not on Canonicle-Eval-Backup. Not in the repo.

| Copy | Path |
| --- | --- |
| Task path (use this as the canonical one) | `/Users/will/Documents/Archives/obelisk-research-material/runs-archive-intermediates/runs-archive/20261104-program-inspection/3d-snapshot/research` |
| Recovered inspection repo | `/Users/will/Documents/Archives/Obelisk/recovery-collection/recovered-inspection-repositories/3d-snapshot/research` |
| Corral research run | `/Users/will/Documents/Archives/Obelisk/recovery-collection/recovered-corral-research-20261104-0323/.arkenos/runs/20261104-program-inspection/3d-snapshot/research` |
| Corralled `oblsk3d` | `/Users/will/Documents/Archives/Obelisk/recovery-collection/corralled-material/repos/oblsk3d/research` |
| Live-workspace recovery | `/Users/will/Documents/Archives/Obelisk/recovery-collection/recovered-live-workspace-20261104-0725/.arkenos/runs/20261104-program-inspection/3d-snapshot/research` |

The packet is cited as a packet, not by case name. `research/arkenos-reviews/obelisk-program-review.md` line 29 links `README.md` and `FINAL-REVIEW.md` under `../runs/20261104-program-inspection/3d-snapshot/research/`. Those links do not resolve in the repo. They do resolve in the archive path above. None of `blm`, `kibbutz`, or `waco` appears in tracked markdown or JSON. The case names are inside the packet, which the repo does not hold.

Fold the whole `research/` directory. The case folders are the minority of the bytes. Shared material is the rest: `STORIES.md` (60,323), `normalized/` (7 files, 1,551,878), `checker-input/` (118 files, 2,581,431), `checks/` (36 files, 487,827), `checker-receipts/` (9 files, 70,187), `parent-replay/` (11 files, 133,661), `inputs/` (6 files, 287,292), plus `COMMON.md`, `GEOMETRY.md`, `FINAL-REVIEW.md`, and the three Python checkers. `checker-receipts/` contains `waco`, `brands`, `church`, `fbi`, and `MANIFEST.json`. It does not contain `blm`, `kibbutz`, or `board`. Those three cases are still in the packet under their own names; their checker receipts were not a separate directory.

Per-case directories, same numbers in the canonical packet:

| Case | Files | Bytes | Status line in `STORIES.md` | Archived | Cited by name | In repo |
| --- | ---: | ---: | --- | --- | --- | --- |
| blm | 30 | 338,114 | Source-grounded local ecology, 2015–2023; not the whole movement or one nonprofit. Candidate reference, neither founder-approved nor assumed operative. | yes | no (packet only) | missing |
| kibbutz | 31 | 400,192 | Source-grounded synthetic composite, not one measured historical kibbutz. | yes | no | missing |
| waco | 30 | 453,227 | Historical episode with contested claims and unknown post-fire state. | yes | no | missing |
| fbi | 32 | 523,841 | Bounded institutional history, 1947–1976; not a claim McCarthy and the FBI are identical. | yes | no | missing |
| church | 29 | 452,385 | Constructed local story; not an observed congregation. | yes | no | missing |
| board | 31 | 617,957 | Constructed local story; no authorized pilot before the scandal. | yes | no | missing |
| brands | 33 | 675,663 | Two distinct historical systems and invocations; Jaguar commercial endpoint remains open. | yes | no | missing |

BLM's own signoff, `blm/top/MATCHED-REPORT.md`: "an application scenario, not theory adoption or historical coordinate calibration." `blm/bottom/REPORT.md`: the single invocation is "a conditional scenario, not an empirical L1 determination." `STORIES.md` says the reference is an application proposal, not a newly adopted theory ruling. That is the self-flag. It is not the sentence "conditional research specification."

`3d-snapshot/` itself is the same 419 files and 8,830,339 bytes as `research/`. There is no second payload beside `research/`.

## Dangling citations

A path is dangling when it does not exist as written: not as an absolute path, not from the repo root, and not from the citing file. Abbreviations `E`, `F`, `O`, `A`, and `M` in the provenance page are the dead 2026-11-04 workspace (`/Users/will/obelisk-meridian-corral`, absent), not extra files. They expand to the same missing roots as the literal paths below. Where the bytes survive, the archive path is in the previous section.

### The 22-file mapping, and the links that point at it

None of these resolve in the checkout. All 22 files exist in each of the seven export copies, with the hashes recorded in the provenance page.

| Cited path | Citing lines | Survives as |
| --- | --- | --- |
| `~/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md` | `design/PROGRAM-DESIGN-SOURCES.md:42` | the same relative path inside every export copy |
| `exports/obelisk-experiments-20261012/fed-dual-mandate/.../run1/REPORT.md` (ellipsis, not a literal path) | `design/PROGRAM-DESIGN.md:42` | `.../real-data-v1/run1/REPORT.md` |
| `obelisk/experiments/obelisk-experiments-20261012/` and `canonicle-eval-backup/exports/obelisk-experiments-20261012/` | `experiment-path-provenance.md:12-16, 26-27, 39, 41, 481`; `empirical-audit.md:17` | the seven copies; the workspace prefixes are gone |
| `obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/` | `experiment-path-provenance.md:16, 29, 481` | inode 1263336, the nested archive copy |
| `/Users/will/Developer/obelisk/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012/` | `experiment-path-provenance.md:484` | absent at that path; relocated to `recovery-collection/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012` |
| `/Users/will/obelisk-meridian-corral` and the experiments path under it | `experiment-path-provenance.md:20, 403, 422` | absent |
| `/Users/founder/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b04/deepseek/answer.json` | `experiment-path-provenance.md:456` | absent; this is the representative broken symlink target. The founder home is gone |
| `../../obelisk/experiments/obelisk-experiments-20261012/PROTOCOL.md` | `empirical-audit.md:198` | `PROTOCOL.md` |
| `.../enterprise-ai-fde/APPLICATION-DESIGN.md` | `empirical-audit.md:199`; shorthand also `empirical-audit.md:29`, `experiment-path-provenance.md:45` | that file |
| `.../real-data-v1/run1/REPORT.md` and `RESULT.json` | `empirical-audit.md:200`; provenance P20–P21 | those files |
| `.../placement-identification-v2/REPORT.md` and `IDENTIFICATION-RESULT.json` | `empirical-audit.md:201`; provenance P11–P12 | those files |
| `.../placement-order-release-v1/REPORT.md` | `empirical-audit.md:202`; provenance P18. `ORDER-RELEASE.json` is in the mapping (P19) and is not one of the audit's markdown links | those files |
| `.../run-a1/A1-DISCLOSURES.md` | `empirical-audit.md:203`; provenance P24. `A1-SUMMARY.json` is P23, cited in shorthand at `empirical-audit.md:70` | those files |
| `.../run-b/ANALYSIS-B.json` | `empirical-audit.md:204`, `obelisk-program-review.md:33`. Also `RUN-PLAN-B.md`, `FIT-B.json`, `analyze_b.py` in the mapping | those files |
| `.../run-c/ANN-REPORT.json` | `empirical-audit.md:205`. Also `ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md` and `ISSUE-35-C-SENSITIVITIES-CLOSED.md` | those files |
| `.../run-pan/controls/CONTROL-PREFLIGHT-2.json` | `empirical-audit.md:206`. Also `ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md` | those files |
| `.../stance/SENSITIVITY-SUMMARY.json` | `empirical-audit.md:207` | that file |
| `.../real-data-v1/run1/HYPOTHESES.json` | shorthand `empirical-audit.md:29`; provenance P09 | that file |
| `.../real-data-v1/run1/execution/run1-b00/openai/answer.json` | provenance P22, from `empirical-audit.md:57` | that file |
| `../../obelisk/experiments/obelisk-experiments-20261012/LESSONS.md` | `obelisk-program-review.md:32` | `LESSONS.md` |
| `.arkenos/runs/empirical-audit-20261104/validation.json` | `experiment-path-provenance.md:65`; `empirical-audit.md:211` | not found at that path in the checkout |

The Mini-Dump path in the provenance page at line 485 does resolve: `/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports/obelisk-experiments-20261012/`. It is one of the seven copies, not a dangling citation.

### System-cycle packet and the inspection run that cites it

These links are written as if `research/runs/20261104-program-inspection/` were in the repo. That directory is absent. The files are in `/Users/will/Documents/Archives/obelisk-research-material/runs-archive-intermediates/runs-archive/20261104-program-inspection/`.

| Cited from `obelisk-program-review.md` | Line | Archive file | Size |
| --- | --- | --- | --- |
| `3d-snapshot/research/README.md` | 29 | present | 2,109 |
| `3d-snapshot/research/FINAL-REVIEW.md` | 29 | present | 9,638 |
| `public-snapshot/theory/THEORY.md` | 27 | present | 14,702 |
| `public-snapshot/docs/RESEARCH.md` | 28 | present | 6,171 |
| `public-snapshot/package/src/obelisk/geometry.py` | 30 | present | 5,937 |
| `public-snapshot/package/tests/test_drawing.py` | 30 | present | 6,471 |
| `Obelisk_real-README.md` | 34 | present | 5,876 |

`public-snapshot/` is **144 files, 1,569,823 bytes**. It is cited and missing from the repo. It is not one of the nine cases.

### The provenance evidence bundle is not in the repo either

`experiment-path-provenance.md` links `research/runs/experiment-path-provenance-20261104/` for `mapping.json`, `verification.json`, `path-checks.txt`, `path-checks.sh`, `inspect.sh`, `configuration.json`, `audit-inspected.md`, `content-find.txt`, `git-evidence.txt`, `mounts.txt`, `obelisk-top3.txt`, `repositories.txt`, and `additional-evidence.txt` (lines 20, 69, 417, 425, 449, 459, 463, 487, 498). None of those resolve in the checkout.

They are on disk: `/Users/will/Documents/Archives/obelisk-research-material/runs-archive-intermediates/runs-archive/experiment-path-provenance-20261104/` — **17 files, 345,393 bytes**, including `mapping.json` (19,540) and `verification.json` (563).

### Other locators in the same five files that do not resolve

These are not the nine cases. They are still cited paths with no file at the cited location. Several are names the design doc already marks as outside this repository, or as a layout that was proposed and not built.

| Path | Lines | Note |
| --- | --- | --- |
| `../../obelisk/archives/canonicle-eval-backup/exports/obelisk-research-20261011/HYPOTHESES.md` | `obelisk-program-review.md:31` | Absent in the repo. Present at both `/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports/obelisk-research-20261011/HYPOTHESES.md` and `/Volumes/Canonicle-Eval-Backup/exports/obelisk-research-20261011/HYPOTHESES.md` (6,274 bytes each) |
| `mini-dump/mac-dump-20261101/Developer/obelisk/research/` plus `examples/radial-clearance/` and `insular-local-groups/` | `empirical-audit.md:15`; `experiment-path-provenance.md:30, 36-38` | The literal workspace path is gone. `/Volumes/Mini-Dump/mac-dump-20261101/Developer/obelisk/research/` exists. The two leaves are empty directories. The research directory's only file is `.DS_Store` |
| `~/.hermes/profiles/ideate/cache/testing-environment-wiki-20261003/model.json` | `PROGRAM-DESIGN-SOURCES.md:38` | `~/.hermes` is absent |
| `~/.hermes/profiles/packet-review/packet-catalog/founder-record/<thread>.jsonl` | `PROGRAM-DESIGN-SOURCES.md:43` | Same, and `<thread>` is a placeholder |
| `experiments/README.md`, `experiments/register/applications/README.md`, and the `oversight/experiments/...` twins | `PROGRAM-DESIGN-SOURCES.md:28` | The file says these are canonicle paths, not in this repository |
| `oversight/obelisk/theory/CURRENT-POSITION.md` | `PROGRAM-DESIGN.md:29`; `PROGRAM-DESIGN-SOURCES.md:25` | Not in this checkout under that path |
| `oversight/obelisk/theory/formalization/STATUS.md`, `formalization/RULES.md` | `PROGRAM-DESIGN.md:29`; `PROGRAM-DESIGN-SOURCES.md:31` | Not at those paths |
| `oversight/records/obelisk/research-20261012/` and its `HYPOTHESES.md`, `EXTENSIONS.md`, `QUESTIONS.md` | `PROGRAM-DESIGN.md:140, 406, 415-417`; `PROGRAM-DESIGN-SOURCES.md:32` | Not at those paths |
| `oversight/records/obelisk/CONJECTURE.md` | `PROGRAM-DESIGN-SOURCES.md:33` | Not at that path |
| `oversight/records/obelisk/research/sealed-20260923/` and `research/sealed-20260923/` including `RESULTS.md`, `semantic-v1`, `semantic-v2/RESULTS.md`, `semantic-source-erratum/ERRATUM.md`, `semantic-source-erratum/current-decision-020.md` | `PROGRAM-DESIGN.md:39-40, 44, 80, 241, 277, 298, 421`; `PROGRAM-DESIGN-SOURCES.md:34` | `research/sealed-20260923` is absent in this checkout |
| `oversight/library/seats/LIBRARY-BOUNDARY-20261012.md`, `oversight/library/seats/relevance/obelisk-tags.jsonl`, `oversight/library/sources/catalog/advisor-capture/manifest.jsonl` | `PROGRAM-DESIGN.md:507, 515, 523, 571` | Not at those paths |
| `references/theory-discussion-rules.md` | `PROGRAM-DESIGN.md:362, 452`; `PROGRAM-DESIGN-SOURCES.md:44` | Not at that path |
| Proposed record names: `hypotheses/`, `lessons/`, `experiments/E-NNN-<slug>/`, `theory/conjectures/C-NNN-<slug>.md`, `theory/changes/TC-NNN-<slug>.md`, `proofs/claim-map.json` as a bare relative | `PROGRAM-DESIGN.md:19, 100-103, 397-398, 418, 431, 437, 582, 598, 629, 641, 654` | Design names for a layout that was not built. `theory/proofs/claim-map.json` does exist (177,778 bytes) and is a different path |

`obelisk/README.md`, cited at `empirical-audit.md:17` and `experiment-path-provenance.md:42`, does not resolve. The checkout's `README.md` is at the repo root, not under `obelisk/`.

## Gap table

"Cited" is the five tracked documents named in the task, plus the rest of the checkout where a case name was searched. "Archive holds" is what was measured. "Delta" is cited surface versus bytes on disk.

| Case | Cited in the repo? | Archive holds it? | In the checkout? | Delta |
| --- | --- | --- | --- | --- |
| blm | Only as part of the system-cycle packet link (`obelisk-program-review.md:29`). The name `blm` is not in tracked markdown or JSON. | Yes. 30 files, 338,114 bytes, inside the 419-file packet, five copies. | No | The whole case, plus its rows in `STORIES.md`, `normalized/blm.json`, and `checker-input/blm/`. No checker-receipts directory for this case. |
| kibbutz | Packet link only. Name not in tracked markdown or JSON. | Yes. 31 files, 400,192 bytes. Five copies. | No | The whole case and its shared-packet rows. No checker-receipts directory. |
| waco | Packet link only. | Yes. 30 files, 453,227 bytes. Five copies. | No | The whole case and its shared-packet rows. A `checker-receipts/waco/` directory does exist. |
| fbi | Packet link only. | Yes. 32 files, 523,841 bytes. Five copies. | No | The whole case and its shared-packet rows, including `checker-receipts/fbi/`. |
| church | Packet link only. | Yes. 29 files, 452,385 bytes. Five copies. | No | The whole case and its shared-packet rows, including `checker-receipts/church/`. |
| board | Packet link only. | Yes. 31 files, 617,957 bytes. Five copies. | No | The whole case and its shared-packet rows. No checker-receipts directory. |
| brands | Packet link only. | Yes. 33 files, 675,663 bytes. Five copies. | No | The whole case and its shared-packet rows, including `checker-receipts/brands/`. |
| fed-dual-mandate | Yes. Run 1 is cited as held, not released (`PROGRAM-DESIGN.md:42`, `PROGRAM-DESIGN-SOURCES.md:42`). The audit and provenance page cite 20 files under `fed-dual-mandate/` plus the shared protocol. | Yes. 68,991 files, 23,029,632,106 bytes, seven copies, 22/22 cited files hash-identical. | No | Cited slice is a few hundred kilobytes. The archive also holds v2, stage-1a, preparation, waves, and about 21 GB under `real-data-v2/`. Those are not what "held, not released" describes, and they are not in the repo. |
| enterprise-ai-fde | Yes. `APPLICATION-DESIGN.md` in the audit and the provenance mapping. `DECISIONS.md` lines 45–60 in `sources/intake/backup-content-review-20261104.md`. | Yes. 3 files, 18,656 bytes, in every full export copy. Plus a 7,710-byte `DECISIONS.md` fragment under morning-roadmap. | No | The cited design file is one of three. `BRIEF.md` is uncited. The case is still a draft with no data. |

Shared export files sit in the same gap. `PROTOCOL.md` and `LESSONS.md` are cited and missing. `BRIEF.md`, `IDEAS.md`, `REPO-PLAN.md`, `REPO-ARCHITECTURE.md`, and `history/` are in every copy and are easy to drop if a fold-in copies only the two case directories.

## Overlooked content

Not one of the nine, and still the kind of thing a case-name search misses.

**Empty second offload.** `/Volumes/Mini-Dump/Exports-Offload-20261103T202422Z/` contains only `intent.json` (247 bytes). The completed offload is `Exports-Offload-20261103T202625Z`. Its `intent.json` says the source was `/Users/founder/exports` and the destination is the Mini-Dump tree. That source is gone. Canonicle-Eval-Backup still has a full `exports/` directory (52 children, dated through 2026-10-31), which is a wider tree than the offload. The offload kept the Obelisk export directories, not the personal ones (job-hunt, resume, and the rest). Those personal directories are outside this fold-in.

**Sibling Obelisk exports** beside the experiments directory. Same names and the same file counts on Mini-Dump and on Canonicle-Eval-Backup `exports/`, except the record tree differs by 2,048 bytes. The experiment `BRIEF.md` tells the reader to read these and not write to them.

| Sibling | Files | Bytes (Mini-Dump offload) |
| --- | ---: | ---: |
| `.retained-20261014` | 410 | 43,516,114 |
| `obelisk-formalization-20261011` | 29 | 331,650 |
| `obelisk-live-words-20261013` | 4,045 | 440,737,406 |
| `obelisk-parallel-build-20261013` | 45 | 665,092 |
| `obelisk-payload-selection-20261007T1036` | 110 | 20,183,114 |
| `obelisk-record-20261007T2248Z` | 29,859 | 11,351,593,185 |
| `obelisk-research-20261011` | 131 | 3,359,738 |
| `obelisk-viewer-integration-20261018` | 8,262 | 949,058,070 |

`corralled-eval-exports/obelisk-record-20261007T2248Z` is an empty directory (0 files). The record bytes are on Mini-Dump and Canonicle-Eval-Backup. This inventory did not diff these siblings against `theory/` or `sources/`. `sources/catalog.json` already points at some Mini-Dump record and research files. They are inputs and other work products, not extra cases of the nine.

The Documents eval-backup parent is a smaller sibling set: the experiments tree, `obelisk-formalization-20261011` (29 files, 331,650 bytes), `obelisk-l3-session-prompts-2026-09-23` (3 files, 37,876 bytes), and `obelisk-content-properties-tabled.md` (2,848 bytes). The same four are under `original-desktop-obelisk/obelisk-exp/`.

**`blm-everything-2728ef74`** is a viewer rebuild ("SB3D-12 — BLM walkthrough rebuilt from declared datapoints"), not the dossier. Nonempty copies:

| Path | Files | Bytes |
| --- | ---: | ---: |
| `icloud-20261101/.arkenos/artifacts/blm-everything-2728ef74` | 45 | 397,128 |
| `Documents/Archives/mac-dump-20261101/.../obelisk-repo/.arkenos/artifacts/blm-everything-2728ef74` | 45 | 397,128 |
| Mini-Dump `Desktop/arkenos-artifacts-280dd83921/.../blm-everything-2728ef74` | 26 | 3,819,894 |
| Mini-Dump `Desktop/blm-everything-2728ef74` | 90 | 4,467,112 |

Two further paths with that name are empty directories (0 files): the recovered-documents `obelisk-repo` artifacts tree, and Mini-Dump `Documents/obelisk/obelisk-repo/.arkenos/artifacts/blm-everything-2728ef74`.

**Other `.arkenos/artifacts` bundles.** The icloud tree and the mac-dump copy of it match: 96 files, 895,139 bytes, 20 children. The largest distinct bundle is Mini-Dump `Desktop/arkenos-artifacts-280dd83921/files/workspace/.arkenos/artifacts`: **201 files, 121,020,798 bytes**, 35 children. A second pair of trees, `recovered-indexed-sources` and `recovered-indexed-experiment-runs`, match each other at **128 files, 99,963,786 bytes**. Children that are experiment-shaped rather than portfolio pages:

| Bundle child | Where it is large | Files | Bytes |
| --- | --- | ---: | ---: |
| `d2-gain-experiment` | indexed-sources and the Desktop workspace bundle | 29 | 18,463,471 |
| `d2-collective-comparison` | same | 28 | 7,423,562 |
| `envelope-moments-verified` | same | 29 | 44,303,576 |
| `envelope-moments` | same | 8 | 21,469,096 |
| `kernel-excitation` | same | 2 | 38,506 |
| `activation-reading` | same | 3 | 33,955 |
| `obelisk-baseline-v4` | same | 4 | 573,496 |
| `radial-clearance-offline-b3f12572` | a CSS or HTML artifact, not the empty research example | 1 | 18,063 |
| `obelisk-workbench` | also `recovered-workbench/.arkenos/artifacts` (10 files, 9,969,824 bytes, including a zip) | 9 | 7,476,548 |

The icloud copies of `d2-gain-experiment` and `envelope-moments` are the small viewer shells (tens of kilobytes), not these large ones. Empty artifact directories, 0 files, are not backups: `recovered-developer-obelisk/.arkenos/artifacts`, `original-desktop-obelisk/.arkenos/artifacts`, Mini-Dump `mac-dump-20261101/Developer/obelisk/.arkenos/artifacts`, Mini-Dump `Documents/obelisk/.arkenos/artifacts`, and the checkout's own `.arkenos/artifacts`.

**Radial clearance and insular local groups**, as research examples, were not found with content. The Mini-Dump leaves cited by the audit are empty directories. The name `radial-clearance` otherwise appears as the offline viewer artifact above.

**Program-inspection neighbors** of the dossier, in the same run directory: `public-snapshot/` (144 files, 1,569,823 bytes), the three git bundles (`Obelisk_real.git`, `obelisk-public.git`, `oblsk3d.git`), and the provenance run (17 files, 345,393 bytes). The program review cites the public snapshot. It is missing from the repo.

**`recovered-oversight-experiment/`** is a small separate tree (`oversight/research/obelisk-coordinate-reader-harness` and `oversight/tests`). It is not one of the nine.

## Fold-in recommendation

Copy from one canonical tree per family. Do not merge the seven export copies. They match on content paths and sizes; their `.DS_Store` files differ, and that is the whole disagreement. Keep the broken symlinks as a recorded defect. Do not delete them to make the tree look clean, and do not follow them. They point at a home that is gone.

Leave the material labeled as application work. `design/PROGRAM-DESIGN.md` is a proposal, not a ruling. Folding files in does not adopt them, and it does not change `theory/`.

| Experiment | Copy from | Put it at | Status to write on the way in |
| --- | --- | --- | --- |
| Export root (`PROTOCOL.md`, `LESSONS.md`, `BRIEF.md`, `IDEAS.md`, the two repo notes, `history/`) | Documents eval-backup, or the inode-1159546 primary. Same content. | `research/experiments/obelisk-experiments-20261012/` | `PROTOCOL.md` stays **PROPOSED**. The root notes are session drafts. `REPO-PLAN.md` says the separate experiments repo was not created. |
| fed-dual-mandate | The same export copy, the whole `fed-dual-mandate/` directory, including `real-data-v2/raw`, `run-pan`, preparation, and the 1,774 empty logs. | `research/experiments/obelisk-experiments-20261012/fed-dual-mandate/` | **Held, not released. Application, not theory.** Design text that still says DRAFT or PROPOSED stays that. Declarations Will actually answered stay DECIDED as application declarations. Run 1 is the slice the design document held. v2 and stage-1a come in under the same held label, not as a new release and not as adopted results. |
| enterprise-ai-fde | The same export copy. Three files. Ignore the morning-roadmap fragment unless a diff says it differs. | `research/experiments/obelisk-experiments-20261012/enterprise-ai-fde/` | **DRAFT / PROPOSED. Application, not theory. No data read.** |
| blm | The canonical `3d-snapshot/research` packet, not a lone `blm/` folder and not `blm-everything-2728ef74`. | `research/experiments/system-cycles-20261031/` for the whole packet | **Application scenario, not theory adoption, not historical coordinate calibration.** Candidate reference, not founder-approved. The packet README's limit stands for every case: illustrative mapping, not a calibrated dataset. |
| kibbutz | Same packet. | same directory, `kibbutz/` | **Source-grounded synthetic composite, not one measured historical kibbutz.** Not theory. |
| waco | Same packet. | same directory, `waco/` | **Historical episode with contested claims and an unknown post-fire state.** Application proposal, not a theory ruling. |
| fbi | Same packet. | same directory, `fbi/` | **Bounded institutional history, 1947–1976.** Not a claim that McCarthy and the FBI are the same system. Not theory. |
| church | Same packet. | same directory, `church/` | **Constructed local story, not an observed congregation.** |
| board | Same packet. | same directory, `board/` | **Constructed local story.** The file says there was no authorized pilot before the scandal. |
| brands | Same packet. | same directory, `brands/` | **Two invocations, not one brand system.** Jaguar's commercial endpoint stays open. Not theory. |

The packet's shared files (`STORIES.md`, `normalized/`, `checker-input/`, `checks/`, `parent-replay/`, `GEOMETRY.md`, `FINAL-REVIEW.md`, `COMMON.md`) go with the seven directories. Splitting the cases out of the packet drops the checker inputs and the status lines.

`blm-everything-2728ef74` is a later viewer built from declared datapoints. If it is folded, it goes beside the packet as a viewer record, with the SB3D-12 run label, not as a second BLM case and not as the dossier.

The sibling exports (record, formalization, research, live-words, viewer integration) should not be swept in under the experiment label. They are the read-only inputs the brief names. They need their own pass. The public snapshot and the provenance run folder are small, cited, and currently dangling; they belong with the inspection record, not inside a case directory.

After the copy, the 22 cited paths can be re-pointed at `research/experiments/obelisk-experiments-20261012/...`, and the system-cycle links at `research/experiments/system-cycles-20261031/...`. That retarget is a separate edit. It is not done here.
