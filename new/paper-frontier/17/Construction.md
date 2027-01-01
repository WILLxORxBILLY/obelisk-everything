# A · The price of removing the chart

## Theorem 1

For the six mounted rank-eight panels on **all** ambient targets, the minimum common reversible controller has exactly **eight indices** plus sign. The input at a step consists only of the actual current and next grades and the signed state. Arbitrary signed permutations are allowed on each edge, with the inverse on reversal. The controller must reproduce the opposite signs of both orders as maps on all inputs. The lower bound already holds on the charge-zero component alone.

[Checkpoint 16](../16/Grades.md) gives four indices with the chart fixed on all targets, and four with the chart hidden on pair targets from the respective panels. Requiring both extensions at once costs exactly one more mutable bit. This is a comparison of state sizes. A chart register, if supplied in a different implementation, has its own cost.

## The arena

Use [the actual two-pass reconstruction](../14/Reference.md), [the signed prescription](../15/Closure.md) and [the residual geometry](../15/Completions.md). All grade sums below are XOR. The original comparison $B$ is alternating, with binary row masks
$$22,\ 41,\ 73,\ 134,\ 97,\ 146,\ 148,\ 104.$$
It is nonsingular. Let
$$C=(96,132,164,131,195),\qquad H=(55,86,239,105,231).$$
Each list sums to zero, has rank four and compares one internally off the diagonal. The two spans are orthogonal. These are the original core columns translated by 96 and the five charge-zero residuals in a useful order. Translation of a list leaves every two-letter actor unchanged. Append to $C$ the three pair sums of the first three entries of $H$ for early U8, or the four sums incident to a chosen entry of $H$ for a replacement. [The verifier](lower.py) checks these six descriptions against the inherited lists.

An actor $a$ is a sum of two distinct columns of the same list. A directed transition takes $t$ to $t+a$ when $B(t,a)=1$. Let $P$ be the union of the six sets of unordered disjoint actor pairs. Equivalently require the pair to appear together in a chart and compare zero. This leaves 1,195 pairs of 70 actors. Merely asking for orthogonality would add 110 uncommissioned pairs. For $ac$ in $P$ hitting $t$ the square is
$$t,\quad t+a,\quad t+a+c,\quad t+c,\quad t.$$
Require its return to be the central sign flip. The actors stay admissible in either order. The same transition has the same action wherever it occurs. In particular the relative sign propagates through any common suffix, even across panel changes. There is no scalar-return demand on unrelated loops.

The inherited refinement $Q(t)=|t|+\sum_{i<j}B_{ij}t_i t_j$ modulo two gives $Q(a)=1$, hence $Q(t+a)=Q(t)$ on hits. There are 135 nonzero vertices of charge zero with 2,520 edges and 11,950 distinct squares, and 120 of charge one with 1,960 edges and 7,170 squares. Each set is connected. Grade zero is isolated. Seven edges in the first component are in no square. The lower bound ignores those edges. The program covers them too.

## A common program with one grade correction

At each actor store $x_a,y_a$ of three bits each and an eight-bit mask $f_a$. The [70 entries](settings.json) use 980 bits before address circuitry. For $a$ equal to the XOR of the transition grades, set
$$p'=p+x_a,\qquad s'=s+y_a\cdot p+f_a\cdot t.$$
This is a fixed classical bit computation on three index bits and the separate sign. The dot denotes parity of bitwise intersection. Each last term is also $B(h_a,t)$ for the [listed anchor](upper.json) obtained by solving against the resident matrix. That identity concerns presented grades. It assumes neither a free anchor preparation nor contact with an authentic source.

The necessary and sufficient table tests in this class follow by substitution,
$$f_a\cdot a=x_a\cdot y_a,\qquad
x_a\cdot y_c+x_c\cdot y_a+f_a\cdot c+f_c\cdot a=1.$$
The first cancels exactly the sign incurred on reversing a step. In the second all dependencies on the incoming state and grade cancel between the two orders. Every pair has hitting targets since the two comparison rows are independent. Thus 70 inverse tests and 1,195 pair tests suffice. This works on any alternating binary grade system under the same independence and move hypotheses.

I found the witness by solving these Boolean equations with the tags on the eight nonzero columns of the first replacement set to zero and two disjoint moving triangles given the first shift and first character. The settings themselves are the certificate. No solver or search heuristic is needed to check existence. [Lean](Selector.lean) rechecks the instantiated equations and one-coordinate update identities. [Direct replay](upper.py) independently enumerates both orders, every start corner, every signed input and each chart, amounting to 2,150,400 comparisons. Suppressing the grade correction breaks 1,417,216.

For example grade 6, index 3 and positive sign reach grade 20 and index 0 by either route. Actors 32 then 50 give positive, while 50 then 32 give negative. The entire difference here comes from the grade correction.

## Scope

This is the signed comparison problem of [16](../16/Size.md). The map $p\mapsto p'$ is a permutation and the sign update commutes with flipping the incoming sign. Counting indices and counting signed states differ by a factor of two. There is no stochastic premise. The lower proof uses real matrices to encode finite operations. No physical state space or event issuer is inferred.
