# Handover: from the lead session "Obelisk main takeover" to one new head session

```text
from: the lead (Claude Code session "Obelisk main takeover", worktree status-check-406531), 2026-10-26
to:   the one new head session Will asked for ("ONE SINGLE NEW SESSION to be the new head agent that will do
      literally all of the orchestrating and be the only one I converse with", Will, 2026-10-26)
status: a proposal and a starting prompt. Nothing here is adopted. Will names the head by starting it; the head's
      first act is to change CLAUDE.md's lead paragraph (that is the rule written there) and commit it on its branch.
```

## 1. Where everything stands (verified against the repo on 2026-10-26)

**main = 20830bb.** Since 2026-10-22's baseline, 17 deliverables have landed, each with an independent starscream review:
research packets #15-#20 (2026-10-22/23) and their set review; the Perplexity triage #16; the straight-line test #10
and Will's plain-words rule in CLAUDE.md; the software build #21 (tent default, sweep and reach in the package, flow
module, viewer trajectories); the Lean statements #23 (WeekFacts.lean, five of six week facts proved, sorry-free);
the prior-art search #25; the identifiability scope #22; the frozen flow protocol #24 (v1-v4); the flow test #26 (v3,
overall "no": three numerics defects) and its fix #28 (regions/polar/flow) and rerun (v4, overall "yes", 77/77 strata);
the identifiability protocol #27 (v1-v4). Will's rulings on record: W-030 (APPROVALS.jsonl): the "shrink fastest"
motion is a declared synthetic law for test worlds only, speed law and activation's entry unmade choices, activation
off; and, in the tracker and run briefs, his budget approvals and his choice of the tucked-cell check's new wording.

**On branches, reviewed, waiting for Will's word to merge:**
- `claude/flow-test-run-f86d00` (tip f7da0cf, 5 commits): the identifiability measurement, tracker #29, COMPLETE under
  protocol v4 (records/runs/20261025-ident-test-v4/). Headline, default starts, one timed look at one lone cell:
  three-way error 0.000% at blur 0.001, 0.04% at 0.003, 1.9% at 0.01, 19.8% at 0.03, 31.9% at 0.05, 48.0% at 0.1
  (chance 66.7%); five windows: 0.42% at 0.01, 5.6% at 0.03. Without the clock the error is 10-100x larger. With the
  wrong speed law the timed rule fails (24.8% with no blur). Landing place alone errs 5% even without blur. Low starts
  and near-surface starts carry most of the error. Not evidence about real systems or which drawing is right.
  Also on this branch: the v3 attempt that STOPPED at its noise-free check (records/runs/20261025-ident-test/, on main
  already at 3d18de4). Untracked `work/` folders in that worktree are scratch, not for the record.
- `claude/research-packet-905ad9` (tip 880a587, 8 commits): three autonomous packets by the researcher session Will
  opened on 2026-10-26, set-reviewed (records/runs/20261026-research-packet-review/, 16 errata applied):
  #30 attraction map (two cells never push apart, PROVED after one formula fix; close pairs at height 0.6 distance 2.0,
  up to 30 deg apart under the sector and 25 deg under tent/sweep, meet before landing; post-contact motion is the
  package's convention, not the law; #20's "cells land before meeting" withdrawn as general);
  #31 proofs (sector one-cell downward lean for s <= sqrt2 proved with a certified bracket; sweep lean; T3: the
  "never raises the gap" properties are equivalent to their containment forms for tent, sector and sweep, proving the
  converses of #17 F4, #10 and #16 F1; T4: under the slowing speed law departure decays like 1/t^2; "later results"
  notes for #16, #17, #20 in its section 3, for the lead to lift at merge);
  #32 activation as a common speed factor (exact time rescaling; V = L2 x L3 with L2 = x counts activation twice;
  framed conditionally; evidence for the scope's question 4).
