tracker #226

# Closing check: premise, wording, counts, and an attack on S15 and S16

Role: starscream (independent reviewer; not the owner, did not write any of this work). Commit
reviewed: `986a23ff` on branch `claude/obelisk-breakthrough-ff14e7` (the tracked files are clean at
that commit; the untracked `reviews/recheck_wording/plants/` was ignored). Scope: what changed since
`48db34a6`, chiefly S15 and S16, the third version of `NEXT_DECISIVE_STEP.md`, and the corrections
made after the two rechecks. Scratch in `reviews/closing_wording/`. I edited no other file.

**REVIEW: pass with changes (12 findings)**

S15 and S16 hold as worded on the statement sheet in every case I could test with my own exact
code. That covers S15 for n = 4, 5, 6, with and without removal, and its failure at n = 3; S16's
Shadow and Two-points cases for n = 3 to 6, with trade rates, paces and answers that depend on the
reading and are not linear in it, plus seven kinds of near miss; and the round-the-axis bullet for
n = 4, 5, 6, which fails at n = 3. The counts in the documents match what the suite prints (385
checks and 27 planted errors without the path, 386 with it, and every per-file count in the README).
I planted five errors of my own in copies of the suite, and every one made its checker fail. Of the
16 recheck findings, 15 were applied as `review.md` says. The sixteenth (wording finding 9) was fixed
in the result file, but the same fault is still in the derivation. The quotations are exact. The
findings below are about wording and premises. The most serious is that the "cheapest first test" in
`NEXT_DECISIVE_STEP.md` gets its own logic backwards.

## Findings, ranked by severity

### 1. (Medium) `NEXT_DECISIVE_STEP.md`, "The cheapest first test": the test cannot show (b) false, and its premise is not proved

The paragraph says the test "can show (b) false in seconds, or leave it standing". Its own next
sentences show it cannot do that. If some choice of paces gives complex eigenvalues, that table has
no quantity of S9's kind, which agrees with (b). If every table tried gives real eigenvalues, that
is necessary for such a quantity, not sufficient, so nothing follows either way. The premise is also
stated as fact without proof: "A law that climbs a quantity not depending on the paces has, at a
resting state, a matrix of slopes equal to a positive diagonal matrix … times a symmetric matrix".
No theorem in this run gives it. Here is the argument I can reconstruct. Pace-independence makes
each term ∂_xV·(G_x − e_x) non-negative. When two linear forms have a product that is never
negative, they are proportional. That gives slopes of the form diag(τ)·C·Hess V, where C is a
**non-negative** diagonal matrix. The argument needs V to be twice differentiable and needs the
Hessian rows that occur to be non-zero.

*Replacement:* "It cannot prove (b) or refute it; it can find support for it. If V is twice
differentiable, a law that climbs a pace-free V has, at a resting state, slopes of the form (paces)
× (a non-negative diagonal matrix) × (a symmetric matrix) (an argument sketched here, not proved in
this run), and such a product has real eigenvalues for every choice of positive paces. So complex
eigenvalues for a replaced table show that this table has no quantity of S9's kind, which supports
(b). Real eigenvalues for every table tried show nothing either way, and (b) then needs another
test."

### 2. (Medium-low) "No trade that keeps the total lets the Shadow forecast itself" drops "with non-negative rates" and "apart from the zero law"

