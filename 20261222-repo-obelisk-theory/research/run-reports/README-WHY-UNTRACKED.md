# Why this directory is untracked

`run-reports/` holds per-run report output from 247 agent runs (1,668 files, ~82 MB).

It is deliberately **not** committed:

- It is run *output*, not repo tooling or theory.
- It is large relative to its content and would make every clone heavier.
- The conclusions that matter are already captured in `records/runs/*/RESULTS.md`,
  and the ledger in `research/history/` records what each run decided.

The full set is archived at
`/Users/will/Documents/Archives/obelisk-research-material/runs-archive-intermediates/`.

If this is ever committed, do it deliberately and consider Git LFS.
