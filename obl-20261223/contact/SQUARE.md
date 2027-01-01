# The actual fixtures, read with step 35

Agent-written, 2027-01-01, revised after two independent reviews the same day (section "Review"). DERIVATION step 36. Language lane, branch `claude/obl-language-walkthrough`.

## The question

The joint handoff asks whether an actual encounter can carry a relative sign that two orders of enactment can show. It also asks for a native acceptance battery on the actual fixtures. Step 35 (`CONTACT.md`) proved two things about contacts with independent grades:

- a −1 between the two orders of the lifts is possible exactly when the two contacts share one port;
- a side's own choice of parents changes the table, but never the number of ports.

This step applies that to the actual fixtures.

## Sources

- The rank-eight form J8 = (22, 41, 73, 134, 97, 146, 148, 104) and the rank-six form J6 = (36, 20, 11, 4, 2, 1): Origin Report 57 at 2b239121. The targets x = 7, y = 39, and the held pair R = {3, 35} for the two rank-eight populations: Origin Report 58 at 2b239121.
- The rank-six square 7, 39, 55, 23, and the retained pairs (36, 96) at rank eight and (10, 48) at rank six: Report 20 of the Codex .obl lane, section 3 (b2f02922). There: "the original two hyperbolic pairs are 7,39 and r,h, with (r,h)=(10,48) or (36,96)".
- The cube chart (which is J8, entry for entry: `cube_is_J8`) and PairFold: Blueprint 16 at 5bcfdd53. PairFold's receipts (1, 2) and (4, 8) are paired as in the algorithm lane's ledger, K8.
- [The ledger at 098ecbef](https://github.com/WILLxORxBILLY/obelisk-everything/blob/098ecbef/algorithm-20261223/joint-closure/LEDGER.md) and its `battery.py` were read, not run. Every check here is my own code.

A grade is a bit vector, and B(x, y) = xᵀ J y over the binary field. Each chart is carried to .obl words by a basis change that keeps B on every pair of grades (`square_checks.py` line 1, all pairs). The native program first claims every comparison between the chart's axis words, so the compiler proves the fixture is the actual chart.

## Results

**1. At both ranks, the start is silent and the later receipts share one port.**

- The hit (7, 39) and the retained pair (Report 20's (36, 96) at rank eight, (10, 48) at rank six) have four independent grades and table 0000 (`start_silent`; line 3; native). They are silent sides. By step 35 (`no_sign_from_silence`), no own turns of theirs ever make a port, so no sign between them is ever possible.
- Each of the three later receipts of the square has four independent grades with the retained pair, and exactly one port (`one_port`; line 4; native). The square's first step took the start from silence to one port. That is the port acquisition of step 35 §6, done by the square's own dynamics.
- The middle receipt ((103, 71), or (55, 23) at rank six) reaches table 1111 by one own turn of the retained pair: 96 by 36 gives 68, and 48 by 10 gives 58 (`middle_1111`; native). The other two later receipts need one own turn on each side (line 4).

**2. The held pair R at rank eight.**

- R = (3, 35) shares one port with (39, 103) and with (71, 7) (`R_one_port`). It shares two ports, through a common charge, with the other two receipts (line 5).
- One own turn of R reaches 1111 with each of the two, **but not the same turn** (`R_turns`; line 5; native):
  - 3 turned by 35 gives parents (35, 32), where 32 is the resident, and line 3. This gives 1111 with (39, 103).
  - 35 turned by 3 gives (3, 32) and line 35. This gives 1111 with (71, 7).
  - In each case R's line is silent to the other contact's line 64. No single turn serves both receipts.
- Report 20 section 3 already lists R with its derived pair (4, 68) at table 1111, which needs no turn, and R with (39, 103) at table 0011 (the transpose of 0101). What this step adds is the reason through the port count, and the least own turn with the square's own receipts.

**3. The order sign in every 1111 case, and the signed structure.**

- In all eight 1111 cases above (three at each rank with the retained pair, two with R), the lifts anticommute for every choice of signs and phases of the four parents, while the turns by the two lines commute on every grade (line 6). That is the cover's witness: commuting turns, anticommuting lifts. The order sign needs only the comparisons (`orders_constant`, in any ring).
- The signed structure decides what kind of operation each lift is:
  - Under Blueprint 16's declared charge (every axis odd), the parents of the R cases are odd, so each lift divided by √2 squares to −1. A single contact already does this, so −1 is already one lift's own square (the ledger's K6). The two-contact content is the order relation UV = −VU (`quaternion`, line 7).
  - When resident 64 is even, (103, 39) has one even and one odd parent, and its real lift is nilpotent: no operation (the ledger's K5). With the phase i of .obl's `word` on the odd parent, it squares to 2 (line 7).
  - Step 37 (`REALTURNS.md`) shows that real invertible turns force the parities the lifts need.

**4. PairFold: two ports.** The receipts (1, 2) and (4, 8) have independent grades and table 1001: two ports. No choice of parents and signs makes the two orders equal up to a sign (line 8). (x+y)(z+w) − (z+w)(x+y) has two terms whose grades differ by 15, the fusion of the two lines. 15 is silent to all four parents: a bare port (`pairfold`; line 8; native).

**5. What R does at rank six.** No source gives R at rank six; the rank-six pair of the sources is (10, 48). The ledger's K9 carried R over. Carried over, R has independent grades and two ports with (39, 55) and (23, 7) (line 9). That is consistent with K9's conclusion, since K9's "independent four-mark witness" means the all-one table, which two ports never reach.

**6. The 512-phase transport** exposes actors but no parent receipts. The ledger's K10 finds parents of all three classes for it, so its class is undetermined.

## What this adds to the ledger

| The ledger (on the receipts as given) | This step |
|---|---|
| K4: no actual pair of receipts has the all-one table | Holds. After one supplied own turn, the pairs named in Results 1 and 2 are all one. These are profile embeddings in K7's sense, with a parent that is not a retained version |
| K5: under resident-uniform structures the actual receipts are not involutive parents of real unit lifts | Holds. Adds: the order sign depends only on the comparisons, and the structure decides the kind of lift. Step 37 shows that real invertible turns force the parities needed |
| K9: no independent four-mark witness at rank six | The conclusion holds for R. The sources' rank-six pair (10, 48) does reach 1111, after one own turn with (55, 23) |
| (new) | At both ranks the start (7, 39) is silent to the retained pair, and the square's first step makes one port |

## Status

| Claim | Status |
|---|---|
| The charts and squares as stated | derived (`Square.lean` by `decide`; native; line 2), on the charts as the sources give them |
| Start silent to the retained pair; later receipts one port; middle receipt 1111 after one own turn | derived (`start_silent`, `one_port`, `middle_1111`; lines 3 and 4; native) |
| R: one port with two receipts; 1111 after a different own turn for each | derived (`R_one_port`, `R_turns`; line 5; native) |
| Anticommuting lifts and commuting line turns in every 1111 case, for any signs and phases | derived (`orders_constant`; line 6) |
| Declared charge: each lift squares to −1 (already one contact's property); with 64 even, a nilpotent lift; with i, an involution | derived (line 7; the squares native, from odd axis words) |
| PairFold: two ports, never a sign, a bare port | derived (`pairfold`; line 8; native) |
| That the own turns happen, and act on the side's own parents only | supplied (as in step 35) |
| Reading the sign: a root | supplied; step 38 (`READING.md`) reads it natively in one case |
| That the retained pairs and R are contacts in a physical sense | as the sources give them; not derived here |
| That an encounter is forced to happen, keeps its source, or gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used.

## Replay

From `obl-20261223`:

```
python3 -I checks/square_checks.py           # 9 lines, all True (log: checks/square_checks.log), under 1 s
lean checks/Square.lean                      # 11 theorems (log: checks/Square.log)
python3 -I contact/emit_square.py > obl/56-Square.obl   # byte for byte, also with python3 -O (295 claims)
python3 -I obl/check.py                      # runs it, each claim turned round
```

The plate is `contact/plate-5-square.svg`.

## Review (Jan 1)

Two independent reviews of the first version (241bb23d) found these, and all are fixed here:

- The first version said "one own turn of R gives 1111 with both (39, 103) and (71, 7)". Each needs its own turn (3 by 35, or 35 by 3). The Lean statement was right; the prose and labels were not.
- The first version said the rank-six square and PairFold "can never carry the sign". R is not a rank-six fixture. The sources' rank-six pair (10, 48) shares one port with three rank-six receipts and reaches 1111. The same holds at rank eight with (36, 96), and at both ranks the start is silent to the retained pair.
- The first version "corrected" the ledger's K4, K5 and K9. They hold in the ledger's own terms; this step adds to them.
- Report 20 was not credited for R with (4, 68) at 1111, or for the pairs (10, 48) and (36, 96).
- Under the declared charge, −1 is already one lift's own square (K6). The two-contact content is UV = −VU.
- The native "squares to −1" claims chose their phase afterwards, so they tested nothing. The parents are now products of odd axis words, with an even control.
- The rank-six square was not pinned natively; line 1 sampled only part of the rank-six grades; the emitter loaded the check file fragilely. All fixed: the squares are pinned, line 1 covers every pair, and the emitters are self-contained.

## Entry for the shared ledger (source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Language lane, step 36 (`obl-20261223/contact/SQUARE.md`) | The actual charts J8 (= the cube) and J6; the squares' receipts; Report 20's retained pairs; Report 58's R; PairFold's receipts | One own turn (of the retained pair, or of R); the lifts' actions; optional: a root | One or two own turns; the comparisons; for reading, two branch-conditioned meetings of a root | The charts and pairs as the sources state them; an own turn on a side's own parent; for the kind of lift, a signed structure or the phase i |