This appears in three places: the derivation's §6 picture ("one conclusion of section 1 read as a
wall: no trade that keeps the total lets the Shadow forecast itself"), the result file's §5 bullet
"Trade and answering are one question" ("no trade that keeps the total lets the Shadow forecast
itself, but with answering …"), and `FAILURE_BOUNDARIES.md` §1, row 21. S4(a) says this only for
admissible media. With rates of either sign there is an n-dimensional family (`FAILURE_BOUNDARIES.md`
§3, row S4(a), already says so). I checked a witness exactly: S4 with κ₀ = θ = 0 and Q_{j+1} = −P_j
is conserving, makes the Shadow a state, and has 6, 12 and 20 negative rates at n = 3, 4, 5
(`closing_wording/conserving_shadow.py`). Item 2 of the result file has this right.

*Replacement* in all three places: "no trade with non-negative rates that keeps the total, other
than the one in which nothing moves, lets the Shadow forecast itself". In row 21 the "what holds
instead" cell should also say "(with no contact number)".

### 3. (Medium-low) `NEXT_DECISIVE_STEP.md`, "Where the run leaves the surface summary" and "A picture first": one slope per tied group is contradicted by S16

Bullet 1 reads "every place answers by a straight line in its own sending, with one slope for each
tied group of places (S7, S16)". This is wrong once trade is present: S16 corollary (a) has the
surface places settling faster than the rest, inside one rich group. It also leaves out "rich". The
picture says the same thing ("this run shows the place must settle toward what comes back in a
straight line, all at one pace") and drops the conditions it rests on: that the summary is to be a
state, the records' lattice, three bands or more, and no trade. The heading claim that the form "is
now pinned down" also goes too far for Two points at five bands or fewer, where S1b's further
closing laws are counted but not described. It goes too far as well for moves beyond the records'
links.

*Replacement* for bullet 1: "every place in a rich tied group answers by a straight line in its own
sending (S7, S16); with no trade, one slope for each rich tied group (S7); with trade, the slopes may
differ as far as the trade makes up for it (S16)". In the picture: "if the summary is to be a state,
on the records' lattice with three bands or more and no trade, this run shows …". After "pinned
down", add "(along the records' links; for Two points with removal, six bands or more)".

### 4. (Low-medium) The result file's §5, last bullet, drops the hypothesis of corollary (d); and corollaries (c) and (d) are stated as S16 but are not on the sheet

The §5 bullet "The surface row with cells on both sides" says: "Under answering, the two halves may
differ in pace and in answers and the count is still a state (S16)." This is false for count D, a
count with a tally for each half. Under D every cell of the board is one tied group, so one pace is
needed for both halves. I confirmed this with my own matroid components (`closing_wording/tied.py`):
D is one group of 25 cells; E is two groups of 10 with 5 cells tied to nothing; F is groups of 15
and 10. Item 13's last sentence and the NEXT paragraph "And when places answer" do carry the
condition. All three passages, and NEXT bullet 4 ("the halves act on each other only through the
answers (S15, S16)"), rest on derivation §6 corollaries (c) and (d). Neither corollary is on the
statement sheet, so neither had a test at the level of the sheet. (d) also depends on S8's
hypotheses (answers τ(G − e) with constant paces in each half, unique solutions) and on "together
with what the surface holds", and item 13 drops that last phrase.

*Replacement* for the §5 bullet: "Under answering alone, for the counts that put no cell on both
halves' tallies (E and F), the two halves may differ in pace and in answers, and the count together
with what the surface holds still obeys a law of its own (derivation §6, corollary (d)); under D one
pace is needed for both halves." Also add (c) and (d) to S16 on `STATEMENTS.md`, or mark them in the
result file as derivation corollaries.

### 5. (Low-medium) `STATEMENTS.md` S16 is not quite complete enough to test from the sheet alone

I could test it, but only by filling four gaps. (a) "a medium on X" is defined only for linked
places of the lattice (and of the board); for an arbitrary X of class 2 the moves are not defined.
Any matrix will do (rates on all pairs, plus removal), and the sheet should say so. (b) Bullet 1's
"for every e with K e = y" should read "for every e ∈ U with K e = y", because f_x′(e(x)) needs
e(x) ∈ I. (c) Bullets 2 and 3 say "every f_x has that form" and "the answers are straight lines",
but bullet 1 asks for straightness only for u in the range that e(x) takes on {e ∈ U : K e = y},
with coefficients that depend on (y, z, t). Bullet 3 should say "straight lines in the own amount,
on that range, with coefficients that may depend on (K e, z, t)". (d) Bullet 3's "the Two-points
summary" does not name the split, although S1's rates depend on w. It should say "for any split w".

### 6. (Low) "Nothing gets from one half to the other" is generalised past the counts proved

The result file's opening paragraph says "with a tally for each half of the whole board, nothing
gets from one half to the other". NEXT bullet 4 says "on the whole board, with a tally for each half,
no amount gets from one half to the other". Both are false for counts A, B and C, the row and column
sums for each half: by the run's own computation an amount gets across through a corner cell there.
They are proved only for the three counts by two points (D, E, F) and five bands or more.

*Replacement:* "with a tally for each half by two points (three ways of counting the surface cells;
five bands or more), nothing gets from one half to the other".

### 7. (Low) Two quotations are attached to the wrong subject

Each quoted string is exact (section "Quotations" below), but two are applied to something the
source does not say them of.

(a) `NEXT_DECISIVE_STEP.md`: "The approved text says of these that the reply 'is not his choice' and
is 'a session's reading of W-095' (record C-079)". In `theory/CURRENT-POSITION.md` line 281,
"which is a session's reading of W-095" is said of the condition "the places hear back exactly what
the bands send back", under which the reply is the only one in its class. It is not said of the
reply itself. *Replacement:* "… that the reply 'is not his choice', and that among replies shared in
proportion to each place's link to the band it is the only one under which the places hear back
exactly what the bands send back, 'which is a session's reading of W-095' (record C-079)".

(b) `FAILURE_BOUNDARIES.md` §5: "the trunk's reply and store law are the records' ('neither his
choice', in the approved text's words)". In the source, "neither his choice" is said of the store
law and the answer law; the reply "is not his choice". *Replacement:* "the trunk's reply ('not his
choice') and its store law and answer law ('neither his choice') are the records', in the approved
text's words".

### 8. (Low) `NEXT_DECISIVE_STEP.md`: two hypotheses dropped

(a) "The summary is a state whatever … and whatever law the surface's own holdings follow." This
needs the holdings' law to depend only on the summary, the holdings and time (S8: dz/dt =
g(Ke, z, t)). *Replacement:* "whatever law of their own, in the summary and the holdings alone, the
surface's holdings follow".

(b) "by computation, as all or nothing for places that trade (S11)". S11 covers one family (the
medium of S1 with θ = 0, the even split, positive rates, n ≤ 8) and four readings. *Replacement:*
"by computation, for the medium of S1 with θ = 0 at the even split and n ≤ 8, as all or nothing
(S11)".

### 9. (Low) Derivation §6 (e) and `FAILURE_BOUNDARIES.md` §2: "their signs were not examined" leaves open something that is immediate

If K is a state for Q − diag τ, it is also a state for Q − diag(τ + c) for every constant c,
because a removal that is the same at every place commutes with any reading. So the leftover trade
at n = 3 also works with positive paces. My LP's leftover trade at n = 3 had τ in [−0.089, 0];
adding 0.1 to every τ makes them all positive. *Replacement* for the parenthesis: "(adding one
constant to every τ_x keeps the summary closed, so they can be taken positive)". The §2 bullet can
then say "with positive paces that are not all equal".

