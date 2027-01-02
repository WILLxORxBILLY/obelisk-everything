# Next steps

Agent-written, 2026-12-25. A list of what would advance the work from here. Section numbers refer to `ALGORITHM.md`. Nothing here is a rule; Billy decides.

## 1. Decisions only Billy can make

1. **The contradictions** ("Where the record contradicts itself", items 1 to 18). Each states both sides with quotes:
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
   - what the quarter turn needs (resolved Dec 31 from the source file: the second statement is the same session revising the first three minutes later; nothing is left for Billy here unless he disagrees);
   - "zero `Classical.choice`";
   - is a selector needed;
   - did P vs NP cycle 5 compile;
   - is the closure complete;
   - is reuse compulsory;
   - how much does one law carry;
   - what `produce` costs (added Dec 30; **ruled by Billy, Dec 30: cost 1**, exact by `ALGORITHM.md` 1.19 row 80).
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
- **Supplied against forced.** Which tables, dynamics, menus and weights can be derived instead of supplied (section 1.18). The forcing results listed there are the starting points. Dec 29: the algebra words are settled (`ALGORITHM.md` section 1.20). Above `compare` nothing is supplied once the comparison separates. Below it, compositionality is derived from the price of `compare` (row 74), name-freedom is the type of `port` (row 02), and independent variation is the absence of a declared tie (row 75). Dec 30: the prices follow from erasure-free steps (row 77) and the port type is name-freedom (row 78). What is left: one bit as the unit of a reading, one reading of mine (choice 9 in `SEMANTICS.md`; reading `compare` as an interaction term is the record's own for signed words, row 82), and the price of `produce`, now ruled 1 (contradiction 18, row 80).
- **General proofs behind finite checks.** These are not checked:
  - the quantum lower bounds;
  - the minimum of 17 under full symmetry;
  - β;
  - the stabilizer polynomial's validity through 1/4 (`record-optimum`; the crossing itself is checked);
  - the "for all n" claims not yet proved in Lean. On Dec 30 and 31 these were proved for every size: inevitability's count, the radical index, witness flips, one message for several readers, the Reset Lifetime and Directional Preparation theorems, the One Bit Witness Theorem, the Unbounded Irreducibility Theorem, the switch graph for every formula, and the realization of every invariant table, which completes inevitability and the Neighborhood Deficit Theorem's matching, through Hall's theorem (`ALGORITHM.md` 1.19 rows 81, 83 to 89 and 91 to 93). None of the "for all n" claims that `ALGORITHM.md` names as checked only on small cases is left. The quantum lower bounds are still written arguments.

## 4. Concrete next work (an agent can do these)

1. **Results still to replay.** Rebuild the index results whose statements are exact but not yet rebuilt. (Done Dec 28, as .obl judgments in `checks/forced_replays.py`: `order-rank`'s 512 maps, `typing-01a290db`'s 48 maps and 16 classes, and `odd-routing`'s witness counts and Q₈ × C₂ history; `ALGORITHM.md` 1.16 items 29, 30 and 33.)
   - `relationship-quotient`: cannot be replayed until its data files (`lines.json`, `final.json`, `upgrade.json`) are recovered; they are not in the collection;
   - `gravity-signed-queries`: the headline numbers and the sharp construction are checked (`ALGORITHM.md` 1.16 item 35); the necessity proof is not;
   - `grounding-29199`: the 41,006-pair regrowth run (its `.obl` judgments, including the 3-of-29 panel, all hold: `ALGORITHM.md` 1.16 item 31).
2. **A semantics document.** Done Dec 28: `SEMANTICS.md` states the evaluator's rule for each word, marks each as same, narrower, my reading or the files' other form, and lists nine choices for Billy to rule on.
3. **More general proofs in Lean.** `checks/lean/Chain.lean` uses Lean 4.15 core; `NoIdle.lean` and `Witness.lean` use Lean 4.36 core for `grind`; none uses Mathlib. Done so far: `ALGORITHM.md` 1.19 rows 1 to 107, L1 and L2. Still open, each checked only on finite cases so far:
   - the rest of `descent-3e80-ports`: the Invisible Loop and Sharp Coherent Envelope Theorems (sections 4 and 5), which are operator-algebra results. They are now checked by exact computation of the algebra (`ALGORITHM.md` 1.16 item 34: every 5-site graph and sensor set, and both constructions through n = 7), not proved in general; the counting step of section 5 is proved in Lean for every k (1.19 row 64). A Lean proof needs matrix algebras over ℂ, which core Lean lacks. Section 3 is proved (rows 52, 53, 56, 58). The Junction Theorem in full (rows 45 to 48 and 51) is proved. The Minimum Placement Theorem is proved in full (rows 49, 50, 57). (The No Idle State Theorem, which this list once mislabeled as the Junction Theorem, is proved: row L1.)

   Each new theorem goes into the table in `ALGORITHM.md` 1.19. Then refresh `Chain.log` and run `checks/refresh_counts.py`, which refuses a named theorem that is missing from the axiom log.
4. **Fold in new material** as it arrives. Index new folders the way `STUDY-INDEX.md` was built, and extend the replays.
   - **Material already here but not yet folded in** (measured Dec 31 from the deep-pass claim files; then partly closed the same day). The master zip: the deep pass logged 1,548 claims on 158 of its files. Read directly and folded in on Dec 31: `01-previous/Beal-arc.md` (B00 to B16), `01-previous/Fork-Blueprint-arc.md` (F00 to F11), `01-previous/Codex-midnight-to-morning-breakthrough-chain.md`, `10-sprint30f/Beal-late-F18-chronology.md`, `09-sprint30e/Beal-observer-F18-and-parity-arc.md`, and parts of `06-sprint30b/Fork-0118-to-0124-contact-permission.md`, `06-sprint30b/Fork-0527-to-0547-reconstruction.md`, `02-current/Midnight-foundation-excerpts-sprint30.md` and `05-sprint30-completion/Beal-morning-supplement.md` (Part 3 rows 2 to 8c; checks `beal_arithmetic.py`, `beal_symplectic.py`, `fork_checks.py`). Still to read: `09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`, `06-sprint30b/Native-rate-Fork-geometry-and-pivot.md`, the rest of the four partly read files, `RECOVERED-THREADS.md` (inside the earlier-recovery zip), the frontier dossier, and the raw `sources/S0x.md` OCR. The two addition zips are read, except `12-sprint30h/Atlas-gradebook-chronology.md` and the checkpoints.
   - Lesson from Dec 31: a reconstruction's tables can be checked against the model it states. The F18 transition law held for all 2,448 maximal silent spaces; the run-length table matched only once the target was read as the limiting law. Check a table before trusting a reading of it.
5. **After any edit** to `ALGORITHM.md`, run `checks/quote_check.py`, then `checks/refresh_counts.py`, which rewrites the stated quote and theorem counts. After any change to a check, run `checks/run_all.py` and update the saved log only if the change is intended.

8. **The joint primitive-closure lane (Jan 1, 2027).** `joint-closure/LEDGER.md` is the indexed ledger, and section H of it gives the lane's answer. Still open in that lane:
   - Report 19's and Blueprint 20's figures are now all checked (ledger sections E and F).
   - The native battery is done (ledger section K). The actual fixtures do not embed the independent four-mark model through their receipts. What remains is a signed structure that the fixtures themselves supply: resident uniformity leaves only two, and neither works.
   - Is there a native operation, short of a supplied reference, that makes the literal sign a function of the state? The ledger's countermodel says the present words have none.
   - Answered Jan 2, 2027 (ledger M8 to M11, ALGORITHM section 1.23): the controlled contact set is universal in encoded form. Its closure is exactly USp or SO of 2^(k+1), because the literal layer is real. With one non-real phase it is SU(2^(k+1)). The compile cost is answered too (ledger M12 and M13, ALGORITHM section 1.24): O(log(1/ε)^1.45) gates per logical 2-qubit gate, at least Ω(log 1/ε), on 2L + 1 qubits, from the all-zero start. Still open: explicit constants or exact synthesis on the 8-mark set, a layout-aware cost, and odd numbers of marks, where the product of all Majoranas commutes with every gate. Jan 2, later: every nondegenerate native chart is classified (ledger M14 to M16, ALGORITHM section 1.25). The group is SO or USp by the Arf invariant of the signed structure, and J8's declared charge gives SO(32). Degenerate charts too (ledger M17 and M18, section 1.26): an odd silent charge is a native i, and coherent contacts on its sector reach SU with no supplied phase. The declared charge's actor 32 is one. Open: which structure the actual receipts carry (REALTURNS leaves the bit free), and whether any native dynamics selects a sector of an odd silent charge. Later on Jan 2 (ledger M19, section 1.27): the line between classical and universal coherent sums is the equality of their counts. The real turn (1 : 1) stays classical, and any unequal sum (for example 1 : 2) is universal.

## 5. How to resume in a new session

Read `README.md`, then this file. Run `python3 -I algorithm-20261223/checks/run_all.py` from the repo root; it should print `ALL SAME`. It takes about 30 minutes (Dec 30), so give it a timeout of an hour and run Python unbuffered (`-u`) to watch progress. The branch is `claude/obelisk-algorithm-walkthrough`.
