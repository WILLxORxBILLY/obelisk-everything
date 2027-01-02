# Public reading edition

This is an editorial publication of Obelisk's recovered research and working software, prepared on **2026-10-29**. It is not a new theory adoption or an empirical validation.

## Source boundaries

- Principal software and formal source: shared Claude review snapshot, `refs/remotes/origin/main`, **`13afad79f9b402283609b315895713873f8d9bcc`** (October 28).
- Later advisory source: `refs/remotes/origin/claude/obelisk-head-2-a53011`, **`45aea6bc86c1909e6601b7980f3098627a6e37b0`**. The advisory recommendation is described as advice, not merged theory.
- Prior private, archived repository head: **`81ca52c9f153b9dc69918e13ea25a31c276bbb84`**. That repository remains untouched and private. This new public repository starts a clean history so the old private history is not disclosed.
- Earlier Hermes and ArkenOS records supply historical context. This publication does not assert access to an unsupplied live ArkenOS tree or continuously synchronized Claude worktree.

The shared snapshot is not a live sync. Newer inaccessible or unexported work may exist. Source recovery is separately tracked in the private archive; no claim of complete lifetime-source recovery is made here.

## Editorial changes

The entry point, theory explanation, research status, usage, architecture, proof-domain guide and research connections were rewritten as self-contained public reading material. Historical private dialogue, approval ledgers, internal coordination instructions, raw research records and source-audit machinery are excluded from the current public tree and retained separately. The old private repository and its history remain private and unchanged; they are not made public by this edition.

The software and formal development retain their source domains and hypotheses. In particular, historical fixed-ray Lean modules remain alongside newer movable-cell modules. The four current drawing candidates are tent/shadow, sector, Minkowski sweep and fin; only the first three are implemented.

Two standalone-publication repairs were made: the CLI example is now an actual installed package resource, and the browser regression checker expects the three current gap labels. Monorepo-only record-integrity tests are preserved privately rather than shipped as falsely self-contained application tests. Runtime behavior was not changed to manufacture a passing scientific result.

## What was and was not verified

[Verification](docs/VERIFICATION.md) records actual Python, packaging, viewer, browser and Lean commands. These are software and formal-reproduction checks. The historical real-text direction study, second-reader gate and other application studies were not rerun. Negative and inconclusive outcomes remain visible in [research status](docs/RESEARCH.md).

Original explanatory prose in this edition is CC BY 4.0. Preserved source code and third-party material retain their applicable licenses; see [scope](LICENSE.md).
