# What turns 18 to 53 and 56 to 75 of the Gemini thread change in the brief

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`, on Will's order: "No lead has read turns 18 to 53 and 56 to 75. Read those with care and tell me anything in them that changes the brief." Source: `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`. Line numbers are lines of that file.

**How it was read.** Three Opus 5.5 readers each read one range in full (lines 1373–3541, 3542–5378, 5582–7414). This session read every one of his own turns in those ranges and checked the main citations below against the file itself. Nothing here is a ruling; nothing is adopted.

## 1. Several "rulings" recorded as his on 2026-11-09 were written by the Gemini agent

The pattern: Gemini drafted a prompt in his first person; he forwarded it to a Claude session on the MacBook; that session recorded it "word for word" as his.

| Recorded downstream as | Who wrote it | What he typed |
|---|---|---|
| "the 18:08 rulings" (two timescales, symmetric poles, per-cell constants, longer links), recorded in the MacBook DECISIONS.md and cited in UNIFIED §5 | Gemini, lines 4318–4360, labelled "**Ruling:**" | "yes. should probably be a new fresh session?" (line 4294) |
| "Billy's reasoning, verbatim (14:13)" for the close-then-open order of the persuadability step (UNIFIED §5.3) | Gemini, inside its reply (line 2108) | forwarded it |
| "P-E×, Billy, about 15:56": news opens the gate only together with a neighbour's push | Gemini-drafted prompt, lines 3005–3025 | forwarded it |
| "moments (of persuasive information uptake / active firing)", "recorded at 12:52" | his blank "moments (of ____)" filled by a Gemini prompt (line 1436) | "okay sent" (line 1459) |

Consequences for the brief: `CandidateLawFacts.piStep` is faithful to the Python, but the Python's order was an agent's wording that he forwarded. Repository pages that list these as his words are `WHERE-EVERYTHING-STANDS.md` line 104 ("four rulings of 18:08" under "His"), `CONNECTIONS.md` line 60, and UNIFIED §5.3. They are not corrected here; correcting them is bookkeeping he may want done.

## 2. How "stale factspace" was lost

Every time Gemini quoted his turn-8 words back (lines 1819, 1846, 2968), the clause "some agientic cells on the outside cluster and move etc on the basis of stale factspace" fell inside an ellipsis; at line 2968 "or factspace" is dropped too. The 2026-11-09 law was built from the cut quotation. His full words are at line 604.

## 3. Things the brief should say differently

- **The surface.** His turn 5: "i believe the inside of the cone and indeed the surface to be the 'project'" (line 408). The brief has expressionspace as places "on or outside the cone". The approved text lets cells sit on the surface (S49). Item 1 carries both readings.
- **Two clocks.** In the 2026-11-09 law a cell's place moved only on moments, and a moment ticked only on persuasive uptake (pasted Claude, line 5778). His "its all gradients all the time" may mean a pull that also runs in quiet time. Item 2's law runs on moments in order and does not choose.
- **Distance-delayed reading of the inside already exists.** In the 2026-11-09 law each cell reads the inside's record delayed by its ring distance (`Q_read`, UNIFIED §5.2; Lean `CandidateLawFacts.newRead`), so cells at different places see different-aged contents. That is staleness by distance, agent-chosen, not staleness until persuaded. THREAD-NOTES' "Every cell reads the same current total" is wrong in the letter.
- **Dormancy.** His prompt to a side session (line 7063): "One thing I'm pretty sure still needs work is basically how over longish spans potential activation and excitement can lie dormant. This seems like sort of a blind spot for the model so far." The side session's question back (line 7152) was never answered: "a charge that builds while things are quiet, new people coming in, or past episodes making the next one easier?" Agent observation, not his: stale factspace as versions is one place dormancy could live, since the gap between what a cell holds and where factspace has moved can grow in quiet time and shows only when persuasion arrives.
- **Factspace should be doing something.** Turn 74 (line 7324): "also why is nothing happening in factspace? how is it that the model became a literal walmart toy i am confused please help me". This supports encoding factspace as changing over time (versions). Gemini's reply (lines 7374–7398) proposed putting facts inside the cone as "probability clouds"; that is Gemini's, and W-016 governs any occupant inside.
- **Activation used for firing.** Throughout the 2026-11-09 texts "activation" means a unit firing (for example line 1784), against W-082. His own line 7063 ("potential activation ... can lie dormant") treats activation as something that can be present without showing.

## 4. His other words in these ranges

- Line 2326: "looks good. clearly we just need to keep claude on track and not let it get ahead of itself. i'm in no rush so we'll see this through end to end until claude has everything squared away"
- Line 2345: ":/ caveats.... look i know that literally no model has zero caveats. but ideally the caveats come at the end when you publish, not when there is still more development work. or i guess the development work is exactly that: finding ways to reconcile the caveats."
- Line 3962: "it's clearly not the time to like merge with obelisk yet. i think we need to see this side of things through to a natural point of folding in to obelisk."
- Line 4214: "we really need to be cognizant of not overfitting to one type of case at the expense of a robust model that generalizes"
- Lines 7293 and 7339: "??????? why am i just seeing flickering dots? where are the dynamics and waves???????" and "please help me understand why in geometric space we have round flickering dots. please"

## 5. What is not in these ranges

Nothing on the cylinder, "relatively departed", the inward slide, or what a version of factspace determines for a cell. Item 4's question to him stands.

## 6. Every "proof" in these ranges is markdown or Python

Among them: KI1–KI4, N4, N5, P1–P6, C1–C5, T1–T9, PP1–PP10, TT1, C3D1–C3D6, "C-036 proved", "Theorem C proved". None is in Lean. This is the failure he named in turns 84 and 85.
