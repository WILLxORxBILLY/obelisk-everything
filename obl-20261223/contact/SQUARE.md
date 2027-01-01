# The actual fixtures, read with step 35

Agent-written, 2027-01-01. DERIVATION step 36. Language lane, branch `claude/obl-language-walkthrough`.

## The question

The joint handoff asks whether an actual encounter can carry a relative sign that two orders of enactment can show. It also asks for a native acceptance battery on the actual fixtures: the rank-eight selection 7→39→103→71→7, the rank-six square, and PairFold. Step 35 (`CONTACT.md`) proved that, for contacts with independent grades, a −1 between the two orders of the lifts is possible exactly when the two contacts share one port. It also proved that a side's own choice of parents changes the table, but never the number of ports.

The algorithm lane's [common ledger at 098ecbef](https://github.com/WILLxORxBILLY/obelisk-everything/blob/098ecbef/algorithm-20261223/joint-closure/LEDGER.md) ran the battery on the receipts as given:

- K4: no actual pair of receipts has the all-one table.
- K5: the signed structure does not make the receipts questions.
- K9: at rank six, no independent four-mark witness exists.

It did not apply step 35's port count. This step does.

## Sources

- The rank-eight form J8 = (22, 41, 73, 134, 97, 146, 148, 104) and the rank-six form J6 = (36, 20, 11, 4, 2, 1): Origin Report 57 at 2b239121. The targets x = 7, y = 39 and the held pair R = {3, 35}: Origin Report 58 at 2b239121.
- The rank-six square 7, 39, 55, 23, 7: Report 20 of the Codex .obl lane, section 3 (b2f02922).
- The cube chart and PairFold's receipts (1, 2) and (4, 8): Blueprint 16 at 5bcfdd53.
- All three are as the ledger's `battery.py` states them. I read that script and did not run it. Every check here is my own code.

A grade is a bit vector, and B(x, y) = xᵀ J y over the binary field. Each chart is carried to .obl words by a basis change that keeps B (`square_checks.py` line 1). The native program first claims every comparison between the chart's axis words. So the fixture is the actual chart, proved by the compiler, and not a label.

## Results

**1. Rank eight: one port, and one own turn to the sign.**

- The held pair R = (3, 35) and the receipt (39, 103) of resident 64 have four independent grades. Their table is 0101, which has rank one, so they share exactly one port. The same holds for R and (71, 7), with table 1010 (`one_port8`; line 3; native).
- R's fusion, 3 xor 35 = 32, is the resident 32 itself. Turning 3 by 35 is one own turn of R: i·35·3 has grade 32. After it, R's parents are (35, 32), and the tables become **1111** (`turn_to_1111`; line 4; native).
- R's line is then 3, and the other contact's line is 64. They are silent, so the turns by the two lines commute on every grade (line 5; native).
- **So on the actual rank-eight square, two actual contacts give the cover's witness: their turns commute, and their lifts anticommute.** (x + y)(z + w) = −(z + w)(x + y) for every choice of the parents' signs and phases (line 5, all 256 choices). The order sign needs only the comparisons, not the squares (`orders_constant`, in any ring).

**2. The signed structure decides what kind of operation each lift is, not the sign.**

- *Blueprint 16's declared charge* (every axis odd): all four parents square to −1 (native). Each lift, divided by √2, squares to −1, and the two anticommute. So they and their product generate the quaternion group, whose central −1 is the double-cover bit (`quaternion`; line 6).
- *Residents even*: the pair (103, 39) has one even and one odd parent, so its real lift is nilpotent and is no operation. This is the ledger's K5. With the phase i on the odd parent, which .obl's `word` has, it squares to 2 (line 6).

**3. Rank six: independent, but two ports, so never a sign.**

- R with the receipts (39, 55) and (23, 7) of the rank-six square has four independent grades (line 7; native). So an independent four-mark witness *does* exist at rank six. The ledger's K9 checked only the receipt (7, 39), which shares a charge with R.
- Their table is 1001, a checkerboard of rank two: two ports (`two_ports6`).
- By step 35, no choice of parents can make the two orders differ by a sign. Line 7 checks every choice and both signs.
- The difference of the two orders lives on the fusion of the two lines, 48 = 16 xor 32. It is silent to all four parents, a bare port of the joint side (`bare6`; native). Only a word from outside the two contacts can see it. Report 20 section 3 finds return grade 48 at rank six; this says why.

**4. PairFold: the same as rank six.**

- The receipts (1, 2) and (4, 8) have independent grades and table 1001, so two ports. No choice of parents gives a sign (line 8).
- The difference lives on 15, which is silent to all four parents (`pairfold`; native).

**5. The 512-phase transport** exposes actors but no parent receipts (the ledger's K10). So step 35 cannot be applied to it.

## What this changes

| Before (the ledger, on the receipts as given) | With step 35's port count |
|---|---|
| K4: no actual pair has the all-one table | True as given. One own turn of the held pair R makes the table 1111 with (39, 103) and with (71, 7) |
| K5: no resident-uniform signed structure makes the receipts questions, so the cover's premise fails | The order sign does not depend on the signed structure. It only decides whether the lifts are quaternion units (declared charge), nilpotent (residents even, mixed pair), or involutions (with the phase i) |
| K9: no independent four-mark witness at rank six | False as stated. R with (39, 55) or (23, 7) is independent. But it has two ports, so still no sign |

So, among the actual fixtures, **only the rank-eight square carries the convention-free double-cover sign, and it takes exactly one own turn of the held pair.** The rank-six square and PairFold can never carry it. The 512-phase transport has no parents to carry it.

## Status

| Claim | Status |
|---|---|
| The three charts and the two squares, as stated | derived (`Square.lean` by `decide`; native; line 2), on the charts as the sources give them |
| Rank eight: one port; one own turn gives 1111; silent lines | derived (`one_port8`, `turn_to_1111`; lines 3 and 4; native) |
| The two re-parented lifts anticommute, for any signs and phases | derived (`orders_constant`; line 5) |
| Declared charge: quaternion lifts; residents even: a nilpotent lift; with i, an involution | derived (`quaternion`; line 6; the squares native) |
| Rank six and PairFold: independent, two ports, never a sign; the difference on a bare port | derived (`two_ports6`, `bare6`, `pairfold`; lines 7 and 8; native) |
| That the own turn of R happens, and acts on R's parent only | supplied (as in step 35) |
| Reading the sign: a root that meets one contact | supplied, as in step 35 §7 |
| Which signed structure the actual receipts carry | open; it changes the kind of lift, not the sign |
| That an encounter is forced to happen, keeps its source, or gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used.

## Replay

From `obl-20261223`:

```
python3 -I checks/square_checks.py           # 8 lines, all True (log: checks/square_checks.log)
lean checks/Square.lean                      # 9 theorems (log: checks/Square.log)
python3 -I contact/emit_square.py > obl/56-Square.obl   # the native program, byte for byte (206 claims)
python3 -I obl/check.py                      # runs it, with each claim turned round
```

The plate is `contact/plate-5-square.svg`.

## Entry for the shared ledger (source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Language lane, step 36 (`obl-20261223/contact/SQUARE.md`) | The actual charts J8, J6 and the cube; the receipts of the two squares, R, and PairFold's | One own turn of R (3 by 35); the lifts' actions; optional: a root that meets one contact | One own turn; the comparisons; for reading: two branch-conditioned meetings of a root | The charts and receipts as the sources state them; lines of different grade (true: independent grades); an own turn on R's own parent; for the kind of lift: a signed structure, or the phase i |
