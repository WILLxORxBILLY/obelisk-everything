# How often does the most ambiguous parity record change?

[Open the complete paper and interactive counts](Parity.html) · 11 December 2026

On each side of a square table, assign one of \(q\) labels to each position. A cell contains 1 if its labels differ. Keep just the parity of the sum in each row and each column. Count the distinct tables compatible with a record, ignoring the names of the labels. The positions remain fixed.

**On an \(N\times N\) square, the set of records with the greatest number of compatible tables changes \(\Theta(N/\log N)\) times as \(q\) increases.** The last change also occurs at order \(N/\log N\). The admissible tables only ever increase, yet the maximizing record reverses every bit repeatedly.

For instance, the \(24\times24\) calculation gives the following complete sequence from three labels onward. The entries are the number of odd rows and the number of odd columns, in **difference** coordinates.

| Labels | Maximizing weights |
| --- | --- |
| 3, 5, 7, 9 | (0, 0) |
| 4, 6, 8, 10 | (24, 24) |
| 11 | (0, 24) and (24, 0) |
| 12 and above | (24, 24) |

At 11 labels the two records each represent exactly **1,061,082,309,322,942,606,279,385,261,548,187,768** tables. This finite example has nine changes from three labels on. The asymptotic statement is proved separately.

## Proofs

1. [Fixed alphabets and the number of changes](fixed.md). Exact three-label maximum on every rectangle with both sides at least five. If the smaller side is at least \(12q\log(2q)\), the unique maximizing difference record is constant, equal to one exactly for even \(q\) and side lengths of the same parity. Theorem 3 combines that result with the square theorem to bound the number of changes above and below.
2. [Unrestricted squares and strips](maxima.md). Proof of the large-alphabet cutoff, asymptotic largest and second-largest fibers, and the fixed-height expansion. This chapter uses equality coordinates. On an odd square every bit must be flipped to obtain the difference record.
3. [Three rows, all widths](width.md). Every class size, every maximizing record and the change at width four.
4. [Sharp recovery criterion](moves.md). An exact description of the possible minimal differences, the minimum distance under partial readings, and an optimal family of three-label sensing designs.
5. [Prior work and scope](PRIOR.md). The proofs are self-contained. Publication priority is unestablished.

## Verification

Run the supplied checks in this directory.

~~~sh
bash replay.sh
python3 -B fibers.py 24 24 11
python3 -B fibers.py 24 24 11 --weights 0 24
~~~

The evaluator takes height, width and alphabet size. It gives the maximum and all maximizing weight pairs, or the count for one prescribed record with the selected weights. Use --equality to change conventions. Every record of the same weights has the same count by permutation symmetry.

[Width.lean](Width.lean) checks the singleton recurrence and integer optimization. [Three.lean](Three.lean) checks the quantitative gap between the competitor bounds and the lower bound in Theorem 1, including the division by six in inequality form. Both use Lean 4.36.0 and Std alone. [Width report](width-check.txt) · [Three report](three-check.txt). The combinatorial reductions, general switching, Fourier asymptotics and cycle classification have written proofs. They have not been formalized in Lean.

[checks.py](checks.py) uses Python 3.9 or newer with no external libraries. It checks the following claims against [results.json](results.json).

- 11,488 individual records compared against direct label enumeration, including inconsistent records.
- An independent recurrence for unrestricted tables compared at all 4,225 weights on rectangles through ten by ten.
- Every rectangle from five through thirty on each side checked against the three-label theorem, plus height four through width sixty.
- All label budgets on nine squares of sides 5, 6, 9, 12, 15, 16, 21, 24 and 32. Through 24 a second method chooses the unmatched sets, then recursively exposes one active rectangle. It checks the full histogram at every pair of weights and every minimum label count. The calculation at 32 checks the unrestricted totals independently.
- The inclusion-minimal differences for six grid and label settings, plus the 45 unread positions in a fifteen-by-fifteen design.

The results file encodes each square row as the alphabet size, exact maximum in decimal text and list of maximizing weight pairs. Direct censuses use the order height, width, alphabet size, tables, attainable records, maximum. Cycle censuses instead end with tables, nonzero differences and counts of minimal supports by length.

The offline reader uses pre-rendered MathML and contains its own data. Its controls read the stored exact counts. To rebuild it run build.cjs with Node.js, KaTeX 0.16.22 and marked 15.0.12 available to Node. These packages are unnecessary for the checks or for reading the paper.

The separate [threshold test](thresholds.py) checks all record weights at twelve dimension and alphabet combinations spanning both parities near the sufficient bound, up to 180 by 180. Run it with Python. Running node test-reader.cjs exercises all 131 settings using a DOM stub. The HTML was parsed and the local links were checked. There was no visual browser test.
