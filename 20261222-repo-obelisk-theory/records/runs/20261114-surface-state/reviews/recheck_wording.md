tracker #226

# Recheck of premise, wording and counts, with an adversarial test of S13 and S14

Reviewer: starscream (independent; not the owner, did not write any of this work). Agent-written,
2026-11-14. **Commit reviewed: `48db34a6`** on `claude/obelisk-breakthrough-ff14e7` (working tree
clean). Scope: what changed since `b95632d1`, plus anything those changes touch. Scratch:
`reviews/recheck_wording/` (`board.py`, `nearmiss.py`, `plant.py`, `delta.py`, `plants/`).
Candidate mathematics about stated encodings. This review adopts nothing and says nothing about
what Will's theory is.

**REVIEW: pass with changes (10 findings)**

S13 and S14 hold exactly as stated in `STATEMENTS.md`. I checked them with my own solver for
n = 2..5, and the n = 2 boundary of S13 is right. The counts are right. The Lean file compiles
with only the standard axioms. The suite catches all four errors I planted. All 22 findings of
the second review were applied, and in all but three the replacement is now true as worded
(details below).

What needs changing is the new prose about the whole board. Several sentences say that S13 and
S14 force "one rule on both sides" and that "a difference between the two sides is exactly what
cannot be had". S14's own family contradicts this: each side has its own contact number, and the
surface cell's share is free. Under the records' mirror, S13 also contradicts it, because the
row rule and the column rule may differ. `NEXT_DECISIVE_STEP.md` (a) builds on that wording, so
the problem it poses is already answered "yes" by S14 itself.

## Findings, ranked by severity

### 1. (Medium) "The same on both sides" is false as worded for S14, and holds for S13 only in a sense the text does not define

Places:
- `BREAKTHROUGH_RESULT.md` §1 item 6, second sentence; item 7 ("exactly when one rule holds on both sides"); the §2 table rows S13 and S14 ("one profile governs every move on both sides"); the last bullet of §5 ("only if the law is the same on both sides").
- `NEXT_DECISIVE_STEP.md`, "What is already proved": the S13 bullet ("Such a law is the same on both sides … So a law that differs between the two sides at any band is not one of them"), the S14 bullet ("one rule governs every move on both sides"), and "So for the readings classified, a difference between the two sides is exactly what cannot be had".
- `MATHEMATICAL_DERIVATION.md` §5: the last sentence of the picture, Theorem 10 "What it says" (bold sentence), Theorem 11 "What it says" ("a difference between the inside and the outside is not allowed"), and the table rows S13 and S14.

What is wrong. S14's family (STATEMENTS.md, and Theorem 11) has a separate contact number at the
cell (j+1, j) and at its mirror (j, j+1), and a free share at each surface cell. I set the
outside contact to 0 and the inside contact to 1, with every rate positive (`nearmiss.py`). T is
then a state for n = 2, 3, 4, 5. Under that law r((1,0)→(1,1)) = p₀ (1/2 at n = 3), while the
mirror move r((0,1)→(1,1)) = p₀ + 1 (3/2). So the law differs between the two sides at band 0,
and the lumped count is still a state. Sending everything from the surface cell to the outside
also closes.

S13's family lets the row rule a and the column rule b differ. The cells across the diagonal
are introduced as "the mirror images of the places", and a place's mirror image moves its down
cell by b where the place moves it by a. With a ≠ b the two therefore move by different rules,
and the pair is still a state (n = 4, 5). The run's own checker counts such a law (random a and
b) as "one rule on both sides". So the sense in which S13 is "blind to the side" is per index:
the rate of a row move does not depend on which side of the diagonal the cell is on. That sense
is never stated. Record C-083 item 5 calls a law mirror-symmetric when it uses "one profile on
both directions", which is the other sense.

