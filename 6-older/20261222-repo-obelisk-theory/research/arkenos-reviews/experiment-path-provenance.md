# Experiment path provenance

This page maps every source locator in the empirical audit to inspected workspace evidence, without modifying the audit or experiment files.

## Verdict

**The experiment citations are repairable by prefix remapping.** All **22 distinct experiment files** cited by the current audit exist as nonempty regular files under the primary replacement root; every one is byte-identical to the corresponding file in the archived export. The literal old root is absent, not an empty directory or stale symlink. The current audit already uses the primary replacement and documents relocation.

**Superseded by a later check on 2026-11-04:** the workspace replacement roots are absent again; see [Second disappearance](#second-disappearance-2026-11-04).

```text
canonicle-eval-backup/exports/obelisk-experiments-20261012/
  -> obelisk/experiments/obelisk-experiments-20261012/
```

A second regular-directory copy exists at `obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/`. It is a verified alternate for the 22 cited experiment files, not a certified identical whole-tree backup. (At the later check recorded below, this archive root was also absent.)

**Limits:** the mini-dump research directories exist but have no substantive files; their emptiness is not repaired by this experiment remapping. The primary export has 55 broken internal symlinks (and 9 live ones); none of the cited files is a symlink. No cited experiment artifact is missing, but whole-export completeness and the historical move operation itself remain unproved. — true as of the remapping inspection; the later check below found the workspace roots absent and the surviving copies external.

Inspected 2026-11-04 in `/Users/will/obelisk-meridian-corral`. Scope: path provenance, not scientific reanalysis. The audit was being finalized concurrently: its author appended a validation receipt during inspection. This inventory includes that new citation. The initial and final observed hashes and an inspected snapshot are retained in [run configuration](../runs/experiment-path-provenance-20261104/configuration.json) and [audit snapshot](../runs/experiment-path-provenance-20261104/audit-inspected.md). This task did not edit the audit.

## Mapping table

Prefixes below expand literally, relative to the workspace; audit E/F shorthand and contextual bare filenames are resolved in the table. The old-path column reconstructs the former export prefix, not a claim to have hashed its now-absent historical files.

- **O** = `canonicle-eval-backup/exports/obelisk-experiments-20261012`
- **E** = `obelisk/experiments/obelisk-experiments-20261012`
- **F** = `E/fed-dual-mandate/deep-research`
- **A** = `obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012`
- **M** = `mini-dump/mac-dump-20261101/Developer/obelisk/research`

Every unique resolved citation has a row; repeated locators share a row. All 12 Markdown source links are included. P01–P30 below contain actual command output for every row, including full expanded paths, file hashes, and archive comparisons. For a mapped file, archive `cmp` exit 0 means byte-identical.

| Audit locator (line) | Old path / cited location | Status | Current path / replacement | Evidence |
| --- | --- | --- | --- | --- |
| `mini-dump/mac-dump-20261101/Developer/obelisk/research/` (L15) | `M` | Exists; no substantive files | `M` | [P01](#p01) |
| `examples/radial-clearance/` (L15) | `M/examples/radial-clearance` | Exists; no substantive files | `M/examples/radial-clearance` | [P02](#p02) |
| `insular-local-groups/` (L15) | `M/insular-local-groups` | Exists; no substantive files | `M/insular-local-groups` | [P03](#p03) |
| `obelisk/experiments/obelisk-experiments-20261012/` (L17) | `O` | Exists; regular directory | `E` | [P04](#p04) |
| `E/fed-dual-mandate/deep-research/` (L17) | `O/fed-dual-mandate/deep-research` | Exists; regular directory | `F` | [P05](#p05) |
| `canonicle-eval-backup/exports/obelisk-experiments-20261012/` (L17) | `O` | Absent; found elsewhere | `E` | [P06](#p06) |
| `obelisk/README.md` (L17) | `obelisk/README.md` | Exists; regular file | `obelisk/README.md` | [P07](#p07) |
| `E/PROTOCOL.md` (L29) | `O/PROTOCOL.md` | Found elsewhere; regular file; archive identical | `E/PROTOCOL.md` | [P08](#p08) |
| `F/real-data-v1/run1/HYPOTHESES.json` (L29); `HYPOTHESES.json` (L59) | `O/fed-dual-mandate/deep-research/real-data-v1/run1/HYPOTHESES.json` | Found elsewhere; regular file; archive identical | `F/real-data-v1/run1/HYPOTHESES.json` | [P09](#p09) |
| `E/enterprise-ai-fde/APPLICATION-DESIGN.md` (L29) | `O/enterprise-ai-fde/APPLICATION-DESIGN.md` | Found elsewhere; regular file; archive identical | `E/enterprise-ai-fde/APPLICATION-DESIGN.md` | [P10](#p10) |
| `F/stage1a-run/placement-identification-v2/REPORT.md` (L37) | `O/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/REPORT.md` | Found elsewhere; regular file; archive identical | `F/stage1a-run/placement-identification-v2/REPORT.md` | [P11](#p11) |
| `IDENTIFICATION-RESULT.json` (L37) | `O/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/IDENTIFICATION-RESULT.json` | Found elsewhere; regular file; archive identical | `F/stage1a-run/placement-identification-v2/IDENTIFICATION-RESULT.json` | [P12](#p12) |
| `F/real-data-v2/run-b/RUN-PLAN-B.md` (L41) | `O/fed-dual-mandate/deep-research/real-data-v2/run-b/RUN-PLAN-B.md` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-b/RUN-PLAN-B.md` | [P13](#p13) |
| `FIT-B.json` (L41) | `O/fed-dual-mandate/deep-research/real-data-v2/run-b/FIT-B.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-b/FIT-B.json` | [P14](#p14) |
| `ANALYSIS-B.json` (L41) | `O/fed-dual-mandate/deep-research/real-data-v2/run-b/ANALYSIS-B.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-b/ANALYSIS-B.json` | [P15](#p15) |
| `run-b/analyze_b.py` (L41) | `O/fed-dual-mandate/deep-research/real-data-v2/run-b/analyze_b.py` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-b/analyze_b.py` | [P16](#p16) |
| `F/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md` (L43) | `O/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md` | [P17](#p17) |
| `F/stage1a-run/placement-order-release-v1/REPORT.md` (L47) | `O/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/REPORT.md` | Found elsewhere; regular file; archive identical | `F/stage1a-run/placement-order-release-v1/REPORT.md` | [P18](#p18) |
| `ORDER-RELEASE.json` (L47) | `O/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/ORDER-RELEASE.json` | Found elsewhere; regular file; archive identical | `F/stage1a-run/placement-order-release-v1/ORDER-RELEASE.json` | [P19](#p19) |
| `F/real-data-v1/run1/REPORT.md` (L55) | `O/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md` | Found elsewhere; regular file; archive identical | `F/real-data-v1/run1/REPORT.md` | [P20](#p20) |
| `RESULT.json` (L55) | `O/fed-dual-mandate/deep-research/real-data-v1/run1/RESULT.json` | Found elsewhere; regular file; archive identical | `F/real-data-v1/run1/RESULT.json` | [P21](#p21) |
| `execution/run1-b00/openai/answer.json` (L57) | `O/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b00/openai/answer.json` | Found elsewhere; regular file; archive identical | `F/real-data-v1/run1/execution/run1-b00/openai/answer.json` | [P22](#p22) |
| `F/real-data-v2/run-a1/A1-SUMMARY.json` (L70) | `O/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-SUMMARY.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-a1/A1-SUMMARY.json` | [P23](#p23) |
| `A1-DISCLOSURES.md` (L70) | `O/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-DISCLOSURES.md` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-a1/A1-DISCLOSURES.md` | [P24](#p24) |
| `F/real-data-v2/run-c/ANN-REPORT.json` (L72) | `O/fed-dual-mandate/deep-research/real-data-v2/run-c/ANN-REPORT.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-c/ANN-REPORT.json` | [P25](#p25) |
| `F/real-data-v2/stance/SENSITIVITY-SUMMARY.json` (L74) | `O/fed-dual-mandate/deep-research/real-data-v2/stance/SENSITIVITY-SUMMARY.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/stance/SENSITIVITY-SUMMARY.json` | [P26](#p26) |
| `run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md` (L74) | `O/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md` | [P27](#p27) |
| `F/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json` (L78) | `O/fed-dual-mandate/deep-research/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json` | [P28](#p28) |
| `run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md` (L80) | `O/fed-dual-mandate/deep-research/real-data-v2/run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md` | Found elsewhere; regular file; archive identical | `F/real-data-v2/run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md` | [P29](#p29) |
| `.arkenos/runs/empirical-audit-20261104/validation.json` (L162) | `.arkenos/runs/empirical-audit-20261104/validation.json` | Exists; regular file | `.arkenos/runs/empirical-audit-20261104/validation.json` | [P30](#p30) |

## Command evidence for each row

These outputs were captured by [path-checks.sh](../runs/experiment-path-provenance-20261104/path-checks.sh); the complete output is [path-checks.txt](../runs/experiment-path-provenance-20261104/path-checks.txt). Each section runs `ls -ld PATH`, tests `-L` and uses `readlink` only for links; files also use `shasum -a 256`, and experiment files use `cmp -s PRIMARY ARCHIVE`. No source writes occur. Expected negative checks (absent old root) are reported, not treated as unexplained failures.

### P01

```text
drwxr-xr-x  5 will  staff  160 Nov  1 10:57 mini-dump/mac-dump-20261101/Developer/obelisk/research
ls_exit=0
not_symlink
mini-dump/mac-dump-20261101/Developer/obelisk/research/.DS_Store
```

### P02

```text
drwxr-xr-x  2 will  staff  64 Nov  1 03:28 mini-dump/mac-dump-20261101/Developer/obelisk/research/examples/radial-clearance
ls_exit=0
not_symlink
```

### P03

```text
drwxr-xr-x  2 will  staff  64 Nov  1 03:28 mini-dump/mac-dump-20261101/Developer/obelisk/research/insular-local-groups
ls_exit=0
not_symlink
```

### P04

```text
drwxr-xr-x@ 12 will  staff  384 Nov  4 00:30 obelisk/experiments/obelisk-experiments-20261012
ls_exit=0
not_symlink
obelisk/experiments/obelisk-experiments-20261012/REPO-PLAN.md
obelisk/experiments/obelisk-experiments-20261012/.DS_Store
obelisk/experiments/obelisk-experiments-20261012/IDEAS.md
obelisk/experiments/obelisk-experiments-20261012/LESSONS.md
obelisk/experiments/obelisk-experiments-20261012/REPO-ARCHITECTURE.md
obelisk/experiments/obelisk-experiments-20261012/BRIEF.md
obelisk/experiments/obelisk-experiments-20261012/PROTOCOL.md
```

### P05

```text
drwxr-xr-x@ 121 will  staff  3872 Nov  4 00:30 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research
ls_exit=0
not_symlink
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/QUALIFICATION-STAGE-v1.md
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/package.py
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/activate-transferred-goal.py
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/verify-readers.py
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/Q12.md
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/verify-design-v1.py
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/Q02.md
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/L2-ERA-VERIFICATION.md
```

### P06

```text
ls: canonicle-eval-backup/exports/obelisk-experiments-20261012: No such file or directory
ls_exit=1
not_symlink
```

### P07

```text
-rw-r--r--  1 will  staff  1299 Nov  4 01:16 obelisk/README.md
ls_exit=0
not_symlink
0a68dbc3a6cd6309b8b426b39e74615f71c4a8b1e03ed9060e9a78c98010b593  obelisk/README.md
```

### P08

```text
-rw-r--r--@ 1 will  staff  3176 Oct 12 18:05 obelisk/experiments/obelisk-experiments-20261012/PROTOCOL.md
ls_exit=0
not_symlink
d871a48079da832324997bd79ff4aae98126f11b6a204249d609f42439241046  obelisk/experiments/obelisk-experiments-20261012/PROTOCOL.md
-rw-r--r--@ 1 will  staff  3176 Oct 12 18:05 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/PROTOCOL.md
archive_cmp_exit=0 (0=identical)
```

### P09

```text
-rw-r--r--@ 1 will  staff  4929 Oct 14 02:45 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/HYPOTHESES.json
ls_exit=0
not_symlink
2015f8c6327bf7a8064f987e5ec60b48e7a408f370b45329e0a33f078ea502d4  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/HYPOTHESES.json
-rw-r--r--@ 1 will  staff  4929 Oct 14 02:45 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/HYPOTHESES.json
archive_cmp_exit=0 (0=identical)
```

### P10

```text
-rw-r--r--@ 1 will  staff  4933 Oct 12 20:13 obelisk/experiments/obelisk-experiments-20261012/enterprise-ai-fde/APPLICATION-DESIGN.md
ls_exit=0
not_symlink
19dcf112d98f721cdcdb14c178a7c3eee1610cecf887855f43e191f08448aba3  obelisk/experiments/obelisk-experiments-20261012/enterprise-ai-fde/APPLICATION-DESIGN.md
-rw-r--r--@ 1 will  staff  4933 Oct 12 20:13 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/enterprise-ai-fde/APPLICATION-DESIGN.md
archive_cmp_exit=0 (0=identical)
```

### P11

```text
-rw-r--r--@ 1 will  staff  4744 Oct 14 01:06 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/REPORT.md
ls_exit=0
not_symlink
4a812366cd388f93f8ce41c23d40f7ba256ce8d823f4190e3d12ab1e374b4745  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/REPORT.md
-rw-r--r--@ 1 will  staff  4744 Oct 14 01:06 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/REPORT.md
archive_cmp_exit=0 (0=identical)
```

### P12

```text
-rw-r--r--@ 1 will  staff  47354 Oct 14 01:05 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/IDENTIFICATION-RESULT.json
ls_exit=0
not_symlink
740a0f0055768e570087834f3bb125be079a3af21d5dde615cc44483549b2040  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/IDENTIFICATION-RESULT.json
-rw-r--r--@ 1 will  staff  47354 Oct 14 01:05 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-identification-v2/IDENTIFICATION-RESULT.json
archive_cmp_exit=0 (0=identical)
```

### P13

```text
-rw-r--r--@ 1 will  staff  2971 Oct 15 20:58 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/RUN-PLAN-B.md
ls_exit=0
not_symlink
114bf2182c81380789f83a48ce02ba706dc30e21aa4949433800a4b8d058d990  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/RUN-PLAN-B.md
-rw-r--r--@ 1 will  staff  2971 Oct 15 20:58 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/RUN-PLAN-B.md
archive_cmp_exit=0 (0=identical)
```

### P14

```text
-rw-r--r--@ 1 will  staff  13541 Oct 16 12:44 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/FIT-B.json
ls_exit=0
not_symlink
02296ce9664cef32601b582b0db03bab8e08185ba404e1a4a8c5c0aea8d0523b  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/FIT-B.json
-rw-r--r--@ 1 will  staff  13541 Oct 16 12:44 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/FIT-B.json
archive_cmp_exit=0 (0=identical)
```

### P15

```text
-rw-r--r--  1 will  staff  16877 Oct 17 13:10 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/ANALYSIS-B.json
ls_exit=0
not_symlink
dbf9fbd8adb93b0c3c90410d55de79b1ae503a75f6bdc24da8e722f8065a5824  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/ANALYSIS-B.json
-rw-r--r--  1 will  staff  16877 Oct 17 13:10 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/ANALYSIS-B.json
archive_cmp_exit=0 (0=identical)
```

### P16

```text
-rw-r--r--@ 1 will  staff  13420 Oct 15 23:48 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/analyze_b.py
ls_exit=0
not_symlink
e4b3f825f25925b052d6e3c52622cfdd15e8c4d20e3c565fb9180034413503e3  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/analyze_b.py
-rw-r--r--@ 1 will  staff  13420 Oct 15 23:48 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-b/analyze_b.py
archive_cmp_exit=0 (0=identical)
```

### P17

```text
-rw-r--r--@ 1 will  staff  3219 Oct 16 14:05 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md
ls_exit=0
not_symlink
c84b655832d1bc7155209125d6193db8eb8fd05187db9d5ebc337a07c1fe5634  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md
-rw-r--r--@ 1 will  staff  3219 Oct 16 14:05 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-CLOSE-B-GATE-PAN-PREPARATION.md
archive_cmp_exit=0 (0=identical)
```

### P18

```text
-rw-r--r--@ 1 will  staff  5311 Oct 14 01:08 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/REPORT.md
ls_exit=0
not_symlink
22f0d1797738bff08c79d935346520eb62142fb6163acc2873dbc0832daf8e19  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/REPORT.md
-rw-r--r--@ 1 will  staff  5311 Oct 14 01:08 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/REPORT.md
archive_cmp_exit=0 (0=identical)
```

### P19

```text
-rw-r--r--@ 1 will  staff  557468 Oct 14 01:07 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/ORDER-RELEASE.json
ls_exit=0
not_symlink
d4be910017fbe4ff9aabf5b052d1aba6a4b99abdfa0935b4e35df4479e56a4c4  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/ORDER-RELEASE.json
-rw-r--r--@ 1 will  staff  557468 Oct 14 01:07 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/stage1a-run/placement-order-release-v1/ORDER-RELEASE.json
archive_cmp_exit=0 (0=identical)
```

### P20

```text
-rw-r--r--@ 1 will  staff  21099 Oct 14 11:16 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md
ls_exit=0
not_symlink
925b9430a8a78f55dfaa0c3b0e18836e63f32ca7fce824b677e8a6a0b40cf512  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md
-rw-r--r--@ 1 will  staff  21099 Oct 14 11:16 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md
archive_cmp_exit=0 (0=identical)
```

### P21

```text
-rw-r--r--@ 1 will  staff  375827 Oct 14 03:39 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/RESULT.json
ls_exit=0
not_symlink
f507bd852829cb99e87a2c94ed9729672f4f44f7cf1793c758fe78b84a4a851c  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/RESULT.json
-rw-r--r--@ 1 will  staff  375827 Oct 14 03:39 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/RESULT.json
archive_cmp_exit=0 (0=identical)
```

### P22

```text
-rw-r--r--@ 1 will  staff  14807 Oct 14 02:49 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b00/openai/answer.json
ls_exit=0
not_symlink
c87c31ad26398c96436689a9057907dfae4babe6efb083b51e7b3951501c5b84  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b00/openai/answer.json
-rw-r--r--@ 1 will  staff  14807 Oct 14 02:49 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b00/openai/answer.json
archive_cmp_exit=0 (0=identical)
```

### P23

```text
-rw-r--r--@ 1 will  staff  992 Oct 15 19:07 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-SUMMARY.json
ls_exit=0
not_symlink
36987387c5615e15e4965d1a8fdd1052f2500a605ada79115a551ef7850d8049  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-SUMMARY.json
-rw-r--r--@ 1 will  staff  992 Oct 15 19:07 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-SUMMARY.json
archive_cmp_exit=0 (0=identical)
```

### P24

```text
-rw-r--r--@ 1 will  staff  3328 Oct 15 15:29 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-DISCLOSURES.md
ls_exit=0
not_symlink
25e3168d80d93002ffa8d6006ee6971d6519b5076cfdddaa08621abc88fb52bb  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-DISCLOSURES.md
-rw-r--r--@ 1 will  staff  3328 Oct 15 15:29 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-a1/A1-DISCLOSURES.md
archive_cmp_exit=0 (0=identical)
```

### P25

```text
-rw-r--r--@ 1 will  staff  2028 Oct 16 13:39 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ANN-REPORT.json
ls_exit=0
not_symlink
6cf078b38849fed9eb6d3e123cb31bc23b08a0ae44414fd062c7e6a62019323b  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ANN-REPORT.json
-rw-r--r--@ 1 will  staff  2028 Oct 16 13:39 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ANN-REPORT.json
archive_cmp_exit=0 (0=identical)
```

### P26

```text
-rw-r--r--@ 1 will  staff  58026 Oct 16 14:05 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/stance/SENSITIVITY-SUMMARY.json
ls_exit=0
not_symlink
2950c77e36d50a7951f5a2f6d4c4fe638b1a45415f18c421e8392b46e8321975  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/stance/SENSITIVITY-SUMMARY.json
-rw-r--r--@ 1 will  staff  58026 Oct 16 14:05 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/stance/SENSITIVITY-SUMMARY.json
archive_cmp_exit=0 (0=identical)
```

### P27

```text
-rw-r--r--@ 1 will  staff  1554 Oct 16 14:08 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md
ls_exit=0
not_symlink
86a17a775da6ac9560082d8a9fb6ec181c04a6eb8350141e7e2f198851f6e134  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md
-rw-r--r--@ 1 will  staff  1554 Oct 16 14:08 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-c/ISSUE-35-C-SENSITIVITIES-CLOSED.md
archive_cmp_exit=0 (0=identical)
```

### P28

```text
-rw-r--r--@ 1 will  staff  721 Oct 16 12:10 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json
ls_exit=0
not_symlink
caa7ea97d2f8146d4a0da248295501fc1c011c0e8b29eb55a83212b7a3415c8f  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json
-rw-r--r--@ 1 will  staff  721 Oct 16 12:10 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/controls/CONTROL-PREFLIGHT-2.json
archive_cmp_exit=0 (0=identical)
```

### P29

```text
-rw-r--r--@ 1 will  staff  2203 Oct 16 12:17 obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md
ls_exit=0
not_symlink
5be1df09ecf2e21950f90f11a74cf612402abef9c99cee1f0189ff0338fea072  obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md
-rw-r--r--@ 1 will  staff  2203 Oct 16 12:17 obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v2/run-pan/ISSUE-35-PAN-CONTROL-AND-DRAFT-PREFLIGHT.md
archive_cmp_exit=0 (0=identical)
```

### P30

Command: `ls -ld .arkenos/runs/empirical-audit-20261104/validation.json; shasum -a 256 .arkenos/runs/empirical-audit-20261104/validation.json`

```text
Current audit validation artifact
-rw-r--r--@ 1 will  staff  1515 Nov  4 01:16 .arkenos/runs/empirical-audit-20261104/validation.json
3bdf7e8f028686673b089111b01a305988dbb04424cd30f7cf64b0dc75fe8e84  .arkenos/runs/empirical-audit-20261104/validation.json
```

## Search, tree, links, mounts and Git provenance

### Original path and replacement roots

First command: `ls -ld O; readlink O; [ -d O ] && ls -la O; ls -ld canonicle-eval-backup canonicle-eval-backup/exports`. It returned:

```text
/Users/will/obelisk-meridian-corral

Literal original path
ls: canonicle-eval-backup/exports/obelisk-experiments-20261012: No such file or directory

Parents
drwxr-xr-x   4 will  staff  128 Nov  4 00:55 canonicle-eval-backup
drwxr-xr-x  16 will  staff  512 Nov  4 01:13 canonicle-eval-backup/exports
```

The current organization README explicitly labels `experiments/` as the experiment export, including the Fed run. This is supporting documentation; actual file existence and byte comparisons above are the deciding evidence. The directories are not symlinks. `ls -ldi` returned different inodes for primary (1159546) and archive (1263336), so they are distinct directories, not a directory symlink alias.

### Content identity search and new tree

[inspect.sh](../runs/experiment-path-provenance-20261104/inspect.sh) records the full `find` predicates, `mdfind`, tree, Git, ignore, and mount commands. The scan pruned `.git` internals, not export or research directories, and had no filesystem search errors. [content-find.txt](../runs/experiment-path-provenance-20261104/content-find.txt) contains all candidates; [path-checks.txt](../runs/experiment-path-provenance-20261104/path-checks.txt) additionally searches every cited file basename, including `answer.json`, rather than just the export name. The distinctive experiment filenames were found only under E and A, not `this-mac/` or `mini-dump/`. Matching names alone were not used as identity proof: the 22 exact relative paths were hashed and compared byte-for-byte to A.

`mdfind -onlyin "$PWD" 'kMDItemFSName == "obelisk-experiments*"c'` returned the primary tree (Spotlight is not treated as exhaustive):

```text
/Users/will/obelisk-meridian-corral/obelisk/experiments/obelisk-experiments-20261012
```

The complete top-three-level listing is [obelisk-top3.txt](../runs/experiment-path-provenance-20261104/obelisk-top3.txt). Key experiment-bearing portion of `find obelisk -maxdepth 3 -print`:

```text
obelisk
obelisk/repos
obelisk/experiments
obelisk/experiments/obelisk-experiments-20261012
obelisk/experiments/obelisk-experiments-20261012/enterprise-ai-fde
obelisk/experiments/obelisk-experiments-20261012/REPO-PLAN.md
obelisk/experiments/obelisk-experiments-20261012/.DS_Store
obelisk/experiments/obelisk-experiments-20261012/IDEAS.md
obelisk/experiments/obelisk-experiments-20261012/LESSONS.md
obelisk/experiments/obelisk-experiments-20261012/REPO-ARCHITECTURE.md
obelisk/experiments/obelisk-experiments-20261012/history
obelisk/experiments/obelisk-experiments-20261012/BRIEF.md
obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate
obelisk/experiments/obelisk-experiments-20261012/PROTOCOL.md
obelisk/theory
obelisk/archives
obelisk/documents
```

### Mounts, ignored paths and stale symlinks

`mount` output is saved in [mounts.txt](../runs/experiment-path-provenance-20261104/mounts.txt). No mount entry is at the workspace, the old export, or either current export root. `df -h . obelisk/experiments obelisk/archives` reports `/dev/disk3s1` mounted on `/System/Volumes/Data` for all three; the old path's surviving parents and current roots are ordinary directories. This rules out a presently mounted replacement or stale symlink at the literal old path; it cannot establish what was mounted historically. Additional direct output, including the directory ancestors, is [additional-evidence.txt](../runs/experiment-path-provenance-20261104/additional-evidence.txt).

`find canonicle-eval-backup obelisk/experiments -name .gitignore -print` produced no output. The workspace is not a Git repository; ignore rules cannot themselves hide these paths from the filesystem `find`. Usable captured repos' `.gitignore` and `git check-ignore -v` probes are retained in the Git log; no probe explained this export's disappearance.

Internal symlink inventory: `find E -type l` followed by `test -e` and `readlink` found **64 links: 55 broken, 9 live**. Representative broken absolute link:

```text
BROKEN obelisk/experiments/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/sensitivity-posthoc/execution-repaired/run1-b04/deepseek/answer.json -> /Users/founder/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/execution/run1-b04/deepseek/answer.json
```

The full list is in [path-checks.txt](../runs/experiment-path-provenance-20261104/path-checks.txt). Some sensitivity-repair links still point to a previous machine's absolute export paths; this is an integrity caveat, not evidence that the directly cited original reader answer disappeared. All cited experiment files above are regular files.

### Git history and mini-dump limitation

Commands were run for all **51 `.git` markers** discovered in the workspace, with `GIT_OPTIONAL_LOCKS=0`: `git rev-parse --show-toplevel`, `git status --short --untracked-files=no`, and `git log --all --stat --diff-filter=ADR` restricted to the experiment export and distinctive cited artifact names. The full commands and output, including failures, are [git-evidence.txt](../runs/experiment-path-provenance-20261104/git-evidence.txt) and [repositories.txt](../runs/experiment-path-provenance-20261104/repositories.txt).

Seven markers completed the probes without errors (some restore-check markers resolve to a containing repo). Most other captured markers are unusable; failures include `not a git repository`, an invalid gitfile, and one bad remote ref. These are **inconclusive history probes**, not successful evidence of no historical change. The usable histories returned no matching commits for these export locators. Their status output did not establish an export rename/delete/add. Thus the move's actor/time and a Git-recorded rename cannot be recovered from these checks; the current filesystem and README support remapping, not a fully proven historical move chain.

The usable Developer/obelisk snapshot does record missing research working-tree files, separate from the experiment export:

```text
 D research/README.md
 D research/examples/radial-clearance/README.md
 D research/examples/radial-clearance/expected.json
 D research/examples/radial-clearance/input.json
 D research/examples/radial-clearance/provenance.json
```

The P01–P03 directory checks corroborate the audit's limited statement: M has only `.DS_Store` as a file and the cited leaves are empty. This is genuine absence in that snapshot, not a missing experiment citation; no complete alternate mini research reconstruction was attempted.

## Second disappearance (2026-11-04)

At the later check, both `obelisk/experiments/obelisk-experiments-20261012/` and `obelisk/archives/canonicle-eval-backup/exports/obelisk-experiments-20261012/` were absent, with **0 of 22 cited files present** at either workspace root. The prior `verification.json` result of 22 present and 22 archive-identical is historical and contradicted by current state, not evidence of current resolution.

Two external copies currently hold **22 of 22 cited files**:
- `/Users/will/Developer/obelisk/original-desktop-obelisk/obelisk-exp/obelisk-experiments-20261012/`
- `/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z/exports/obelisk-experiments-20261012/`

SHA-256 identity against `runs/experiment-path-provenance-20261104/mapping.json` has been recomputed for **five files only**, and they match:
- `real-data-v1/run1/RESULT.json`
- `real-data-v2/run-b/ANALYSIS-B.json`
- `real-data-v2/run-c/ANN-REPORT.json`
- `placement-order-release-v1/REPORT.md`
- `placement-identification-v2/REPORT.md`

The other **17 are present but not rehash-verified**, so "the copies match" is not yet a 22-file claim. The cause and timing of the disappearance are unknown and were not caused by this audit. The audit's 12 evidence links therefore do not resolve at inspection time; a reader should treat the external root as the verified location, subject to the five-file hash-verification limit above.

## Verification and remaining uncertainty

The machine-readable [mapping.json](../runs/experiment-path-provenance-20261104/mapping.json) covers every path-like backtick locator and all 12 Markdown source links in the inspected audit (the only excluded code tokens are JSON values, not paths). The final check reopens the page, re-extracts current audit references, checks coverage and existence, recomputes hashes, and compares all cited experiment files to A. Its output is [verification.json](../runs/experiment-path-provenance-20261104/verification.json).

Confidence is high that the audit's experiment evidence is locatable and repairable. Confidence is limited about the export's entire transfer history or completeness: no original-root file hashes remain here, Git capture is incomplete, internal broken links persist, and no external volumes or backup services were searched for historical copies. No source files were moved, deleted or edited, and the audit draft was not changed by this task.
