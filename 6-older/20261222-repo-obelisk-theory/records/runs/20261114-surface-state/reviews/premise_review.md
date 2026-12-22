tracker #226

# Premise and wording review of the surface-state classification

Reviewer: starscream (independent; not the owner). Agent-written, 2026-11-14. Second pass, on
premise and wording. **Commit reviewed: `b95632d1`** on `claude/obelisk-breakthrough-ff14e7`
(working tree clean when read). Scratch for this review is in `reviews/premise/` (uncommitted).
Nothing is adopted by this review; checked arithmetic does not make any model Will's.

**Verdict: pass with changes (13 findings).** The mathematics I reran holds, and the suite catches
the errors I planted. Everything that needs changing is wording. Several sentences in
`BREAKTHROUGH_RESULT.md` sections 1 and 5, the "breakthrough" paragraph, and parts of
`NEXT_DECISIVE_STEP.md` say more than the theorems do. Most of them drop a hypothesis that the
statements in `STATEMENTS.md` keep. Two of them (finding 9) build on Will's picture of
2026-11-14 in ways his recorded objections speak against. None of this calls for a hold: each
sentence has a narrower true sentence that can replace it, given below.

## What I ran

- `cd VERIFICATION && .../package/.venv/bin/python -B run_all.py 8` at `b95632d1`: exit 0, ALL PASS,
  in 35 s. Per file: check_exchange 194/194, 10 planted errors caught; check_answer_only 50/50, 3;
  check_landscape 3/3, 3; check_fold_identity 4/4, 2; check_table 11/11, 1; check_wider_moves
  8/8, 1. **Total 270 checks and 20 planted errors caught.** The quoted figures are 267 and 20 (see
  finding 13).
- `probe_two_sides.py 6`: the numbers quoted in `NEXT_DECISIVE_STEP.md` reproduce. Rows+columns
  have 8, 12, 16, 20 free numbers for n = 3..6, each blind to the side. Two points of the whole
  board has 6(n−1). "Both sides" has 3, 4, 5 for n = 4, 5, 6. One small thing: at n = 2 the
  rows+columns count is 6, not 4(n−1) = 4.
- **Adversarial cases** (`reviews/premise/mut1.py`, `mut2.py`, copies of `check_exchange.py`).
  (1) I changed the removal of a surface place in the S4 law check from κ₀ + P_j + Q_{j+1} to
  κ₀ + P_j + Q_j. The run aborts with "not a state". (2) I moved the Q_c removal term in S4's
  family from the surface place (c−1, c−1) to (c, c). All five "solution space = family" checks
  fail for n = 2..6. Both errors are caught.
- `reviews/premise/surf_removal.py`, `surf_removal2.py` (exact). With no rates at all, the only
  removal that keeps Two points a state is the same removal at every place (n = 2..7, w = 1/2 and
  1/3). For n = 2..5 the extra closing laws of S1b include members in which a surface place is
  removed at twice the rate of the other places that lose anything. Examples: n = 4,
  κ(1,1) = 2, κ(1,0) = κ(2,1) = κ(3,1) = 1; n = 5, κ(2,2) = 2. Finding 8 uses this.
- `reviews/premise/theta_n2.py` (finding 13).
- Ledger rows. `dec-20261111-d4e1903d-l1029` is in this branch's `research/history/decisions.jsonl`.
  `dec-20261114-6594689d-msg-3652` is on `claude/head-b7231f99-20261113`, read with `git show`.
  Both quotations in `NEXT_DECISIVE_STEP.md` are exact substrings of the rows' `quotes`. Both rows
  are `owner_statement`, "not a ruling", as the file says.
- Spot checks of the novelty table against the records it cites: C-072 item 6, "Corrections" 2 and
  the limits line on whole cells; `05_PREDICTIVE_SUFFICIENCY_DT.md` T5-1e, T5-4 and line 174 on
  the head's branch. The "records before" column matches them.

## Findings, ranked by severity

### 1. (Medium-high) "nowhere between" is not proved, and the next step treats it as open

> "So under trade the surface is a state at two ends and nowhere between: a surface that keeps
> everything reads by two points; a surface that takes every stretch that closes reads by the
> Shadow." (section 1)

