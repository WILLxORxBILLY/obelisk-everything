# The same positive act, opposite local information

The historical evaluator gives produce(1,2)=3 on the cube. Keep that act, both parents, seven positive products, the same balanced tree shape, all 256 possible probes and the same observer contract. Give each side only its own seven ancestral readings. The two constructions differ in their deeper labels.

| Branch | Hidden tree | Shortcut tree |
|---|---|---|
| Through 1 | 1, 4, 17, 21, 5, 11, 14 | 1, 4, 8, 12, 5, 11, 14 |
| Through 2 | 2, 8, 18, 26, 10, 7, 13 | 2, 17, 32, 49, 19, 35, 48 |

[Hidden.obl](data/Hidden.obl) · [Leaky.obl](data/Leaky.obl) · [Construction and controls](fork.py) · [Ledger](data/fork.json)

The hidden tree was grown by selecting positive products from the learned movement table, retaining a candidate expansion only when every current side still had a separating probe. On replay native covers fails on **all 14 sides**. Take the XOR of the two native collision cases. The resulting differences at the top are 59 for the first side and 49 for the second. The evaluator checks that each difference is silent on that entire branch and positive on 3. The independent scan translates all 256 cases by these differences. In each branch, every possible local record is compatible with either output, with equal counts. This is stronger than a single collision.

In the other tree, 8 and 11 occur below 1, while 32 and 35 occur below 2. The native evaluator confirms both produce(8,11)=3 and produce(32,35)=3, and derives the target from either corresponding pair. No pair is taken across the two branches. Neither immediate parent works by itself in either tree.

A witness hidden from the first side cannot be the witness hidden from the second. Any difference silent to readings 1 and 2 is silent to 3. This is the distinction between a new locally available answer and a pair of cases that every ancestor failed to distinguish. Statements about branch observers are conditional on actually providing the stated within-branch access. With just one reading total, both trees hide the target.
