# Handoff: language lane (obl-20261223), checkpoint 2027-01-02

Agent-written. Branch `claude/obl-language-walkthrough`. Checkpoint of commit f7b964e3 plus this file. Nothing was rerun for this checkpoint.

## State

- Steps 35 to 39 of `DERIVATION.md`, with the replay of the core-concordance fixture, are done and pushed. Each has been through review rounds; the ninth round's fixes are in f7b964e3.
- The last full check, run on f7b964e3's tree before its commit, printed ALL GOOD: 58 programs, 3,748 claims, each claim turned round and refused, 38 plain-code scripts, four contact generators reproducing their programs byte for byte, 58 certificates with 4,574 Lean theorems, and `checks/Contact.lean`, `Square.lean`, `RealTurns.lean` and `SparePair.lean` matching their logs.
- Where to start reading: `START.md` items 53 to 58; `contact/CONTACT.md` (step 35), `SQUARE.md` (36), `REALTURNS.md` (37), `READING.md` (38), `SPAREPAIR.md` (39); `replay/CONCORDANCE.md`.

## Jobs that were running at the checkpoint

Two independent review agents of round 10, on f7b964e3, were running and had not reported. Their results are not in the branch.
- Reviewer A: claims and wording in the files above. Scratch: /tmp/claude-0/s/302178909889/scratchpad/review46a/.
- Reviewer B: fuzzing `contact/realify.py` against the compiler's lexer, and mutating `checks/realify_checks.py`. Scratch: /tmp/claude-0/s/302178909889/scratchpad/review46b/.

## Round-10 review A (arrived after the checkpoint; not yet verified or fixed)

Reviewer A's findings on f7b964e3, as reported (scratch: /tmp/claude-0/s/302178909889/scratchpad/review46a/):
1. READING.md's sign statement holds only one word at a time: swapping i1 and mi1 (i -> -i throughout) satisfies all 469 claims of 57, so 57 fixes only their relative sign, not which way i points; the root words xr and zr are also sign-free.
2. "The lift ... squares to 2" (DERIVATION 39, SPAREPAIR, REALTURNS, START 57) uses the bare sum a + J a b; step 35 defines the lift as (x + y)/sqrt 2, which is then an involution. Suggested: "the sum squares to 2, so the lift (a + J a b)/sqrt 2 is an involution, as with the phase i".
3. Review bookkeeping: SPAREPAIR says four rounds (five); READING says seven (eight); SQUARE's header lost "DERIVATION step 36. Language lane, ..." and its sixth-to-eighth section holds ninth-round edits; REALTURNS' sentence was reworded in round nine; CONCORDANCE logs the fifth round twice under two names.
4. "11 signed programs" is not yet scoped to exclude 58 in DERIVATION 39, START 57, SPAREPAIR's first status row and line 22, and realify_checks.py's header and line 1 text.
5. "About 80 of the 123" should be "at least 84" (the i1 claims on t32, u, y and w are forced too).
6. CONCORDANCE's dictionary sentence: say the checker takes at most three arguments.
7. realify_checks.py line 169's vertical-tab refusal is a one-line fragment judged by exit code (redundant with the message-checked list).
8. contact/square_replay.json lacks 58's receipt and certificate.
Reviewer A found all counts correct (2,714; 2,455; 55; 192/148; 62/48; 129; 447 others; 3,748). Reviewer B's report arrived next (see below).

## Round-10 review B (arrived after the checkpoint; not yet verified or fixed)

Reviewer B on f7b964e3 (scratch: /tmp/claude-0/s/302178909889/scratchpad/review46b/, with mut_results.txt, fuzz_lex.py, fuzz_judge.py, fuzz_real.py, demo/):
- No input found that realify.py carries wrongly with exit 0. About 900,000 random byte strings were compared with a copy of the compiler's lexer: 0 token mismatches. 23,200 programs were fuzzed with the compiler as judge: 0 differences.
1. realify_checks line 5 misses three tokenizer mutants that carry wrongly: a `/*/` closing early (find('*/', i + 1)), a line comment ending at a form feed, and one ending at a splitlines() break. Suggested: crafted programs for these, tab and form-feed separators, and a small seeded fuzz with the compiler as judge.
2. Line 4's "no phase i, no Y" scan pairs quotes across comments and misses `+` and repeated `i`. Suggested: check the compiler's values (every word of 58 has an even phase), and parse strings with ^[+-]?(i*)([IXZJY]+)$ from realify.tokens().
3. The escaped-dual test `read q = "du\al"` is refused by the compiler itself. Use `word a = enact(word("X"), "du\al")`, and match each expected message.
4. Wording: realify refuses control characters only outside comments and strings, as the compiler does.
5. realify.py does not check its orientation argument (accept only 1 or -1); invalid UTF-8 gives a traceback; the check has no subprocess timeouts.

