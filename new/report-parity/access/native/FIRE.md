# Two positive shapes for five expressions

Take five roles whose positive comparisons connect them, and whose combined row is silent at every old seed. The ambient finite connected start must have the [extra dimension](../../before/ENVELOPE.md). Repeated profiles are allowed. Write $[x,y]$ only when the pair is positive. A shape succeeds if every bracket in it can be made.

Assign the five roles to $a,b,c,d,e$ in all possible orders. Consider these two shapes.

$$
\begin{aligned}
0 \quad & [a,[b,[c,d]]]\\
1 \quad & [a,[b,[c,[d,[[b,e],[d,e]]]]]]
\end{aligned}
$$

**For some ordering, the shape for the correct bit succeeds. For every ordering, the other shape fails.** Either answer has positive evidence. There is no requirement to wait for a particular failure. The zero shape uses only four roles. The fifth is constrained by the global relation promise. These are expressions with repeated inputs. They do not choose the roles, recognize the promise or enforce an order of execution.

In the complete five-name example, take A, AB, BC, CD, D in that order. The first shape makes BD, then AD, then D. Its total input mask is empty. On A, B, C, D, E the total input mask is full. The second shape succeeds in every order.

| Positive pairs in the table | Labelled tables | Orders making 0 | Orders making 1 |
|---:|---:|---:|---:|
| 5 | 12 | 40 | 0 |
| 6 | 15 | 0 | 8 |
| 7 | 10 | 48 | 0 |
| 10 | 1 | 0 | 120 |

Each count of orders is per table, among the 120 permutations of positions. [The five-role calculation](FIVE.md) gives the reduction to 38 tables and the charge formula. [fire.py](fire.py) enumerates the ten possible edges, keeps the 38 connected even-degree tables and matches a representative of every one in the complete five-name geometry. It tests both shapes on all permutations and checks each against the representative of the permuted table. The test transfers because it uses only internal comparisons. No minimality is claimed.

[Fire.obl](Fire.obl) uses only old `produce` calls below the root and one comparison at the root. A failed inner product gives the zero mask, which cannot pass a parent gate. Thus a positive root is precisely success of the whole tree. In all representatives slot zero has value A, so the common final reader is just that original slot. [FireRows.lean](FireRows.lean) checks both shapes, both final comparisons, silence of each total and soundness of the two outputs. Exhaustiveness over permutations is the independent Python check.

[Replay log](fire.log) · [4 judgments, 4 negative controls, 19 dependency reports](../logs/native.txt) · [export caveat](../INDEX.md#native-replay). Use `python3 -IB fire.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u fire.log -` with Lean 4.36.0 on PATH.
