# The finite width boundary on actual formula sizes

[Vector figure](width.svg) · [Chromium render](width.png) · [Size and budget data](width.csv) · [Width cells](cells.csv) · [Proof with both tests](../../WIDTH.md)

![Certified budgets and width at zero paid cost](width.svg)

## Reading the figure

A green circle in A marks the largest budget accepted by the omission test at width four. A dark diamond marks the corresponding value for the group test at width $n-2$. Each point certifies that **some fixed chart** defeats all shared programs within that budget and width. A record can depend on the program. Every word must occur at the same record for that program. Different points can use different charts.

At zero paid cost in B, green means that at least one of these tests succeeds. Grey means neither succeeds. These tests are sufficient. A higher budget or a grey cell is inconclusive. Orange has a different proof. A free projection of $n-1$ signs leaves exactly two rows per record, too few for four distinct prefixes, for every chart. Any extra output positions may use constants. This is [Edge.lean](../../Edge.lean).

## What counts as a bit

The ordered formulas are those of [Signs.lean](../../Signs.lean). Fix $k=2$ and allow one extra unused suffix variable. Each address $x$ has $n$ unit clauses fixing its signs, then $2N$ clauses forcing the two prefix bits using the fixed chart with $N=2^n$ addresses. Each of those clauses has $n+1$ literals. There are two satisfying completions for each address. The chart can use any labels. All its clauses count towards the input.

For this atlas the binary format starts with Elias gamma of the variable count $V=n+3$, prefix length $k$, and clause count plus one $C+1$, with $C=n+2N$. Each clause stores gamma of its length plus one followed by each zero-based variable index in $d=\lceil\log_2 V\rceil$ bits, then a sign bit per index, with one meaning positive. There is no byte padding. With $g(t)=2\lfloor\log_2 t\rfloor+1$, the exact literal count $L$ and total size $H$ in bits are

$$
L=n+2N(n+1),\qquad H=g(V)+g(2)+g(C+1)+ng(2)+2N g(n+2)+L(d+1).
$$

Only the $n$ unit signs vary within a family. The header, indices and chart bits are fixed, so the unrestricted affine bank on this input has no extra varying coordinates. For a different encoding one must check this property anew. The bit count describes the chosen atlas format and is independent of the archived implementation's parser.

| $n$ | $w$ | $s$ | Clauses | Literals | Encoded bits | Check |
|---:|---:|---:|---:|---:|---:|---|
| 12 | 4 | 28 | 8,204 | 106,508 | 589,957 | [Lean twelve](../../Signs.lean) |
| 18 | 16 | 25 | 524,306 | 9,961,490 | 64,487,637 | [Lean eighteen](../../Wide.lean) |
| 20 | 18 | 69 | 2,097,172 | 44,040,212 | 283,115,755 | [Exact integers](../../native/width/width.py) |

A paid change introduces a single product of affine forms. All earlier products may be reused. The record test allows arbitrary free decoding. A decoder cannot distinguish two inputs producing the same record. In the full input model a uniform question can scan this explicit chart in polynomial time in $H$. The [cap question](../../CAP.md) quantifies over finite panels of polynomial-time questions on **all** promised inputs of a given prefix length, with no fixed paid budget. The plots provide no evidence of a complexity separation.

## Exact data and checks

[width.py](width.py) uses integers for both theorem criteria, with logarithms only for plotting. Write $B=s(2n+s+1)+w(n+s+1)$. The first test is $2^{B+2\cdot2^w}3^N<4^N$. The second test is $2^B\cdot232^G<256^G$ with $G=\lfloor(N-3\cdot 2^w)/4\rfloor$ when nonnegative.

In [width.csv](width.csv) the fields `budget4` and `budget_wide` store the thresholds for the first and second test respectively. Empty fields denote failure of that test even at zero cost. The generator checks each entry by direct independent integer comparison at the listed budget and its successor, or at zero for a missing entry. In [cells.csv](cells.csv), `projection` takes priority at $w\ge n-1$. At smaller widths `test1` denotes a first-test success, `test2` a second-test success after a first-test miss, and `neither` a miss by both.

Run these checks from this directory. Both commands exited 0 on Python 3.12.14. The first uses only the standard library, verifying 17 sizes, 34 thresholds and all 340 grid entries against the saved files. The optional [render check](render.py) used Playwright 1.62.0 with Chromium 156.0.8078.79, Liberation Sans, Serif and Mono. It matched the PNG byte for byte and found no clipping or overlapping text among 66 labels. Rendering can vary across browser and font versions. Append `--write` to regenerate the respective outputs.

```sh
python3 -IB width.py
python3 -IB render.py
```