The run classifies five readings: Two points at each split, the flat Shadow, ac, dn, and dn with
ac. It classifies no others, and no family of readings that runs from one end to the other.
"Nowhere between" therefore claims something no theorem covers. `NEXT_DECISIVE_STEP.md` (c) itself
treats "the share between them" as the open problem. The clause after the colon also reverses
S4's direction: S4 says the Shadow is a state only if the ends move by one rule *and* each
one-band place is removed at its meeting rate, so removal alone does not make the Shadow a state.
The sentence is also about the records' readings on the records' lattice, yet it reads as a
statement about the cone's surface.

*Narrowest true sentence:* "Of the readings classified here, under moves along the records'
links: Two points is a state only for laws that keep what reaches the surface (removal, if any,
the same everywhere; n ≥ 6), and the flat Shadow only for laws that remove each one-band place at
the rate its two ends would meet. Other readings were not classified."

### 2. (Medium-high) "Complete answer" and "every law" leave out the class

> "It is a complete answer, on the records' own lattice, to the question the mission set" (the
> "breakthrough" paragraph)
> "After it, for each count, every law under which it forecasts itself is written down, with a
> proof that there are no others." (section 1)
> "The mission's question has an exact answer on the records' lattice. A reduction that cannot be
> undone and keeps the total does give a law of its own, in exactly the listed cases." (section 5)

The classifications hold only within a stated class: moves along the records' links (one cast
point, one band), one flat slice, continuous time, and linear readings from the short list in
finding 1. `FAILURE_BOUNDARIES.md` §1 and `check_wider_moves.py` show that the answers change
once a surface place may step along the diagonal: the Shadow then closes under a conserving law,
and the fold closes with motion both ways. The brief's question also asks for "the smallest
addition that makes it one" and "what counting round the axis changes". For class 1 the first is
a computation for n ≤ 8 (S11), and the second is S6 at the even split only. So the answer is not
complete. "Keeps the total" fits Two points but not the Shadow, which counts a place once for each
band it covers.

*Replace with:* "For moves along the records' links, in one flat slice and continuous time, each
of the readings Two points (any split), flat Shadow and each single reading has its closing laws
listed in full, with a proof that there are no others. Wider moves, other readings and, apart
from S6, round the axis are not classified. When a reading is not a state, the smallest state
containing it is computed (n ≤ 8), not proved."

### 3. (Medium) Round the axis: the zero law, dropped hypotheses, and "first theorem on the theory's own count"

> "Round the axis, no trading law that leaves the rings' count at rest keeps Two points a state."
> (section 1, item 5)
> "Round the axis, the first theorem (not a computation) on the theory's own count: trade between
> places that rests on the rings' count cannot keep Two points a state." (section 5)

What S6 says is narrower. The law in which nothing moves does leave the count at rest and does keep
Two points a state, so "no ... law" is false as written. S6 also needs n ≥ 3 (it is false at
n = 2), the even split only, admissible rates, moves along the records' links, a strictly
increasing ring weight, and surface places weighted by t. "The first theorem (not a computation)"
round the axis is false as well: approved items 1, 2 and 3 (W-103) are Lean theorems on the cone
counted all the way round, and item 3 is on two bands. "The theory's own count" turns an encoding
into the theory's: the approved text calls the medium on rings "an agent's encoding, not chosen"
(item 3). What Will accepted is that the surface is counted all the way round (W-098), not this
medium.

*Replace with:* "Round the axis, for n ≥ 3: under the records' encoding of the ring count (an
agent's encoding), the only law with non-negative rates along the records' links that keeps that
count at rest and makes the even-split reading a state is the law in which nothing moves. This is
a theorem for every n ≥ 3. The approved text already has Lean theorems round the axis on two
bands (item 3) and for the trunk (items 1 and 2)."

### 4. (Medium) Item 2 (the Shadow): "exactly when" leaves out two freedoms, and "no law" leaves out the zero law

> "The Shadow forecasts itself exactly when the two ends of every stretch wander by one common rule
> along the surface, and a stretch is taken away at the very rate at which its two ends would
> meet. No law of this kind that keeps the total can do it."

