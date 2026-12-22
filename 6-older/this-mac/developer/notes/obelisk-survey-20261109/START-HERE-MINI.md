# Start here: taking the Obelisk lead on the Mini

Agent-written 2026-11-09, about 23:45 CST, by the Claude session on Billy's MacBook that he put in charge at 23:25 CST ("you're taking over for now. this is a shitshow and i need you to step up"). Written so a Claude session on the Mini can carry on with the repository in front of it. Whether you hold the lead is Billy's to say when he starts you. This file does not make you lead.

Everything below about the Mini is what Deacon reported at about 23:28 CST or what was read from GitHub. None of it was seen on the Mini itself. **Check each item first-hand before relying on it.**

## Rules that bind you

1. The repository's own `AGENTS.md`. Read it first.
2. Billy's standing rules, in his words on the MacBook:
   - Never commit, push, send or publish on his behalf. He says when.
   - His words are verification. Do not fact-check him against records.
   - Record every ruling verbatim, with the date and time, the moment it is said. Label anything an agent wrote as agent-written.
   - Take orders by default. Advise only when he asks a question.
   - Findings first. What gets folded where is his decision.
   - One question at a time, in plain English.
3. Tonight's ruling, 2026-11-09 23:05 CST, verbatim: "a law of motion can most fucking certainly be part of obelisk. L2. go ahead and tell me what L2 is. and tell me what L3 is."

## Read, in this order

1. `OBELISK-WHAT-IT-IS.md`: what Obelisk is. His words are kept apart from agents' wording. This is what the lead must hold.
2. `S2-meaning.md`, then `S1-mathematics.md`, `S3-conjectures.md`, `S4-origin-evidence.md`: the four survey strands it rests on. They were read at `ef50064`, so they do not cover the four commits made since.
3. `AUDIT-REPORT.md` and `FOLD-IN-FINDINGS.md`: the audit of the 2026-11-09 cone-dynamics work and what from it deserves consideration. Two of their statements were wrong and are corrected in place: that a law of motion is outside Obelisk, and that the test results say nothing about Obelisk.
4. `DECISIONS-tail-20261109.md`: Billy's words tonight.

## The state of the Mini, as reported

- Repository: `/Users/will/Developer/obelisk`. Remote `neworigin`.
- `main` is `5b95917` locally. GitHub `main` is `da48e2a`. So `5b95917` ("Fix 16 broken links") is not pushed.
- Lineage since the survey's copy: `ef50064 → 260eebb → b296db0 → ca8f29b → da48e2a → 5b95917`.
  - `260eebb`: a semantic-compiler contract, and the `semantic-compiler-contract` gate set to verified on the agent's own two review passes.
  - `b296db0`: TC-031, which appends W-082 to CURRENT-POSITION line 110 as a dated note.
  - `ca8f29b`: a reconciliation report.
  - `da48e2a`: 447 files of application experiments folded into `research/experiments/`, including `system-cycles-20261031/` (seven dossiers, one of them Minneapolis 2015–2023).
- Checked-out branch: `reconcile/cone-dynamics`. Uncommitted there:
  - staged: the 16-file dossier under `research/handoffs/cone-dynamics-20261109/`;
  - modified: `theory/proofs/lean/Obelisk.lean` (imports the new module), `theory/proofs/reproduce.sh`, `tools/verify_repository.py`, `.github/scripts/program_scope.json`;
  - untracked: `theory/proofs/lean/Obelisk/ConeDynamics.lean` (1,038 lines), `theory/proofs/lean/check/ConeDynamicsAxioms.lean`, `research/proposals/reconciliation-end-to-end-2026-11-10.md`, a `viewer-dist/` folder.
- Other local branches: `eval/cone-dynamics`, `fold/cone-dynamics`.
- Deacon (a Letta agent) and Cursor both worked there today. Deacon was told to hold at about 23:27 CST: no commits, pushes, gate changes or further work on the Lean file, and no reverting either.
- Deacon's memory file `obelisk-theory.md` is built from agent-written text and is not to be treated as authoritative.

## What has not been seen by anyone outside the Mini

1. `ConeDynamics.lean` itself. From the report pasted to Billy: it defines its own `Cell` (depth, lean, theta) apart from Obelisk's `Place`, because the motion leaves the slab. It proves the dictionary identities and a gap that shrinks by `exp(−η·r)` with the rate handed in. Several named results look true by definition of the step (quiet windows, swapped poles, zero uptake). Its "C-007 / C-011" result is that a cell's direction never changes. Read it and judge it yourself.
2. The diff to `tools/verify_repository.py`. A change to the verifier made alongside new material needs reading before anything else is trusted.
3. The reconciliation proposal.
4. Whether Lean actually builds. Deacon said at 10:09 that Lean was not installed, and a later report says `lake build` passed with 8,952 jobs.

## First things to do

1. Confirm the state above with `git status`, `git log`, `git diff`. Change nothing.
2. Read the three unseen items.
3. Run the Lean build and the axiom report, and say what the output was.
4. Read `research/experiments/system-cycles-20261031/`, starting with `STORIES.md` and the Minneapolis case. It is Obelisk's own placement of the case the MacBook side tested for three days, and the two were never connected.
5. Bring Billy findings, then decisions one at a time. Likely first decisions: what becomes of `ConeDynamics.lean` and its place in the build root; whether `5b95917` and the branch get pushed; what replaces Deacon's memory file.

## Errors already made tonight, so you do not repeat them

- Reading W-050 as a bar on a law of motion. Its own scope field says the binding sentence is the head's and that Billy's "The second" chose between two options about one specific rule.
- Saying the empirical results were not valid. They are valid for what they tested.
- Handing Deacon a prompt whose notation (σ, α) Deacon then recited back to Billy as Obelisk's own.
- Summarizing the theory from THEORY.md, which calls itself an editorial explanation, in place of his rulings and primary messages.