Narrowest replacement:
- For S13: "the rate of each move of the row index depends on the row alone, and of the column index on the column alone, on both sides of the diagonal; a law in which a row move's rate at some band differs between the two sides breaks it. The row rule and the column rule may differ, so a place and its mirror image need not move alike."
- For S14: "p and q govern every move except those of the surface cells and of the cells next to the diagonal; there each side has its own contact number, and the surface cell may send any share to either side. So away from the diagonal the two sides follow one rule; next to it they may differ."
- Delete "a difference between the two sides is exactly what cannot be had" and "a difference between the inside and the outside is not allowed".

### 2. (Medium) `NEXT_DECISIVE_STEP.md` (a): the problem as posed already has a "yes" answer, and "S13 and S14 say no" is false

Place: "The precise problem", item (a), and the "After the next step" sentence of the picture.

What is wrong. (a) asks for a linear reading other than the total that is a state for some law
whose forward and back rates differ between the two sides at some band. It says "S13 and S14 say
no for the readings built from sums over rows and columns".
- T = (row + col)/2 is such a reading, by finding 1: the forward rate into the surface differs between the sides at the cells next to the diagonal, with all rates positive.
- Row sums alone are a state for any rates of the column moves, including column moves at pace 5 on the inside and 1/3 outside. This holds for n = 3, 4, 5 (`nearmiss.py`; the closing dimensions are 16, 30 and 48).

Both readings lie in the "four functions" class that (a) proposes. The "cheapest first test"
would find them at once.

Narrowest replacement. Change (a) to ask about laws whose rates differ between the sides away
from the cells next to the diagonal, or in the rule of one index itself. Leave out readings that
ignore one index. State that S14 already allows a difference at the cells next to the diagonal
(a contact number for each side) and a free share at the surface. Replace "S13 and S14 say no"
with "S13 says no for the pair of row and column sums; S14 allows a difference only through the
contact numbers and the surface share".

### 3. (Medium-low) Derivation §5 brings back the unproved two-case claim the premise review removed (its finding 1)

Place: `MATHEMATICAL_DERIVATION.md` §5, Theorem 10 "What it says": "A surface that is an edge
(sections 1.1 to 1.5) and a surface that makes no difference (this section) are the two cases in
which readings of this kind forecast themselves; a surface that is a crossing between two
different sides is not one of them."

What is wrong. No theorem lists "the cases in which readings of this kind forecast themselves".
Only two readings of the whole board are classified. S14, in the same section, is a reading that
forecasts itself while the surface cell's share and the contact numbers differ between the
sides. This is the same pattern as "a state at two ends and nowhere between".

Replacement: "For the pair of row and column sums the law must be blind to the side in the sense
of Theorem 10. Whether other readings close for a law that differs between the sides is the open
problem of `NEXT_DECISIVE_STEP.md`."

### 4. (Low-medium) Wording in §5 that gives the mirror cells content, or echoes W-095's words

Places, with the narrowest replacement for each:
- Derivation §5 picture: "the diagonal is the cone's surface with something on each side of it". C-083 says "Nothing here gives the inside of the cone a meaning or says the inside holds anything". *Replace with* "the diagonal is the surface row, now with cells on both sides of it (the mirror half has no meaning in the approved text)".
- Theorem 11 "What it says": "a surface that passes a share and returns a share is compatible with a state". "Returns" and "passes" are the reflect-and-absorb reading that the premise review (finding 9b) asked not to be placed. *Replace with* "the surface cell may send any share of what leaves it to either half".
- `BREAKTHROUGH_RESULT.md`, under "If the other half of the board is put back": "This is a first step toward a surface with something on each side" assumes the direction. *Replace with* "This asks what changes when the board has a second half; whether the surface is to have something on each side is not decided here".

### 5. (Low) Lean: "the new direction of S13" claims more than `whole_board_rows` proves

