# One fixed joint test at all list lengths

[December 21 G00557](../PROVENANCE.md#what-the-transfer-actually-says) · [Promise](PROMISE.md) · [Cap theorem](CAP.md)

**New equivalence.** Take ordered lists of $m\ge1$ formulas. Each formula is promised to have one extendible first bit. Each may have many completions. Use a common number of suffix variables within a list, with no bound on that number or the formula lengths. The answer is the list of $m$ forced bits.

Fix a positive arity $r$ and one finite panel $P$ of polynomial-time Boolean questions on **whole ordered tuples** of $r$ such formulas. On a list of length $m$, record all $m^r$ results
$$
D_P(X)_f=P(X_{f(1)},\ldots,X_{f(r)}),\qquad f:[r]\to[m].
$$
Entries may repeat. The record retains the index of each result. Let $L_P(m)$ be the maximum number of distinct answer vectors possible on one such record. Lists giving the same record may have different suffix lengths.

The following are equivalent for the stated class of questions.

1. Every finite panel on the unique-prefix promise at every fixed positive width admits a full cube at one record.
2. For every fixed $r$ and $P$, $L_P(m)$ is unbounded as $m$ varies.
3. For every fixed $r$ and $P$, $L_P(r)>r$.

In fact **if a cube ever fails, one fixed panel of arity $c$ simultaneously attains $L_P(m)=\min(2^m,c)$ at every positive length**, where $c$ is the finite endpoint from the [cap theorem](CAP.md). The panel can jointly compare the entries, use their lengths, and read every part of their encodings. There is no demand that an original panel on a formula decompose into local tests. The reduction constructs a particular tuple panel from a hypothetical failure.

## From one formula to a list

Given a width-$m$ promised formula, move its variables into the suffix and use [Wrap](Wrap.lean) to expose each old prefix coordinate separately in $m$ new one-bit formulas. This lists precisely the old prefix. For fixed $m,r$, composing $D_P$ with this operation gives one finite panel on the original encoding. Hence every tuple panel satisfies $L_P(m)\ge h(m)$. In particular the first condition forces $L_P(m)=2^m$ even for tests that compare entries jointly.

## From a list to one formula

Conversely, conjoin the $r$ inputs of a tuple with disjoint variable names. The $r$ distinguished bits go first, and the other variables of entry $i$ occupy their own block. An assignment satisfies the result exactly when each component satisfies its own formula. This remains true when the same input appears twice. [Join.lean](Join.lean) proves both syntactic transports and the satisfaction equivalence.

Suppose a panel $Q$ on width $k$ excludes the full cube. Choose a minimizing panel at that width, so its worst size is $c<2^k$. Set $r=c$. On any ordered $c$-tuple, perform the disjoint conjunction, recode the answer by **every** fixed map $\{0,1\}^c\to\{0,1\}^k$ and record the minimizing panel on all resulting formulas. This defines $P$ independently of $m$. An attained $P$ record has at most $c$ distinct tuple answers. Otherwise one of the recodings would preserve $c+1$ distinct answers, contradicting minimal size.

If a record for $D_P$ admitted $c+1$ different answer vectors, we could separate them by at most $c$ positions. Split the vectors on any position where two differ and recurse on the two nonempty groups. The tree has $c+1$ leaves and $c$ internal nodes. Use all split positions and pad with repetitions if needed. The result is one indexed tuple on which the $c+1$ vectors are distinct, contradicting the preceding bound. The vectors consisting of zero and the $c$ unit vectors show the position bound is sharp. This concerns coordinate restriction alone.

Therefore $L_P(m)\le c$ at every $m$. The general lower bound gives equality with $\min(2^m,c)$. This proves the equivalences, since $2^r>r$.

## Scope and proof locations

[Separate.lean](Separate.lean) proves the sharp upper bound on separating positions. [Local.lean](Local.lean) proves `lower`, `concentrate`, `upper`, `simultaneous` and `lists_iff`. The latter checks the first two statements. The third follows by the displayed inequalities. All positive widths, arities and list lengths are indexed by their predecessor in Lean.

The class assumptions `ProjectClosed` and `PackClosed` assert that the specific finite compositions above are allowed. Like `Closed` and `Constant` in [Cap](Cap.lean), they are verified here by hand for ordinary explicit polynomial-time encodings. At fixed widths the rewrites use copies, index changes and fixed clause lists. Finite concatenation of panel answers preserves polynomial time. No procedure to find a minimizing panel, determine the promise, or extract the answer from the raw formula is assumed. The argument leaves open whether the equivalent lower bounds hold. They would require defeating **every** such test, not just fixed-cost, separate or affine tests.
