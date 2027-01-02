# The actual fixtures, read with step 35

Agent-written, 2027-01-01, revised after several rounds of independent reviews (sections "Review"; the J6 wording of the third-round section was corrected in the eighth round).

## The question

The joint handoff asks whether an actual encounter can carry a relative sign that two orders of enactment can show. It also asks for a native acceptance battery on the actual fixtures. Step 35 (`CONTACT.md`) proved two things about contacts with independent grades:

- a −1 between the two orders of the lifts is possible exactly when the two contacts share one port;
- a side's own choice of parents changes the table, but never the number of ports.

This step applies that to the actual fixtures.

## Sources

- The rank-eight form J8 = (22, 41, 73, 134, 97, 146, 148, 104) and the rank-six form J6 = (36, 20, 11, 4, 2, 1): Origin Report 57 at 2b239121. The targets x = 7, y = 39, and the held pair R = {3, 35}, an actual hit (3 turned by the resident 32 gives 35), for the two rank-eight populations: Origin Report 58 at 2b239121. Report 58 holds R unchanged, so R's own turn, used below, is outside Report 58's interface and is supplied here. Report 57 presents 3 → 35 as a preparation that suffices, and says nothing about who supplies the targets.
- The rank-six square 7, 39, 55, 23, and Report 20's **constructed silent second pair** (r, h): Report 20 of the Codex .obl lane, section 3 and its fixtures README §2 (b2f02922). There, h = x + z is "the radical" of the square's first three vertices, and r is the witness t projected off (x, y). Report 20 calls (r, h) "the silent choice", and says native operations on these profiles "do not create a physical port". At rank eight t = 35, R's own 35, gives (36, 96); at rank six t = 10 gives (10, 48) (`square_checks.py` line 3 computes both). The same construction gives Report 20's "all-one choice" (r + a, b): (4, 64) at rank eight, (42, 16) at rank six, each at table 1111 with the start with no turn.
- The cube chart (which is J8, entry for entry: `cube_is_J8`) and PairFold: Blueprint 16 at 5bcfdd53. PairFold's receipts (1, 2) and (4, 8) are paired as in the algorithm lane's ledger, K8.
- [The ledger at 098ecbef](https://github.com/WILLxORxBILLY/obelisk-everything/blob/098ecbef/algorithm-20261223/joint-closure/LEDGER.md) and its `battery.py` were read, not run. Every check here is my own code.

A grade is a bit vector, and B(x, y) = xᵀ J y over the binary field. Each chart is carried to .obl words by a basis change that keeps B on every pair of grades (`square_checks.py` line 1). The native program claims every comparison between the chart's axis words, so the compiler proves the words have the claimed comparisons. That these are Report 57's J8 rests on the generator's literal, which the generator checks against the cube chart.

## Results

**1. The held pair R, an actual hit, at rank eight.**

- R = (3, 35) has port counts 2, 1, 2, 1 with the four receipts (7, 39), (39, 103), (103, 71), (71, 7). The ones are `R_one_port`; the twos, through a shared charge, are line 5.
- One own turn of R reaches 1111 with each one-port receipt, **but not the same turn** (`R_turns`; line 5; native):
  - 3 turned by 35 gives parents (35, 32), where 32 is the resident, and line 3. This gives 1111 with (39, 103).
  - 35 turned by 3 gives (3, 32) and line 35. This gives 1111 with (71, 7).
  - In each case R's line is silent to the other contact's line 64.
- Report 20 section 3 already lists R with its derived pair (4, 68) at table 1111, which needs no turn, and R with (39, 103) at 0011 (the transpose of 0101). What this step adds is the reason through the port count, and the least own turn with the square's own receipts.

**2. Report 20's silent pair (r, h), at both ranks.**

- (r, h) is silent to the start (7, 39) (`start_silent`), and shares exactly one port with each later receipt (`one_port`). **Both follow from the construction**: h is silent to every receipt, since all of them lie in the span of x, y, z; and r meets the second actor, since the witness hits h (line 4).
- The middle receipt ((103, 71), or (55, 23) at rank six) is a step-35 meeting image of the start: the second actor, 64 or 16, acts on both parents of (7, 39). It reaches 1111 after one own turn of (r, h): 96 by 36 gives 68, and 48 by 10 gives 58 (`middle_1111`; native). The other two later receipts need one own turn on each side (line 4).

**3. The order sign in every 1111 case, and what the signed structure decides.**

- In all eight 1111 cases (two with R, three with (r, h) at each rank), the lifts anticommute for every choice of signs and phases of the four parents, while the turns by the two lines commute on every grade (line 6). That is the cover's witness: commuting turns, anticommuting lifts. The order sign needs only the comparisons (`orders_constant`, in any ring).
- The signed structure decides what kind of operation each lift is (line 7; native):
  - Under Blueprint 16's declared charge (every axis odd), R's three charges 3, 35, 32 and the receipts' parents are all odd. So both lifts of each R case are invertible, and each lift (x + y)/√2 squares to −1. A single contact already does this (the ledger's K6); the two-contact content is UV = −VU. The native program claims these squares from odd axis words, with R's own turns written as real products.
  - Under the same charge, Report 20's 36 and 96 are even and 68 is odd. The native program claims these squares too.
  - When resident 64 is even, 103 and 39 differ in parity, and the real lift of (103, 39) is nilpotent: no operation (the ledger's K5 case).
- **Real turns separate the two routes** (step 37, `REALTURNS.md`). A live real own turn with an invertible lift needs all three of the pair's charges odd. Of the 64 structures that make the square's turns real, R's charges are all odd in the 32 where R's own turn is live. The silent pair's never are, at either rank, because h is the sum of the two silent actors. **So with real turns R's route works wherever its own turn is live, and the silent pair's route to the receipts needs .obl's phase i.** This is a fact about the silent pair's plane: Report 20's all-one choice (4, 64) is at 1111 with the start with no turn, with equal parities in 32 of the 64. With i, all eight 1111 cases give involutive lifts (native, for (36, 68) and (10, 58)).

**4. PairFold: two ports.** The receipts (1, 2) and (4, 8) have independent grades and table 1001: two ports. No choice of parents and signs makes the two orders equal up to a sign (line 8). (x+y)(z+w) − (z+w)(x+y) has two terms whose grades differ by 15, the fusion of the two lines. 15 is silent to all four parents: a bare port (`pairfold`; line 8; native).

**5. What R does at rank six.** No source gives R at rank six; the rank-six pair of the sources is Report 20's (10, 48). The ledger's K9 carried R over. Carried over, R has independent grades and two ports with (39, 55) and (23, 7) (line 9). That is consistent with K9's conclusion, since K9's "independent four-mark witness" means the all-one table, which two ports never reach.

**6. The 512-phase transport** exposes actors but no parent receipts. The ledger's K10 finds parents of all three classes for it, so its class is undetermined.

## What this adds to the ledger

| The ledger (on the receipts as given) | This step |
|---|---|
| K4: no actual pair of receipts has the all-one table | Holds. After one supplied own turn, R with (39, 103) or (71, 7) is all one. These are profile embeddings in the spirit of K7, with the resident 32 as a parent; their lines (3 or 35) are outside K7's own count |
| K5: under resident-uniform structures the actual receipts are not involutive parents of real unit lifts | Holds. Adds: the order sign depends only on the comparisons, and the structure decides the kind of lift. Step 37: with real turns R's lifts and the receipts' lifts are invertible wherever R's own turn is live; Report 20's silent pair needs i |
| K9: no independent four-mark witness at rank six | K9's conclusion holds for the actual hit R. As profiles (as in K7), Report 20's all-one choice (42, 16) with the start is an independent four-mark witness at rank six, with no turn (`realturn_checks.py` line 3). Its silent pair (10, 48) reaches 1111 with (55, 23) after one own turn; with real turns that lift needs i |

## Status

| Claim | Status |
|---|---|
| The charts and squares as stated | derived (`Square.lean` by `decide`; native; line 2), on the charts as the sources give them |
| R: port counts 2, 1, 2, 1; 1111 after a different own turn for each one-port receipt | derived (`R_one_port`, `R_turns`; line 5; native) |
| (r, h): silent to the start, one port with each later receipt (both by construction); middle receipt 1111 after one own turn | derived (`start_silent`, `one_port`, `middle_1111`; lines 3 and 4; native) |
| Anticommuting lifts and commuting line turns in every 1111 case, for any signs and phases | derived (`orders_constant`; line 6) |
| Parities under the declared charge: R's charges and the receipts' parents odd; 36, 96 even and 68 odd | derived (line 7; native squares from odd axis words) |
| With real turns, R's route works wherever its own turn is live, and the silent pair's route never does | derived in step 37 (`own_turn_real`, `silent_pair_needs_i`, `square_real_count`) |
| PairFold: two ports, never a sign, a bare port | derived (`pairfold`; line 8; native) |
| That the own turns happen, act on the side's own parents only, keep products and fix ±1; for the real case, that R's own turn is live | supplied (as in steps 35 and 37) |
| Reading the sign: a root | supplied; step 38 (`READING.md`) reads it natively for R |
| R is an actual hit; (r, h) is a chart profile pair, not a contact | as the sources give them |
| That an encounter is forced to happen, keeps its source, or gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used.

## Replay

From `obl-20261223`:

```
python3 -I checks/square_checks.py           # 9 lines, all True (log: checks/square_checks.log), under 1 s
lean checks/Square.lean                      # 11 theorems (log: checks/Square.log)
python3 -I contact/emit_square.py > obl/56-Square.obl   # byte for byte, also with python3 -O (418 claims); check.py compares it
python3 -I obl/check.py                      # runs it, each claim turned round
```

The plate is `contact/plate-5-square.svg`.

## Review (Jan 2, sixth to eighth rounds)

The generator now pins by their rows, against all eight axis words, the lines alR, alS, alR2, alS2 and the fusion cd, and R at rank six (against the six rank-six axis words); it checks the whole probe table and J6's entries, and counts two claim groups (the probe table and the axis comparisons) and the fixed list of R's charges. After the seventh round (two reviews of bc00ef2a), the PairFold receipts' pins were dropped: they compared axis words with themselves or repeated chart claims. 56 has 418 claims.

**What the checks do not cover** (seventh and eighth rounds).
- Each of the 94 independence products is held by one claim, which shows it is not a scalar; a different word that is other to the same probe would pass in its place.
- 62 of the 418 claims hold for any values of the named literal words (the inline phase i as written; 48 if it is free too): the scalar tests of aback, bback, ad39, ad68, ad32, au32d, bd39 and bd58, the squares of ad32 and au32d, and alS and alS2 against ae6. So "back at 7", "grade N up to a phase" and "a scalar of square +1" follow from grade arithmetic, whatever the chart is. (In 57, 148 of 469 claims are of this kind; in 58, 129 of 592.)
- No claim fixes any word's sign: every result is meant to hold for every choice of signs. 127 of the 162 words could also take a factor i; only the words whose squares are claimed are fixed there.
- A generator edit can still drop an uncounted claim group. `check.py`'s byte-for-byte comparison and the saved receipts catch that only when the program is not regenerated; after a regeneration with `--write`, only the git diff shows it.

## Review (Jan 2, third round)

Two independent reviews of the third version (e751ea6e) found these, and all are fixed here:

- "With real turns only the actual hit R carries the sign" was too broad. It is the silent pair's plane that fails; Report 20's all-one choice works in 32 of the 64 real structures. The K9 row now credits Report 20's rank-six all-one pair.
- R's route works where R's own turn is live (32 of 64), not in "all" structures by choice of the 32.
- The sources now say that R's own turn is outside Report 58's interface, and that Report 20's r = 36 is built from R's own 35.
- The generator's docstring and its comment still said "the fixture is the actual chart"; fixed. `check.py` re-runs the generators and compares them with the programs. J6 rests on the literal: the generator checks that it is symmetric, zero on the diagonal and nondegenerate, and its rank-six checks together (the square, Report 20's pair, R's tables, and the parities of 10, 48 and 58) exclude every single symmetric change of it; 15 other charts pass them all, and R's tables alone admit 447 others.

## Review (Jan 2, second round)

Two independent reviews of the second version (0c8d741f) found these, and all are fixed here:

- The second version called (36, 96) and (10, 48) "retained pairs", and presented the start's silence and the one port as findings of the square's dynamics. They are Report 20's constructed silent second pair, and both facts follow from how it was built. Only the middle receipt is a step-35 meeting image.
- It said real turns force the signs for every 1111 case. They do for R; they do not for Report 20's pair, whose route needs i. That is now a derived countermodel (step 37).
- The native own turns carried an i, which flipped the turned parent's parity. R's turns are now real products, and their squares are claimed. The own-turn phases are pinned through the squares. The turned pairs are claimed to be pairs.
- Line 5 could not fail: it chose its expectation from the rank it computed. It now checks R's port profile directly and builds both turned pairs from R.
- The generator now checks J8 against the cube chart and computes Report 20's pair from its construction, so a wrong chart entry or pair stops it.
- "The compiler proves the fixture is the actual chart" overclaimed; the wording above is exact. `quaternion` was cited for UV = −VU, which it assumes; `orders_constant` is cited instead. The K7 wording is narrowed.

## Review (Jan 1)

Two independent reviews of the first version (241bb23d) found these, and all are fixed here:

- The first version said "one own turn of R gives 1111 with both (39, 103) and (71, 7)". Each needs its own turn (3 by 35, or 35 by 3). The Lean statement was right; the prose and labels were not.
- The first version said the rank-six square and PairFold "can never carry the sign". R is not a rank-six fixture. Report 20's rank-six pair (10, 48) shares one port with three rank-six receipts and reaches 1111 (see the Jan 2 review on what that pair is).
- The first version "corrected" the ledger's K4, K5 and K9. They hold in the ledger's own terms; this step adds to them.
- Report 20 was not credited for R with (4, 68) at 1111, or for the pairs (10, 48) and (36, 96).
- Under the declared charge, −1 is already one lift's own square (K6). The two-contact content is UV = −VU.
- The native "squares to −1" claims chose their phase afterwards, so they tested nothing. The parents are now products of odd axis words, with an even control.
- The rank-six square was not pinned natively; line 1 sampled only part of the rank-six grades; the emitter loaded the check file fragilely. All fixed.

## Entry for the shared ledger (source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Language lane, steps 36 and 37 (`obl-20261223/contact/SQUARE.md`, `REALTURNS.md`) | The actual charts J8 (= the cube) and J6; the squares' receipts; Report 58's R (an actual hit); Report 20's silent pair and all-one choice; PairFold's receipts | One own turn; the lifts' actions; optional: a root | One or two own turns; the comparisons; for the real case, the 64 structures with the square's turns real, R's route needing the 32 of them where its own turn is live; for reading, two branch-conditioned meetings of a root | The charts and pairs as the sources state them; an own turn on a side's own parent that keeps products and fixes ±1; real turns with R's own turn live, or the phase i (the shared i-wire, step 39) |