S4's full family also contains a removal κ₀ that is the same at every place and a contact number
θ_j for each pair of neighbouring bands, with matching corrections at (j+1, j). Item 1 names its
own extra freedom; item 2 does not, so its "exactly when" is too narrow a list. Read
instantaneously, the picture "a stretch is taken away at the rate its two ends would meet" is
right: only one-band stretches have ends one step apart. The last sentence needs two changes:
except the law in which nothing moves, and with non-negative rates. With real rates of either sign
there is an n-dimensional space of conserving solutions (`FAILURE_BOUNDARIES.md` §3).

*Replace the last sentence with:* "Apart from the law in which nothing moves, no law with
non-negative rates that keeps the total can do it." *Add:* "Besides this, a removal the same at
every place and one contact number per pair of neighbouring bands are allowed."

### 5. (Medium) Item 3 (the fold) is true only on the mirror board, which section 1 does not set up

> "A single column sum (the fold of the outside study) forecasts itself only when nothing ever
> moves outward, and the pace inward ignores the height."

Section 1's board is the places outside the cone, with their down cell and across cell. On that
board ac fixes the across cell, and the across cell is set by the place's height (it lands at
depth 1 − h). The down cell is set by its radius. Theorem 3 makes the inward rate depend on the
across cell only. So on section 1's board the pace must *ignore the radius*, and it may depend on
the height. And "outward" is the across cell moving toward the rim, that is, the place lower down,
not further out. The sentence becomes true only on the mirror reading of derivation §1.4: cells
inside the cone, depth band i, radius band j. The approved text says of that mirror "This gives
the inside no meaning" (item 4, C-083). The identification of the outside study's fold with ac
goes through the same mirror.

*Replace with:* "A single reading forecasts itself only when its own cell never moves toward the
other cell, at a rate that depends on its own cell alone (S5). On the records' mirror of the
places onto cells inside the cone, which gives the inside no meaning, this reading is the outside
study's column sum, and the condition reads: nothing moves outward, and the inward pace ignores
the depth."

### 6. (Medium) Item 4: "any one fails without the others" is wrong

> "In the records' own family of laws, the even split, the half cells, one rule for both arms and
> balance go together: any one fails without the others."

In S2's family the state property alone forces one rule for both arms, at every split. That holds
without the even split, without half cells and without balance. Balance holds exactly when α = β,
whether or not the reading is a state: whole cells are in balance. What S2 proves is narrower:
*among laws of that family for which Two points is a state*, the even split, half cells and
balance each imply the other two (balance ⇔ α = β ⇔ 1/w = 1/(1−w) ⇔ w = 1/2, and then α = β = 2),
and one rule for both arms is always forced. The sentence also drops n ≥ 3. The second sentence
drops "with height and horizontal distance in one unit" (S3 via C-085 item 4, s = k²/c).

*Replace with:* "In the records' own family (n ≥ 3, positive rates), if Two points is a state then
both arms use one rule; and then the even split, half cells and balance each imply the other two.
For the medium whose rates are one over the step's length squared (a definition), with height and
horizontal distance in one unit, this happens exactly at 45°."

### 7. (Medium) Item 6: "exactly when" holds only on rich components, and the heading says "any landing"

> "*If places only answer the cone* (… any count, any landing): 6. What arrives, with whatever the
> surface holds, forecasts itself **exactly when every place settles toward its answer in a
> straight line, all at one pace**. A curved response at any one place, or a second pace, breaks
> it."