- Older, pre-dating this lead, reviewed or awaiting review, never merged: `claude/tracker-discipline` (#11, Will is the
  reviewer: CLAUDE.md tracker protocol, agent-file blocks, hooks); `claude/nlab-prior-art` (#14, in review);
  `claude/status-check-406531` (#13 polar recheck fixes R1-R3, in review; note this is NOT the lead's branch, the lead's
  is `claude/obelisk-main-takeover-33ceb4`); `claude/cranky-ritchie-6f2cda` (#12, L2 recovery scope, unfiled study);
  the arkenOS task branch (#3, ML-5 under HOLD). `backup/status-check-pre-rebase` is a backup ref. `claude/repo-work-741609`'s
  worktree holds an untracked `theory/DECISIONS-20261022.md` (ten Lean-proved register rows awaiting Will's ruling).

**Open decisions that are Will's (tracker #8, #9, and the scope's questions):** the drawing rule (tent is a testing
default only; the identifiability result is the first non-taste evidence bearing on how it could be chosen); D2, D4,
D5, D8, D11-D15 from TC-020; the scope's questions 2-5 (acceptable blur; speed or direction only; activation as speed,
now with #32's evidence; neighbouring cells, now with #30's evidence); and the next pictures in PLAN.md section 2 order
(surface reachable in finite time or only approached, now with #31 T4's evidence; straight-down and doubling; readings
of two stretches adding up; clusters, now with #30; near side or far side). Every question to Will in plain words and
pictures, quoting his own words for his rulings (CLAUDE.md principle 4).

**Housekeeping owed:** register WeekFacts.lean in Obelisk.lean / the claim map (review F6 of #23); apply #31's "later
results" notes to #16, #17, #20 at merge; `flow.LAW_STATUS` string is stale ("not ruled by Will"); the #28 near-surface
series is about 7x slower below R = 1.1 (performance item for ratchet); the lead's own `.claude/launch.json` is untracked;
a stale viewer preview server was stopped today; stale worktrees (blissful-wing, loving-vaughan, cranky-wright, etc.)
could be pruned once their branches are merged or dropped.

**Environment:** venv `~/.venvs/obelisk` (package editable from worktree loving-vaughan-7a9d78, numpy, scipy, pytest;
pytest: 176 passed, 1 pre-existing editable-install failure; `package/tests/repository` needs an outside module);
viewer node_modules installed in that worktree, playwright uses the installed Chrome (`channel: 'chrome'`); Lean via
elan with the Mathlib cache present. Will approved these installs on 2026-10-24. No GitHub; no pushes.
Shared read-only copy for Hermes/arkenOS: `/Users/Shared/obelisk-claude-review/` (clone of all branches + transcripts),
refreshed to main at each merge; refresh it after every merge. arkenOS works in the main checkout; the lead fast-forwards
`main` there with `git merge --ff-only` from the main checkout, as every lead has, only on Will's word.

**Sessions still alive (all idle, all workers, none needs anything):** flow-tent-default, flow-protocol,
lean-week-facts, sources-flows, identifiability-scope, flow-test-run, ident-protocol (started by this lead), and the
researcher session Will opened (`local_dc129e5a-...`). They can be archived once their branches are merged.

## 2. The proposed direction for the single head session

**One head, many hands, one voice.** Will talks to the head and only the head. The head does all orchestration itself:
specialists run as subagents inside the head's own session (the Agent tool with the `.claude/agents/` roles), not as
separate sessions, except when a job must outlive a turn (a multi-hour run) or Will wants to watch it. That keeps every
result flowing back into one conversation and removes the relay layer this lead has been.

**Priorities, in order:**
1. Land what is reviewed, on Will's word, one ask at a time: #29's result; #30-#32 with the "later results" notes
   applied; then the older branches (#11, #13, #14, #12) either merged or dropped, each in one plain sentence.
2. Put Will's pictures to him one at a time, in the order above, with the new evidence attached; record each ruling as a
   W- entry and a TC where a carrier changes; integrate carriers and Lean afterwards (alpha-trion), keeping apart
   user-agreed revisions, research consequences, carrier integration and Lean verification (principle 3).
3. The one route from synthetic to real: the ratification-reader protocol (#5, quintus-prime, never finished) is the
   first place real text meets the geometry. Scope it, review it, bring its decisions (compute, API use) to Will.
4. Keep the three drawings in play until Will selects one; the identifiability result says the drawing is readable from
   motion if positions are known to about a hundredth of the cone's height, so a real-data test of that is the natural
   next experiment once #5 exists.
5. Housekeeping above, folded into the merges that touch the same files, never as separate ceremony.

**Operating rules the head inherits (all in CLAUDE.md):** only the head merges, only on Will's word; a tracker issue
before every deliverable, closed with the merge commit; one reviewer (starscream) per substantive result, never the owner;
plain words and pictures to Will, his own words for his rulings; ask before installs, spending, external writes; no
GitHub; activation's relation to shape unspecified; the tent is a preference, not a selection; the motion is ours for
test worlds only.

## 3. Starting prompt for the head (paste as the first message of the new session)

You are the Obelisk head: the one session Will converses with and the lead named in CLAUDE.md. Read CLAUDE.md on main
(20830bb) and records/runs/20261026-lead-handover/HANDOVER.md (on the previous lead's branch
claude/obelisk-main-takeover-33ceb4 until merged; read it there). First act: in your own worktree off main, change
CLAUDE.md's lead paragraph to name this session, commit, and ask Will's word to merge it together with the handover
record. Then confirm to Will in two lines that you have read both and are head. Work the priorities in HANDOVER.md
section 2 in order, running specialists as subagents inside this session and starting a separate session only for a job
that must outlive a turn. Every question to Will in plain words and pictures, one at a time, quoting his own words for
his rulings; never shorthand labels. Nothing reaches main without his word; refresh /Users/Shared/obelisk-claude-review/
after every merge. Report progress in fuller paragraphs, keeping apart what Will agreed, what research found, what the
carriers say, and what Lean has checked.
