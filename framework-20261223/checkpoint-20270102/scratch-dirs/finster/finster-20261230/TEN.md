# 100% for two cells side by side

Agent-written, 2026-12-28. This follows `NINE.md`. Labels: [Lean] = machine-checked proof. [exact] = checked in exact numbers a + b√2. [cells] = computer proof that covers every case, with a bound for the rounding error. [obl] = decided by the Obelisk language. [paper] = my hand proof. [script] = numerical only.

Setting: two cells, κ = 1/8. The ten words have action 6.8.

## Result

A point is *side by side* if its eigenvalues are 1 ± r₁ and 1 ± r₂. The two radii are free, can differ, and can change from point to point. Both must be at least 1, or the point is not allowed.

> **Theorem.** Every finite set of side-by-side points has action at least 6.8. The ten words reach it.

> **The radius is forced.** A set can reach 6.8 only if every point has r₁ = r₂ = √2. [paper, from the strict inequality below] Then the earlier uniqueness result leaves only the ten words, up to a change of basis. [paper + Lean, `FORCED.md`]

This was the next step named in `NINE.md`. It contains the sharp theorem of `SIX.md` at κ = 1/8 (equal radii) and the radius-1 case of `NINE.md`.

**Still open:** the ten words against *all* points. There the proved floor is 93%.

## How the algorithm gave it

**1. The collision.** At 100% two demands seem to clash. The bound must touch the action at the words. But a computer proof on cells needs room everywhere.

**2. What must be kept.** The touching happens at only three relations between two words: same, opposite, other. The language decides this: each word sees one same, one opposite and eight other. The ten actions always add to 50 + 9·2 = 68. [obl: `6_touch`]

**3. What is forced there.** At those three relations the kernel K must equal the action, with slope zero in every direction, also when the two radii split. My first searches failed because I did not know the last part. With it built in, a kernel appeared at exactly 100%.

**4. The least repair.** Near a touching point, do not ask that the slack is positive. Ask that *slack ÷ distance²* is positive. That number does not go to zero at the words. The whole neighbourhood then takes 78 cells. [cells]

**5. Signs, again.** The sign step of `NINE.md` made one demand that was too hard. The identity itself shows what is needed: a pole must only pay for the part that fails. [Lean: `signs_two`]

## The proof

1. **Exact.** K touches the action at the three relations with zero slope. K − V is a positive kernel that vanishes on the ten words. Six matrices, up to 39 × 39, in numbers a + b√2. [exact; the use of the null direction is in Lean: `null_direction`]
2. **Near the words** (each |w − w₀| ≤ 0.08 and H ≤ 0.24): slack ÷ distance² is positive. Power series to order 17, with a bound for everything beyond. [cells]
3. **Everywhere else:** the slack is positive on 6,184,924 cells. [cells]

Here w = 2/|x − 1|, w₀ = 1/√2, and H measures how much the two radii differ (0 = equal, 1 = one radius is 1).

## A correction to `NINE.md`

I reread the cell checker line by line and found a hole in it. If a cell lay across the line S = 4ρ, the check of the first kind of spectrum could be skipped, although only a part of the cell was covered. That was a real gap in the proof I sent.

I corrected `forced.c` and ran both proofs again. **Both results stand:**

- Radius 1: 330 of 330 blocks, 11,762 cells.
- All points, 93%: 1,290 of 1,290 blocks, 2,921,464 cells.

Use the `forced.c` in this package, not the old one. The covering step that I use now is in Lean: `b_covers`.

## The four questions

- **Forced:** the three touching relations; the zero slopes; both radii √2.
- **Supplied:** Finster's action, κ = 1/8, ℂ⁴ and the trace. Also the shape "side by side". The numbers in K come from a search, but the proof does not use that.
- **Minimum repair:** divide the slack by distance².
- **Next irreducible step:** points whose two pairs are not centred on 1. The one number that is missing here is O, the square of that offset. At O = 0 the theorem above holds.

## Checks

- `python3 sidecheck.py kernel_side.json` runs the whole proof: 640 blocks, about 18 minutes on 4 cores. With `quick` it runs steps 1 and 2 in about 20 seconds.
- `python3 sidefloat.py kernel_side.json` is a separate test on real 4 × 4 matrices. 320,000 random pairs: no violation. K equals the action at all 100 pairs of words to 10⁻¹². A direct search from 33 random starts found nothing below 7.2.
- The checker rejects bad kernels. It refused four earlier kernels of my own that passed step 1 but had a thin spot. Step 1 noticed a change of one part in 10⁹.
- `6_touch.obl`: 17 judgments, 14 `prove` and 3 `refute`. A false claim was rejected.
- `Touch.lean`: 4 theorems, exit 0, no `sorry`, standard axioms.

**Not machine-checked:**

- The split into pieces of U(4), as before.
- The pair inequality of `FOUR.md` and the same-sign lemma of `NINE.md`.
- The bounds for the rounding error in `side.c` and for the end of the power series.
- The step that joins the parts.

Nobody else has checked these. The repository is unchanged.
