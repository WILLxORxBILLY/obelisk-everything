# How deep is the newest bit?

[Interactive read and undo](access.html) · [Polynomial proof](Access.lean) · [Degree budget](Budget.lean) · [Adaptive readers](Decision.lean) · [Replay](access-replay.log) · [Exact cases](access-check.log)

## The Finite Question Theorem

Fix a finite set of input ports, a ternary exchange table and a maximum nesting depth $d$. Start with $k$ port names including the record and references. The number of formal words is bounded by $M_0=k$, $M_{i+1}=k+M_i^3$. Arbitrarily many parallel copies and adaptive choices among those words still have just $M_d^2$ possible ordered equalities. Their joint truth table has finite range.

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** For full history as target, a repeated table on distinct histories precludes recovery. A fibre containing $m$ distinct targets needs at least $m$ extra answers and a within-fibre index attains this for a finite family. With unbounded histories at least one fibre is infinite. No finite repair suffices. This is a statement about answers available to a decoder. Handing over an exact port and allowing an arbitrary numerical decoder changes the observation. A single bit cached separately can also be trivial to read.

## The Hidden Digit Theorem

Use the [fresh recorder](Fresh.md) at a ready boundary. The only varying port is $Y=4y$ where the base-four digits of $y$ are a leading 1 followed by the recorded bits. Every other starting value is fixed. Questions compare exchange words by equality. All cumulative word depth since the ready state counts. Clocks, order tests, modular arithmetic, retained bit-dependent scratch space and access to earlier ticks are outside this reading.

Every fixed finite family of questions has **one common answer vector outside a finite set of record values**. In particular, for all sufficiently large $n$, every $n$-bit history has the same vector. This is specific to the rational harmonic model with one variable, stronger than counting finite answers.

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** Append zero or one after the same sufficiently long string of zeros. The readings agree and the newest bit differs. One supplementary binary answer is necessary and sufficient for this target. Supplying it at bounded depth is precisely what fails. For the full $n$-bit target beyond the cutoff the entire fibre requires $2^n$ labels. Lean proves the finite exception property, collision on this paired family and abstract bit repair. The cutoff follows because the smallest code grows as $4^{n+1}$.

## The Exceptional Set Theorem

Represent each projective port by a nonzero homogeneous pair. Equalities test a zero determinant. For distinct anchors use the [homogeneous formula](Precision.md), which is trilinear. For equal anchors return the target unchanged. Distinct anchors give an invertible projective map, so on valid inputs the output pair is never simultaneously zero.

Replace $Y$ by a polynomial variable. Choose the diagonal branch when the determinant is identically zero. For every other branch the exceptional evaluations are roots of a nonzero polynomial. This accounts for equal anchors, including accidental equalities on special inputs. An infinite port needs no separate division case.

At depth $d$ the generic coordinate degrees are at most $3^d$. The number of exceptional input values for a term is at most $d3^d$ by collecting three child sets and at most $2\cdot3^{d-1}$ additional roots. Comparing two terms gives the per-question bound

$$E_d=(2d+2)3^d.$$

At each adaptive decision follow the branch taken outside that node's exceptional set. Only exceptional inputs at nodes on this single path can give a different output. Hence a tree of $q$ comparisons has at most $qE_d$ exceptions to a common answer. Padding shorter branches is harmless. Lean proves this tree bound and the smaller-class bound in Decision.lean.

The newest bit divides all $n$-bit strings equally for $n\ge1$. Therefore

$$\boxed{q(2d+2)3^d\ \ge\ 2^{n-1}.}$$

For 32 bits at depth four this requires at least 2,651,215 comparisons in the worst case. The bound does not guarantee such a reader exists. Unlimited repetition of a fixed finite vocabulary cannot defeat the preceding theorem.

## The Output Depth Theorem

