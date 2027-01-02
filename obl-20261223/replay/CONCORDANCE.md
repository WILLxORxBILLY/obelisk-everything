# Replay of the core-concordance fixture with the original Rust compiler and Lean

Agent-written, 2027-01-02, revised the same day after several rounds of independent reviews (section "Review"). Language lane, branch `claude/obl-language-walkthrough`.

## Why

The joint board (`new/joint-acquisition-frontier/CORE-CONCORDANCE-PRIORITY-20270102.md` at 5eabd4e0) asks this lane: "Prioritize independent original Rust/Lean replay of the concordance fixture and resolve semantic disagreements by actual provenance." The fixture (`core-concordance-v1/`, Concordance.obl and PortConcordance.obl at 98bd9bd4, unchanged at 5126de60) was checked by an archived Python semantics evaluator: 2,959 judgments, no skips. Its PROOF.md says "Original Rust/Lean replay remains a separate check."

## What was run

- **The original compiler**, `fundamental-9d56c052` (Rust), built from the collection as for all of this lane's programs.
- **Lean 4.36.0** on the compiler's certificates, as `obl/check.py` does for this lane's 58 programs.
- **Not run:** the fixture's own Python generator and its evaluator. They were read only.
- The inputs were fetched as data and are checked by SHA-256 (`replay/concordance_replay.py` line 0).

## Three semantic disagreements, and why the rewrites keep the meaning

The original compiler refuses Concordance.obl as written, on three forms. Each form is accepted by the archived Python evaluator (`algorithm-20261223/checks/obl_eval2.py` at e5cac119), and each is refused by the Rust checker. The dictionary (`fundamental-9d56c052/DICTIONARY.md`) does not say "one model per file"; its `enact` signature has three slots, as the Rust checker does; it does not say what more arguments would mean. The evaluator's reading of more arguments goes beyond it. What shows that the rewrites keep the meaning is the evaluator's own code, which agrees with each rewrite:

1. **Several `model` statements in one file.** The Rust parser allows one model per program. The dictionary's `model` "isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts". The evaluator does not reset names at `model` (about line 355). So splitting is safe only because each scope, run alone by the compiler, has no undefined name. The compiler checks that directly.
2. **`enact` with more than three arguments** (263 lines, with 4, 6 or 8 arguments, in the scope Literal_words). The Rust checker takes 1 to 3 arguments. The evaluator reads an n-argument `enact` as the ordered product (from about line 55), and PROOF.md §2 means that product. So each one is written as nested `enact`.
3. **`derive` and `perp` given one bare reading** (2 lines, in Local_pair). The dictionary's signatures are `derive(reads, q)` and `perp(S)`, and the Rust compiler wants a list. The evaluator reads a bare reading as one reading (about lines 132 to 134). So the reading is wrapped in a list.

None of the three changes any judgment or its expected verdict, the two `refute` lines included.

## Results

| Part | Rust compiler | Lean |
|---|---|---|
| Witness (77 judgments) | accepted, all satisfied | 77 theorems, no gaps |
| Local_pair (12) | accepted after rewrite 3, all satisfied | 12 theorems, no gaps |
| Literal_words (284) | accepted after rewrite 2, all satisfied | 578 theorems, no gaps |
| Derived_bank (182) | accepted, all satisfied | 181 of 182 claims Lean-checked, in chunks (see below) |
| PortConcordance (2,404) | accepted as given, all satisfied | 2,934 theorems, no gaps |

**2,959 of 2,959 judgments hold in the original Rust compiler. 2,958 of them were also Lean-checked in this session.** The per-certificate results are in `replay/concordance_lean.log`. The chunk programs themselves were made in the session's scratch folder and are not in the branch. The certificates hold only per-binding and per-claim theorems, with no theorem over the whole scope, so certifying in chunks with the same bindings is equivalent, claim by claim.

Derived_bank's certificate (480 KB) exhausts this container's memory in Lean, even alone with 14 GB free. So its claims were certified in chunks, each with the same model and all its bindings:
- 159 claims in 7 chunks;
- 22 more claims one at a time;
- all pass, with no gaps.

One claim, `prove reversible(bank, [v0, …, v7], names, [turn(a0), …, turn(a7)])` over the 256-state bank, has a single-claim certificate that still exhausts memory. It is accepted by the Rust compiler and not Lean-checked here.

## Own recomputation of the fixture's mathematics

`replay/concordance_replay.py` line 4 recomputes the numbers of PROOF.md §1 to §3 with this lane's own chart code, not the fixture's. It does not re-prove §1's bound, §3's 5 + 5 classification, the quaternion bases or the count 136:

- the ten cases (24, 205, 242, 132, 96, 144, 72, 88, 152, 219) give exactly J8's comparison on all 65,536 pairs;
- their half-weights give a refinement q_S;
- the evaluation image has dimension 8, and its dual is {0, 481, 542, 1023}, with blocks (0, 5, 6, 7, 8) and (1, 2, 3, 4, 9).

**A link to this lane.** q_S gives every axis charge one: Blueprint 16's declared charge. The witness's translation was chosen to give it (PROOF.md §2: translation "realizes any quadratic refinement"), so this is a supplied choice, and it adds nothing to step 37's `declared_alive`. In step 37's real algebra for that structure, R's route is real. The fixture's own words realize q_S with Majorana letters that carry the phase i: 128 of its 256 grade words have an odd power of i, R's charges 3 and 35 and the actor 64 among them.

## Replay

```
# fetch the two inputs at 98bd9bd4 into a folder of their own, then:
python3 -I replay/concordance_replay.py <compiler> <folder>     # 5 lines and 4 scope lines, all True (log: replay/concordance_replay.log)
```

The Lean chunking is described above. It is not automated here, because the inputs are not in this branch.

## Status

| Claim | Status |
|---|---|
| All 2,959 judgments hold in the original Rust compiler, after three rewrites into forms the Rust checker accepts, each matching the archived evaluator's reading | derived (replay script and log) |
| 2,958 of them were Lean-checked in this session; one `reversible` claim exceeds memory | checked in this session (results in `replay/concordance_lean.log`, chunk programs not saved); the one claim is open here |
| The three rewrites change no judgment's meaning | by the archived evaluator's own reading of each form, cited above |
| The fixture's J8, q_S and dual blocks | recomputed with own code (the numbers, not §1's bound or §3's classification) |

## Review

**Jan 2** (two reviews of 1b2cbcbe). Corrections:
- The rewrites were justified by the dictionary's text. The limits actually come from the Rust checker; the evaluator's own code is the authority for the meaning, and it is now cited.
- The Lean results were not reproducible from the branch; their per-certificate results are now saved.
- The link to the declared charge now says the charge was chosen, and that the fixture's words carry the phase i.
- "Recomputes §1 to §3" now says "the numbers of".
- Aside, the fixture's own issue: PROOF.md's pinned evaluator SHA (778bc817…) matches none of the three committed versions of obl_eval2.py, and PROOF.md exists at 5126de60 but not at 98bd9bd4.

**Jan 2, later rounds**: the replay script now reads the ten cases from the pinned file, counts only lines that change (263), and its header cites the evaluator's reading (fifth to seventh rounds); the dictionary wording was corrected (eighth and ninth rounds).