Places: `BREAKTHROUGH_RESULT.md` §3 (Lean bullet); `FAILURE_BOUNDARIES.md` §4 ("the new
direction of S13"); derivation §5 header ("a Lean proof of the new direction of Theorem 10");
derivation table row S13 ("Lean (one direction)").

What is wrong. `whole_board_rows` takes as its hypothesis `H`, the condition that "state" gives
for fields of the row index alone (the Lemma 0 step is not formalised). It concludes only that
the row index's rates do not depend on the column. The column half is "the same with rows and
columns exchanged" and is not formalised. The file's own docstring says this correctly.

Replacement: "the row half of the new direction of S13, from the condition the state property
gives on fields of the row index (the column half is the same argument and is not formalised
separately)".

### 6. (Low) Item 8: the fix for premise finding 7 dropped "two or more places" and added a sign

Place: `BREAKTHROUGH_RESULT.md` §1 item 8, last sentence, and its bold clause.

What is wrong. "For other landings the same holds on each tied group of places that is not a
single loop of dependence." A group of one place that lies in no circuit is not a single loop,
yet S7 needs no straight line there: that place's sending is fixed by the summary, so any
response closes. S7's word is "rich", meaning at least two places and not the support of a
single circuit. Also, "settles toward its answer" implies τ > 0, which S7 does not need. The
differentiability hypothesis is dropped as well, though the §2 table keeps it.

Replacement: "for other landings the same holds on each tied group of two or more places that is
not a single loop: every place's rate is a straight-line function of its own sending, with one
common slope per group (responses differentiable in the own sending)".

### 7. (Low) §4 one-sentence summary: "the sufficiency halves were known" is no longer true

Place: `BREAKTHROUGH_RESULT.md` §4, the paragraph after the table.

What is wrong. The table's own "Added here" column lists sufficiency cases: S1's contact family
and every split, and S14's free share. S14's sufficiency, with a free share and two contact
numbers, is not C-071's statement. C-071 is about row and column sums with each index on its own
rule. Under a share that varies at the surface, that pair is not a state, while T is.

Replacement: "most sufficiency halves were known, in the records or in the literature; this run
adds chiefly the necessity halves, and some sufficiency cases (S1's contact family; S14's free
share and contact numbers)".

### 8. (Low) Lapses: words added to the quotation from the agent's report

Place: `BREAKTHROUGH_RESULT.md` §8 item 1, "Its brief said 'Do not download files (no PDFs saved
to disk)'"; `review.md` §4.2 row 13 ("the lapses quote the agent's own report").

What is wrong. The section is headed "As the prior-art agent reported them", but the agent's
report (`reviews/prior_art.md`, Lapses 1) quotes only "no PDFs saved to disk". The words "Do not
download files" are not in its report, and I cannot check them against any committed brief.

Replacement: "The brief forbade this ('no PDFs saved to disk')."

### 9. (Low) §1 class header and picture: a dropped hypothesis, and the records' encoding stated as fact

Places, with the narrowest replacement for each:
- `BREAKTHROUGH_RESULT.md` §1, "If places trade …": "rates do not change in time (or change with the reading itself, see 5)". Rates that change with the reading are covered only if "the patterns considered fill a neighbourhood within each set of equal reading" (derivation 1.6, proof finding 7). *Add* that clause.
- In the same class, the header says "one flat slice" while item 5 is titled "Round the axis". S6 is the flat lattice weighted by a ring count. *Replace* item 5's title with "With a ring count (the flat lattice weighted round the axis)".
- "The picture": "The surface does not see the board. It sees one number for each band." *Replace with* "In the records' encoding the surface reads one number for each band (C-072 item 1)".

### 10. (Low) "Sending everything to one side is Theorem 1 (the edge)" holds only for patterns empty on the other side

Place: derivation §5, Theorem 11 "What it says".

What is wrong. With the whole share sent outward, the inside cells still send into the surface
and the outside. The law is Theorem 1 only on patterns that are zero on the inside, which is an
invariant set. My exact check confirms that the all-outward law is a state for the lumped count
(n = 2..5).

Replacement: "Restricted to patterns that are zero on the inside, sending everything outward is
Theorem 1 with w = 1/2."

## 1. The second review's 22 findings against the current files

All 22 are applied as `review.md` §4.1 and §4.2 say, with these exceptions:
- **Premise finding 7** is only partly fixed. Its replacement dropped "two or more places" and added a sign (finding 6 above).
- **Premise finding 13** is only partly fixed, in the lapse quotation (finding 8 above).
- **Premise findings 1 and 9.** The sentences they named are fixed. But the new §5 of the derivation and the new parts of `NEXT_DECISIVE_STEP.md` bring the same patterns back in new places (findings 1 to 4 above).

