tracker #226

# Last look: wording of the last corrections, leftovers, quotations and counts

Role: starscream (independent reviewer; not the owner, did not write any of this work). Commit
reviewed: `44e8de6a` on branch `claude/obelisk-breakthrough-ff14e7` (the tracked files are clean at
that commit; the untracked `plants/` folders of earlier reviewers and `reviews/last_look_math/`
were ignored). Scope: `git diff 986a23ff 44e8de6a -- records/runs/20261114-surface-state` and what
it touches. Scratch in `reviews/last_look_wording/`. I edited no other file.

**REVIEW: pass with changes (9 findings)**

All 17 closing-check findings were applied as `review.md` section 6 says, and each replacement is
true as worded in the current files. The six quotations named in the brief are exact and attached
to the right subject. The suite prints 385 checks and 27 planted errors caught without the path,
386 with it; the probe prints the numbers `NEXT_DECISIVE_STEP.md` gives. The review counts in the
result file's section 3 (5, 9, 13, 16, 17) agree with `review.md`. The owner's n = 7 run of S15
reproduces (dimensions 6, 36, 24). The faults below are all in prose. The most serious is that the
first test can strike out a reply only from a narrower class than question (a) asks about.

## Findings, ranked by severity

### 1. (Medium-low) `NEXT_DECISIVE_STEP.md`: the test strikes out replies only from a narrower class than (a) asks about

(a) asks about "a quantity, not depending on the paces, that never falls along a run and stops only
at rest". The test section then defines a quantity *of S9's kind*, which also has to be twice
differentiable and has to give each holding's rate the sign of its slope ("for the surface's
holdings it is part of the definition"). Complex eigenvalues show only that a reply has no quantity
of S9's kind. Such a reply may still have a quantity as in (a). So the sentence "It can strike out
replies, which is support for (b)" gives support only to (b) read with S9's kind in place of (a).
A second gap: the step "for the places this sign condition follows from the freedom of the paces"
needs the quantity to never fall for *every* choice of positive paces. (a) does not say that.

*Replacement:* in (a), "… a quantity, not depending on the paces, that never falls along any run
for any choice of positive paces and stops only at rest?". In the test section, "It can strike out
replies that have no quantity of S9's kind (a narrower class than (a): twice differentiable, with
the holdings' sign condition imposed), which supports (b) for that class and no more."

### 2. (Low-medium) `NEXT_DECISIVE_STEP.md`, "What the first test gave", third bullet: "This reply does have such a quantity" is stated as fact

The claim rests on an argument of the owner's. That argument is not in the derivation, was not
reviewed (`review.md` section 7 says so), and has only the float sign check behind it. I re-derived
it by hand. With b_x = c_x Σ_k K_xk σ_k A_k/feed_k and feed_k = Σ_x a_x c_x K_xk, the slope of the
first sum of V in e_x is a_x b_x/c_x. So putting a_x/c_x in the cost sum restores the proof of
Theorem 7, and the store part is unchanged. The claim is therefore right, but the page should not
state it as an established result.

*Replacement:* "By an argument of the owner's, not in the derivation (the proof of Theorem 7 with
a_x/c_x in place of a_x in the two sums …), this reply has such a quantity; the probe checks the
signs in floats at 3000 coordinates …".

### 3. (Low) Same section: the struck-out replies, and "the landing table is doing real work"

"By the sketched argument these two replies have no quantity of S9's kind near that state" drops
two qualifiers: the "none that is not flat there in some coordinate" of the section before, and the
fact that the eigenvalues are floats taken at one resting state with one set of constants. "Against
the two other tables tried, the landing table is doing real work" says more than one probe at one
state supports. (The complex pairs are not noise: with steps 1e−4, 1e−6 and 1e−7 the largest
relative imaginary part stays between 0.006 and 0.021, on eigenvalues of size 0.06 to 66;
`last_look_wording/probe_robust_output.txt`.)

*Replacement:* "… have no quantity of S9's kind near that state that is not flat there in some
coordinate (floats; one resting state; γ = 6, κ = 2, λ = 0.3)." And: "At that state the two other
tables tried fail the test and the landing table, up to a factor for each place, does not."

### 4. (Low) `BREAKTHROUGH_RESULT.md` item 13: "For Two points (six bands or more): the trade of item 1 and one pace for all"

This is a leftover of the fault in closing wording finding 3 (one pace where places also trade).
S16 and corollary (b) require κ(x) + τ_x to be the same at every place. One pace for all follows
only when the trade keeps the total (derivation line 1115).

*Replacement:* "the trade of item 1, with each place's pace and removal adding to one number (one
pace for all when the trade keeps the total)".

### 5. (Low) "Under D one pace is needed for both halves" is given without its range

`STATEMENTS.md` S16, last bullet, says the component structure is "computed at n = 5". Item 13
("where the surface cells are counted half on each tally, one pace is needed for both halves"),
the section 5 bullet of the result file, and derivation corollary (d) give no range and do not say
"computed". `FAILURE_BOUNDARIES.md` section 3 has no row for S16's last two bullets at all. Their
ranges are n ≥ 5 for (c) and every n, with the component structure computed, for (d). My own exact
matroid components (`last_look_wording/components_output.txt`) find D to be one rich component of
all n² cells for n = 3 to 7, and the E and F structure of the sheet for n = 4 to 7.

*Replacement:* add "(computed, five bands)" after "one pace is needed for both halves" in item 13
and in the section 5 bullet, and add a row for S16's whole-board bullets to `FAILURE_BOUNDARIES.md`
section 3.

