# A working four-sweep controller

## The word

On the [path family](Transport.md), $L\ge4$ divisible by four, there is an explicit trace-one word of length
$$
 2L^2+20L+45=2d^2-12d+13 .
$$
It uses $4\binom{L+1}2-1$ path swaps. Its three complete pieces attain the leading coefficient in [the pass theorem](Passes.md). The general [two-route algorithm](Ceiling.md) produced this controller. Here are direct instructions to reproduce it without solving any optimization problem.

Set $x=3,y=12$ as actor masks. Both are singular for $Q$ and are orthogonal. Let $A,B$ be lists built by appending $L-1$ rows numbered $j=0,\ldots,L-2$. At each row take the indicated head digits, one call per digit, then append actors $8,9,\ldots,L+6-j$ in increasing order.

| Row | A | B |
|---|---|---|
| First | 37 | 7 |
| Second | 137 | 213127 |
| Later even | 4137 | 4213127 |
| Later odd | 2137 | 5213127 |

For a list $P$ let $P^{-1}$ reverse it. In chronological order use
$$
 A\,U\,A^{-1}\quad B\,V\,B^{-1}\quad Z .
$$
The three constant lists are

~~~text
U  0213521462137312641253120
V  352146213731264125301352146213731264125310
Z  01401231413210421312
~~~

[Compiler](compiler.py) · [Unrolled lists](sweeps.py) · [Checked lengths](prices.txt). The two conjugated lengths are $L^2+7L+11$ and $L^2+13L+14$. The correction costs 20. On the path, the forward lists each perform the rows of a reversal sweep except for the last single swap. The middle $U$ supplies one occurrence of that swap and $V$ supplies two. Thus the first conjugate contains a full pass and the second contains two. Group the correction into the last piece.

## Verifying every length

Conjugation transports a direction $v$ at call $i$ by $v\gets v+e_i(\Gamma v)_i$. Run $A$ on $r+x$ and $B$ on $r+y$. Each starts on sites $8,\ldots,L+6$ with alternating coefficients $1,0,1,\ldots,1$. On each row the head prepares site 7 opposite to the coefficient at 9. Every call along the increasing segment then toggles its coefficient, since the two neighbors differ. This erases the last site and complements the remaining alternating segment. For the last singleton the right neighbor is zero and the prepared bit is one.

The low eight coefficients as binary integers are as follows. The cycle begins **after** the first row.

| Route | Initial | After first | Repeated four states, starting after row two |
|---|---:|---:|---|
| A | 111 | 231 | 109, 247, 121, 227 |
| B | 96 | 224 | 110, 240, 94, 192 |

In this table actor 7 reads the old bit 8, which alternates starting at one. Both four-state cycles return to their starting phase. Route B also fixes $x$ after each row. At the end the transported vectors are 247 and 240. Direct row multiplication gives $X_U=247\cdot247^t$, $X_V=K(x,240)$ and $X_Z=K(x,y)$, interpreting integers as bit columns. [Finite controller checks](states.py) verify all these transitions including the repeating junction and terminal tensor products. Thus the product gives exactly $rr^t$ by the two-route identity in [the ceiling proof](Ceiling.md). This is an all-length construction.

## Receipt failure with one deleted call

At $L=4$, dimension twelve, the word takes 157 calls. This is a witness price. The exact maximum at twelve remains undetermined. The [direct replay](panel.py) checks every one of 2,048 guard columns and finds 256 negative signs among the 1,023 live guards. Eleven probes with masks
$$
 16,3,31,113,157,53,85,405,789,1045,1557
$$
give the trace by their Gram sum. They produce sign bits 00011000100. Dropping the final call leaves **all eleven** of these signs unchanged but eight final masks equal 4. In fact it leaves every live sign unchanged. The deleted call has only one possible effect on a returning word, namely to remove the final lone copy of actor 2 if it hit. This has zero reordering sign. A sign receipt can identify a trace under the loop promise and still fail to authenticate that very promise.

[Lean](Law.lean) checks the length, eleven unit residual columns, the Gram sum, both probe sign lists, and the eight failures, in addition to the conditional accounting theorem. The [native program](Witness.obl) executes two sets of eleven signed products on six formal slots and compares the readings with force and derive. The host [emitter](emit.py) specializes the hit paths. The unchanged panel is an intentionally passing sign comparison on a failed grade return. The [certificate](Witness.cert.lean) uses the pinned stand-in and removes the inherited unused unavailable StandardComplexity import. The experiment supplies no physical reference, acquisition, clock, or permission.
