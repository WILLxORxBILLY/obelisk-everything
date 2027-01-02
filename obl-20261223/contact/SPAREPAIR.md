# The phase i is a spare pair

Agent-written, 2027-01-02. DERIVATION step 39. Language lane, branch `claude/obl-language-walkthrough`. Follows steps 36 to 38 (`SQUARE.md`, `REALTURNS.md`, `READING.md`).

## The question

.obl's `word` gives signed words i^p X^x Z^z: the phase i is built into the language. Three open items across the board rest on it:

- Step 37 of this lane: with real turns, the silent pair's route needs "the phase i"; "the turns are real" was supplied as the alternative.
- The joint board (2027-01-02 03:30) on the algorithm lane's compiler: "real gate closure SO/USp, not full SU without nonreal phase … construct the control operation or force its exact non-native premise".
- The board on this lane: "some steps remain … real phase assumptions".

Is the phase i a primitive that the derivation needs, or can the admitted language make it?

## The answer: one more pair of the same charges

Take one spare wire: a pair of the same charges, X and Z, as the root of step 35 is. Its product J = X Z is a real word. It squares to −1, and it commutes with every word on the other wires. So send i to J:

- i^p X^x Z^z goes to X^x Z^z with J^p on the spare wire; the letter Y (= i X Z) becomes J, with one more J on the spare wire (`contact/realify.py`).
- The image has only the phases +1 and −1, and its spare wire holds only I or J.
- **The map keeps products, squares and every comparison** (`spare_product`, `spare_square`, `spare_compare`, in any ring; `realify_checks.py` line 0 checks it exactly on all 10,000 pairs of words of width 2).
- **It keeps the sign bit that claims read.** The sign bit of i^t is the sign bit of its image: i and −i go to J and −J.

## What the compiler shows

`realify_checks.py` (with the original compiler, `fundamental-9d56c052`):

- **Every program of the derivation that has signed words, 11 of them, holds in real words** (line 1). There are 2,610 claims, and every one is satisfied in the real image. This includes 55-Contact's 1,561 claims, 56-Square's 370 and 57-Reading's 413.
- **The test has teeth** (line 3). Sending i to 1 or to −1 does not keep products, because those square to +1. It fails in exactly the four programs whose claims use i² = −1: 44-TwoSides (1 claim), 55-Contact (22), 56-Square (21) and 57-Reading (11). So 55 claims of the derivation depend on i, and all 55 hold with the spare pair's J in its place.
- **No claim reads which way i points** (line 2). Sending i to −J, the other orientation, also satisfies all 2,610 claims in all 11 programs. Complex conjugation is a symmetry of the whole derivation. The reason is general: a comparison a b a⁻¹ b⁻¹ carries no power of i, and a square carries an even power. Only a claim on the sign of an odd power of i would see the orientation, and the derivation has none.
- **58-RealReading.obl** (413 claims) is 57-Reading carried to real words, line for line (line 4). A root reads the double-cover sign on the actual square, with no phase i anywhere: every quarter turn is a real product with the spare pair's J.

## What this does to step 37

Step 37 proved that a real turn needs an odd actor, and that the silent pair's route is never real on the bare chart. With a spare pair:

- **Every even actor gets a live real turn.** If g² = +1, then J g squares to −1, so conjugation by 1 + J g is invertible (`even_actor_live`). It turns every word x that is other to g into J g x (`spare_turn_acts`).
- **The silent pair's route becomes real.** For a, b even and other to each other, the lift of (a, J a b) squares to 2 (`silent_lift_real`). On the actual square, a = 36 and b = 96. The turned word J·36·96 is exactly 56-Square's "i 36 96" carried to real words, and 56-Square's real image holds (line 1).
- **The routes now differ in cost, not in kind.** R's route is real on the bare chart wherever R's own turn is live. The silent pair's route needs one reserved pair.

So step 37's "real turns, or the phase i" becomes "real turns, on the bare chart or with one reserved pair".

## What this does to the gate premise

The algorithm lane's "full SU needs a nonreal phase" reduces to the same resource. Real operations on the doubled carrier that commute with the spare pair's J realize the complex unitaries of the original carrier. This is standard mathematics, the realification of a complex representation. It is also known in quantum computing: real amplitudes with one extra rebit simulate complex quantum mechanics ([McKague, Mosca and Gisin 2009](https://doi.org/10.1103/physrevlett.102.020505); [Rudolph and Grover 2002](https://arxiv.org/abs/quant-ph/0210187)).

**The algorithm lane already uses this substitution at the gate level.** Its encoding (ALGORITHM.md §1.24 item 1, e5cac119) replaces i by i Y_c of a control register. i Y_c = −X Z of that register is real: it is −J of a spare pair. Its symmetry Θ (§1.23) is the same complex conjugation as the orientation here. So the gate-level statement is theirs. What this step adds is the language side:

- the nonreal phase is one pair of the same charges, not a new kind of thing;
- the whole derivation's signed claims carry over, checked by the original compiler;
- its orientation is provably unobservable by all of them.

## Cost and limits

- **The spare pair is reserved.** No word of the image has X or Z on the spare wire. If anything acts on the spare pair by X or Z, J stops commuting with it, and the map stops keeping products. So the cost is one pair that nothing else touches: a superselection, not a free resource. This is a supplied condition, stated exactly.
- **The orientation is a Z2 that no claim fixes.** Which of J and −J plays i is not selected by any claim of the derivation (line 2). That is a nonuniqueness law: an observation that selects it would have to read the sign of an odd power of i, and the language's comparisons and squares never do.
- **Not derived here:** why a pair is reserved, or how it is prepared; whether a physical carrier has such a pair; and everything step 37 left open (whether the encounter happens, keeps its source, or gives a measure).

## Status

| Claim | Status |
|---|---|
| Sending i to J of a spare pair keeps products, squares, comparisons and the sign bit | derived (`SparePair.lean`; `realify_checks.py` line 0, exhaustively at width 2) |
| All 11 signed programs of the derivation, 2,610 claims, hold in real words; 58-RealReading is the real reading | derived (compiler; lines 1 and 4; `obl/58-RealReading.obl`) |
| The 55 claims that use i² = −1 are exactly those that fail under i ↦ ±1 | derived (line 3) |
| No claim reads the orientation of i | derived for this derivation (line 2); the general reason is stated above |
| With a spare pair, every even actor has a live real turn, and the silent pair's lift is real | derived (`even_actor_live`, `spare_turn_acts`, `silent_lift_real`) |
| That one pair is reserved and untouched | supplied |
| Realification and rebit simulation as mathematics; the same substitution at the gate level | prior art, cited; the algorithm lane's §1.24 item 1 |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used.

## Replay

From `obl-20261223`:

```
python3 -I checks/realify_checks.py <compiler>        # 5 lines, all True (log: checks/realify_checks.log), about 4 s
lean checks/SparePair.lean                            # 7 theorems (log: checks/SparePair.log)
python3 -I contact/emit_realreading.py > obl/58-RealReading.obl   # check.py compares it byte for byte
python3 -I contact/realify.py obl/55-Contact.obl      # any program's real image (add -1 for the other orientation)
```

## Entry for the shared ledger (source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Language lane, step 39 (`obl-20261223/contact/SPAREPAIR.md`) | The 11 signed programs of the derivation; one spare pair | The same programs in real words; real turns by J g for even g | One reserved pair; no phase | That the spare pair is untouched; the orientation of i is a free Z2 |
