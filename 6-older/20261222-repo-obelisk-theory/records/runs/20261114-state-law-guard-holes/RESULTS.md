# RESULTS: the State Law formula guard, holes closed (tracker #220)

Agent-written by ratchet, 2026-11-14. Branch `worktree-agent-aaa9447053bc63d2e`, from `main` at `5b0c7141` (the branch
also carries `a59c6fa9`, tracker #221). Check configuration only; nothing adopted; no document edited; not pushed.

## What changed

- `.github/scripts/check_state_law.py`: the extractor now reads the forms below; `theory/formalization/ONTOLOGY.json` is a
  ninth carrier; the report prints formulas compared per file. No count, hash or pin is kept in the script.
- `.github/scripts/test_check_state_law.py`: 44 planted wrong formulas (`BAD`) and 34 passing forms (`GOOD`), the same forms
  as the holes, plus message and JSON tests. The old tests are unchanged except that the synthetic documents write `{}`
  for the JSON carrier.
- This folder: `brief.md`; `check_state_law_main.py` (byte copy of the guard on `main`, the "before"); `before_after.py` and
  its output `before_after.txt` (every plant run against both guards); `make_check.log`; `check_all.log`.

## The holes, each before and after (full table: `before_after.txt`)

"Main" is the guard on `main` run on the same scratch copy of the documents; MISSED means it reported no new error.

| Hole | Planted (in the form of the hole) | Main | Fixed | Passing form (no false alarm) |
|---|---|---|---|---|
| a. Lean definitions | RULES D8 `V x y := x + y`; D8 factors swapped; D7 `L3 n W := n <$> (- rawChange W)`; D7 `rawChange` terms swapped; SIGNATURE F21 `(·+·)`; F20 `n ∘ (fun W => - rawChange W)`; F20 `Option [0,1]`; F18 `Option (Set.Icc 0 2)`; `L3 W = some x → 0 ≤ x ≤ 1` (a1 to a9) | all 9 MISSED | all 9 caught | `x × y`, `(· * ·)`, `n <$> rawChange`, `−1 ≤ x ≤ 1` |
| b. ONTOLOGY.json | V node plain `L2 + L3.`; L3 node `in [0, 1]`; invariant `0 ≤ V ≤ 1`; invariant `V = 0 ↔ L2 = 0`; `V = L2 + L3` in any string (b1 to b5) | all 5 MISSED | all 5 caught | V node `L2 · L3.` |
| c. reversed equations | `L2(W) + L3(W) = V(W)`; `n(gap at t − gap at t′) = L3(W)`; `L2(W) = 0 ⇔ V(W) = 0`; the same in a sentence (c1 to c4) | c2 and c3 MISSED (c1, c4 caught by luck: "L3 = V" read as an L3 equation) | all 4 caught | `L2 · L3 = V` (a false alarm on main), `n(gap at t′ − gap at t) = L3`, `L3 = 0 ⇔ V = 0` |
| d. other spellings | aligned block `&=`; `*V*`; `≔`; `V(W′)`; `V_W`; `L_3` in LaTeX; `L₃ :=`; "V equals"; "V is the sum of L2 and L3"; "plus"; table row `\| V \| L2 + L3 \|`; table with `=` in a cell; `\|V\| ≤ 2`; `1 ≥ V ≥ 0`; "iff"; wrapped over two lines; `L3 in [0, 1]`; "ranges over"; code span, `$...$` and diagram labels (d1 to d26) | 18 of 26 MISSED (d13 to d16, d21, d24 to d26 were caught as wrong formulas) | all 26 caught | the same forms with the approved formula |

Totals: main missed 34 of 44 planted formulas; the fixed guard caught 44 of 44. False alarms on the 34 passing forms:
main 5 (reversed `L2 · L3 = V`, a code span, a `$...$` span and a diagram label each followed by a tail, a sum wrapped
over two lines), fixed 0. Each passing form was also checked to have been read (`test_good_spellings_are_read_not_missed`
asserts the number of formulas compared goes up).

Further holes found by trying, not on the lead's list: Markdown emphasis on the quantity; `&` in an aligned block; `≔`;
another window name (`V(W′)`); `V_W`; `|V| ≤ c`; a bound written downwards; the words equals, plus, times, iff, ranges over,
"in" before an interval; a formula wrapped over two lines; a closing code span or `$` followed by a parenthetical; a JSON
file that is not valid (now a plain error, not a crash).

## The real tree: formulas compared, before and after (per file)

| File | Main | Fixed |
|---|---|---|
| theory/THEORY.md | 7 | 7 |
| theory/formalization/RULES.md | 2 | 4 |
| theory/formalization/SIGNATURE.md | 1 | 5 |
| theory/formalization/SYNTAX.md | 0 | 0 |
| theory/formalization/ONTOLOGY.md | 3 | 3 |
| theory/formalization/ONTOLOGY.json | 0 (not read) | 9 |
| theory/formalization/GAPS.md | 11 | 11 |
| theory/formalization/LEAN.md | 3 | 3 |
| theory/current.md | 0 | 0 |
| total | 27 | 42 |

No formula that main compared was lost (checked by comparing the two lists row by row). The 15 newly seen: RULES D7
(`L3 n W := n <$> rawChange W`, read through RULES's own `rawChange` definition) and D8 (`V x y := x * y`);
SIGNATURE F18 (L2 range), F20 (range and definition), F21 (`(·×·)`); ONTOLOGY.json (nine rows): L2 range (node basis and
invariants), V node plain, V bound and zero clause (invariant), L3 range (node and invariant), I23. All equal the
approved text's except one.

## A real difference on main: the guard now fails

**`theory/formalization/ONTOLOGY.json:1498`**, invariant I23, field `formal`:

    L3 W = n(rv(record at start W) − rv(record at stop W))

The approved text (`theory/CURRENT-POSITION.md:136`) says `L3(W) = n(gap at t′ − gap at t)`. The line is not history by
its own marking (it is a current invariant; no "(History:" paragraph, not under a history/ folder), so it is not skipped
and is not exempted. Whether `rv(record at start W)` is the approved text's `gap at t′` is a reading the guard will not
make (the encoding says "gap in the record" and T11 separates that from the true gap; start and stop are the encoding's
names for t′ and t). The remedy is a document edit for the head, outside this brief's files: write I23's `formal` in the
approved text's words, `L3 W = n(gap at t′ − gap at t)`, or add a change record to the approved text. Until then
`make check` and `check_all.py` fail on this branch, in the State Law lanes only (below); the test
`test_current_tree_passes` is the one that fails, and it is meant to.

## Holes not closed

- **SYNTAX.md `rawChange W` row** (`do g′ ← gapAt (rec at start W); g ← gapAt (rec at stop W); pure (g′ − g)`): a planted
  `pure (g − g′)` is not caught. It is a formula for `rawChange`, not for a State Law quantity, and comparing it needs
  "start is t′, stop is t", which no approved text states in those words. Closing it is a one-line mapping in the guard
  once the head says that identification is wanted; I did not make it.
- **Lean theorems with juxtaposed arguments and `=`** (`L3 n W = ...`: RULES T5, T11) are not read: they are statements
  about readings (T11 uses "true gap"), not definitions. A planted wrong `L3 n W = n (gap at t − gap at t′)` written as a
  new theorem is not caught.
- **Prose that states a formula in words not listed** ("V is the minimum of ...") and quantities spelled as images or
  Greek letters. Listed in the docstring's "Known limits".
- **Documents that are not carriers.** Tried on `TRACE.md`, `STATUS.md`, `REVIEW.md`, `CONNECTED-RESEARCH.md`, `README.md`
  in `theory/formalization/` and `theory/`: TRACE.md has two State Law formulas (both equal); CONNECTED-RESEARCH.md:242
  has `V = 4/25` (a numerical example of another quantity, not a State Law formula). Not added as carriers.
- **One gloss, for the head to veto:** `LEAN_GLOSS` reads "gap in the record at" as "gap at" in Lean definitions, so that
  RULES D7 can be compared at all. It identifies the record's gap with the gap for the order of the two terms; a change
  from "in the record" to "true" in D7 would not be caught. One line to remove (`LEAN_GLOSS = ()`), after which RULES D7
  and SIGNATURE F20 would fail on main.
- No "skipped history" mechanism was added: the only real difference is not history, and the existing rule (nothing in a
  carrier is skipped) is unchanged.

## Test and check output (this branch, in a worktree with the ignored material cloned by `cp -cR`)

| Command | Exit | Result |
|---|---|---|
| `cd .github/scripts && python3 -m unittest test_check_state_law` | 1 | 28 tests, 1 failure: `test_current_tree_passes` (the I23 line above). The 27 other tests pass, including every planted and passing form. |
| `python3 .github/scripts/check_state_law.py` | 1 | 42 formulas compared, 1 differing (ONTOLOGY.json:1498) |
| `make check` | 2 | `tests` 108 OK; `package` 241 OK (2 skipped); `verify` fails only on the State Law unit test above |
| `python3 .github/scripts/check_all.py` | 1 | `state-law/guards` and `state-law/formulas` FAIL (the same line); every other lane PASS, except `register/statements` KNOWN (19 known refused entries) and `viewer/build` UNAVAILABLE (no local Node dependencies; none installed) |

To check that the unit-test failure is the I23 line alone: edit nothing; run `python3 .github/scripts/check_state_law.py`
and read the one `STATE LAW FORMULA:` line. Not run: the Lean build (no Lean file changed); `viewer/build`.

## Reproduce

    cd <this worktree>      # with package/.venv, .arkenos and the ignored run evidence cloned from the main checkout by cp -cR
    python3 .github/scripts/check_state_law.py --report
    python3 records/runs/20261114-state-law-guard-holes/before_after.py       # about 2 minutes
    cd .github/scripts && python3 -m unittest test_check_state_law            # about 2 minutes
