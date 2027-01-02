# HANDOFF: second deep-pass session (checkpoint of 2027-01-02)

Agent-written, 2027-01-02. Checkpoint only: nothing was rerun, main was not merged, no research was added. Branch `claude/vibrant-mccarthy-nh87j8`. Session folder: `deep-pass-20261222/second-session/` (called `SS/` below). The longer account of what was done and not done is `SS/HANDOFF-20270102.md`.

## Progress

| Job | State |
|---|---|
| The thread, version 5 (`SS/THE-THREAD.md`, record up to 2026-12-23) | done, commit `a05821e6f` |
| State for a rebuild (`SS/review/rebuild-state/`) | done |
| Check of the 4,494 earlier reader records of the later work | done: 3,841 exact, 653 not used (`SS/review/later-work-v6/RECORDS-CHECKED.tsv`) |
| 29 readers on the unread files (4,034 file versions) | done: `SS/studies/later-work/LN-01.md` to `LN-29.md`, 1,869 records, all quotes exact |
| 21 writers (7 themes `LWA` to `LWG`, 14 families `F01` to `F14`) | started, stopped unfinished on Billy's word; no changes file exists |
| 21 checkers, cross-check, main page and its checker, build of version 6 | not started |

No process of this session is running. No log of a running job exists.

## Source pins

- Branch heads read, 60 refs, taken 2027-01-02 11:56 UTC: `SS/review/later-work-v6/checkpoint-20270102/BRANCH-HEADS-20270102-1156UTC.tsv`.
- For each branch with unread content: head read, base compared with, date, count: `.../checkpoint-20270102/UNREAD-HEADS-AND-BASES.tsv`. The reading lists (`SS/studies/later-work/lists/LN-nn.md`) give the same pins per file.
- Earlier readers' records: branch `claude/modest-ramanujan-xt1cwm` at `d041ebec3b69bb4701e080f85854647e82668c59`, folder `deep-pass-20261222/backfill-20261231/` (records in `readers/*.jsonl`, pins in `PINNED-COMMITS.tsv`).
- This branch before the later-work round: `a05821e6f8f8ae3a91f13b50fdab879ec0693452`.
- Newest research head at the read: `research/joint-acquisition-frontier-20261231` at `1830705d4744e6a6be0de05eafbbc271aa5d052e`.
- Live Drive folder `obelisk`, files created after 2026-12-23 21:17 UTC: the first 200 of the listing, with Drive file ids: `.../checkpoint-20270102/DRIVE-LISTING-20270102.tsv`. The listing had more pages; they were not fetched.

## Inputs saved in `SS/review/later-work-v6/checkpoint-20270102/`

- `records-with-check.json.gz`: the 4,494 earlier records, each with this session's check result, commit, path and line.
- `index-records-LW.jsonl.gz`: the 3,841 exact records in the form of the evidence index (ids `LW-<id>`).
- `labels-later.tsv.gz`: the 6,020 file labels `later/<commit, 10 characters>/<path>` with checksum and size.
- `writer-inputs/F01.records.md.gz` to `F14.records.md.gz`: the writers' inputs by family. The inputs by theme are in `SS/review/later-work-v6/themes/`.
- `reading-lists-plan.json`: the 29 reading lists with their branches and counts.
- `partial-unreviewed/`: two evidence files that two stopped writers had begun (`DN-F08`, `DN-LWC`). Nobody checked them. Do not cite them without a check.
- `agent-scripts/`: the helper scripts that the readers and writers wrote for their own checks.
- The 29 readers' records: `SS/studies/later-work/evidence/`.

## Exact commands, in the order run

`S` is the scratch folder of this session (each script names it in one line; set it to your own). `REPO` is the checkout. All scripts are in `SS/tools/` and ran with `python3 -I`. None of them runs code from the collection.

```bash
git fetch origin '+refs/heads/research/*:refs/remotes/origin/research/*' '+refs/heads/codex/*:refs/remotes/origin/codex/*' '+refs/heads/claude/*:refs/remotes/origin/claude/*' '+refs/heads/frontier/*:refs/remotes/origin/frontier/*'
```

