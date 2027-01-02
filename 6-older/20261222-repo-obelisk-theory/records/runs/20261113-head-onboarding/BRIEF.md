# Next-session onboarding brief

> *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* this brief describes the state when it was written. Since then `main` has moved (to `7c7d7fef` and on): C-078 and the #203 worker's five modules are on it, the rechecks it lists as open are closed, and the worker session it names is merged. For the current state read the top notices of `STATUS.md` and `records/runs/20261113-head-integration/INTEGRATION.md`. *Added 2026-11-13 (agent-written; tracker #211):* of the items section 7 lists as held, whether arrivals add is answered (W-097, TC-040); and three of the choices the records branch on are his word now (W-098, TC-041): the cone counted all the way round the centre line, stores that respond to arrivals per unit of surface, an even split between the two arms.

Agent-written 2026-11-13 (UTC) by the Claude Code session `e13cf057`, on Will's pasted request before retiring it (ledger `dec-20261113-onboarding-brief-pasted`). It records where things stand; it adopts nothing and decides nothing. **A session does not become head by reading this.** Will names the head in the conversation that starts it; the dated lead note at the top of `CLAUDE.md` still names `e13cf057` as lead for the bookkeeping fixes only, and the working agreement says the new lead changes that paragraph first.

## 1. Where `main` is

- **`main` = `neworigin/main` = `0ae1dbcb`** (GitHub, `WILLxORxBILLY/obelisk-theory`, private). The checkout has **no remote named `origin`**: `main` tracks `neworigin`. Will has twice written "origin"; both times it was read as `neworigin`.
- This session's branch, `claude/session-e13cf057-20261111`, is ahead of `main` by two records-only commits not pushed when this was written: ledger row 322, and this brief with its ledger row. `git log --oneline main..claude/session-e13cf057-20261111` shows them.
- `main` moves only on Will's word, by fast-forward. The main checkout sits on this session's branch, not on `main`; the last fast-forwards were done with `git update-ref refs/heads/main <new> <old>` after checking `neworigin/main` equals `main` and `main` is an ancestor, then `git push neworigin main`.

## 2. The proofs

