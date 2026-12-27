# Next steps

Agent-written, 2026-12-25. A list of what would advance the work from here. Section numbers refer to `ALGORITHM.md`. Nothing here is a rule; Billy decides.

## 1. Decisions only Billy can make

1. **The contradictions** ("Where the record contradicts itself", items 1 to 17). Each states both sides with quotes:
   - the four names;
   - "Undetermined";
   - minimum repair;
   - least collision (the math is now proved in Lean, `ALGORITHM.md` 1.19 row 19: the two orders give (0,3) and (1,2) on the same rows; only the choice of order is left);
   - the constant 1 (proved, 1.19 row 21: it changes a verdict only on covered targets that answer 1 on the all-zero record; only the rule "is 1 given?" is left);
   - "four questions";
   - the step lists;
   - `model`;
   - derived or supplied;
   - recovery as the centre;
   - what the quarter turn needs;
   - "zero `Classical.choice`";
   - is a selector needed;
   - did P vs NP cycle 5 compile;
   - is the closure complete;
   - is reuse compulsory;
   - how much does one law carry.
2. **Gaps in the language dictionary**, found by evaluating the record's .obl (section 1.18):
   - **Registers.** `DICTIONARY.md` does not say what `compare(u, register)` or `compare(register, register)` reads. The files' usage, and every judgment that depends on it (147 uses), fit "the first slot".
   - **Word letters.** `J` and `Y` as letters: I read J = XZ and Y = iXZ.
   - **The `perp_inf` special form** `perp_inf("nonuniform_zero_gate", …)` has no finite rule.
   - **Numeric case banks.** The dictionary rejects "passive integer `case` domains", yet some files use `case 4`.
   - **Order of `reversible`'s arguments.** The dictionary row gives `reversible(W, view, transforms)`, but the files write `reversible(domain, W, view, transforms)`.

   Each is a one-line ruling.
3. **The three walkthroughs.** `ALGORITHM.md` (this branch), `FRAMEWORK.md` and `obl-20261223/` (sibling branches) overlap and sometimes disagree; contradiction 13 is one case. Choose whether to merge them, and which wording wins.

## 2. Files to recover

These are cited by later files but are missing from the collection. The Mac mini was due back about 10 days after Dec 22.

| Missing | Cited by | What it would settle |
|---|---|---|
| NIST raw tables (`raw/`, `menu.json`, `ledger.tsv`) | `3-studies/memory-and-records/nist-recovery/README.md` | The test on real NIST data (section 1.16) |
| `cover.json`, `certificate.json`, `triangular.json` | `3-studies/computation/hc4-residual-audit/README.md` | The cubic HC₄ test (index replay 29) |
| `house-29203/network/Latest.md` | `Blueprint.md` (backreaction row) | The observer network counts 15, 30, 120 and 136 (section 1.14) |
| `exchange-visibility/self-check/Results.md`, `verdict/Feedback.lean` | `invariant-crosscheck/*` | The BACKREACTION self-check (section 1.14) |
| `lines.json`, `final.json`, `upgrade.json` and the logs it links | `3-studies/exchange-and-witnesses/relationship-quotient/README.md` | The 26 triples, the ten-dimensional active space and the 289 price jumps |
| `standing-3e80/selected.json` | `standing-3e80/Proof.md`, line 42 | Superseded: `Mirror.obl` carries the 296 walk |
| The 12 MB multi-cut zip; the 11 GB v11 master | Drive | The archived sources behind the Dec 23 syntheses |
| Whatever is on the Mac mini | `CLAUDE.md` | The more recent work |

When files arrive, rerun `checks/run_all.py` and `checks/obl_eval2.py` over the new folders.

## 3. Open questions the record itself names