### 10. (Low) Result file, S16 row of the §2 table: "the surface places' paces exceed the others by P_j + Q_{j+1}" holds only with no contact number

With θ ≠ 0 the places (j+1, j) have pace κ₀ − θ_j, so "the others" do not share one pace.
*Replacement:* add "(with no contact number)" after "the others", as item 13 does.

### 11. (Low) The Lean file's S9 theorems are counted inconsistently

Derivation §2.4, *Checks*, says "the two sign facts are proved in Lean (`answer_sign`,
`answer_sign_eq_zero`, `store_sign`)". The README, `FAILURE_BOUNDARIES.md` §4 and the result file's
§3 say three. The Lean file's own header lists seven names and leaves out `answer_sign_eq_zero`.
The file does contain eight theorems: I grepped the `theorem` lines. *Replacement:* derivation §2.4
should read "the sign facts are proved in Lean (three theorems: …)". The Lean header should add a
bullet for `answer_sign_eq_zero`. That changes the sha256 recorded in the README, so it would need a
recompile and a new pin, which is the head's call.

### 12. (Low) The fault of recheck wording finding 9 is still in the derivation

The derivation's §0 picture still says "The surface does not see the board; it sees a short list of
numbers read off it", which states the records' encoding as fact. The recheck asked for this to be
replaced in the result file, and it was. *Replacement* in derivation §0: "In the records' encoding
the surface reads a short list of numbers off the board, one per band (C-072 item 1)."

