# 37.4 · Passing fourth powers and failing fifth powers

## What is forced

**Theorem 4.** Neither archived rectangular table at 26 by 20 or 28 by 24 has a degree-ten positive extension. One common five-network square suffices. Conversely a new square table at 32 by 8 simultaneously passes the full degree-eight test, all disconnected invariant products through five copies with zero exchange variance, every fifth-copy linear equation and a specified 459-row Gram test. This is a strict separation of tests. No full fifth-order feasibility claim follows.

## What is supplied

Use the homogeneous equations and normalization of §37.2. For $n$ copies an invariant contraction has two real perfect matchings on $2n$ ends, and two directed permutations from unbarred to barred ends. The [three baseline tables](inputs/baseline) are pinned from Report 36. Lower-order readings are padded by norm pairs. The square uses onto and both flat marginals as well. Complex conjugation and a **single** input exchange are averaged throughout.

## Minimum repair and proof

### Products first

Let $u$ be the nine real scalar contractions of §37.1 before averaging, $P$ the transposition of their three-by-three list and $a=(u+Pu)/2$. The entries are real because every two-copy matching is unchanged by adjoint. Disjoint copies of one tensor give
$$
 D-aa^t=hh^t,\qquad h=(u-Pu)/2 .
$$
This requires rank at most one, with $Ph=-h$. Conversely those two properties and positivity of the difference suffice for a formal pair of exchanged lists by taking $u=a+h$. They do not realize $u$ physically. The centered ranks in [the exact comparison](data/split.json) are 6, 6 and 4 at the two rectangles and the old square respectively. None is the table of one encoder under this averaging.

For the [new table](certificates/32-8.json) the centered rank is zero. All 81 identities hold by integer multiplication. The remaining two-copy readings with $E$ and $Q$ both straight are fixed by isometry, so no other disconnected tests of this order are missing. [audit.py](audit.py) verifies 6,773 equations and all 3,096 full positive matrices, including every singular direction, using the criterion of [§36.2](../report-36/02-register.md). This refutes the proposed shortcut of forcing a contradiction by imposing all these disjoint products on the square relaxation.

### The ten-end register

Straighten $Q$. On the $E$ permutation quotient by simultaneous conjugation and inversion. There are seven cycle types. On each retain the stabilizer action on both input matchings, including simultaneous adjoint where applicable and exchange of the input colors. [five.py](five.py) performs exactly this orbit calculation. It uses seven grids of $945^2$ entries instead of storing $945^2 120^2=12,859,560,000$ entries. There are 235,273 addresses.

Mark each message link as in §37.2, multiplying by the remaining four-copy matching. For the square also mark every common $A,B$ edge joining a ket and bra and close the output links, paying $1/8$ or $1/32$ per changed link. There is no assumption that such an edge is straight in the message numbering. Every marked pairing is represented since carrying a diagram to its representative carries its mark with it. This is a calculation of linear equations only.

| Linear register | Generated rows including duplicates | Rank | Dimension | Trace to fourth order |
|---|---:|---:|---:|---:|
| Square | 1,253,936 | 225,617 | 9,656 | 300 |
| Unrestricted | 1,176,365 | 218,061 | 17,212 | 502 |

[reduce.cpp](reduce.cpp) proves rank lower bounds by sparse elimination over a prime field. Two modular runs provide candidate kernel columns. [kernel.py](kernel.py) multiplies every equation by the reconstructed integer kernel and finds independent singleton rows for every column. This gives matching upper bounds over the rationals. The largest absolute kernel coefficient is 4,123,168,604,160, each row of the equations has absolute sum at most 1,280, and the integer products fit signed 64 bits. On the traced addresses the same independent-row check gives the last column. Thus adding just the linear equations cannot remove any order-four table.

All disconnected diagrams have a norm component or split into two and three copies. [product.py](product.py) adjoins the product values to the new square table. Fix one three-copy representative and run through **all** two-copy orientations relative to it. This is sufficient because fixing the former can require exchanging or conjugating the latter. Duplicates must agree. The 5,308 prescribed entries include 1,514 beyond the traced register. Exact elimination fixes 322 parameters in all, leaving 9,334. The program explicitly constructs a rational extension by setting remaining free variables to zero and verifies the prescribed values again. Its unspecified positive matrices have not been certified.

### A square that sees through both rectangles

A row network has three ordinary and two conjugate vertices. On each of $A,B,E,Q$, leave one endpoint open, pairing the remaining four. On $E,Q$ every internal edge must join opposite kinds. Order the options by the increasing four-subset and then recursive pairing of the least unused vertex with each remaining one in order. There are $15,15,6,6$ options. For a Gram entry glue the four open ends to those of the conjugated second network. The result is a ten-end reading. Positivity is mandatory for any positive extension, since the Gram quadratic form is a sum over open indices of absolute squares. It remains mandatory after averaging exchange and conjugation.

The five rows below use zero-based options. Simultaneous reversal of all weights leaves the test unchanged.

| $A$ | $B$ | $E$ | $Q$ | Weight |
|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 5 | 5 |
| 0 | 3 | 2 | 3 | 3 |
| 0 | 4 | 2 | 3 | 4 |
| 0 | 6 | 3 | 2 | 3 |
| 7 | 1 | 4 | 5 | 4 |

[front.py](front.py) checks that all 25 readings have **zero coefficients** on the 16,710 free extension columns. Evaluate the remaining 502 columns at the pinned fourth-order values. Clearing positive denominators gives the following [exact results](data/fifth.json).

| Table | Scale multiplying raw archived entries | Quadratic form |
|---|---:|---:|
| 26 by 20 | 131,072 | −15,264,807,257,965,568 |
| 28 by 24 | 65,536 | −12,966,902,391,028,736 |

Every individual diagonal is positive. Thus using individual network norms alone misses the sign of their sum.

The stronger control [anchor.py](anchor.py) enumerates all $8,100$ networks, reduced by permutations of equal vertex kinds to 684. Take the 459 whose diagonals use only the traced register under the unrestricted equations. **All** their cross entries also do so, checked by sparse multiplication. The five selected rows occur in this family. Under the square equations all these entries are fixed as well. Both old and new square matrices are positive, of ranks 44 and 40. The rank check uses an exact positive principal block and the full rational rank, so no assumption on null directions is made.

## Next irreducible reduction

The fifth-order obstruction is to extending two particular functionals. Other fourth-order tables can have other fifth-order signs. For the new square the 9,334 undetermined parameters must support all simultaneous Gram comparisons before even claiming a degree-ten positive functional. Nor would a positive functional at any one order be an operational sender.
