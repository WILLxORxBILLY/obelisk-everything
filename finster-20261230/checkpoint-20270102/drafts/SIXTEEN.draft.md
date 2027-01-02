# The ten words win for every price from 11/100 to 3/20

Agent-written, 2027-01-02. This follows `FOURTEEN.md`. Labels: [Lean] = machine-checked proof. [exact] = exact numbers a + b√2. [cells] = computer proof that covers every case. [paper] = my hand proof. [script] = numerical only.

Setting: two cells, average trace 1. S is Finster's causal action, T is his size, κ is a price on size.

## Result

> **Theorem.** For every price κ from **11/100 to 3/20** (0.11 to 0.15), the ten words have the least S + κT of all universes on two cells. Nothing else reaches it.

| κ | Proof |
|---|---|
| 11/100 | new: all 320,400 pairs of boxes, @@CELLS@@ cells [exact + cells] |
| 23/200, 1/8, 7/50, 3/20 | `FOURTEEN.md`, `ELEVEN.md`, `THIRTEEN.md` |

Between two proved prices nothing more is needed, because S + κT is a straight line in κ. [Lean: `prices_interval`]

The window that `TWELVE.md` conjectures is 7/172 to 1/6 (0.041 to 0.167). The proved part grows from 28% to 32% of it. This also covers 9/80 (0.1125), which `FOURTEEN.md` could not reach.

## What is new

**The function K.** It is new, found by a direct search at 0.11, and then made exact. It touches the ten words exactly, and K − V is positive. [exact]

**The checker.** It has more facts about a pair of points than before:

1. *A limit on the second symmetric function.* e₂(xy) ≤ |∧²x|·|∧²y|, where ∧²x collects the 2 × 2 minors of x. [Lean: `Wedge.lean`] It is used as a third side condition with a multiplier.
2. *The range of the trace.* The trace of a product of two normalized points lies between −1 and 1, and only what can occur for the box is tested.
3. *A better bound on one term of K.* K has a term that compares how unequal the cells of two points are. Its bound is now linear in the trace. It has six steps, proved by hand. [paper; each step tested on 200,000 pairs of real matrices: `overlap.py`]
4. *A wasteful rule repaired.* At the ends of the trace, the old rule also asked for a positive margin where no pair of points exists. So some pairs of boxes were cut again and again without end. The new rule asks only where S ≥ 4r, with r the geometric mean of the sizes. One pair of boxes needed 10,450,400 cells before and needs 1,322 now.
5. *An expansion to third order* on the edge S = 4r, with a bound for the rest.

## Errors that I made and corrected

- The first full run at 0.11 used the old rule of point 4. It was going to take far too long on a few pairs of boxes. I first blamed the shape of the function there and wrote point 5 for it. That was not the main cause. The rule was.
- A test program for the traps (see below) first used the wrong product of eigenvalues and gave false alarms. It is corrected.

## How the checker was attacked

| Test | Result |
|---|---|
| `trap.py`: pairs of real matrices where the inequality is false, because the price was lowered a little. A box around such a pair must be refused | about 19,000 boxes, none accepted |
| The same boxes at the true price | 5,646 of 7,102 accepted |
| `ptest.py`: single bounds against true values | no violation |
| `ttest.py`: the expansion of point 5, 6,000 boxes | no violation, closest gap 8·10⁻¹² |
| `vtest.py`: the values at the ends of the trace, about 8,200 | no violation |
| `allfloat.py`: 200,000 random pairs of real 4 × 4 matrices | L − K is never negative, least value 0.000003 |
| `rounding2.py`: normal against 80-bit arithmetic | On 17,370 single bounds that could be accepted: at most 4·10⁻¹³. On bounds of −1,000 and below, which are always refused, up to 8·10⁻⁹. 100 pairs of boxes pass again in 80-bit arithmetic |
| A wrong price (0.109), or one number changed by 10⁻⁶ | both refused in step 1 |

## Limits

- 68% of the conjectured window is still open: 7/172 to 11/100, and 3/20 to 1/6.
- This kind of proof can reach about 0.083 at the lower end, with K of degree 3. [script] Each step down costs more, because the margin gets smaller.
- "[cells]" has the same meaning as in `FOURTEEN.md`: ordinary floating-point arithmetic with a safety margin of 10⁻⁸, not interval arithmetic.

## Checks

- `python3 allpoints.py kernel_11_100.json`: the whole proof, about @@HOURS@@ on 4 cores. `run_11_100.txt` is the output of my run. It was stopped once by a time limit and continued from saved parts. The log says where.
- Add `quick` for steps 1 and 2 only, about 30 seconds.
- On another machine the number of boxes can differ a little. What must be the same: 320,400 pairs proved and 0 open.
- The test programs call the checker as `./bulk`. Their first lines say how to run them.

## Steps that are proved by hand

The same list as in `FOURTEEN.md`, and points 2 to 5 above. The code in `bulk.c` is tested, not proved.

Nobody else has checked this part.
