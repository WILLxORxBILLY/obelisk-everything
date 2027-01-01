## 1.14 Backreaction: when reading or writing changes what can be read later (checked in part)

"Backreaction" is used in three exact senses in the record. One is a named session: BACKREACTION ran from Dec 11, 22:59 UTC, to Dec 18 (`3-studies/otherness/invariant-crosscheck/grand_synthesis/Audit.md`, line 7). All three senses are the same test pointed back at the system that runs it.

**1. A write changes later admissibility.** "Backreaction here means a write changes later admissibility." (`3-studies/observatory-NOT-AUTHORITATIVE/concordance-full-29078/Read.md`, line 82; not authoritative by folder, quoted for the definition only). In the algorithm's terms: an act of recording changes the menu $\mathcal A$ or the legal set $T$ for later steps. The test must then be run on the joint history of record and later permissions, not on the record alone. The blueprint row says how to test it: "Attach the observer, record whether it can act, and intervene by removing a contact while retaining later requests." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-2157255ff3e9aa8a-Blueprint.md`, line 520). Its counts there are 15 mover classes, 30 with witness eligibility, 120 once the observer's send is observed. I could not check these: the cited `house-29203/network/Latest.md` is not in the collection.

**2. A repair must keep what it erases somewhere.** "A reversible correction sending different damaged inputs to one repaired visible state has to keep their difference somewhere." and "A hidden clock is possible even when visible replay is exact." (`3-studies/otherness/invariant-crosscheck/grand_synthesis/README.md`, line 37; dated there 11 to 18 December 2026). This is the fibre theorem with the repair as the record: two damaged inputs in one visible fibre must differ in a hidden part, or the repair is not reversible. The same session's last question gets an exact answer, the transfer theorem: "Some transfer with boundary b is silent    ⇔    Lr = b has a solution." (`3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md`, line 326). In plain words, moving a conserved token across a network of frames either leaves every closed loop looking unchanged or must show up in some loop, and a parity calculation on the network decides which in advance. On a complete network, an even number of at least four frames always shows it; an odd number can always hide it (same file, lines 347 to 349). The recoverable fact is the class of the endpoints "modulo the image of L", and the record calls this "the fibre theorem applied to the role changes" (line 331). **Mine:** all 771 connected graphs on 2 to 5 vertices, 55,894 edge patterns, 7,521 graph and endpoint choices, of which 1,842 force a changed loop and 5,679 permit a silent route; the Laplacian test agrees with direct enumeration of cuts in every case; on four frames 512 of 4,096 pairs keep the return pattern; and on complete graphs with 3 to 9 frames a silent pair exists exactly when the count is odd (now proved for every n, section 1.19 row 31). All match the source. Section 1.19 rows 22 and 29 now prove the transfer theorem in general, with the Cycle Parity Theorem the record's Lean assumes and the witness direction. (Dec 26: the exact counting form of this, for internally reversible machines, is now proved in Lean, section 1.19 row 42. A machine that must keep reproducing an irreversible visible command needs exactly Σ_y c_T(y) states for horizon T: at least that many, and that many suffice (row 44). For one command that count grows as n + rT, so no finite machine can do it forever.)

**3. Self-sustaining needs a factor the system may not have.** In the overnight Fork work (Dec 21, UI 5:27 to 5:47 AM), the returning middle expression satisfies $s=gs^2$ with $0<g\le\sqrt{63}/8<1$, so a nonzero self-return needs $s=1/g>1$, outside the cap: "**Therefore a fully balanced, maximally entropic rim population with this particular raw double-cross wiring cannot sustain a nonzero, exactly scale-preserving self-return with fixed rim neighbors.**" (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-1d550a35ee745fa0-Fork-0527-to-0547-reconstruction.md`, line 749). And: "And we cannot introduce a normalization step merely because we would like the system to sustain itself." (line 762). The open question it leaves: "When an expression exceeds the unit-rim crossing cap, can an already generated expression of smaller depth supply the complementary factor required for continued participation?", with the necessary condition $e\le\sqrt3/(4R)$; "Whether the available expressions necessarily generate such complementary participation is the next unresolved mathematical question." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-c88918d811690ab7-Fork-load-bearing-excerpts-sprint30.md`, lines 310 to 324). I did not check the bound on g: the passage does not define the cap α, and it says an intervening step (G00621) is missing.

**A related check.** History shows only in joint statistics: with two shifts of equal weight, choosing one shift once and choosing afresh each time agree on one step, and differ on two (1/2, 0, 1/2 against 1/4, 1/2, 1/4 for net moves 2, 3, 4; same Fork passage, lines 773 to 788). **Mine:** exact.

**What this means for the algorithm** (my reading). Backreaction is not a new principle. It is the instruction to put the observer, and what its record does, inside the history X before running the test. Three outcomes are then possible, and the record has an exact case of each: the observer's write changes what is permitted later (sense 1); a repair hides a difference that must survive somewhere (sense 2, and the transfer theorem says when it must surface); or the system cannot reproduce itself without a supplied normalization (sense 3, still open). Protocol step 2c (the test run separately for answers, permissions and reuse) is where this belongs. **Not in the collection:** the BACKREACTION self-check files that later studies cite (`exchange-visibility/self-check/Results.md` and `exchange-visibility/verdict/Feedback.lean`).


## 4.1 The protocol

**Step 0. Ground.** Use only words and items that exist: the 32 words, the register D1 to D7 and F1 to F22, and named results with their files. Any other word is "adjacent language" and must be marked as such. This is how the Dec 21 run did it: "Executable `.obl` words appear in `code`. ... Mathematical notation and explanatory English are adjacent language. ... I have introduced no new `.obl` primitive." (`conversation/main.md`, 00:40 UTC). Billy's rule: "NO NEW NATIVE RULES." (`gap-billy-016`).