With **one final equality between exchange words**, the minimum depth for the newest bit is $\Theta(n)$ in the nonuniform circuit model. The bound above with $q=1$ proves the lower bound. For the upper bound build each candidate ending in one from the fixed frame, test for a match and combine flags by a balanced tree. The flags use the [exchange word](Fresh.md) $J_{a,b}$ that acts as identity if equal and negation otherwise. Encode true by $+1$ and false by $-1$. A leaf is $J_{Y,c}(1)$. For two flags $a,b$, the OR word is $J_{R_a R_0(b),-3}(-1)$ because $2a+b=-3$ exactly when both are false. Compare the final flag with 1. Each layer costs bounded depth. The exponential width of this construction is explicit. The same lower bound order holds for any polynomial number of comparisons.

With **free decoding of the entire depth table**, the minimum depth is $\Theta(\log n)$ for a fixed frame, even for full recovery. Indeed $\log M_d=O(3^d)$ by the word count, and the lower bound applies with $q=M_d^2$. For the upper bound build every candidate as a separate term in parallel and read which one matches. A balanced construction builds a length-$m$ base-four constant of digits 0 and 1 in depth at most $1+4\lceil\log_2 m\rceil$ from $\infty,0,1$:

* Split off $k=\lfloor m/2\rfloor$ low digits. Recursively build both halves. For $2^k$ start at 1 or 2 and square by $S_{-r,r}(1)=r^2$, doubling with $R_r(0)$ for an odd exponent. This costs at most $1+3\lceil\log_2 k\rceil$ for $k\ge1$.
* Multiply the high half by $4^k$ using $S_{-2^k,2^k}S_{-1,1}$. Add the low half via $R_{S_{a,b}\infty}(0)$ for unequal summands, or $R_a(0)$ for equal ones. The choice concerns known constants. Counting the negation and pair of exchanges in parallel with the halves yields the stated bound. Use $m=n+2$ for $Y$.

These asymptotic arguments are written deductions. Lean verifies the polynomial and tree bounds and elementary flag identities. The wide families allow separate circuits for each length. They are not claims of optimal running time on four registers.

## The Reversible Read Theorem

Prepare a marker at $+1$. For each candidate ending in one, apply $R_0J_{Y,c}$ to it. Exactly one marker flip occurs for an input ending in one and none for zero, counting the net action of each candidate test. Read its equality to the original frame value 1. Reverse the gates to restore the marker. The data and frame never need to change. This version has a growing schedule. It establishes possibility of exact restoration, without asserting a constant-size self-scheduling decoder.

A newly written, internally distinguishable answer changes at least one relation across the alternatives. If another subsystem keeps the answer, it belongs in the final state. Complete uncomputation leaves no new independent copy in restored slots. Duration, a retained output and an external observer are different readings. No geometric norm, energy charge, loop transport or field equation follows from the number of questions. Logical depth and physical deformation are different quantities.

## Checks

Run bash access.sh, bash budget.sh, bash decision.sh in order and python3 -B access_check.py. The three Lean scripts use the existing local Fresh dependencies. The [exact checker](access_check.py) gives each distinct port the next identifier in construction order. It enumerates every pair of distinct anchors and every target from the previous layer. Reversing the anchors, diagonal anchors and substituting equivalent words cannot add tests. The seed order is $\infty,0,1,Y$. Through depth two all 64 six-bit inputs have identical signatures. Depth two separates the two one-bit inputs. These checks depend on the seed set. Both balanced and reversible readers pass through six bits. Candidate construction passes through eight.

## The Scaled Marker Theorem

On the same fixed affine chart the marker circuit sends any positive rational $e$ to $e$ or $-e$. The final read displacement is zero or $2e$, and exact comparison to a held copy of $e$ distinguishes the two outcomes. The copy can be a reconstructed word. From 1, repeat the exchange midpoint with zero to obtain $e=2^{-k}$. This takes growing depth in that implementation. With a supplied small reference the marker can instead start at that scale. There is no uniform positive endpoint displacement from exact discrimination alone. Neither the cost of generating the reference nor maximum intermediate displacement is bounded by that endpoint argument. See [precision](Precision.md).
