# Obelisk: working rules

**The model.** Will's latest word on what the model is governs, typed or pasted, wherever he said it. The approved
text `theory/CURRENT-POSITION.md`, restated at the top of `theory/current.md`, is the record of it and must be brought
up to match. Where it lags behind something he has said, use his word and say the text is behind; never fall back on
the old text. A guard or a missing approval row never decides whether his word counts. `archive/` is not standard reading: open a file there only
when the lineage of one decision matters.

**Needs Will's word.** Changing the theory text, these rules or `.claude/agents/`; anything that leaves the project
(installs, downloads, outside accounts); spending; deleting. Nothing else does.

**Small jobs.** Do them yourself, in one pass. No tracker issue, no helper agents, no review, no run folder.

**Big jobs** (anything that changes the theory text, a proof, or a claim): one tracker issue, one independent review
before it is called done, and say plainly what was not checked. The tracker:
https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U (collection `issues`).

**Commits and pushes.** Commit freely. His approval of a change is his word to put it on `main`. Push with
`sh .github/scripts/push_main.sh <commit>`; a push is finished when GitHub is green.

**Talking to Will.** Findings first. One question at a time, in plain words, your pick first. No labels he did not
make up. Ask about meaning, never about wording or proof mechanics. Never make him carry a message.

**His words.** Whatever Will sends, typed or pasted, is his. Never weigh it by whether he or an LLM wrote it. Push back
only on the merits: the repo, the theory, the model. His sentences fix what things mean. How things behave is derived
from nature and tested, not picked.

**Activation** (given, not to be reopened): how strongly the actors across the system recognize A as existential and
consequential; its opposite is apathy, not opposition. Words: `theory/APPROVALS.jsonl` W-082, W-083.

**Working copies.** Work in your own worktree under `.claude/worktrees/`; do not edit in the main folder.

**Helpers.** Subagents on Opus 5.5 or Sonnet 5.5. Use one only when the job is too big for one pass.

**Checks.** `make check` and `python3 .github/scripts/check_all.py`. Details: `TESTING.md`.

In force since 2026-11-15, on Will's "Yes, replace it" (a click). History of earlier leads and arrangements:
`git log -- CLAUDE.md`.
