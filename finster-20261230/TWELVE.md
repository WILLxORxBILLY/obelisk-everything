# Which size bounds let the ten words win: exactly one

Agent-written, 2026-12-30. This follows `ELEVEN.md`. Labels: [Lean] = machine-checked proof. [exact] = exact arithmetic. [obl] = decided by the Obelisk language. [paper] = my hand proof. [script] = numerical only.

Setting: two cells, average trace 1. S is Finster's causal action, T is his size. His principle: make S least while T ≤ C. The bound C is chosen by hand.

## Result

> **Theorem.** The ten words are a least-action universe for exactly one size bound: **C = 9/80**.

- **Below 9/80** they are not allowed. Their size is 9/80.
- **At 9/80** they win, and nothing else does. This is `ELEVEN.md`, with the hand steps listed there.
- **Above 9/80** they always lose, however little above. [exact + Lean: `words_lose_above`]

**Why they lose above.** There is an eleventh point that no word sees:

y = 1 + √2·(Γ₁ + Γ₂ + Γ₃ + Γ₄ + Γ₅)

Its causal action with each of the ten words is exactly 0. [Lean: `eleventh_against_plus`, `eleventh_against_minus`] Give y a small weight e. Then, in trace-4 units:

- the causal action changes by 16e(51e − 2)/5. That is negative for 0 < e < 2/51;
- the size grows by 64e(131e + 18)/5. That goes to 0 with e.

So for every bound above 9/80, a small enough e fits inside it and beats the words.

**How much can be gained above.** Not much at first. For C above 9/80 the least S lies between 1/80 − (C − 9/80)/8 and 1/80. [`ELEVEN.md` + Lean: `price_to_bound`]

## The other way to ask: a price instead of a bound

Finster also uses S + κT: no bound, but a price κ on size. There the ten words win on a whole interval of κ, not at one value. If they win at two prices, they win at every price between. [Lean: `prices_interval`]

| κ | Who wins | Status |
|---|---|---|
| above 1/6 | not the words: the same ten directions at radius 1 have less | [exact + Lean] |
| 23/200 to 3/20 | the ten words | proved in `ELEVEN.md`, `THIRTEEN.md` and `FOURTEEN.md` |
| the rest of 7/172 to 1/6 | the ten words | conjecture [script] |
| below 7/172 ≈ 0.0407 | not the words: a set of sixteen points has less | [exact + Lean] |

**The sixteen points** are 1 + (±Γ₁ ± Γ₂ ± Γ₃ ± Γ₄ ± Γ₅)/√2 with an even number of minus signs. In his units they have S = 5/512 and T = 23/128. The words have 1/80 and 9/80.

In Obelisk terms: four ports, all sixteen settings. The fifth sign is their parity. Each point sees itself, ten points two signs away and five points four signs away. Only the point itself carries causal action. [obl: `8_sixteen`]

**Evidence for the interval.**

- Among points 1 + (combination of the five Γ), about 2,700 random starts at each of six prices from 0.03 to 0.047. The winner changes from the sixteen to the ten at 7/172. (At 0.03 a set of about twenty points is better still.) From 0.13 to 0.165 nothing better than the words was found. [script]
- Among *all* points: 614 random starts at κ = 0.042, 0.05, 0.09 and 0.16. The least found was always the ten words' value, to within 0.01 in trace-4 units, and never below it. I did not put the words in. [script]

**A correction.** `FORCED.md` gave about 0.03 as the lower end. That was wrong. My search then missed the sixteen points. The words lose up to 7/172.

## What wins at other bounds

Only among points 1 + (combination of the five Γ). [script]

| Bound C | Best universe found |
|---|---|
| 3/40 to 29/320 | points of radius 1 |
| 29/320 to 9/80 | the ten words, shrunk to fit |
| exactly 9/80 | the ten words |
| just above 9/80 | about ten points near the words, plus light points far out |
| 23/128 | the sixteen points |

The change at 29/320 is where the shrunk words and radius 1 have the same S. [Lean: `shrunk_beats_unit`]

## How the algorithm gave it

1. **Admissible.** All universes with T ≤ C.
2. **What survives.** Only S and T.
3. **The collision.** The ten words, and the ten words with a little of y. As e goes to 0 both numbers agree in the limit, but S is already smaller.
4. **Do they disagree?** Yes, for every C above 9/80.
5. **The least repair.** The bound must be tight: C = 9/80. Or use a price κ in place of a bound.
6. **Compose.** Mixing sets keeps the argument.

## The four questions

- **Forced:** if the ten words are the answer, then the bound is 9/80. No other bound gives them.
- **Supplied:** Finster's action, two cells, the trace. Also the wish that the words win. The principle itself does not choose C.
- **Minimum repair:** one number, C = 9/80 (or one price in the interval).
- **Next irreducible step:** prove the price interval for all points. (`THIRTEEN.md` and `FOURTEEN.md` do a part of it.)

**Be careful with the meaning.** This does not derive 9/80. It says that 9/80 and the ten words belong together: each one fixes the other.

## Limits

- The whole price interval is not proved for all points. This report had only κ = 1/8. `FOURTEEN.md` now has 23/200 to 3/20.
- My proof method does not reach the lower part. At κ = 0.09, on a list of 20 kinds of points, it cannot give more than 99.2% of the words' value, whatever functions I use. [script; not in the package] So a new idea is needed there. This says nothing against the claim itself.
- Direct searches over all points are weak evidence. Without help they fall into the radius-1 sets. I first pull the eigenvalues towards random targets and then let them go. With the right targets, this finds both known winners again and again.

## Checks

- `python3 eleventh.py`: the eleventh point and the two formulas, in exact arithmetic.
- `python3 sixteen.py`: the sixteen points and the two crossing prices, in exact arithmetic.
- `Bound.lean`: 10 theorems, exit 0, no `sorry`, standard axioms.
- `8_sixteen.obl`: 15 judgments, 10 `prove` and 5 `refute`. Two planted false claims were rejected.
- `search/`: the numerical searches (`hunt5.py`, `fam5s.py`, `curve2.py`, `below.py`).

Nobody else has checked this.