```bash
git ls-remote --heads origin > $S/lw/heads-20270102.txt
```

```bash
git archive d041ebec3b69bb4701e080f85854647e82668c59 deep-pass-20261222/backfill-20261231 deep-pass-20261222/BACKFILL-20261231.md deep-pass-20261222/STATE.md | tar -x -C $S/lw/rec
```

```bash
python3 -I lw_check.py $S $REPO
```

```bash
python3 -I lw_import.py $S $REPO
```

```bash
python3 -I lw_lists.py $S $REPO
```

```bash
python3 -I lw_themes.py $S
```

```bash
python3 -I lw_fam.py $S
```

```bash
python3 -I t_add.py "reader of the later work, second session, 2027-01-02" $S/lw/cards/LN-*.evidence.jsonl
```

```bash
python3 -I bw_check.py $S/lw/LN-all.jsonl --field quote --show 8
```

Notes on these steps:
- `lw_check.py` writes `$S/lw/records.json` and extracts each cited file to `$S/lw/files/<commit>/<path>`.
- `lw_import.py` needs the evidence index at `$S/bw/d/evidence.json` (rebuild it from `SS/review/rebuild-state/`) and the label table `$S/all_labels.tsv`.
- `lw_lists.py` needs `$S/lw/unread.json`. An inline script made that file; it is not saved as a file. `UNREAD-HEADS-AND-BASES.tsv` holds its result, and the reading lists hold the file lists.
- Before `lw_lists.py`, a second inline script took out every file whose blob stands in a pinned tree of the earlier readers, and every path under `/sources/`, `deep-pass-20261222/` or `branch-variants/`.
- Readers: one agent for each list, with `SS/briefs/LW-READ-BRIEF.md`, on the Sonnet model at medium effort, key `LN-01` to `LN-29`.
- Writers, started and stopped: one agent for each key, with `SS/briefs/LW-WRITE-BRIEF.md`. The hints given to `F02`, `F04`, `F07`, `F13` are point 5 under "What this session did not do" in `SS/HANDOFF-20270102.md`.

## Remaining jobs, in order

1. Rebuild the scratch state: the evidence index from `SS/review/rebuild-state/`, then add `index-records-LW.jsonl.gz` and the `LN` evidence files with `t_add.py`; extract the cited branch files with `git show <commit>:<path>` to `$S/lw/files/<commit>/<path>` (the labels file gives every commit and path).
2. Snapshot the version 5 parts (`SS/review/thread-parts/v5/*.md`) to `$S/bw/t/v6/base/`.
3. Writers: 21 agents by `SS/briefs/LW-WRITE-BRIEF.md` (output `$S/lw/out/<KEY>.changes.json`).
4. Checkers: one agent for each package by `SS/briefs/LW-VERIFY-BRIEF.md` (output `<KEY>.verify.json`).
5. `python3 -I t_apply6.py` (builds step 3.19 as part `B8.md`, writes `$S/bw/t/v6/gathered.json` and `applied.json`).
6. Cross-check: one agent by `SS/briefs/LW-CROSS-BRIEF.md`; copy its `CROSS.overrides.json` to `$S/bw/t/v6/overrides.json`; run `t_apply6.py` again.
7. Main page: one writer by `SS/briefs/LW-MAIN-BRIEF.md` (key `MAIN`), one checker; put its `digest` into `$S/bw/t/v6/late-texts.json` as `b8_intro`; run `t_apply6.py` again.
8. `python3 -I t_assemble6.py`, then `t_build.py`, `t_cited.py`, `thread_math_check.py`, then `t_publish6.py`; scan for slurs; commit; push.

`t_apply6.py`, `t_assemble6.py` and `t_publish6.py` were written in this round and have not run on real packages. `t_publish6.py` ran once, before any package existed.

## Not preserved

See the reply of the session, and `SS/HANDOFF-20270102.md`.
