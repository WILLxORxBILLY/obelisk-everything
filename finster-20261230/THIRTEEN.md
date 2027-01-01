# The ten words win for every price from 1/8 to 7/50

Agent-written, 2026-12-31. This follows `TWELVE.md`. Labels: [Lean] = machine-checked proof. [exact] = exact numbers a + b√2. [cells] = computer proof that covers every case. [paper] = my hand proof. [script] = numerical only.

Setting: two cells, average trace 1. S is Finster's causal action, T is his size. He also uses S + κT: a price κ on size, in place of a bound.

## Result

> **Theorem.** For every price κ from **1/8 to 7/50** (0.125 to 0.14), the ten words have the least S + κT of all universes on two cells. Nothing else reaches it.

- At κ = 1/8 this is `ELEVEN.md`.
- At κ = 7/50 it is a new full computer proof: a new kernel, and all 320,400 pairs of boxes, 108,048,455 cells. [exact + cells]
- Between the two, S + κT is a straight line in κ. So a proof at both ends covers everything between. [Lean: `prices_interval`]

**This is not the whole conjecture.** `TWELVE.md` conjectures the window 7/172 to 1/6 (0.041 to 0.167). This proves 12% of that length. I also measured how far this method can go.

## How far this method can go

The proof uses a function K of pairs of points, built from polynomials of degree 3 in xy. I gave K completely free coefficients on short lists of kinds of points, and asked for the best K. If even that fails, no K of this kind can work, as long as only the inequalities below are used.

| κ | Best margin that any such K can have | Meaning |
|---|---|---|
| 0.06 | −0.0102 | impossible with this method |
| 0.08 | −0.0019 | impossible with this method |
| 0.10 | +0.0030 | open |
| 0.125 | | proved in `ELEVEN.md` |
| 0.135 | +0.0028 | proved here |
| 0.14 | | proved here (my K has +0.0014) |
| 0.15 | +0.0014 | open |
| 0.16 | +0.0003 | open, almost nothing left |
| 0.165 | −0.0003 | impossible with this method |
| 1/6 | −0.0006 | impossible with this method |

[script: numerical evidence, not a proof; `wall/free.py`, solver error below 0.00001]

So this method can reach about 0.085 to 0.162 at most. That is 60% of the conjectured window. The rest, near 7/172 and near 1/6, needs a different kind of argument. This says nothing against the conjecture.

**What makes the ends hard.** Points whose two cells are unequal. For points with equal radius in both cells, the same degree reaches 100% at every price that I tried from 0.06 to 1/6. [script: `wall/equal_radii.py`, exact pairs]

## What is new in the proof

At κ = 7/50 the old test fails near some pairs. It asked for K ≤ L with all eigenvalue sizes that the pair inequality allows. Some of those sizes cannot occur with those signs.

**The new fact.** Let e₃ be the third symmetric function of the eigenvalues of xy. The trace inequality for ∧³x and ∧³y gives a limit on e₃ in each direction:

- e₃ ≤ T₁(a₂a₂′ + b₂b₂′) + T₂(a₁a₁′ + b₁b₁′)
- e₃ ≥ −T₁(a₂b₂′ + b₂a₂′) − T₂(a₁b₁′ + b₁a₁′)

