# Brief: the entry points state the current model (tracker #228)

Agent-written by the head session `b7231f99`'s brief to an alpha-trion subagent, 2026-11-14; recorded here by that subagent.

**Tracker:** #228. **Owner:** alpha-trion (subagent of the head session `b7231f99`). **Reviewer:** starscream (not the owner).

**Authority.** Will's typed direction of 2026-11-14 to the head session, tracker #228 (the head records the ledger row): "okay, finish up your merge and everything. then i need you to ABSOLUTELY MAXIMALLY OPTIMIZE for what the desired outcomes are. we need the whole repo to be on the same page and not regressive and entropic. ... i just want you to focus on the fundamental stuff right now because only then can the breakthroughs actually advance the whole project meaningfully". On that word the rule files (CLAUDE.md, AGENTS.md, `.claude/agents/*.md`) are in scope for pointers and current-state statements only; no rule of his is changed. Will is asked nothing.

**Question.** Does every entry point of the repository lead a new reader, human or agent, to the model as it now stands, and nowhere to a superseded picture as current?

**Inputs (the only source for what is written).** At `main` `5b0c7141`: `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` (TC-044, W-105); `theory/changes/TC-044-the-model-as-he-holds-it.md` (with "What stays open"); `theory/changes/TC-045-carriers-restate-the-approved-text.md`; `records/runs/20261114-model-page/PAGE-DRAFT.md` (an index; the approved text wins where they differ).

**Scope.** Restate; add no claim, choose no law, give nothing a meaning.

1. A section "The model now, in plain words" at the top of `theory/current.md`, line by line with the approval behind each line, then "Superseded pictures: do not use as current"; the existing content kept below; State Law formulas passing `check_state_law.py`.
2. Entry points: AGENTS.md, CLAUDE.md (one dated note at the top and the stale pointer marked), `research/operating-state.json` (a 2026-11-14 direction; CURRENT.md regenerated), STATUS.md (a new top section, older notices kept under "Earlier notices (history)"), README.md, `theory/README.md` (October checkpoint kept under a dated history heading), `.claude/agents/*.md` (one identical paragraph).
3. The rest of the top level and `research/*.md` front pages: pointers fixed; pages that state a superseded picture as current get a dated note at the top.
4. This run folder: `brief.md` and `RESULTS.md` with a table of every entry point.
5. Checks: `make pins`, `python3 tools/operating_state.py check`, `python3 .github/scripts/check_state_law.py`, `make check`, `python3 .github/scripts/check_all.py`, all exit 0. Commit on the branch; no push; no Lean.

**Deliverable.** The commits, the statement verbatim, the table, the exit codes.
