# Hand-off to the Head: the cone as a space of states (tracker #203)

> *Added 2026-11-13 by the head session `b7231f99` (agent-written; tracker #210, #211), after this record was merged:* how Will's messages in this session read in its own transcript is recorded in the ledger, rows 331 to 347 (`research/history/decisions.jsonl`). "Yes, it adds them" is the label of a reply button; the transcript does not show whether it was clicked or typed. The two later messages are pastes of blocks written in another assistant's voice (they cite a Perplexity audit and say "I rule" and "We adopt"): they are recorded as pastes, not as his rulings, and where this record calls them his rulings or resolves them as rulings, read it that way. His own words for the encoding constraint are the typed "going with your \"yes\". i agree"; the constraint is a dated note in C-072. This note adds; nothing above is changed. *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211; review N1):* the constraint as recorded in C-072's dated note concerns how step-by-step encodings in the records are written; the words "for applications" here (RESULTS lines 113 to 115, HANDOFF line 42) are the pasted block's and are not carried, since a condition on applications' laws would add to S46 (RESULTS line 21). "Yes, it adds them" is now recorded as W-097 and carried into the approved text by TC-040; question 1a, the count, is answered by W-098 (TC-041): all the way round the centre line, in the words he accepted.

Agent-written 2026-11-13 UTC by the worker session of tracker #203 (not lead). Everything here is a candidate encoding that adopts nothing. No approved text, approvals, claims register or ledger was changed, and nothing is on `main` or pushed.

## Where it is

- **Worktree and branch.** The work is in `.claude/worktrees/cone-state-space-af3d66`, on branch `claude/cone-state-space-af3d66`, based on `main` at `0ae1dbcbc589520bd3d5a9f230727079737021a0`.
- **Nothing is committed.**
  - Three tracked files are edited: the registration in the proof checker, `reproduce.sh` and the claim map.
  - Everything else is untracked: five Lean modules, five check files, and the run folder `records/runs/20261113-cone-state-space/`.
  - Keep `falsifier/__pycache__/` out of any commit.
- **Start with `RESULTS.md`.** It gives the findings first, Will's answers, the questions in order and the Gate 1 results. `review.md` holds the Gate 0 review, its recheck and the Gate 1 review (all three by starscream: pass with changes, with fixes applied).
- **Not rechecked:** the fixes for the Gate 1 review, the later sections of `RESULTS.md` (the pastes, the follow-up and the ring run), and the latest bytes of `T4.md`. The reviewer's verdicts are pinned to earlier hashes. *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* all three were rechecked under tracker #211 (`review.md`, last section): every Gate 1 finding closed, and N1, N2, N3 and N5 were left open; those four are applied as dated notes in `RESULTS.md`, this file and `T4.md`.

## What is proved

All five modules were compiled standalone against the main checkout's build, and rechecked by the session and the reviewer. Every axiom line is within propext, Classical.choice and Quot.sound; there is no sorry or native_decide.

| Module | What it proves |
|---|---|
| `HiddenInformation` | Out-and-back is the relative-entropy projection onto products (Pythagorean identity, C-074's objects). Shared information is never raised by separate stochastic maps. The records' all-at-once step creates it from a folded product (`cone_step_creates`). |
| `ConeStateSpace` | Positive semidefinite, trace-one real 3×3 tables (is, isn't, neither) land exactly on `Obelisk.cone` in the chosen coordinates (by construction). The apex is only the table "certainly neither". The slice cone is its own dual iff the slope is 45°, under the one-unit pairing; under the full qutrit inner product the shadow is a 30° cone (audit). |
| `ConeMirror` | Down and across cells are radius and depth cells. The fold's other half is the inside of the cone. The corner map preserves distances iff the slope is 45°. |
| `ArrowRate` | On the adding surface's measure, under C-072 item 5 with nonnegative rates: the rate of change of hidden information is at most zero (`arrow_cone_le`), and it never increases along a positive curve obeying the cone's rate (`arrow_cone_antitoneOn`; existence of the curve assumed). |
| `FoldCondition` | In one slice, four conditions are equivalent to slope² = depth weight. Hidden information is created from a folded product iff the two link profiles differ (`tangent_iff_flux`, `tangent_all_iff`). |

**Not proved:**
- κ as the literal t² coefficient (checked in floats only);
- the existence of positive curves of the law;
- anything round the axis.

The ring run shows that round the axis, a medium the same in every direction creates hidden information at 45° by geometry alone (`falsifier/t3d_ring*.out`).

**Prior art.** None of the underlying statements is new as mathematics. The link from projection to mirror is absent from the literature the audits searched; it has not been confirmed new.

## Will's answers, as recorded (verbatim in `RESULTS.md`; no ledger rows written)

**Final state, after his follow-up paste:**
- **Ruling 3 is resolved.** Nothing moves to the apex; L1 = 0 turns the model off without modifying anything; the apex stays reserved for A. His phrase "L2 is the operative status" is a wording slip; the approved definitions stand (L1 is operativity, L2 is activation).
- **Ruling 2 is resolved.** S46 is kept intact. It is recorded instead as an encoding constraint for applications: step-by-step implementations use commuting alternating steps (`cone_sweep_le`), not synchronous all-at-once steps (`cone_step_creates`). Its proved scope is the adding measure, item 5's conditions and one flat slice. Round the axis the geometry still creates hidden information.
- **The commit was made on his pasted direction** "Commit the work on your branch".

The record as it stood before the follow-up:

1. **Typed:** "going with your "yes". i agree". This answers whether step-by-step laws must not let the stepping create hidden structure.
2. **Click:** "Yes, it adds them". The surface adds what arrives by the two arms.
3. **Paste,** with an attached outside audit (`~/Downloads/Product-Projection Dynamics and Cone-Shadow Audit.md`, sha256 `615589c6…299b375f`, not copied): "All the way round", plus four numbered rulings. The session's findings on them:
   - **"All the way round"** is consistent with the work. It means answer 1 does not hold as worded round the axis.
   - **Item 1** overstates the audit: the audit does not check Lean, and it calls the link an open gap.
   - **Item 2** ("the fundamental axiomatic law must be continuous-time") replaces the approved clause "each application chooses continuous or step-by-step" (S46). That needs a change record and his word. Its clause "alternating steps introduce chirality" is wrong here: separate-direction steps commute and give a product map.
   - **Item 3** has two conflicts. It calls L1 "the activation parameter", but L1 is operativity and L2 is activation. It says "when L1 = 0 … the state drops to the vacuum apex", which conflicts with "the model turns it off rather than modifying it" and with the apex being reserved for A (W-020). Its first sentence (the apex is the vacuum of the is/isn't question) agrees with the Lean.
   - **Item 4** (modal reachability, not "is and isn't at once") is consistent.

## For the Head, in order

1. **Ledger rows** for the four answers above: typed, click, paste and follow-up paste, as recorded.
2. **Place the encoding constraint.** Decide where it is written into the records (for example among the encoding choices) and record it there. Nothing goes into the approved text: S46 stays as written, on his word.
3. **Remaining steps:**
   - the branch is committed (commit named in the final hand-off block);
   - regenerate `records/runs/INDEX.md` with `.github/scripts/records_index.py`, which is out of date; this was left to the Head to avoid clashing with the main checkout's copy;
   - in a checkout with the Lean build, run `lake build` for the five modules, then `theory/proofs/reproduce.sh` (its five steps are added) and `make check`;
   - merge to `main` on his word.

   `check_proofs.py` already passes on this branch, and `check_docs.py` passes on tracked files.
4. **Expect a textual merge.** The main checkout carries another session's uncommitted edits to `theory/proofs/claim-map.json`, `CLAIM-MAP.md`, `reproduce.sh` and `theory/formalization/LEAN.md`. This branch also edits `claim-map.json` and `reproduce.sh`.
5. **Still open for Will:**
   - the top point (partly answered by item 3's first sentence);
   - whether an expression is a claim;
   - signs or phases;
   - what the inside of the cone holds;
   - downloading papers for a full-text novelty check.

## sha256 pins

| File | sha256 |
|---|---|
| theory/proofs/lean/Obelisk/HiddenInformation.lean | 639d3ce42a1181f9757e98bdede6afe4b32eebbb2aab908db6e6d00eea0baede |
| theory/proofs/lean/Obelisk/ConeStateSpace.lean | 750a90fccce9bc407d5dc6e32be17f49d35ebf0bd5fd49ea3322b0385cd80b47 |
| theory/proofs/lean/Obelisk/ConeMirror.lean | 1434f9cd257aea6bb28b4004b4761da3adf0ee92add6962ca5cbe6eb3a848f7e |
| theory/proofs/lean/Obelisk/ArrowRate.lean | fda1222deba465ca3e2d711a68fa425d418b8facc24e1e035c3dcb0525f3517e |
| theory/proofs/lean/Obelisk/FoldCondition.lean | 9f7812cd5b2ab2e799189d8f617a47e5e8ed0ffd2f6498e725c8e61885869a29 |
| theory/proofs/lean/check/HiddenInformationAxioms.lean | 3c10c57f3e189f7f1adc78f2e1cbdeac40db33e43cefffcb0e998cd77d47c6ef |
| theory/proofs/lean/check/ConeStateSpaceAxioms.lean | d19c5ccb098ff9ac0e03623b337e1a774d808330f28d421e5636280d7c653e9b |
| theory/proofs/lean/check/ConeMirrorAxioms.lean | 690e0fc159188cf40bdc63d4a5bd69268fda4f15ca14ec11127b80cca4669149 |
| theory/proofs/lean/check/ArrowRateAxioms.lean | ebd31215f1211ad8e313ff4e3136ee2ae446711dea90d25acf2c7bf13562d06b |
| theory/proofs/lean/check/FoldConditionAxioms.lean | 4d784d2805584945601e3ad311cc2ccf89676c7b42c23483707f4d0e77b84ec1 |
| .github/scripts/check_proofs.py | aade7ccc888b699515380052cdde193b8495aa48f2d82a4d5e11affac145762e |
| theory/proofs/claim-map.json | d3b8bf25ad4fd5f91f7290e2d045f7113b688d6488496dc36975d50a2cff0a2c |
| theory/proofs/reproduce.sh | 9914e43314e8a9eb2e6b51de36cec3cf97c8f3ce2b0dcfec830914f3d7ca7002 |
| records/runs/20261113-cone-state-space/RESULTS.md | 154956cfd946494c0df5fe46ca9ac2d2e232ac0c6e3d8ea9a8a91aa4b4c0b20d |
| records/runs/20261113-cone-state-space/review.md | 99c9609c38f49a84a65eba48cc23edd15ce28ca13d787f2f6aac6c0d6e01127c |
| records/runs/20261113-cone-state-space/T4.md | 4a50ccdb521c942e77da037254f374c60ce1dae12333c1d44fea6fca768cca52 |
| records/runs/20261113-cone-state-space/brief.md | 504485afcb76a8ddfa455afb10e723aa821339ee735a35f8c8036a916c7fae60 |
| records/runs/20261113-cone-state-space/GATE1-A-NOTES.md | e14313818c1a01e44a6c8dd6540b7945275d44bfbde791e76f8daca224504c25 |
| records/runs/20261113-cone-state-space/GATE1-B-NOTES.md | 7f4eae0a2d0c882fecfbfa0b3811191dc5470c60999b5e81d6233a55298102ea |
| records/runs/20261113-cone-state-space/T1-T5-NOTES.md | f65ee48a0f442bfe98a4ebdddc688280b810ec34a6701b73e1313bd28cc0c017 |
| records/runs/20261113-cone-state-space/T3-T6-NOTES.md | ad5acf6b24a73b9b41ce47bbcf654ec30288fdabe8d1405a935ce552183ebd65 |
| records/runs/20261113-cone-state-space/PRIOR-ART.md | d0d828279a9655b68d5dc1c5b389233fc3d7a6489549156e5725150bac168931 |
| records/runs/20261113-cone-state-space/falsifier/FALSIFIER.md | 924680be53b2a6c683fcd3cb621b137da5935145070188e2d9e3a4267a7b1c16 |
| records/runs/20261113-cone-state-space/falsifier/t3d_ring.out | eacfb5bcdcb69b29567708550a92dc5ba8bf052bce2a407c8a2012fda6b1c599 |
| records/runs/20261113-cone-state-space/falsifier/t3d_ring_density.out | 4ba3b36d601f052d6187ba82b7810f1bffbc27fedbcd9cc783eab08547ddb3c8 |

*Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the pins above are of the bytes at hand-off. Since then `RESULTS.md`, `T4.md`, `review.md` and this file carry dated additions, and the module docstrings of `ArrowRate.lean` and `FoldCondition.lean` each gained one dated note saying that Will has since answered that the surface adds what arrives by the two arms (docstring text only; no statement or proof line changed; each recompiled with `lake env lean`). Their new sha256: `ArrowRate.lean` `eb905f0404bdd3f43ce0aa19418ed879ed743da00a620e48db15bdc8caba8df4`, `FoldCondition.lean` `1bf591d09bc59102c996c310be3c65b52950fe9bdab014063443e5ec5025d6d4`.
