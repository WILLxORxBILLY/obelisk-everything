# Two ways to evaluate a path

[Four.obl](Four.obl) compares the two bracketings of the path $0\to3\to1\to4$. Start with the signed words of [Volume](VOLUME.md), where $e_{ji}=-e_{ij}$ and $e_{ij}e_{jk}=e_{ik}$ on distinct vertices. Input signs multiply. Fix blocks $A=\{0,1,2\}$ and $B=\{3,4,5\}$.

We supply two bits $a,b$. When both input edges cross the blocks, the two endpoints away from the shared vertex lie in the same block. Negate the answer if that block's bit is 1, using $a$ for $A$ and $b$ for $B$. In all other cases keep the product. Call the resulting operation $*$. The program implements a negation by interchanging two anticommuting inputs.

For $x=e_{03}, y=e_{31}, z=e_{14}$ the inner product $x*y$ ends in block $A$ and $y*z$ ends in block $B$. Each outer product involves an internal edge, so neither outer step changes the sign. Thus $L=(x*y)*z=(-1)^a e_{04}$ and $R=x*(y*z)=(-1)^b e_{04}$.

| $ab$ | $L$ | $R$ | $LR^{-1}$ |
|---|---|---|---|
| 00 | $e_{04}$ | $e_{04}$ | $+I$ |
| 01 | $e_{04}$ | $-e_{04}$ | $-I$ |
| 10 | $-e_{04}$ | $e_{04}$ | $-I$ |
| 11 | $-e_{04}$ | $-e_{04}$ | $+I$ |

The program forms each quotient with the existing word inverse. The sign column is checked against the XOR of the switches. The [Lean certificate](Four.cert.lean) checks the masks and phases, including that each quotient is scalar. Comparing each answer separately with $e_{04}$ detects the common flip in 11. The switches are supplied choices, and the calculation uses no change to the language.

## The two-wire comparison

Keep the sign and drop the last wire of each Volume word to get $f_{ij}$. The five generators become JX, JZ, XI, ZI, JJ. The removed wire is $J$ on cross edges and $I$ on internal edges. Its only negative contribution to a product is $JJ=-I$. Dropping it changes exactly the products of two cross edges, which realizes 11. On this path both ordinary two-wire bracketings equal $-f_{04}$.

The sign convention matters. Reversal of a directed edge gives $f_{31}=-f_{13}$. The cross word $f_{13}$ squares to $+I$, so its inverse equals itself. Using the inverse for that reversal would change both answers.

## Verification

Run with Lean 4.36 on PATH and the same kernel directory and executable as [Volume](VOLUME.md).

~~~sh
python3 -IB replay_four.py "$KERNEL" "$BINARY"
~~~

The [replay](replay_four.py) checks the [receipt](Four.json) and all 12 individual judgment reversals. The raw exporter exits 2 on the unavailable StandardComplexity module. The runner removes its single unused import and checks the remaining certificate with Lean, producing [60 axiom reports](Four.lean.log).

The native test uses one alternating path. The extra Python calculation checks the two-wire projection on all 120 ordered incident pairs and evaluates both bracketings on all 360 ordered paths through four distinct vertices per table. For 00 and 11 every path agrees. For each mixed setting exactly 72 paths disagree, the 36 of type ABAB and the 36 of type BABA. See the [replay log](replay_four.log).
