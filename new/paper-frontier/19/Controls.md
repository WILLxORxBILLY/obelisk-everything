# What the calculations certify

## Testing a moving basis

The [rank audit](flux.py) executes the comparison word on an entire register basis. Rows are binary integers. It starts with distinct physical tags, records the boundary exits and entries, and reconstructs pivot labels by elimination from scratch at each step. In particular a wire and its pivot can part company. Replacing one with the other would bypass a key risk in this proof.

The [adversarial run](attack.py) checks all 157 starts at dimension 12, then 45 seeded trials per dimension at 16, 20, 24 and 28 with random cuts and batch sizes. The larger examples use random rotations, reversal and insertions of arbitrary words followed by their inverses, with residuals rechecked. These tests stress a proof that allows arbitrary execution order. They are a sample of words, without any assertion that all possible schedule types occurred.

[Results](attack.txt) cover 337 schedules with 34,588 strictly exterior swaps. Dimension 16 at start 31, boundary 1, batch 2 gives 112 exterior exchanges. There are 58 increases, 41 decreases and 13 neutral events. Four input, eight interior and nineteen output charges are counted. Four ordinary late gains are dropped by the quotient rule. This illustrates why an ordinary rise in rank need not be a safe separate payment. The small cut floor itself can be negative.

## Pricing large dimensions without simulating the word

For suffix size $m$ let $A$ be any lower bound on exterior cost. Write the right side of (2) with $q=\lceil n/b\rceil$ as $G$ and the coefficient of $k$ as $\alpha$. Then
$$
 S+k\ \ge\ A+\left\lceil(G-A)/\alpha\right\rceil .
$$
Indeed $\alpha(S+k)\ge G+(\alpha-1)S$. This avoids assuming the exterior achieves its own lower bound with equality. The [integer recurrence](scale.py) also uses the earlier floors $2S\ge3(m-2)^2$ and $k\ge2m-1$ from [the residence proof](../18/Transport.md). Iterate from the far end toward the port. The maximum over any list of valid batch sizes is valid. The tabulation uses five even choices per cut and no floating-point arithmetic.

Selected rows from [the full table](scale.json) follow. The upper column is the cost of this path's word only.

| Dimension | Earlier floor | Combined floor | Controller |
|---:|---:|---:|---:|
| 1,024 | 1,545,338 | 1,549,410 | 2,084,877 |
| 16,384 | 402,210,938 | 450,872,528 | 536,674,317 |
| 65,536 | 6,440,681,594 | 7,586,784,463 | 8,589,148,173 |
| 1,048,576 | 1,649,239,130,234 | 2,068,923,422,139 | 2,199,010,672,653 |

## Rotations as a separating service

Here the eleven guards, the trace word and the six formal slots are exactly [the earlier fixture](../18/Controller.md). The service asks which of those guards was installed, assuming a fresh sign convention and the same starting grade for each read. The words are grade loops, so one can equivalently use the sign increment of each loop. A rotation preserves the mask residual. It need not preserve the sign function.

[The search](rotate.py) takes all 157 starts, checks their full residuals and computes the sign columns. It finds 49 different panel columns of binary rank eleven. The first separating four-tuple in discovery order starts at offsets $1,31,46,51$, moving that many initial calls to the end. With the earliest chosen start as least significant bit, the eleven codes in guard order are
$$
 0,\ 2,\ 5,\ 1,\ 10,\ 12,\ 14,\ 4,\ 11,\ 8,\ 6 .
$$
Four is the sharp number even allowing adaptive binary tests, since a depth-three decision tree has at most eight leaves. This is a count of readings. It does not minimize total calls across all experiments.

The same rotation family has rank **52 of 55** on the whole live space. To verify this, use a basis of the ten-dimensional hyperplane $r^\perp$ and its pair sums. These 55 evaluations recover the ten linear and 45 mixed coefficients of every zero-constant binary quadratic by polarization. Exact elimination gives rank 52. Thus full panel rank coexists with a three-dimensional deficit on all live inputs. This is separate from the [fixed-space sign-extension problem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d08d64cecb645fc2cb76f15dfa2a2c2aa83eaee8/new/correspondences/17/README.md#L1-L9) which asks whether a signed motion admits common actor signs.

## Evidence boundary

[Lean](Law.lean) proves the scalar resident count, the combination of disjoint payments, an integer step and iteration under supplied cut certificates. It directly evaluates the four rotated words on the eleven guards, checking every return and all eleven distinct codes by kernel reduction. The flag geometry, the identification of the required residual, asymptotic summation and inherited universal ceiling are written mathematics. They are outside this Lean proof.

[Native OBL](Spin.obl) enacts 44 signed products, checks four entire readings with force, recovers each singleton by derive and refutes recovery of each omitted reading from the other three. [The emitter](emit.py) specializes the hit paths and [the host search](rotate.py) chooses the starts. Each of 19 judgments was reversed separately as a negative control. The [restricted generated certificate](Spin.cert.lean) uses the inherited comparison stand-in and removes the unused unavailable StandardComplexity import. The build checks 20 imported modules and 76 certificate statements. [Native data](native.json), [Lean axioms](law.log) and [certificate axioms](cert.log) are supplied.

The algebra does not bestow a source-bound sign comparison, authorization of a read, an occurrence schedule or a protected reference. An experiment which reports only an unsigned return cannot access this decoder. There is no physical or priority claim.
