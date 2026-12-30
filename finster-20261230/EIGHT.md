# The whole space, proved to 87%

This follows `SEVEN.md`. Labels: [Lean] = machine-checked proof. [exact] = checked in fractions. [cells] = computer proof that covers every case, with a proved bound for the rounding error. [paper] = my hand proof. [script] = numerical only.

## Result

Take two cells, κ = 1/8, any finite set of points, and let all four eigenvalues of every point be free. Then:

> **Action ≥ 5.916 = 87% of the value of the ten words (6.8).**

In `SEVEN.md` this was 62.5%.

The action never goes down when κ goes up [Lean: `mono`]. So 5.916 is also a floor for every κ above 1/8. At κ = 1/6 that is 74% of the words' value (before: 68.75%).

**This does not prove that the words are least among all points.** The gap from 87% to 100% is open.

## How the algorithm gave it

**1. Two demands were mixed.** A proof needs a function K of two points with two properties:

- (a) K ≤ L for every pair of points.
- (b) K − V is a positive kernel.

Until now I built K out of my inequalities, so (a) was automatic and only (b) had to be checked. That was the loss. Now K is free, and I check (a) and (b) separately.

**2. What survives.** For one pair of points and one value of t = tr(xy), all my inequalities together become one explicit function: the upper hull of ten straight lines. No weights are left to guess.

**3. The collision.** Two of the lines cross exactly where K has to touch them. There the known inequalities were too weak.

**4. The repair.** One family of inequalities, now in closed form. Let S be the sum of the four eigenvalue sizes of xy, and R the sum of their squares. Put top = m₁m₁′, bot = m₂m₂′ and D = √(top·bot). For ⅓ ≤ c ≤ ½:

> R ≥ c·S² − C(c), with C(c) = the larger of (16c − 4)·D and (4c/(1−c) − 2)·top + 2·bot.

This is sharp: equality occurs. [paper; `cc` test: never exceeded, reached to 10⁻¹⁵] The proof uses only c = 2/5 and bot ≤ top/9. That case is in Lean. [Lean: `line_c`, `three_bot`, `lines_8_9`]

**5. What is left.**

- **For (b):** six matrices of fractions, the largest 36 × 36. All are positive definite. [exact]
- **For (a):** a polynomial inequality in seven variables. The computer cuts the whole region into about 187,000 cells and proves it on each one. [cells]

The kernel K is small: 558 numbers.

## A refutation

I first tried a shorter way: send each side-by-side point to a random point of the form 1 + σU, with the two radii equally likely, and use the sharp theorem from `SIX.md`. **This fails** with the kernel of that theorem. For radii 1.7 and 1.0 the pair inequality is broken by 0.78. [script]

## What stops it at 87%

[script]

- **The size of K.** This K can reach about 89%. One degree more reaches about 91%.
- **The inequalities.** For points with one cell at radius 1, all my inequalities together reach 97.8%, and a larger K does not help. So 100% seems to need one more inequality there. The third invariant e₃ of xy matters: without it the same test gives 96.7%.

## The four questions

- **Forced:** the hull of the ten lines, and the closed form C(c).
- **Supplied:** Finster's action, κ, ℂ⁴ and the trace. The points are free.
- **Minimum repair:** one line, c = 2/5. In the hardest block it cut the work from more than 660,000 unfinished cells to about 2,000 finished ones.
- **Next irreducible step:** the pair inequality for two points that each have one cell at radius 1. There xy has only three nonzero eigenvalues.

## Checks

- `python3 allcheck.py kernel_87.json` runs the whole proof: the fractions, then all 160 blocks of cells. It needs `cells.c` in the same folder, `gcc`, and about 1 minute on 4 cores.
- `python3 allcheck.py kernel_87.json exact` runs only the fractions, in a second. It rejects a false value (V = 6). The cells reject a changed K.
- `python3 cellfloat.py kernel_87.json` is a separate test on real 4 × 4 matrices. Two runs, 320,000 random pairs: no violation. It also gives 6.8 for the ten words.
- `Cells.lean`: 10 theorems, exit 0, no `sorry`, standard axioms.

**Not machine-checked:**

- The split into pieces of U(4). It is a paper argument plus the rank test from `SEVEN.md`.
- The pair inequality from `FOUR.md`. It is a paper proof.
- The bound for the rounding error in `cells.c`. It is a paper estimate: 4·10⁻⁶. I set the cells to pass only above it.
- The step that joins the parts.

Nobody else has checked these. The repository is unchanged.
