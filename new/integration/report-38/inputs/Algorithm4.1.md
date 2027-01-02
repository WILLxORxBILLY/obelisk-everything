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
- `python3 -I algorithm-20261223/checks/run_all.py` reruns every check in this folder and reports any change from its saved log.

## 4.2 Choices the record leaves open (declare them)