## 1. The recheck's 16 findings

Proofs recheck: finding 1 was applied (derivation §5.2 "What it says", item 7, the S14 row, §5, NEXT,
and the counterexample in `FAILURE_BOUNDARIES.md` §2). Finding 2 was applied (§5.1 "What it says"
now states only Theorem 10 and the one-index remark). Finding 3 was applied (derivation §2.4,
"as long as they stay between two positive bounds"). Finding 4 was applied: the derivation's §2.1
checks, §5 head and table, the Lean header, the README, the result file's §3 and
`FAILURE_BOUNDARIES.md` §4 all say "constancy on the support of each circuit" and "the row half". I
confirmed that the Lean diff since `48db34a6` changes only the header comment, and that the old file
hashes to `c564c7de…fd72cb` as the README says. Finding 5 was applied: no reference to
`reviews/recheck.md` is left. Finding 6 was applied ("up to a factor"; the dimension 4(n−1) is
argued, though briefly).

Wording recheck: findings 1 to 8 and 10 were applied as `review.md` §5.2 says. I found no sentence
left that says "the same on both sides" or "one rule on both sides" in the too-strong sense. The
only remaining uses are `FAILURE_BOUNDARIES.md` §1 row 19, which quotes it as a dropped belief, and
check labels in `check_whole_board.py`, which state sufficiency ("one rule on both sides is a
state"). I found no wording that gives the mirror cells content. Finding 9 was applied in the result
file, but the same fault remains in derivation §0 (finding 12 above).

## 2. Quotations (all exact)

- `theory/CURRENT-POSITION.md` line 281: "The reply is not his choice", "which is a session's
  reading of W-095 (record C-079)", and "store law (uptake κ, loss λ) and answer law with gain γ,
  neither his choice"; line 289: "This gives the inside no meaning (record C-083)". The strings are
  exact; how two of them are attributed is finding 7.
- `theory/APPROVALS.jsonl` W-090: "a fixed place" and "who ever said fills? where is that coming
  from?" are exact.
- `research/history/decisions.jsonl`, row `dec-20261111-d4e1903d-l1029`: the quote is exact, and the
  row's disposition is "recorded as a statement; not a ruling".
- Row `dec-20261114-6594689d-msg-3652`, on branch `claude/head-b7231f99-20261113` (read with git
  show): both quoted pieces are exact substrings, and the row says nothing in it is read as a
  ruling. The file's "in conversation and not as rulings" is correct.
- What the file says the trunk does matches line 281: the reply is shared out among the places that
  fed each band, the class is replies in proportion to each place's link to the band, and the store
  law has an uptake and a loss.

## 3. What I ran

- `run_all.py 8` exited 0 and printed "ALL PASS": 194 + 50 + 3 + 5 + 11 + 8 + 19 + 55 + 40 = **385
  checks**, and 10 + 3 + 3 + 3 + 1 + 1 + 2 + 2 + 2 = **27 planted errors**. Wall time was 42 s.
- `run_all.py 8 <head>/…/session-originals/shared/trunk_model.py` exited 0, with `check_landscape`
  at 4 checks, so **386**. The result file's §3 and every per-file count in the README agree.
- Five plants of my own in copies of the suite (`closing_wording/plant.py`, output in
  `plant_output.txt`; the copies are in `closing_wording/plants/`, about 1 MB, uncommitted):
  - P1 drops the hypothesis test in `forbidden_by_lemma`: exit 1, 40 of 55 checks.
  - P2 makes S15 name "moves onto the surface row" for count F: exit 1, 51 of 55.
  - P3 sets the Shadow surface pace to κ₀ + P_j + Q_j: exit 1, through an AssertionError
    ("not a state") in `law_matrix`.
  - P4 lets the round-the-axis check run at n = 3: exit 1, 40 of 42.
  - P5 changes the pace at (j+1, j) to κ₀ + θ_j: exit 1, through the same assertion.
  
  Every plant made its checker fail. P3 and P5 fail by a crash rather than a reported FAIL line;
  that is still caught, but it reports less.
- My own exact code (`closing_wording/mylin.py`, my own rational row reduction; none of the owner's
  helpers):
  - `s15.py`, from the sheet's definitions of D, E and F. For n = 4, 5, 6, with and without removal,
    no rate that S15 names is non-zero in any closing law. At n = 3 the statement fails: 8 of the 8
    named rates can be non-zero for D and E, and 4 of 8 for F. The conserving dimensions at n = 5, 6
    are D 4, 5; E 24, 30; F 16, 20, which equal n−1, 6(n−1) and 4(n−1) as stated.
  - `s16.py`, for n = 3..6. The Shadow case uses a conserving trade with S4's rates (θ = 0 and
    θ ≠ 0), and paces κ₀ off the surface row, κ₀ − θ_j at (j+1, j) and κ₀ + P_j + Q_{j+1} on it.
    Rates and paces depend on the reading (factor 1 + y₀², κ₀ + y_{n−1}²), and the answers
    a + b·y₀y_{n−1} + c·y₁³/(1 + y₀²) are not linear in the reading. It closes, and the reading
    obeys the stated law. Seven kinds of near miss fail: one pace; Q_j for Q_{j+1}; no θ in the
    paces; one off-surface place faster; an answer that curves at one place. Two points (S1 trade
    with θ, one pace that depends on the reading) closes, and a second pace at one place fails, for
    every n = 3..6.
  - `axis.py`, for S16 bullet 4 with ρ = 2i+1, t = 1/2 and ρ = (i+1)², t = 1/3. For Two points at
    n = 4 there is an exact strictly positive Gordan certificate, so no non-zero non-negative trade
    is left. At n = 5 and 6 the linear conditions alone force every rate to zero. At n = 3 a trade
    with 9 positive rates is left (float LP). For the flat Shadow (recorded only in the files): a
    trade is left at n = 3 and 4; none at n = 5 (exact certificate) or n = 6. This agrees with the
    README and NEXT.
  - `tied.py`: the tied groups of corollary (d) at n = 5 (finding 4).
  - `conserving_shadow.py`: the witness for finding 2.