S7's necessity holds on each *rich* component, with one pace per component, not one pace overall.
On a component that is a single circuit (the records' lattice at n = 2) the affine form is not
needed, and FAILURE_BOUNDARIES §2 has a closed example that is not a straight line. So under "any
landing" the item is false. On the records' lattice it is true for n ≥ 3, for both landings.

*Replace with:* "On the records' lattice with n ≥ 3, for Two points or the flat Shadow, what
arrives together with what the surface holds forecasts itself exactly when every place settles
toward its answer in a straight line, all at one pace (the pace may vary with the surface and with
time). For other landings the same holds on each rich component, with one pace per component; on
a component that is a single circuit it does not."

### 8. (Medium) "Two open choices turn out to be one": the heading is unconditional, and one direction is false as worded

> "**Two open choices turn out to be one, under trade between neighbours.** … Two points is a state
> only if the place is kept, the Shadow only if it is taken."

The body does guard itself ("This does not choose a landing … if the surface reading is to be a
state under such a law"), and I read it as deciding neither choice. Three things remain.

- The heading drops the condition. As a heading it says the two choices *are* one, which holds only
  if the surface reading is required to be a state. That requirement is not in the approved text,
  as the owner's own `FAILURE_BOUNDARIES.md` §5 says.
- "Two points is a state only if the place is kept" is false as worded in two ways. Under a
  removal that is the same everywhere (allowed by S1b), surface places are taken at rate κ. And for
  n = 2..5 there are closing laws in which a surface place is taken at twice the rate of the other
  places that lose anything (scratch above).
- "Keep it or take it" is presented as an open choice of the records. I found no record that lists
  it as open (searched `theory/`, `STATUS.md`, the onslaught summary). If it is the run's own
  framing, it should not be called an open choice.

*Replace with:* "**Under trade between neighbours, if the surface reading is to be a state, the
choice of landing fixes what the surface does with a place whose landing points meet.** For n ≥ 6,
Two points is then a state only if such a place loses no more than every other place does; the
flat Shadow only if it is removed at the rate its two ends would meet. Whether the reading is to
be a state, and which landing holds, stay his."

### 9. (Medium) The next step builds on Will's picture of 2026-11-14 and steps past his recorded objections

> "In that picture the surface is not an edge. It is a crossing with something on each side."
> "Take the whole square board: … the other half are their mirror images, which record C-083
> places inside the cone. … Let any cell trade with its neighbours by any rates, total kept"
> "The two theorems of this run are the two ends of this problem (all sent back; all taken). The
> share between them is where the sentence 'whatever energy the cone doesn't reflect, it absorbs'
> (W-095 …) would sit … No reading of W-095 is chosen by posing it."

The quotations are exact, and the file correctly calls both rows statements, not rulings. But
three things go further than the records allow.

- (a) "A crossing with something on each side" gives "quasi boundary" and "surface" a meaning,
  which is his to give.
- (b) Placing W-095 at "the share between sent back and taken" is a reading of W-095: reflection as
  sent back, absorption as taken. The disclaimer does not undo that. "All sent back" is also not
  what either theorem of class 1 says: Two points with places kept is class 1, while sending back
  is class 2.
- (c) The proposed problem puts the mirror cells inside the cone, gives them their own law, and has
  amount trade across the surface. Approved item 4 says the mirror "gives the inside no meaning".
  Modelling the inside as cells that hold and trade an amount is the picture Will questioned in W-090
  ("cell is 'a fixed place'. 'fills it' .... who ever said fills? where is that coming from?"). His
  2026-11-14 picture is his statement of meaning, not an approved law.

Neither this file nor `FAILURE_BOUNDARIES.md` §5 names W-090. Section 5 names only the trunk
objection. All of class 1 is amount moving between fixed places, the records' encoding (C-072),
and that should be said at the point where W-090 bears on it.

*Change:* state the obstacle as a question for Will, not as the decided next step: "If the surface
is to have something on each side, which this run does not decide, then …". Drop the W-095
placement, or write "one possible place for a reading of W-095, not chosen". Say that the inside
cells are the C-083 mirror, which has no meaning in the approved text, and that trading amount
between cells is the records' encoding, not his picture (W-090). Add W-090 to
`FAILURE_BOUNDARIES.md` §5.

### 10. (Medium-low) Novelty table: three entries claim more than the prior-art pass found, and one claims Lean work that is not on any branch

- S8, "New here: the proof that it is the smallest; the loop count". The prior-art pass calls S8
  (i) to (iii) textbook: the unobservable subspace of a diagonal system and the rank of an
  incidence matrix. It explicitly lists "'S8 gives the minimal state' as a new result, or 'the
  hidden dimension formula is new'" among overclaims to avoid. *Replace with:* "new to the records
  (proved here; textbook in the literature)".
- S2, S3, "a fifth 45° condition". The prior-art pass says S3 adds "nothing beyond S1". Under the
  definitional rate premise, S3 is S1 composed with the third of approved item 5's four conditions,
  so calling it a fifth condition presents a corollary as a new equivalent. *Replace with:* "via
  S1, the state property is equivalent to item 5's third condition (a corollary)".
- S6, "a theorem for every n ≥ 3", placed next to approved item 3. This reads as though item 3's
  computed range of three to eight bands were now proved. S6 is a different statement: it is about
  the reading being a state, not about hidden information rising, and it is false at n = 2, where
  item 3 is set. Say so.
- "The criterion itself … formalised by tracker #225". `git log --all --grep '#225'` finds no
  commit, and the brief says #225's files were uncommitted when read. Lean verification comes only
  from a build. *Replace with:* "being formalised under tracker #225 (not committed or built when
  this was written)".
- The one-sentence summary ("what this run adds is the necessity halves") should say that for S5
  and S8 the necessity halves are textbook too, and only new to the records.

### 11. (Low-medium) The trunk: "forced" and "end at rest" say more than Theorem 7 does

> "**The form of the trunk's place law is forced, not chosen.**" (section 5 heading)
> "The paces decide which resting state a run reaches." (item 8)
> "whether the trunk's runs must end at rest (they must, and the paces cannot change where rest
> is)" (section 5)