### 6. (Low) `BREAKTHROUGH_RESULT.md` section 3, item 6: "both statements hold as worded on the statement sheet"

The closing check saw the sheet at `986a23ff`. Since then S16 has gained a definition, three
re-wordings and two bullets, which no reviewer of that check saw. The closing wording report also
said "in every case I could test".

*Replacement:* "both statements hold as worded on the statement sheet at that commit (S16 was then
completed and given two more bullets; see `review.md`, section 7)".

### 7. (Low) `review.md` section 7 does not list everything changed after the closing check

Not listed: the new row of `FAILURE_BOUNDARIES.md` section 1 on the first test; its section 5
sentence on the probe; items 6 and 7 of the result file's section 3; the version note of
`STATEMENTS.md`; the probe paragraph and the reviewer folders in `VERIFICATION/README.md`; and the
S15 row of the derivation's summary table ("the count by two points").

*Replacement:* add these to the list in section 7.

### 8. (Low) `FAILURE_BOUNDARIES.md` section 1, new row: a paraphrase in quotation marks

The row quotes "can show its question false in seconds". The text at `986a23ff` read "It can show
(b) false in seconds".

*Replacement:* "The first test of the next step 'can show (b) false in seconds'".

### 9. (Very low) `NEXT_DECISIVE_STEP.md`, opening: "findings 1, 3, 6, 7 and 8"

Bullet 4 and the paragraph "And when places answer" were also changed in this file under finding 4.

*Replacement:* "findings 1, 3, 4, 6, 7 and 8".

## 1. The closing check's 17 findings

All 17 were applied as `review.md` section 6 says. The text now reads as follows.

Proofs:
- P1 is in derivation (a). The result file has "(with no contact number)" in the S16 row, in item
  13 and in the section 5 bullet. The section 4 row "faster surface places" does not need the
  qualifier.
- P2 is in derivation (e), on the sheet ("also with every τ_x positive") and in
  `FAILURE_BOUNDARIES.md` section 2.
- P3 is in derivation 5.3 and `FAILURE_BOUNDARIES.md` section 2.
- P4 is applied.
- P5: the Lean header is applied, and the file hashes to the pinned `a13d2358…a2f7f4`.

Wording:
- W1 is rewritten; finding 1 above is a further gap.
- W2 is in all three places.
- W3, W6, W7, W8, W10, W11 and W12 are applied.
- W4: the condition is carried, and (c) and (d) are on the sheet.
- W5: all four gaps are filled.

Search for leftovers in the six files:
- Shadow and "keeps the total": no unqualified wall sentence is left.
- "Tally for each half": every claim that nothing crosses carries "by two points", or names the
  corner exception (derivation 5.3 picture and "What it says").
- One pace or one slope where places trade: one leftover (finding 4).
- Halves that answer: the condition is present everywhere; the range is missing (finding 5).

## 2. Quotations

These are exact and attached to the right subject:
- "is not his choice", "which is a session's reading of W-095" (said of the uniqueness condition)
  and "neither his choice" (store law and answer law): `theory/CURRENT-POSITION.md` line 281.
- "gives the inside no meaning" (the mirror): line 289.
- "a fixed place" and "who ever said fills?": W-090 verbatim.
- Ledger `dec-20261111-d4e1903d-l1029` on this branch, and `dec-20261114-6594689d-msg-3652` on
  `claude/head-b7231f99-20261113` (`git show`): both quoted strings are exact substrings.
- `FAILURE_BOUNDARIES.md` section 5 attaches "not his choice" to the reply and "neither his choice"
  to the store and answer laws, as the source does.

## What I ran

- `run_all.py 8`: 9 checkers PASS; 194+50+3+5+11+8+19+55+40 = 385 checks; 10+3+3+3+1+1+2+2+2 = 27
  planted errors caught; exit 0. With the trunk path: 386 (check_landscape 4), exit 0. Per-file
  counts match `VERIFICATION/README.md` (`last_look_wording/run_nopath.txt`, `run_path.txt`).
- `probe_reply_tables.py`: the relative imaginary parts are 0 (landing), 4.93e−3 (Shadow), 0
  (doubled), 2.58e−2 (random) at n = 3, and 0, 8.72e−3, 0, 1.56e−2 at n = 4. There are 3000 sign
  products, the smallest relative value is 0.0, and the control gives −1.00. These match the
  0.005, 0.026, 0.009 and 0.016 of `NEXT_DECISIVE_STEP.md`, and its 3000 coordinates
  (`probe_output.txt`).
- `probe_robust.py` (my own): the complex pairs persist across finite-difference steps, and the
  landing table stays real.
- `check_sides_apart.py 7`: 70 of 70 checks; at n = 7 the closing dimensions of D, E and F are
  6, 36 and 24, as `review.md` 6.1 says.
- `components.py` (my own, exact): the matroid components of D, E and F for n = 3 to 7.
- `shasum -a 256` of the Lean file matches the README.

## What I did not check

- The Lean file: I did not compile it.
- The proofs line by line, and Theorem 13 on other landings.
- The sketched eigenvalue argument as a proof (I checked only its logic).
- Whether laws that cross through a corner can have non-negative rates.
- The prior art.
- Anything outside the diff, except the leftover search.

STATUS: tracker #226 last look (wording) on 44e8de6a: pass with changes (9 findings), all prose; counts, quotations and the 17 corrections confirmed.
