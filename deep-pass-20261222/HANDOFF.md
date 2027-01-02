# Deep pass: checkpoint handoff (2027-01-02, about 16:50 UTC)

Agent-written checkpoint of the deep-pass session on branch `claude/modest-ramanujan-xt1cwm`, made on the user's request: everything saved, nothing rerun, no merge of `main`. `STATE.md` is the short map of the deep pass and `WRITE-UP.md` the full record (123 versions).

## Where things stand

**Research (committed).**
- Paper 03's Theorem 1 is proved in `candidates-20270101/THEOREM-1-PROOF.md` (audit X3: no mathematical error); the visual atlas session proved it 106 seconds earlier.
- The one-mode theorem, 0 ≤ GM₂ ≤ ½ log(125/81), is proved through Theorems M and M′ and paper 03's Lean files, rebuilt here (audit X4).
- Conjecture E (GM₂ ≥ 0 for every pure fermionic Gaussian state) and its equality case are proved by the visual atlas session (atlas 13, `8c72d6cc4`; atlas 14, `4d1935e22`); audit X6 confirmed the proofs and built its Lean files (`candidates-20270101/audit-X6/`).
- The sharp constant of Proposition H′ (GM₂ ≥ ¼ Tr(P − P²) when A is maximally mixed) is proved for every W near every projector (local theorem, audits X5 and X7); it is open for P with at least one eigenvalue in (δ, 1 − δ). It would follow from the pairing conjecture (strong evidence, audit X5) or from the log-free trace inequality that audit X6 found numerically (`CROSS-FAMILY.md`, Proposition H′).
- Backfill rounds through the Jan 2 02:00 Drive files are folded in (`BACKFILL-20261231.md`, section 16; audit N23 applied).

**Saving (committed).**
- `session-archive-20270102/`: the session's scratch files that were in no Git object (redacted tar.xz with manifest), plus `macbook-jobs/` (the Drive-copy scripts and logs from the MacBook, local paths redacted) and `scratch-after-archive/` (scripts and logs written after the archive).
- The repository is public by the user's choice (2027-01-02).

**Drive files added after the Dec 22 copy (committed).** 57 files are in `new/drive-obelisk-20261222-to-20270102/` (Drive files up to the 14:00 UTC round of 2 January). Key-like strings are replaced by `[key removed]` (118 strings in 8 files; `REDACTED.tsv`). `SHA256SUMS` (all 57) and `NOT-COPIED.tsv` (380 files left out, with reasons: 364 already in the repository, 349 of them located by name on other branches; the full 3.26 GB Dec 22 recovery zip; the 15 parts of the v11 master) were corrected in this checkpoint, because the copy job ran in several passes. Ignore commit `8683b8eb`: a stopped run with a too-broad key filter pushed wrongly altered copies; later commits replaced every file it added.

## Checks at the checkpoint

- Integrity of the published Drive files: the first check (36 entries at commit `830cf1c0`, `scratch-after-archive/verify-first-36.log`) and the check of the 21 entries added or changed after it (`scratch-after-archive/verify-final.log`, finished during this checkpoint; script `verify.py` with `changed-data.txt`) both passed: every set of pieces equal to its SHA-256, every zip intact (CRC test of every member), no key-like string left. Some archives contain the text `[key removed]` already in their original content, so marker counts in the log are not redaction counts; `REDACTED.tsv` is.

## Remaining jobs and next steps

1. **README of the Drive folder.** The copy job's final README overwrote the partial one; it lacks the `8683b8eb` note and the counts above. Add them.
2. **The 12 GB v11 recovery master** (`Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part01-of-15` to `part15-of-15` in the Drive folder; joined file 11,284,035,411 bytes, SHA-256 `30167b039d7c7afe5a0f0f75c8493322a02c440db170b5f3a3d71e7aff14e37c`). Its verification kit is published (`Codex-Obelisk-v11-portable-master-verification-kit.zip`): `MASTER-PACKAGE-INDEX.csv` lists its 49 nested packages with SHA-256, and `FILE-INDEX.csv` lists the 18,343 members of the rebuilt v10 with SHA-256 (the repository's master copy has 10,355). Plan: compare those SHA-256 values with the repository; on the MacBook, read only the new members from the 15 parts (raw byte ranges of one zip) and publish them as additions, as for the earlier versions.
3. **Sessions.** All Claude branches were pushed at the checkpoint (pins below). At its last report the Pusey session had step 470 staged and not pushed. Other cloud sessions cannot message this session (it has had the user's computer attached), so their reports arrive only through the user.
4. **MacBook repositories outside Obelisk.** `billy`, `boyd-jeff` and `job-hunt-system` have local branches `save/20270102` holding their uncommitted work (working trees and current branches untouched). Not pushed: `billy` and `boyd-jeff` have no remote; `job-hunt-system` holds key-like strings. `Boyd-offramp` and the job-hunt backup copy show only deletions in their working folders; nothing was committed there.
5. **Research, when resumed.** The sharp 1/4 on the interior (explicit δ plus a rigorous finite computation, or a proof of the pairing conjecture or of audit X6's trace inequality); the revisit of the 24-cell, parity and Bell priority corrections asked in the coordinating lane's item 7.

## Exact commands used for the Drive copy

- On the MacBook (scripts in `session-archive-20270102/macbook-jobs/`; the Drive folder path is redacted there):
  `nohup caffeinate -i python3 /tmp/obl-save/publish_drive4.py > /tmp/obl-save/publish4b.out 2>&1 &`
  It reads the Drive folder, skips files whose Git blob already exists in the local clone or whose SHA-256 matches a `.parts/SHA256` file, replaces key-like strings (strict patterns in the script), stores files over 90 MiB as `.parts`, and pushes commits of at most 1.4 GB to this branch with `git push origin <commit>:refs/heads/claude/modest-ramanujan-xt1cwm`, building each commit with a temporary index (`read-tree`, `update-index`, `write-tree`, `commit-tree`) so the clone's checkout is untouched.
- Rebuild split files: `./rejoin.sh` at the repository root.

## Source pins at the checkpoint (branch heads on GitHub)

| Branch | Head |
|---|---|
| claude/modest-ramanujan-xt1cwm | this checkpoint's commit (parent `b84899c2`) |
| claude/charming-lamport-jwhw0a | `d5adf1248e62` |
| claude/ellis-least-gap-20270101 | `7e024546fa26` |
| claude/finster-ten-words | `4a5fb3f227b4` |
| claude/great-clarke-ndze9b | `0b49eb63260b` |
| claude/lincoln-primitive-closure-20270101 | `f2e93d08d3e3` |
| claude/obelisk-algorithm-walkthrough | `79bfe904769a` |
| claude/obelisk-framework-walkthrough | `630a3e46252a` |
| claude/obelisk-visual-atlas-20270101 | `d47a421b5a92` |
| claude/obl-language-walkthrough | `a065735052c2` |
| claude/turok-files | `612f4421d571` |
| claude/vibrant-mccarthy-nh87j8 | `dfed0f6d37ba` |

Drive folder `obelisk` (id `13e31s1DH1Dum2GBhbzFGwXoprqVt3NF7`): files were copied up to those created 2027-01-02 about 14:00 UTC; later files are not read.
