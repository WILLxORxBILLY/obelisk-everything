# Orchestrator review of the swarm output (advisor session 72eae556, 2026-10-10 ~15:25 CDT)

Run: workflow `wf_19f4a70f-fe5`. 28 agents (27 plus synthesis), 0 errors, about 26 minutes. Files: wave1/ (9), wave2/ (9), wave3/ (9), final/FINAL-SYNTHESIS.md, final/PLAIN.md. All of it is PROPOSED. Nothing here is a ruling.

## Checks run by the orchestrator
- **A's sentence.** The swarm folder was grepped for six distinctive phrases from RULINGS 12:54, axiom and contained statement: 0 files match. Paraphrase overlap is a separate question (W3-06 flags two examples and one clause; see FINAL-SYNTHESIS (a)).
- **Writes outside the folder.**
  - New files appeared in ~/exports/obelisk-deep-pass-3-20261010/ (15:04) and ~/exports/obelisk-record-20261007T2248Z/ (15:13), and canonicle-desk/.git/FETCH_HEAD changed (15:02).
  - No swarm agent transcript references those paths or a git fetch, so they come from other sessions.
  - Both repositories' git status is unchanged.
- **Host facts confirmed directly:** ~/exports is mode 755, owner founder, group staff, and founder's primary group is staff.
- **Host facts not re-checked here; they are agent reports (W3-07):** that the leads can write Hermes memory and state.db, the open debug listener, and the counts of A's string in Hermes state and transcripts.
- **External figures not re-checked here:** ImpossibleBench 39-76%, the 76-point format swing, and the Skalse results. They are cited by agents, with arXiv ids.

## Corrections to FINAL-SYNTHESIS (orchestrator)
1. (a) Record: "RULED. Exactly one profile is operative at value 1 (10-08 Discord 1557695662693417013)". The 10-08 words say one **statement** at value 1. "Profile" is Will's 14:23 vision, which is not a ruling. Read it as: RULED one statement at value 1. That statements come grouped into profiles is Will's position.
2. (a) Record: "Windows are cut at every switch (23:10 refinement 1)". 23:10 cuts windows wherever L1 changes, as well as at a statement switch.
3. (a) Theory: "FACT ... On the model's terms Will's sentence is Â." That is an interpretation, and it should be tagged PROPOSED. The open question it raises (whether the sentence is A or names A) stands. Will's 13:46 words ("I edit the A and select which one that is operative") bear on it.
4. Recommendation 2 (buy hardware signing keys) and recommendation 1 (the macOS user split) are actions for Will to take, the split being an admin action through williammiller or the GUI. They are not authorized by this run.

## Corrections from Will's facts, 15:42 CDT (WILL-WORDS.md entry 8)
5. **Recommendation 1, "split the Mac into separate users".** The split already exists: williammiller 501 (admin), founder 502 (Will's everyday user), agent 503. The swarm's real point is narrower and still stands. Hermes, the leads and any future scorer all run as founder 502, together with Will's own work (checked: every running agent process is uid 502). So the open step is not creating users. It is deciding which parts run as which user.
6. **"No signing key exists" (W3-07; synthesis (a)).** Wrong as a fact about Will. He has the keys. What W3-07 saw is that nothing on founder 502 is set up to sign (no git signing config; no key showed at 15:4x). Recommendation 2 reduces to enrolling the existing keys, if Will wants signing.
