# 10 · When recovery itself forces XOR

[Lean theorem](boundary/Triangle.lean) · [Exhaustive finite check](boundary/triangle.py) · [Journal](JOURNAL.md)

**A positive product obeys the XOR rule if either parent's answer, together with the product's answer, always determines the other parent's answer to the same probe. There is exactly one exception at the level of whole comparison tables. There may be only two complementary rows.** No rule common to different products, no assumption that the product is new, and no addition on the items is needed. This is a characterization. The hypothesis about recovery is substantive.

The [latest framework proof, step 184](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b5b5317/framework-20261223/CHAIN.md#L1189) and [OneRule.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b5b5317/framework-20261223/checks/OneRule.lean) take a uniform two-bit table and require one positive product to be fresh as seen by both makers. I asked the inverse question. Can we start from a requirement to recover the two readings and deduce even the existence of a uniform rule? The resulting hypotheses are different. Neither route treats a historical decision as a theorem.

## 1 · What we ask

Use only a set of items and an [F2 comparison](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) $D$ with a positive witness. For each positive pair $x,y$ suppose some item $z$ is designated as its product. This is an existence hypothesis about the set. The argument requires no product for a silent pair. It makes no claim about scheduling, creation, order, private possession or an actual use of the product.

Vary a probe $t$ over the items. Write $X(t)=D(x,t)$, $Y(t)=D(y,t)$ and $Z(t)=D(z,t)$. Impose exactly these two [F15](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) tests on each designated triple.

$$ (X,Z)\vdash Y,\qquad (Y,Z)\vdash X. $$

For instance, if two probes agree at $X$ and $Z$, they must agree at $Y$. Only answers to **the same probe** are used. There is no access to a whole parent's table at another owner. The tests do not presume $(X,Y)\vdash Z$. The decoder for each test may depend arbitrarily on this pair. A useful immediate consequence is that changing exactly one of the two parent answers must change the product answer.

## 2 · A local argument on at most four probes

Assume any probe $t$ exists at which $X(t)=Y(t)$. At the two parent probes and the product probe the triples of answers are

| Probe | $X$ | $Y$ | $Z$ |
|---|---:|---:|---:|
| $x$ | 0 | 1 | $a$ |
| $y$ | 1 | 0 | $b$ |
| $z$ | $a$ | $b$ | 0 |

Reciprocity and self-silence supply the last row. The common answer at $t$ is either zero or one. Its pair of parent answers differs from each of the first two rows at exactly one position. So $Z(t)$ differs from both $a$ and $b$, whence $a=b$. If both were zero, the last row would be $(0,0,0)$, contradicting recovery against the first row. Therefore both are one.

Every probe with equal parent answers must now give product answer zero by comparison with the first row. Every probe with unequal parent answers gives one by comparison with the last row. Hence

$$ \boxed{D(z,w)=D(x,w)\mathbin{\oplus}D(y,w)\quad\text{for every }w.} $$

The converse is immediate by XOR cancellation. In particular, the output is forced to hit both parents. This conclusion used only the local test for this product. **If a universally silent item exists it supplies $t$ for every pair.** That item exists in the full F4 language. Here it is enough to have an item silent to both, or one hitting both.

## 3 · The only global escape

Suppose instead that $x$ and $y$ give opposite answers everywhere. For any $u$ hitting $x$, it follows that $u$ misses $y$. If $x,u$ were not complementary, §2 would apply to their product. At probe $x$ that product would give one. At probe $y$ it would also give one, since $x$ hits $y$ and $u$ misses it. This contradicts the complementarity of $x,y$ by reciprocity.

Thus every neighbor of $x$ has exactly the row of $y$. Interchanging $x,y$ proves the converse side. Every item hits exactly one of them. The whole table therefore has just two distinct rows, the two sides of a complete bipartite graph with both sides present. In this case either parent answer alone determines the other by negation. The recovery conditions place no restriction on the chosen product. Any existing item qualifies. The XOR row would be constant one and cannot be the row of an item by self-silence.

This exception is real even with two items. Designate the first argument as the answer on each ordered positive pair. The two recovery tests hold, and the product repeats a parent. Conversely a positive table with at least three comparison rows and products passing the tests at **every** positive pair must obey XOR at every such pair. The conclusion is about comparisons only. Different items with the same row could remain different terms.

## 4 · Removing hypotheses

* Remove one recovery direction. On three pairwise positive items return the first argument. The question asking for the first answer is always settled. The other question fails, and XOR fails. Returning the second argument reverses which question survives.
* Remove the requirement of a product satisfying the tests on every positive pair. On a four-vertex path $a,b,c,d$, the rows of $b,c$ are complementary. The two tests on $b,c$ alone permit product $b$ even though the table has four distinct rows. §2 remains valid on any pair with an agreeing probe.
* Keep only F2. The same comparison table admits projections or any other specified product. F2 has no operation determining which product to use. In the ordinary [F4](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md) and [F8](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) formulation the XOR equation is given and the two recovery tests follow. Starting without those definitions makes the recovery demand an additional condition, never a consequence of a person's preference.

## 5 · Verification and implication

[Triangle.lean](boundary/Triangle.lean) verifies the local argument, converse, complement propagation and global dichotomy on an arbitrary type. Its function is total in Lean for convenience. No value on a silent pair is used in a hypothesis about a product or constrained in a conclusion about a product. [triangle.py](boundary/triangle.py) checks all labeled symmetric zero-diagonal tables on two through six items. For each ordered positive pair it tests every existing item by grouping observed triples. Candidate sets for distinct ordered pairs are independent, so multiplying their sizes counts all operations without looping over the functions. [Enumeration](boundary/evidence/triangle.log) · [Proof dependencies](boundary/evidence/triangle-lean.log).

This makes the distinction in [06](REPORT-06.md) precise. Recovery **with either partner's answer** can force the fusion rule itself. Recovery **from the product alone** still depends on the possible pairs. And [08](REPORT-08.md) shows that even complete cancellation can coexist with necessity in every production of a particular answer. None of these statements entails a private record that a historical meeting occurred.