The form is forced only if places answer only the surface, the summary is required to be a state,
and the component is rich. The body says this, but the heading does not. Derivation §2.4 proves
three things: V never falls (any positive paces); every run *approaches the set* of resting states
(only "if the paces stay between two positive bounds"); and that set does not depend on the paces.
It does not prove that each run converges to one resting state, which would need, for example,
isolated resting states. *Replace with:* "If places answer only the surface and the summary is to
be a state, the trunk's form of place law is the only one" and "with paces between two positive
bounds every run approaches the resting states, which the paces cannot move or add to."

### 12. (Low) "A test with a number in it" states a prediction of the model as if it were about data

> "If places answer at several paces, a record of the surface summary over time will fail the test
> 'the present reading is enough' … That is a statement an application could check against data"

"Will fail" holds within class 2: straight-line answers, constant paces, a rich component, and a
hidden part that is excited. A system with several paces outside that class need not fail. Say
"under the model of class 2, a record … fails …". The sentence after it stays as written: an
application could test the model's prediction.

### 13. (Low) Numbers and small factual slips

- `BREAKTHROUGH_RESULT.md` §3 says "267 checks pass"; the run gives 270. `VERIFICATION/README.md`
  says check_exchange 190 (actual 194) and check_landscape "4 checks (5 with the path)" (actual 3,
  so 4 with the path). The planted errors, 20, are right.
- S11's range: `STATEMENTS.md` says 3 ≤ n ≤ 7; the derivation, the README, `FAILURE_BOUNDARIES.md`
  and the result's table say n ≤ 8. Make them agree (the suite runs to 8).
- `FAILURE_BOUNDARIES.md` §2 and derivation line 187: "whole cells, every rate one, n = 2 … a state
  (with θ_0 = 1/2)". With S1's parameters (d), r((1,0)→(0,0)) = q_1 + (1−w)θ_0 = 1 and q_1 = 1/2,
  so θ_0 = 1 (`reviews/premise/theta_n2.py`). The counterexample stands; the number is wrong.
- §8 quotes the brief as "no files saved". The prior-art agent quotes it as "no PDFs saved to disk".
  The closing sentence "no name, path or text from the project was sent" is the owner's addition;
  the agent reported only "All queries were in generic mathematical terms". Apart from this, the two
  lapses are reported as the agent reported them (the PDF in the tool-results cache, not read, not
  deleted for want of Will's word; two paired requests broke arXiv's 15-second delay before the
  robots file was read).
- Item 9: "That surface density is exactly what the fold is missing" is slightly too strong. What
  is missing is div(c·x/|x|). Values of c that differ by a/|x|^{d−1} give the same rate. "All it is
  missing" is right.

## Plain items of section 1 against STATEMENTS.md