## 4. Consistency across files

- Ranges agree everywhere. S15 is proved for n ≥ 5, computed at n = 4, fails at n = 3, and is
  checked exactly for n ≤ 6. S16 is proved on rich components (the lattice, n ≥ 3), with n ≥ 6 for
  the Two-points and round-the-axis cases (the latter computed at n = 4, 5 and false at n = 3), and
  checked exactly for n ≤ 6. The result file's §6 bullet names n ≥ 6 only for the Two-points case,
  not the round-the-axis case, but its table has both.
- The check counts agree. The descriptions of the Lean file agree that it has eight theorems and
  what they cover, except the S9 count (finding 11). Nothing describes S15 or S16 as formalised.
- The sentences saying S15 and S16 "were given a closing check" will be true once this report and
  `reviews/closing_proofs.md` exist. I did not flag them.

## What I did not check

- Lean: I did not compile `SurfaceStateLemmas.lean` (no `lake`, and `leanc.sh` was not run). I
  checked only that the diff since `48db34a6` is comment-only and that both hashes match the README.
- I did not read the proofs of Theorems 12 and 13 line by line as a proof audit; that is the
  parallel proofs check. I read them only as far as needed for the wording.
- From the derivation's §5.3: the corner-cell claims for counts A, B and C, the claim that
  through-corner laws exist with B or C, and whether the closing-law descriptions of D, E and F are
  the same spans (I matched dimensions only).
- S16 bullets 1 and 2 on landings other than the records' lattice and the board; trade that depends
  on z or t; n ≥ 7.
- The prior-art rows for S15 and S16 ("not searched").
- Whether the n = 3 leftover trade of finding 9 is exact. It comes from a float LP, and I did not
  rationalise it.

Status: tracker #226, closing wording check on commit 986a23ff, REVIEW: pass with changes (12 findings), records/runs/20261114-surface-state/reviews/closing_wording.md