What I checked for each finding:

**Proof review.**
- (1) Proposition 9(i) now has the two-walker proof.
- (2) Theorem 7 has parts (1) to (4) and a "Not proved" list. The 2.4 picture, item 10 and `FAILURE_BOUNDARIES.md` §3 agree with it.
- (3) The table rows for S4, S5, S6 and S12 are rewritten, and S11 reads n ≤ 8 everywhere.
- (4) Theorem 6 has the hypothesis and the lifting argument. Consequence (a) has the definition.
- (5) θ₀ = 1 with p₀ = q₁ = 1/2, in the derivation and in FAILURE §2.
- (6) The explicit δ is given. I checked it with my own polynomial code (`delta.py`): column sums zero, both wall conditions, surface value 32r³(1−r)³, and a rate difference of 16r²(1−r)²(4−7r).
- (7) The hypothesis of 1.6 is stated. Theorem 1's remark (3) carries it.
- (8) All four imprecisions are fixed.
- (9) Marked computed. The suite asserts dimension n−1 and non-negative members for n = 3..6 (output lines 184 to 187).

**Premise review.**
- (1) The sentence is gone. The "Read together" paragraph is the reviewer's wording.
- (2) "Within stated classes" is in the opening, in "before and after" and in §5.
- (3) Item 5 and the §5 bullet carry n ≥ 3, non-negative rates, the zero law and an increasing count. Items 1 to 3 of the approved text are named.
- (4), (5) and (6) are the reviewers' replacements.
- (8) The heading is conditional and says "loses no more than every other place". FAILURE §2 has the examples and §5 the framing.
- (10) The four table entries and the summary are fixed.
- (11) and (12) are fixed.
- (13) The counts are fixed (see section 4 below).

## 2. Quotations

Each was checked against its source:
- **W-090.** "a fixed place" and "who ever said fills? where is that coming from?" are exact substrings of `theory/APPROVALS.jsonl` W-090 `verbatim`. "Will has questioned the picture of cells that are filled" is fair. The approved text also carries W-101 (a fixed cell as a coordinate transformation) beside "a fixed place". The run does not use it, and citing W-090 alone does not misstate it.
- **W-095.** "whatever energy the cone doesn't reflect, it absorbs" is exact, from `theory/CURRENT-POSITION.md` line 267. "Holds, as an open conjecture" matches W-095's binding ("an open conjecture, not a law of the theory"). It is a clause of his sentence, not the whole sentence; that is harmless.
- **Item 4.** "This gives the inside no meaning (record C-083)" is exact, from `CURRENT-POSITION.md` line 289.
- **`dec-20261111-d4e1903d-l1029`** (this branch, row 264). The quotation is exact. The row's kind is `owner_statement`, with disposition "recorded as a statement; not a ruling".
- **`dec-20261114-6594689d-msg-3652`**, read with `git show claude/head-b7231f99-20261113:research/history/decisions.jsonl`, row 541. Both fragments are exact substrings of `quotes`. The row's kind is `owner_statement`, and it says "nothing in it is adopted, read as a ruling or acted on".
- `NEXT_DECISIVE_STEP.md` calls both rows "in conversation and not as rulings". That is correct.
- "given the state, the earlier history adds nothing" is exact, from `CURRENT-POSITION.md` line 33.

## 3. What I ran

- `run_all.py 8`, without the path: exit 0, ALL PASS, about 27 s. Per file:

  | File | Checks | Planted errors caught |
  |---|---|---|
  | check_exchange | 194 | 10 |
  | check_answer_only | 50 | 3 |
  | check_landscape | 3 | 3 |
  | check_fold_identity | 5 | 3 |
  | check_table | 11 | 1 |
  | check_wider_moves | 8 | 1 |
  | check_whole_board | 19 | 2 |
  | **Total** | **290** | **23** |