- **71 Lean modules outside the core build**, each with an axiom report; `theory/proofs/reproduce.sh` has 95 lines beginning `lake env lean check/`. The last full rebuild, at `04cf1716`, passed: every module compiled, every axiom report named only `propext`, `Classical.choice` and `Quot.sound`, no `sorry`, no errors, nothing downloaded. No Lean file has changed between `04cf1716` and `0ae1dbcb`.
- **Candidate records C-040 to C-077** in `theory/conjectures/` (index `README.md`). Each is `proved` (Lean theorems under stated assumptions) and **none is adopted**; only Will adopts.
- The newest:
  - **C-076**, a store that closes late (`Obelisk/StoreRestRise.lean`, tracker #200): reviewed, thirteen findings applied, confirmed closed on recheck.
  - **C-077**, a share that hears the arrival (`Obelisk/ArrivalShare.lean`, tracker #202): reviewed, ten findings applied, **not rechecked**.
  - **`MarginFacts`** (`Obelisk/MarginFacts.lean`, tracker #196, the session `58aa4fb9`'s): no conjecture record; its statements are in `records/runs/20261112-margin-bridge/lean/lean-RESULTS.md`. Its review's last recheck on file (of `18534fae`) left five items open; `59257abe` says it closes them; **no recheck of `59257abe` is on file**.
- Reviews of the formal records are in `records/runs/20261111-formal-edition/review.md` (findings numbered to 239).

## 3. Held, not opened

- **Proposal A** in `records/runs/20261113-surface-store-hooks/PROPOSALS.md` (tracker #201, closed): a sent-back arrival that still leaves a fraction β of what it carried in the store. Reviewed and corrected (`review.md` there, P1 to P18). Held as a draft on Will's word: no record, no Lean, until he says otherwise. Its sharpest consequence: the number of arrivals kept at rest can fall as arrivals come faster, which no member of C-045 item 2's family allows (C-076 item 2). *(Narrowed 2026-11-13, agent-written, tracker #211, in the wording the recheck of tracker #201 suggested: `records/runs/20261113-surface-store-hooks/review.md`; it first read "which no store law on file allows".)* Against it: count tests on file measure the share of arrivals while the store is driven by (1 − β) times it, so β is estimable only from a history test with a known starting store.
- **The note that Langmuir's law is "the exception" in its home setting**: held; a source check (`records/runs/20261112-measurement-handover-intake/LANGMUIR-SOURCE-CHECK.md`) read the measurements as abstracts only.
- **The question that is Will's**, which neither proposal settles: whether the surface's ledger is read in energy, in arrivals, or in both.

## 4. Parked branches (not merged; nobody merges, pushes or deletes them without Will's word)

| Branch | Tip | Tracker | What it is |
|---|---|---|---|
| `claude/thought-experiments-5ad750` | `05d82a34` | #191 | The first exploratory session's notes, entries 1 to 4. Promoted to C-068 to C-075; the notes themselves stay off `main` as a reference record. |
| `claude/thought-experiments-2-93752d` | `da7178eb` | #195 | The second exploratory session's notes from Will's packet on non-invertible symmetries (entries 0 to 17), 53 paper extracts, nine check scripts, and `HANDOFF.md` with statements ready for proof: **P1 to P6** (the one-walker law and its partner on links; the pair law of what the surface cannot see; unseen rates as sums of two one-walker rates; the rectangle's unit squares carried by the partner laws) and **N1 to N6** (two-level profiles; a non-level resting state on every lattice of 88 cells or more at C-068's constants; an exact positive determinant at C-068's state that with a fixed-point count forces more resting states; pieces of that count; a small-start bound toward silence; a published theorem's hypotheses for an unstable state between two stable ones). Its addendum puts N4 to N6 on sources read at the source (Dold 1965; Amann 1976; Dancer and Hess 1991; Hirsch and Smith 2005). Promotion to records waits on Will's word. One item was checked and acted on: C-068's limits were corrected (`e8e2ee8c`). |
| `claude/activation-l2-answer-0de6a4` | `94b5d8a6` | #141 | The research session on activation; 2 commits not on `main`. |
| `eval/cone-dynamics`, `preserve/gitlab-scaffold` | | #142 | Older; Will says keep, merge or remove per branch. |

Active when this was written: a worker session in `.claude/worktrees/cone-state-space-af3d66` on `claude/cone-state-space-af3d66`, tracker #203, at `main`'s tip with nothing of its own yet.

## 5. Loose ends found in the hygiene pass

- **Untracked in the main checkout, not committed by this session:** `records/runs/20261108-link-disposition-checks/viewer-dist/` (960 KB, a viewer build from 8 November) and `research/proposals/polarity-catuskoti-ontology-2026-11-12.md` and `…-transcript-2026-11-12.md` (36 KB and 96 KB, written 2026-11-12; the word appears in the transcripts of the sessions `58aa4fb9`, `86df4ae0`, `d4e1903d`, `eb32d43f` and this one; owner not established). Ask before committing or removing any of them.
- **Outside the repository:** a paper's PDF that a fetch tool saved on its own, against its brief, at `~/.claude/projects/-Users-will-Developer-obelisk/e13cf057-…/tool-results/webfetch-1794529809083-1ukdbt.pdf`. Not deleted; deleting is Will's to say.
- **Tracker #194** (the session `58aa4fb9`'s package pin and test): its work is on `main`; left open because its done-when includes that Will was told the result, which could not be confirmed.
- **The held source `research/handoffs/measurement-pass-20261112/`** includes, on Will's word, the measurement session's full transcript and the contact address he typed, and a 58 MB packed export exempted from the repository scanner's size limit by path and exact hash (`SIZE_EXEMPT` in `tools/verify_repository.py`). His API key is in none of its files (tested true or false only). The ledger does not hold the address.

## 6. First checks for the incoming head

Run from `/Users/will/Developer/obelisk`. None downloads anything.

1. Read the tracker (`ArtifactData` list on `issues`, status open; URL in `CLAUDE.md`) and compare with `git branch --no-merged main`. Every branch ahead of `main` should map to an open issue (the table above).
2. `git fetch neworigin && git status && git log --oneline -3 main neworigin/main`: confirm `main` equals `neworigin/main` and see what this session's branch still carries.
3. `python3 .github/scripts/check_proofs.py` (PASS), `python3 .github/scripts/check_docs.py` (PASS), `node .github/scripts/check_research.mjs` (PASS, pinned document count 349).
4. `make check`: PASS (101 and 241 tests, 2 skipped; repository verification 0 errors; operating-state check). In a fresh clone the repository scan reports 34 broken links to material that exists only in this checkout; a clone of `main` from before this work reports the same 34.
5. `python3 .github/scripts/claims_register.py check --statements`: **FAILS, known**, 101 differences (tracker #48: the claims list does not match the approved text; waits on Will's answer there). Never rebuild or re-pin the list.
6. Lean only if needed: `cd theory/proofs && sh reproduce.sh` (about ten minutes with the build cached). **Never** `lake exe cache get`; never set `OBELISK_FETCH_CACHE`.
7. Read `STATUS.md` top notices, `records/runs/20261111-formal-edition/FORMAL-STATEMENT.md` (the theory in dependency order) and the last thirty rows of `research/history/decisions.jsonl` (Will's words; 323 rows when this was written).

## 7. Standing rules most easily broken

- Will's words are recorded verbatim by script from the transcript; a button's label is recorded as a click; a pasted message as a paste. Agent text is labelled agent-written. Nothing he did not type is attributed to him.
- Questions to him one at a time, plain words, no labels he did not coin, the pick first, only at a real fork. A law of motion or energy is never put to him as a choice. No "is that what you meant" questions.
- Nothing is read as, or measures, activation (W-055, W-082, W-083). No meaning is proposed for anything he is holding (the third reading, its product with activation, the room left around the cone, the density line, "approached but never reached", whether arrivals add, the 45° angle, A).
- "Proved" means Lean with no `sorry` and only the three standard axioms. Every new module outside the core build needs its axiom report, a `reproduce.sh` step, entries in `check_proofs.py` and `claim-map.json`, and a dated count note in `theory/proofs/CLAIM-MAP.md` and `theory/formalization/LEAN.md`; a new record needs a re-pin of the checked document count. Every instance in a module is named.
- Never print, copy or store Will's API key. Check any file copied from another session with a true-or-false test first. Never put his name, the project or private details into a request to an outside service.
- Other sessions work in this same checkout and commit on this branch: before committing, look at `git status`, stage only your own files, and never commit another session's lines without saying so in the message.