| Item | True as worded? | What is dropped or wrong |
|---|---|---|
| 1 Two points | essentially yes | "exactly when" needs "conserving" (with removal and n ≤ 5 there are other laws); the pictures "kept and moves on, at a rate fixed by the split" and "drawn together or held apart" match (a), (d) |
| 2 Shadow | no | κ₀ and θ left out; the zero law and "non-negative" (finding 4) |
| 3 single column | only on the mirror board | finding 5 |
| 4 family | no | finding 6; n ≥ 3; "in one unit" |
| 5 round the axis | no | zero law; n ≥ 3; even split; admissible; ρ increasing (finding 3) |
| summary line "two ends, nowhere between" | not proved | finding 1 |
| 6 rigidity | no under "any landing" | rich components; n ≥ 3 on the lattice (finding 7) |
| 7 paces | yes | "besides its present reading": m lists that sum to the reading, so m − 1 more; harmless |
| 8 height function | mostly | "reaches" a resting state; bounded paces (finding 11); constant gain and drive (named in §6) |
| 9 fold identity | yes | "exactly what is missing" (finding 13) |

## The prior-art pass's "Overclaims to avoid", item by item

1. "S4 is a new theorem": **avoided** (the table credits the voter model for the "if" half).
2. The ends as killed walkers a discovery: **avoided**.
3. Half cells a new mechanism: **avoided** (the table names the known members).
4. "No published classification exists": **avoided** ("Not found published", with "not found means
   not found in the searches listed there"). The prior-art pass gave medium confidence and named
   the unsearched sectors, which only `FAILURE_BOUNDARIES.md` §4 repeats.
5. "S7 is a new rigidity theorem": **avoided** (only necessity with dependence on the summary and
   the rich/single-circuit split claimed).
6. S8 minimal state or hidden-dimension formula new: **not avoided** (finding 10).
7. V a new Lyapunov function, pace-independence new: **avoided** ("an instance of the known
   recipe").
8. S10 a new equation: **avoided**.
9. Detailed balance forcing the even split as a law of nature: **avoided** ("in the records' own
   family"), though item 4's wording is wrong in another way (finding 6).
10. S2, S3, S5 as prior-art-free results: **partly**. S5 is avoided; S3's "fifth 45° condition" is
    not (finding 10).
11. The literature says anything about the cone, A or activation: **avoided**
    (`FAILURE_BOUNDARIES.md` §5).

## The "is it a breakthrough" paragraph

"Not as mathematics: every proof is elementary and the building blocks are known" is honest, and
not falsely modest, given section 4: the necessity halves of S1, S4 and S7 were not found
published, but the prior-art pass rates that as medium or low confidence. "A complete answer … to
the question the mission set" is inflated (finding 2). "Settles three things the records list as
open" is fair once finding 11's limits are added: whole cells with positive rates and n ≥ 3;
minimality among summaries that fix their own future; approach to rest with bounded paces. "The
strongest result this session could establish and stand behind" is self-assessment and adds
nothing. Suggested: "Not as mathematics … It classifies, within one class of laws on the records'
lattice, the laws under which each of the records' readings is a state, and it settles three
items the records list as open."

## His words and choices

Nothing is stated as adopted, approved or his ruling. The disclaimers in the header, in §6 and in
`FAILURE_BOUNDARIES.md` §5 are right. No landing, law or meaning of A, 45° or activation is chosen
in `BREAKTHROUGH_RESULT.md`. The exceptions are the meaning given to "quasi boundary" and the
placement of W-095 in `NEXT_DECISIVE_STEP.md` (finding 9), and "the theory's own count" (finding
3). The objection to the trunk is respected (§6, S9). The objection to "fills" (W-090) is not
named anywhere (finding 9). The quotations from the approved text ("given the state, the earlier
history adds nothing"), from W-095 and from W-100 are exact or a fair paraphrase.

## What I did not check

- The proofs in `MATHEMATICAL_DERIVATION.md`, line by line. That is the proof review's job
  (`reviews/proof_review.md`, which was not present at this commit). I read §1.4 to 1.8 and §2.4
  only.
- The claim in `NEXT_DECISIVE_STEP.md` that in the "both sides" family "nothing ever arrives on the
  surface", and the 6(n−1) family's description.
- Whether the n ≤ 5 extra S1b laws can be chosen with non-negative rates.
- S9 beyond the suite's floats; S10 beyond the suite.
- Any literature. The novelty judgments rest on `reviews/prior_art.md` as written.
- Lean: nothing in this run is in Lean and nothing claims to be. I did not build.
- The tracker (I do not write it). `review.md` §4 still awaits the owner's entry for this review.

REVIEW: pass with changes (13 findings)