## Next steps

1. Read the round-10 reviews if they arrive; verify each finding; fix what holds; run the full check; commit with [skip ci]; push; verify remote bytes.
2. Open items (DERIVATION "Not done here"):
   - which signed structure the actual receipts carry (step 37 leaves R's and the receipts' parities free);
   - the silent pair's real lift where 36 is odd (step 39 covers 36 even);
   - SU on the physical carrier, and the coherent two-sector control (the algorithm lane's premise);
   - the one concordance claim not Lean-checked here (`reversible` over the 256-state bank; it exceeds this container's memory).
3. Known gaps in the checking, stated in `contact/SQUARE.md` and `contact/READING.md` ("What the checks do not cover").

## Exact commands

From `obl-20261223` (paths are this session's; the compiler and Lean were built from the collection into the scratch folder):

```
S=/tmp/claude-0/s/302178909889/scratchpad
export PATH=$S/lean/lean-4.36.0-linux/bin:$PATH
WORK=$S/cw timeout 598 python3 -I obl/check.py --write        # the full check (about 8 minutes); without --write it only compares
B=$S/cw/target/debug/obelisk-lang
python3 -I checks/realify_checks.py $B                          # 6 lines (log: checks/realify_checks.log)
python3 -I checks/reading_mutation_checks.py $B                 # 6 lines (log: checks/reading_mutation_checks.log)
python3 -I contact/emit_square.py > obl/56-Square.obl           # likewise emit_reading.py (57), emit_realreading.py (58), emit_obl.py (55)
python3 -I replay/concordance_replay.py $B <folder with the two fixture files>   # log: replay/concordance_replay.log
lean checks/SparePair.lean                                      # likewise Square, RealTurns, Contact; compare with the .log files
```

A fresh container must rebuild the compiler from `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052` (Rust) and install Lean 4.36.0; `obl/check.py` builds the Lean library it needs.

## Inputs and source pins

- The joint handoff: `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at 20f037ea; the board `CORE-CONCORDANCE-PRIORITY-20270102.md` at 5eabd4e0, on branch research/joint-acquisition-frontier-20261231.
- Origin Reports 57 and 58 at 2b239121 (J8, J6, R = {3, 35}, the targets).
- Report 20 at b2f02922 (section 3 and fixtures README section 2: the rank-six square, the silent pair, the all-one choice, R with (4, 68)).
- Blueprint 16 at 5bcfdd53 (the cube chart, PairFold, the declared charge).
- The algorithm lane's ledger at 098ecbef (`algorithm-20261223/joint-closure/LEDGER.md`, `battery.py`, read only); ALGORITHM.md §1.22 to §1.24 at e5cac119; the archived evaluator `algorithm-20261223/checks/obl_eval2.py` at e5cac119.
- The concordance fixture: `new/joint-acquisition-frontier/core-concordance-v1/` Concordance.obl (SHA-256 d583cfcdcb3ef3e722bda87ccf6191bbab13e7bb01fe5226234c299f7492d31f) and PortConcordance.obl (8b5fd54d63019b3f6a761f42c5524d107b6919149b2175a0c7770664e1f9cdde) at 98bd9bd4, unchanged at 5126de60.
- File hashes of this lane's step 36 to 39 files: `contact/square_replay.json`.

## Not preserved in the branch

- The scratch folder /tmp/claude-0/s/302178909889/scratchpad/ and everything in it. That includes:
  - the built compiler and Lean;
  - the fetched copies of the concordance fixture;
  - the Lean chunk programs and raw Lean output for the replay, summarized in `replay/concordance_lean.log`;
  - the reviewers' scratch scripts and sweeps;
  - the mutation and probe files.
- The two round-10 reviews, which were still running.
