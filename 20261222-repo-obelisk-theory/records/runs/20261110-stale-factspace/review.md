# Review: stale factspace, work item 4

Reviewer: Starscream (independent; did not write the work). 2026-11-10. No tracker issue exists (the lead stated this); I proceeded on the lead's word and record it as finding 1. Reviewed version: **uncommitted working tree** on top of `ce12dcf` (no commit to name). SHA-256 of both Lean files matches RESULTS.md (`8d85d53d...`, `0b486542...`).

## Verdict: pass with changes (no blocking Lean or content findings; one process item)

## What I reran
- `lake build Obelisk.StaleFactspace`: Build completed successfully (8935 jobs). No warning from `StaleFactspace.lean`.
- `lake env lean check/StaleFactspaceAxioms.lean`: 32 `#print axioms` lines, every one `[propext, Classical.choice, Quot.sound]`; zero occurrences of `sorryAx`. Lines 6-37 cover every declaration in the module: all 20 theorems, 7 definitions, the structure, its constructor and three fields. (Counted: 20 theorems, 7 defs, matches RESULTS.)
- `grep sorry|admit|axiom |native_decide` on the module: nothing.
- Transcript: line 604 (turn 8) is quoted verbatim in the Lean header (StaleFactspace.lean:15-19) and in the brief; line 535 ("don't move but they update with new content") verbatim; W-016 "no, nothing can be placed inside the cone." verbatim against APPROVALS.jsonl. The three ellipsis lines (1819, 1846, 2968) do cut the stale-factspace clause, as the brief says.

## Statement by statement
- `StaleFactspace` (88-95): says what the docstring says. `held_le_cur` and `cur_mono` are the added assumptions and are labelled so (docstring 77-81; RESULTS 16-19, 39-40). `C` is a phantom parameter and the docstring says so (86-87). No field gives a version a place, target, direction or pull. `law` (95) is only "change implies persuaded"; nothing says what a persuaded cell adopts. Matches the brief's limits.
- `held_succ_of_not_persuaded`, `held_eq_of_quiet`, `held_eq_start_of_never_persuaded`, `exists_persuaded_of_held_ne` (104-131): correct and as described; "never persuaded" is a statement about all moments, not persuadability, and the wording stays at that level.
- `staleness` and its five lemmas (138-178): faithful. Natural subtraction is exact by `held_le_cur`, as stated. `persuaded_of_staleness_drop` is right (a drop needs held to rise, which needs persuasion, since cur is monotone).
- `transport`, `exists_over`, `persuasion_not_sufficient`, `older_version_allowed` (185-255): faithful. They show the law is permissive. `older_version_allowed` is honestly presented as showing the law does not pick a version.
- `basePlace`, `twoCells` (261-278): genuine `Cells Bool ℕ`. Place fields are (height 0, direction d, axisDist 2); `Outside` is proved from `coneRadius 0 = 1 ≤ 2` and non-apex; `height_lt_one` is proved. Both cells present always. Directions 0 and pi differ (`twoCells_place_ne`). `twoCellsSF`, `twoCells_different_versions`, `twoCells_staleness` say what the docstrings and RESULTS say.
- Persuaded as an event, never persuadability: held. RESULTS 87-90 says this explicitly, and says the next-session brief's "an unpersuadable cell never updates" holds only in the reading "never persuaded at any moment". No Lean name or docstring uses "persuadable".
- No rule on what version a persuaded cell adopts and no link from versions to places: held, and proved absent (`exists_over`, `transport`, `older_version_allowed`).
- Agent text attributed to him: none found. RESULTS 8-19 and the Lean header 26-32 separate his words from the agent's.
- "Dormant" remark: marked "Agent observation, not his" (RESULTS 77) and says nothing proves it is what he means.

