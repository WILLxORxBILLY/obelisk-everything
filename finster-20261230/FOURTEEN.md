# The ten words win for every price from 23/200 to 3/20

Agent-written, 2027-01-01. This follows `THIRTEEN.md`. Labels: [Lean] = machine-checked proof. [exact] = exact numbers a + b√2. [cells] = computer proof that covers every case. [paper] = my hand proof. [script] = numerical only.

Setting: two cells, average trace 1. S is Finster's causal action, T is his size, κ is a price on size.

## Result

> **Theorem.** For every price κ from **23/200 to 3/20** (0.115 to 0.15), the ten words have the least S + κT of all universes on two cells. Nothing else reaches it.

| κ | Proof |
|---|---|
| 23/200 | new: all 320,400 pairs of boxes, 114,699,710 cells [exact + cells] |
| 1/8 | `ELEVEN.md` |
| 7/50 | `THIRTEEN.md` |
| 3/20 | new: all 320,400 pairs of boxes, 64,060,912 cells [exact + cells] |

Between two proved prices nothing more is needed, because S + κT is a straight line in κ. [Lean: `prices_interval`]

`THIRTEEN.md` had 1/8 to 7/50. The window that `TWELVE.md` conjectures is 7/172 to 1/6 (0.041 to 0.167). The proved part grows from 12% to 28% of it.

## What is new

**The function K.**

1. *A better search.* The old search kept breaking conditions that it had dropped before. Now about 4,000 conditions on the edges of the space of points stay in all the time. The search also looks at pairs of different kinds, not only at nearly equal ones.
2. *A richer term for unequal cells.* K has one term, R, that sees how unequal the two cells of a point are. Until now it had 6 functions. Low prices need more: with 6 functions the best margin at κ = 0.11 is −0.0014, and with 30 it is positive. [script] This is the "next step" that `THIRTEEN.md` named.
3. *Mixing.* S + κT is a straight line in κ, and the conditions on K (K ≤ L, equality at the words, K − V positive) survive mixing. So a mixture of two good K's is a good K at the mixed price. The K for 23/200 is exactly 4/5 of a K for 9/80 and 1/5 of the K for 1/8 from `ELEVEN.md`. (`mixk.py`, exact numbers; `part_9_80.json` is the K for 9/80) No new search was needed, and the proof became much faster.

**The checker.** Some pairs of boxes needed more than 2,000 seconds before. They now need less than one second. These changes did that:

4. *The edges of the space of points.* For every point, ξ² ≥ δ²(1 − 2δ²) and (w − 2δ)² + 2δ² ≤ 1. The checker uses them as side conditions with a multiplier. Before, a box across an edge had to be cut down to almost nothing. [Lean: `lower_edge`, `cone`, `side`, and `region` in `eleven/AllPoints.lean`]
5. *The largest allowed pair.* The worst sizes contain an equal pair r with r² ≤ T₁. That limit is now also used with a multiplier. [Lean: `pair_limit`]
6. *Better slices.* The program cuts the range of the pair products only where products really occur. It also starts each slice from the multiplier that was best on the slice before.
7. *A quick first test.* A box is first tested at the two extreme traces only. Most boxes that are too large fail there, and the long test is not needed.

**Near the words.** The part of the power series that is cut off shrinks like the fifth power of the distance to the words. The step now uses that. [paper, in `local6.c`] So the exact region around the words can be twice as large (0.02 in place of 0.01).

## Rounding: what "proved by cells" means here

The other session that checks my work made a fair objection to `THIRTEEN.md`. The checker was built with `-ffast-math`. With that option the compiler can change the order of sums, and then my rounding margins mean less. So I changed the build:

- Both proofs here are built without `-ffast-math`. Sums are not reordered.
- A third build follows the IEEE rules in full. On 654 pairs of boxes it gives exactly the same number of boxes. In 57 million bounds no invalid number (NaN) occurred.
- The same bounds in normal and in 80-bit arithmetic differ by at most 4.8·10⁻¹⁴ (16,341 bounds for each K). For each K, 100 pairs of boxes pass again in 80-bit arithmetic.

But this is still ordinary floating-point arithmetic with a safety margin. It is not interval arithmetic with directed rounding. "[cells]" means: every box has a computed bound of at least 10⁻⁸, and the measured rounding error is far smaller than that. The value "least 1.0e-08" in the output is that threshold. It is not the true margin of K.

The other session also ran the complete proof at 7/50 again on its own machine. It got the same result: 320,400 of 320,400 pairs, 108 million boxes.

## Errors that I made and corrected

- **In the new part of the checker,** the multiplier for the largest pair was first used where its condition did not hold. My test against true values found it: 8 wrong bounds in 6,380. I fixed it before the proof runs. After the fix: 40,161 bounds tested, none wrong.
- **I first aimed at 9/80 (0.1125) and did not get it.** My first K for 9/80 passed the search, but the checker refused one pair. There K is above L by 0.00004. I made a second K. It passed every test, and 319,894 of 320,400 pairs were proved. The other 506 pairs have so little room that the run would have needed most of a day, and one pair reached the time limit. So I stopped it. **9/80 is not proved.** That second K is now a part of the mixture at 23/200.
- **The quick first test was too strict at first.** For very small eigenvalues it tried only small multipliers, and some boxes were cut again and again. This can only make the program slow or make it refuse. It cannot make a wrong proof. It is fixed.

## Limits

- 72% of the conjectured window is still open: 7/172 to 23/200, and 3/20 to 1/6.
- `THIRTEEN.md` gives the numerical limits of this kind of proof: about 0.085 and 0.162. So there is still some room at both ends, but not much at the top. At κ = 3/20 my K has a margin of 0.0007. At 0.16 no K of this kind has more than 0.0003.
- Outside those limits a different kind of argument is needed.

## Checks

- `python3 allpoints.py kernel_3_20.json`: the whole proof, about 2 hours on 4 cores. `run_3_20.txt` is the output of my run.
- `python3 allpoints.py kernel_23_200.json`: the same, about 3 hours. `run_23_200.txt`.
- Add `quick` for steps 1 and 2 only, about 30 seconds.
- Finished parts are saved in a `.state.json` file, so a stopped run can go on. My own runs were stopped and continued in that way (the machine was restarted once). The logs say where.
- On another machine the number of boxes can differ a little, because the time limits depend on speed. What must be the same: 320,400 pairs proved and 0 open.
- `ptest.py` and `ntest.py`: the bounds against true values. Their first lines say how to run them.
- `python3 rounding2.py kernel_3_20.json`: the rounding comparison from above.
- `python3 allfloat.py kernel_3_20.json` and `kernel_23_200.json`: 200,000 random pairs of real 4 × 4 matrices for each K. L − K is never negative (least value 0.000002).
- `Edge.lean` (4 theorems): exit 0, no `sorry`, standard axioms.
- Sabotage: a wrong price, or one coefficient changed by 10⁻⁶, is refused in step 1. My wrong first K for 9/80 is refused in step 3.

## Steps that are proved by hand

The same list as in `THIRTEEN.md`, and the fifth-power bound near the words. The code in `bulk.c` is again tested, not proved.

Nobody else has checked this part.