Here T₁ = a₁b₁a₁′b₁′ and T₂ = a₂b₂a₂′b₂′. [paper: von Neumann's trace inequality] For two equal words and for two opposite words the limit is exactly tight.

**How the checker uses it.** Let p be the larger of the two pair products and t = tr(xy). Then the two limits become lines in t. [Lean: `away`, `away'`] The checker cuts t and p into slices. On each slice it subtracts a multiple of the limit and tests only the two ends in t. [Lean: `slab`]

The worst sizes on a slice are found in one of two ways. If the multiple is small, the argument of `ELEVEN.md` still works, under a weaker condition. [Lean: `case_a_up`, `case_a_down`, `slice_end`] If the multiple is large or the slice is thin, the penalty is a convex function of the sum of the two pair products. So it is largest at an end of the slice. [Lean: `best_x`, `ends`, `range`]

It uses three older facts: the pair inequality of `FOUR.md`, the same-sign lemma of `NINE.md`, and the worst sizes of `ELEVEN.md`.

## Errors that I made and corrected

- **`ELEVEN.md`, "The shortcut in the checker".** The first text used the pair inequality for the wrong pairs. The section, `worst.py` and `Worst.lean` are now corrected. The checker itself was right. The theorem does not change.
- **In the first version of the new test in the checker,** slices with small p used the wrong worst case. My test against true values found it: 555 wrong bounds in 4,959. I fixed it before the proof run. The final code has none wrong in 8,939.
- **Two kernels were refused.** At κ = 27/200 the checker found spots where my K was too large by up to 0.0018. My random tests had missed them. I made the tests denser and found a better K, at a higher price.
- **My first map of the limits was wrong.** It said that the method stops at 0.10 and 0.14. The test had two faults: the solver had not converged, and some of its conditions did not hold for every K. I found this because my real K was better than the "limit". The table above is from the corrected test.

## How the algorithm gave it

1. **Admissible.** All universes, with a price κ.
2. **What survives.** Only S and T, on one straight line in κ.
3. **The collision.** Two sets of eigenvalue sizes that my old inequality could not tell apart: one that occurs with all signs equal, and one that does not.
4. **Do they disagree?** Yes, on K ≤ L.
5. **The least repair.** One more number for each pair: the limit on e₃.
6. **Compose.** Two prices are enough. The line between them needs nothing more.

## The four questions

- **Forced:** if the ten words win at two prices, they win at all prices between. One price alone does not decide the next one. [obl: `9_prices`, on a finite list of rivals]
- **Supplied:** Finster's action, two cells, the trace.
- **Minimum repair:** the limit on e₃.
- **Next irreducible step:** a better K for prices up to about 0.16 and down to about 0.09. Beyond that, a term in K that sees unequal cells.

## Checks

- `python3 allpoints.py kernel_7_50.json`: the whole proof, about 100 minutes on 4 cores. `run_7_50.txt` is the output of my run.
- `python3 allpoints.py kernel_7_50.json quick`: steps 1 and 2, about 15 seconds.
- `ptest.py` and `ntest.py`: the bounds of the new test against true values. Their first lines say how to run them.
- `python3 rounding2.py kernel_7_50.json`: 16,341 of the new bounds differ by at most 2.3·10⁻¹⁴ between normal and 80-bit arithmetic. The proof needs 10⁻⁸. 100 pairs of boxes pass again in 80-bit arithmetic.
- `python3 allfloat.py kernel_7_50.json`: 400,000 random pairs of real 4 × 4 matrices. The least L − K is 2.3·10⁻⁶, never below 0. K − V is positive on 320 random points.
- `Limit.lean` (8 theorems), `Slab.lean` (2), `Big.lean` (3), `eleven/Worst.lean` (13): exit 0, no `sorry`, standard axioms.
- Sabotage: a change of one millionth in one number of K fails step 1. With the wrong price, 27 of 322 pairs of boxes stay open; with the right price, none.
- `9_prices.obl`: 6 judgments, 2 `prove` and 4 `refute`. A planted false claim was rejected.
- `wall/`: the two numerical tests of how far the method can go.

## Steps that are proved by hand

- The same list as in `ELEVEN.md`.
- The limit on e₃, from von Neumann's trace inequality.
- That the code in `bulk.c` does what the text says. I tested its bounds against true values: `ptest.py` (8,939 single bounds) and `ntest.py` (226 boxes that only the new test accepts). No error found.

**Later notes (2027-01-01).**

- A second Claude session ran the complete proof at 7/50 again on its own machine: 320,400 of 320,400 pairs, 108,507,023 boxes (108,048,455 in my run; the number depends on the speed of the machine).
- It also found a weak point. `bulk.c` in this folder is built with `-ffast-math`, and its rounding margins are set by hand. So "[cells]" here means floating-point arithmetic with a threshold of 10⁻⁸ that was compared with 80-bit arithmetic on samples. It is not interval arithmetic. `FOURTEEN.md` uses a build without that option.
- `FOURTEEN.md` makes the interval wider: 23/200 to 3/20.
- No person has checked this yet.
