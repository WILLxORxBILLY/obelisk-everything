# Brief: audit an agent-written write-up against its sources

Repo (read only, change nothing): /home/user/obelisk-everything . The write-up is deep-pass-20261222/WRITE-UP.md.
Quote ids (Q1..Q257) resolve in deep-pass-20261222/claims/WRITE-UP.jsonl (file, line, exact quote). Other ids
(e.g. ov-beal-011, q5-001, r3-cost-013) resolve in deep-pass-20261222/missing-pass/*.jsonl, open-questions/*.jsonl,
prior-tests/*.jsonl. Zip members are unpacked under /tmp/claude-0/s/428013881965/scratchpad/scan/<top>/x/ (map: labels-plus.tsv).
Drive notes: /tmp/claude-0/s/428013881965/scratchpad/drive-new/ (label drive:NAME). Check scripts: deep-pass-20261222/tools/*.py (you may run those, with python3 -I; run nothing from the collection).

The owner (Billy) has caught these kinds of error in this write-up:
1. Structure that a source says is supplied (a reader, a pairing, a phase, a clock, an encoding, a weighting, a guard, a graph) written up as if the dynamics or the premise forced it.
2. The writer's own relabeling of a source's premise (e.g. calling a premise "identity" and then saying a different source uses "the same" premise) presented as a fact about the sources.
3. A result proved in one small model stated as general.
4. Two separate results joined and presented as one result, or a join called "the same object" when only an analogy holds.
5. A quote used for something it does not say (read the lines around it).
6. Claims of novelty for something a source already had.
7. Math that is sloppy (e.g. "the only rule" when more rules satisfy the stated conditions).

Also check for: 8. A check script that reports PASS for something it does not actually compute (a hard-coded flag, a vacuous condition, a loop that cannot fail). 9. Any sentence that speaks of a clock, a duration or a time measure as missing or open (there is no clock in Obelisk; order is the order of what each step needs). 10. Any conflict with the three decisions Billy adopted on 2026-12-24, recorded in the memory notes project_f2_read_as_witnessed.md, project_trace_is_new_item_reading_i.md, project_no_priority_in_bare_frame.md under /repos/280f8d08f62705ef6e82c2cd04b99e11/ (read them with the memory tools if you have them; otherwise the decisions are written in deep-pass-20261222/open-questions/WHY-A-STEP.md section 7, SYMMETRY-PREMISE.md last section, and branch claude/charming-lamport-jwhw0a file beal-pickup-20261223/NEW-RESULTS.md section 11). 11. Claims of novelty ("not found in the collection") that a search of the collection contradicts.

Your job: read every sentence of the sections named in your task, check each claim against the cited source lines and their context, and find every error of these kinds (and any other factual error). Be adversarial: assume errors exist. Do not report style. Do not fix anything in the repo.
Write JSON lines to your output file, one per issue:
{"id": "<key>-01", "section": "...", "claim": "<exact words from the write-up>", "problem": "<what is wrong, plainly>", "kind": "<1..7 or other>", "evidence": "<exact quote from a source, or a computation you ran>", "file": "<source file>", "line": <int or null>, "severity": "high|medium|low", "fix": "<what the sentence should say>"}
Then return a short summary (under 200 words).