## Findings
1. **Process, not blocking.** No tracker issue and the work is uncommitted (all three of the module, the check file and the run folder are untracked). My standing rule is to refuse untracked files and to ask for a tracker number; I proceeded only because the lead stated "no tracker issue" and the files are hash-pinned. Before any merge: file the issue, commit, and name the commit here. Header and RESULTS text "no tracker issue" would then need updating (StaleFactspace.lean:6, StaleFactspaceAxioms.lean:3-4, RESULTS.md:3).
2. **Wording, not blocking.** Section 5 title "The encoding constrains no motion" (StaleFactspace.lean:180; RESULTS.md:69) is stronger than what is proved. `Cells` has places per moment but no motion law, and `transport` is true by `rfl` because `C` is phantom. What is proved is: no field of the record mentions places, and a record exists over any history. Suggest "constrains no places" or "is independent of the cell history". RESULTS.md:74-75 ("does not yet affect anything a cell does") is similarly a statement about this encoding's fields, which is fine as worded; the section title is the overreach.
3. **Wording, not blocking.** `persuaded` is not marked as distinct from activation. Standing facts (W-082/W-083) say activation is not persuadability and the theory takes L2 from outside. His sentence runs "excited or activated ... through persuasion"; the encoding picks "persuaded" as the trigger. Add one line that `persuaded` is an agent's reading of his "persuasion" and is not L2 activation. (StaleFactspace.lean ~39-40; RESULTS.md ~28.)
4. **Wording, not blocking.** The "dormant" remark (RESULTS 77-81) uses a word that is his, but from a different thread (TRANSCRIPT.md:7063, the "dormant potential" question), not from turn 8. A reader may take it as his word attached to stale factspace. State that the word comes from line 7063 and that tying it to staleness is the agent's guess; it is already labelled an agent observation, so this is a one-clause fix.
5. **Cosmetic.** Section numbering in the Lean file is out of order (headers 1, 4, 5, 2, 3, at lines 101, 133, 180, 222, 257), and the module-header "Results" list uses a different order from the file. RESULTS.md:76 "item 4 above" refers to the numbered list, fine.
6. **Cosmetic.** Brief quotes turn 74 as "also why is nothing happening in factspace?"; the line continues ("how is it that the model became a literal walmart toy i am confused please help me"). First sentence is complete and not distorted, but a note that the quote is the first sentence only would be cleaner.
7. **Not an issue, noted for the lead.** `older_version_allowed` shows the law lets a cell be current and turn to an older version. This is a feature of leaving "what a persuaded cell adopts" open, as the brief wants, but when asking him the question the lead may want to ask whether going back to an older version is possible, since the present law allows it and he has not said.

## Adversarial case tried
A bad reading: "the law forces persuaded cells to catch up". Not provable: `persuasion_not_sufficient` and `older_version_allowed` are theorems against it. "Versions fix where cells go": `exists_over` over arbitrary `C` rules it out. A bad Cells model (inside cone or height 1) cannot be built: `Cells` requires `Outside` and `height < 1`, and `twoCells` discharges them without sorry.

## Not checked
- Whether "smallest honest encoding" is minimal (no smaller candidate sought). `cur_mono` and `held_le_cur` are used by the staleness lemmas but `law` and the held lemmas do not need them; so they are the minimum only for staleness.
- Python or other modules, `reproduce.sh`, the build root (the work leaves them untouched by design).
- The next-session brief beyond item 4 and the lines 604/7324 passages; the Gemini thread otherwise.
- Whether Will agrees "staleness" is the right name or notion; that is his question.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The uncommitted working tree over `ce12dcf`, pinned by sha256. The fixes are in `RESULTS.md` ("findings 2 to 6 applied …, finding 1 (tracker) left as it is") and in `StaleFactspace.lean`, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. No tracker issue, uncommitted (process) | **partly closed** (process, low) | The issue was filed afterwards: `brief.md` line 15 reads "Tracker: #115 (filed retroactively 2026-11-11; note agent-written, seal)". The files were committed in `6dc5ee22` and are on `main`. Not done: `RESULTS.md` line 3 still says "no tracker issue", with no pointer to #115 or to the commit, and so do the headers of `StaleFactspace.lean` and `check/StaleFactspaceAxioms.lean`. Fix: add a dated note at `RESULTS.md` line 3 reading "tracker #115, filed retroactively 2026-11-11 (`brief.md` line 15); first committed in `6dc5ee22`". The two Lean headers can carry the same note, as a comment-only change. |
| 2. Section title "constrains no motion" | closed | Lean §3 heading: "The encoding constrains no places". |
| 3. `persuaded` is not activation | closed | Lean lines 48 and 95, and RESULTS line 46: "It is not L2 activation (W-082, W-083 …)". |
| 4. "Dormant" source | closed | RESULTS line 92 cites `TRANSCRIPT.md` line 7063. Attaching it to staleness is the agent's. |
| 5. Section order | closed | The Lean sections are now 1 to 5 in file order. |
| 6. Turn-74 quote | closed | RESULTS lines 17–18: "the first sentence of his line only (TRANSCRIPT.md line 7324); the line goes on". |
| 7. Going back to an older version | a note for the lead | No action was asked of the owner. |

RECHECK: 1 open