- **What fires.** The selection between allowed actions (A1, A2, section 1.10; contradiction 13). Every dimension leaves this supplied: a larger reversible record "cannot select between the alternatives" (`drive:GAMMA` §5, line 58).
- **Self-sustaining expressions.** "Whether the available expressions necessarily generate such complementary participation is the next unresolved mathematical question." (section 1.14).
- **Supplied against forced.** Which tables, dynamics, menus and weights can be derived instead of supplied (section 1.18). The forcing results listed there are the starting points.
- **General proofs behind finite checks.** These are not checked:
  - the quantum lower bounds;
  - "least order 64";
  - the minimum of 17 under full symmetry;
  - β;
  - the stabilizer crossing;
  - every "for all n" claim.

## 4. Concrete next work (an agent can do these)

1. **Results still to replay.** Rebuild the index results whose statements are exact but not yet rebuilt:
   - `order-rank` (512 maps);
   - `typing-01a290db`: the 48 maps and 16 classes (its section 2 is replayed: `ALGORITHM.md` 1.16 item 29);
   - `relationship-quotient`: cannot be replayed until its data files (`lines.json`, `final.json`, `upgrade.json`) are recovered; they are not in the collection;
   - `odd-routing`: the 32 and 64 witness counts and the Q₈ × C₂ history (the 414-write word and the two-register necessity are replayed: 1.16 item 30);
   - `minimality-from-otherness`;
   - `gravity-signed-queries`;
   - `grounding-29199`: the 41,006-pair regrowth run (its `.obl` judgments, including the 3-of-29 panel, all hold: `ALGORITHM.md` 1.16 item 31).
2. **A semantics document.** Write the evaluator's rules as a plain semantics of the 15 words, with each choice marked against `DICTIONARY.md`, for Billy to rule on.
3. **More general proofs in Lean.** `checks/lean/Chain.lean` uses Lean 4.15 core; `NoIdle.lean` and `Witness.lean` use Lean 4.36 core for `grind`; none uses Mathlib. Done so far: `ALGORITHM.md` 1.19 rows 1 to 54, L1 and L2. Still open, each checked only on finite cases so far:
   - the rest of `descent-3e80-ports`: the class count of the common record (2^|F(S) ∩ F(T)| per position) and the inclusion–exclusion identity of section 3 (its commuting-records core is row 52, its marginal-gain identity row 53); the Invisible Loop and Sharp Coherent Envelope Theorems (sections 4 and 5). The Junction Theorem in full (rows 45 to 48 and 51) is proved. The Minimum Placement Theorem's characterization (row 49) and exact minimum max(1, |A| − ν(G[A])) (row 50) are proved; its further count |U|−ν(G[U]) for an installed bank is not. (The No Idle State Theorem, which this list once mislabeled as the Junction Theorem, is proved: row L1.)
   - the One Bit Witness Theorem (`transport-cost`): m marks suffice and m − 1 do not. Its lower bound needs a dimension count for isotropic subspaces.
   - the Single Orbit Theorem (`clock-free/Grid.md`): |S ∪ (S+1)| ≥ 32. The record's own Lean (with Mathlib) checks the coded criterion; the bridge from grid positions to the ternary code is a written proof.
   - the Three-Block Radical Completion Theorem, which is three copies of row 38 (the Coupled Margin Theorem's criterion and dimension count are rows 38 and 54).
   - the encode budget J_w.

   Each new theorem goes into the table in `ALGORITHM.md` 1.19. Then refresh `Chain.log` and run `checks/refresh_counts.py`, which refuses a named theorem that is missing from the axiom log.
4. **Fold in new material** as it arrives. Index new folders the way `STUDY-INDEX.md` was built, and extend the replays.
5. **After any edit** to `ALGORITHM.md`, run `checks/quote_check.py`, then `checks/refresh_counts.py`, which rewrites the stated quote and theorem counts. After any change to a check, run `checks/run_all.py` and update the saved log only if the change is intended.

## 5. How to resume in a new session

Read `README.md`, then this file. Run `python3 -I algorithm-20261223/checks/run_all.py` from the repo root; it should print `ALL SAME`. The branch is `claude/obelisk-algorithm-walkthrough`.