**Step 1. Formulate (F12).** Write `𝓕 = (X, S, T, 𝒜, C)` and a required equality `E` if a rewrite is involved (F14).

| Field | Say | `.obl` |
|---|---|---|
| X, cases | the admissible cases, in a fixed order `0..N-1`; finite, or say how they are bounded | `case` |
| S, readings | what is kept of each case; each a Boolean or multivalued column; the constant 1 only if declared | `read` |
| T, target | the answer that must be fixed | `read` (target column) or an `other`/`change` term |
| 𝒜, constructions | which constructions and interactions are allowed: `other`, `change`, and any admitted law (A1) or selector (A2) | named terms |
| C, cost | `other` free, `change` 1 per distinct node; the work bound for Unknown, in steps or cases; the repair measure (4.2) | stated in the report |

**Step 2. Strip.** List every premise. For each, ask: does the conclusion survive without it (`CANON.md` question 1)? A premise is supplied if removing it admits a case that breaks the conclusion. Name that case.

**Step 2b. Name the layer.** Say which of the spine's six layers the run tests: existence, sufficiency, transition, memory, acquisition, or enactment (`drive:THE-OPERATIONAL-SPINE §I`). A result proved at one layer says nothing about the others.

**Step 2c. One answer or a set of permitted answers?** If any permitted action will do, the record needs a cover, not a partition (`drive:WITNESS-TO-AUTONOMY §2`). Test that every record class shares a permitted action, and that this survives each step.

**Step 2d. Forced or supplied? (Dec 31, from section 1.20.)** Before supplying an algebra word, check it against the forcing chain. `other`, `change`, `compare`, `turn`, `braid` and `produce` are each the only object meeting a criterion the record states (1.20). Supply only what 1.20 lists as still supplied: that the comparison separates, one bit as the unit of a reading, the per-anchor reading of `compare`'s price (`SEMANTICS.md`, choice 9), and that no tie between fused parts is declared. A model's tables, dynamics, menus, charts and weights are still supplied (section 1.18, layer 3); name each one in the report's second section.

**Step 3. Test (`covers`).** Run `covers(S, T)`. One of two things comes back:
- `Determined`: no two cases with one record and two answers. The answer is forced.
- `Collision(i₀, j₀)`: the least such pair under the fixed order. The answer is not forced on that pair.

**Step 4. Force (`force`).** Run it on the joint question, not on the parts: marginals cannot see joint support (`drive:CROSSINGS §2`). For each record value that matters, run `force(S, r, T)`. Report Is, Isn't, Both or Neither, with the least witnesses. Report Unknown only if the work bound ran out, and give the bound. Never write Unknown for Both, or Both for Unknown.

**Step 5. Certificate (`derive`, `prove`, `refute`).** For a pass, `derive` emits a formula from the readings. For a fail, it returns the least twin. State each verdict with `prove` or `refute`. Note that `derive` gives a correct formula, not a cheap one (F17: "no optimality claim"; see 4.4).

**Step 6. Repair.** If there is a collision, find the minimum repair, and say which measure (4.2). Give a lower bound against every permitted rival and a construction that meets it (`CANON.md` question 3). Say where the added distinction could come from, or say that the count does not tell you (`pt-algorithm-006`). On an unresolved binary domain the repair must be the question itself up to a constant, and for all futures its size is the largest number of distinct future rows behind one record value (`drive:HOW-THE-BREAKTHROUGHS §4`, `drive:PROOF-BANK §2`). A label computed from the record alone never repairs anything.

**Step 7. Repeat after composition.** If the result will be composed with another expression, or a step will be applied, run the test again after it: `reuse` for one step, `compile` for all futures (F21, F22). A pass before composition says nothing about after (`ov-chain-012`).

**Step 8. Report.** Four sections, in this order (`Q32`, `CANON.md`):
1. What is forced: the result, the smallest premises, and the certificate.
2. What is supplied: each premise, each collision witness, each choice.
3. The minimum repair: the measure, the lower bound, the construction.
4. The next irreducible reduction: the remaining implication with its quantifiers.

**Step 9. Outcome.** Billy's order names three outcomes: "PROVE REDUCE OR UNIFY" (`Q133`). In terms of the run (my reading):
- **Prove**: the test passes under the stated 𝓕, with a certificate.
- **Reduce**: a premise is shown to be unnecessary (stripping), or a word is shown to reduce to another (as `reuse` to `covers`, `ov-fork-009`).
- **Unify**: two results are shown to be one test on one record (as section 1.12, or the five readings of one obstruction, `O-fork-090`).
- A **refutation** with a witness is a fourth, equal outcome (`Q36`).

**Step 10. Scope and replay.** State the exact file and hypothesis of every "proved" and "Lean-checked". Keep receipts. Run twice. See 4.3.

**Checking new work against what is already here** (Dec 25).
- A new `.obl` program can be checked against the dictionary's semantics by running `python3 -I algorithm-20261223/checks/obl_eval2.py path/to/folder` from the repo root. Each judgment prints as holding, not holding or skipped. The 38,066 judgments already evaluated serve as a conformance suite for any future implementation of the language.
- `python3 -I algorithm-20261223/checks/run_all.py` reruns every check in this folder and reports any change from its saved log. It takes about 30 minutes; give it a timeout of an hour.
- A new general claim can be added to `checks/lean/Chain.lean` (Lean 4.15 core, no Mathlib) with a `#print axioms` line; the compile must show no `sorryAx`. `checks/row_map.py` then says whether it rests on the comparison axioms.
- `python3 -I algorithm-20261223/checks/quote_check.py` finds every quote of this document in the collection; `--full` also opens the split Drive zips.