- `run_all.py 8 <head worktree>/…/session-originals/shared/trunk_model.py`: exit 0. check_landscape gives 4 checks, so the total is **291**.
  - Every count in `BREAKTHROUGH_RESULT.md` §3, `VERIFICATION/README.md` and `review.md` matches these runs.
  - The README names `…/foundations-onslaught/trunk_model.py` at `ea386e4a`. At that commit it is byte-identical to the `session-originals/shared/` copy.
  - The README's "about 15 seconds" was 27 s here. That depends on the machine and is not a finding.
- Planted errors, each in a copy of VERIFICATION under `reviews/recheck_wording/plants/` (`plant.py`; the originals were not edited). Every one makes `check_whole_board.py 6` fail and `run_all.py 6` exit 1:
  - P1, the S14 family fixes the surface cell's share: 5 checks fail.
  - P2, the S13 family lets the row's up-rate depend on the side of the diagonal: 4 fail.
  - P3, the S14 family has one contact number shared by both sides: 5 fail.
  - P4, the lumped count uses an uneven split (1/3, 2/3): 8 fail.
- Own exact solver (`board.py`): Fraction arithmetic and my own row reduction, built only from the definitions under "The whole board".

  | | n = 2 | n = 3 | n = 4 | n = 5 |
  |---|---|---|---|---|
  | S13 closing dimension | 6 | 8 | 12 | 16 |
  | S14 closing dimension | 6 | 12 | 18 | 24 |

  - For n = 3..5 the S13 closing space equals the stated family. At n = 2 it is not the family (6 against 4), as stated.
  - For n = 2..5 the S14 closing space equals the family as worded in STATEMENTS.md.
- Near misses (`nearmiss.py`):
  - In S13, doubling one band's row up-rate on the inside only gives no state (n = 3, 4, 5).
  - In S13, a law with a ≠ b is a state, although a place and its mirror move differently (n = 4, 5).
  - The n = 2 extra laws of S13 are six basis laws, listed in the output.
  - In S14, contacts that differ by side, with positive rates, give a state (n = 2..5).
  - In S14, sending everything outward gives a state (n = 2..5).
  - In S14, one doubled far cell on the inside gives no state (n = 3, 4, 5).
  - Row sums alone, with column moves that differ by side, give a state (n = 3, 4, 5).
- `sh VERIFICATION/leanc.sh`: exit 0, eight lines, each `[propext, Classical.choice, Quot.sound]`. The file's sha256 matches the README (`c564c7de…`). There is no `sorry`, `admit` or `axiom` in the file, and `git diff b95632d1 48db34a6 -- theory/` is empty.

## 4. Consistency across files

- The ranges agree everywhere:
  - S13: n ≥ 3 (false at n = 2); S14: n ≥ 2; both computed for n ≤ 6.
  - S11: n ≤ 8; S1b: n ≥ 6; S2 and S6: n ≥ 3.
- The eight Lean theorems are described the same way in BREAKTHROUGH §3, FAILURE §4, the README, the derivation (2.1, 1.5, 2.4, §5) and the Lean header, apart from the overstatement in finding 5.
- The list of what is not formalised agrees: S1, S4, S5, S6, S7 and S14.
- What is computed rather than proved agrees: S11, the persistence in S12(iv), the 1.5 remark, and the "both sides" n − 1 family.

## What I did not check

- The Lean proofs themselves, beyond compiling the file and reading `whole_board_rows`' statement against S13. The parallel proofs recheck does that.
- Theorem 7 part (4) and Theorems 10 and 11 line by line. I tested only their statements.
- S13 and S14 for n ≥ 6 with my own code (the owner's suite covers n ≤ 6).
- Anything not changed since `b95632d1`, apart from the places the changes touch.
- The prior-art attributions, and any record other than C-071, C-083 and the ledger rows named.
- The tracker (I do not write it). That `reviews/recheck.md` will be renamed: the sentences naming it are true once it is.

Status: tracker #226, recheck of wording and counts on commit 48db34a6, REVIEW: pass with changes (10 findings), records/runs/20261114-surface-state/reviews/recheck_wording.md
