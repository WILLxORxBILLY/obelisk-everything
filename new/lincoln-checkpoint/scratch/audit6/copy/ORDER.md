# F22 with F9: can traces ask every query, `change` included?

Agent-written, Dec 26, 2026.

**The question.** F22's note says that the open claim is about "every query of F4/F9 (probes = items of U)". F4 is `other`. F9 adds `change`, the product p(y)·q(y), and says that its resource, "scaling an axis by an input-dependent bit", is "a controlled operation, not a consequence of F1–F8. Listed as assumption R1". F17 lists two completeness assumptions: "constant 1 available, R1".

**Setting.** y is the thing asked about. A made thing is a start item, y, or one made thing turned by another (F18). A trace question is: is y other to this made thing? Questions may be joined by `other` (F4). c(y) is the reading "is c other to y?".

**O1. What one trace asks, if only start items act.** For acts a1, ..., an in order, the answer is the sum of ai(y), plus ai(y)·aj(y) for each pair i < j with an odd number of chains of otherness from ai to aj, forward in time. [Lean: `asks_step`, `fired_is_chains`. 18,000 direct runs. `obelisk-lang`: 40 traces, 16 things.]

**O2. Order gives a product.** For a, b other, "a, then b" asks "a or b". So a(y)·b(y) = that question, minus a, minus b (minus = `other`). For a, c silent it asks only "a xor c", in either order. [Lean: `other_asks_or`, `silent_asks_xor`, `change_is_order`]

**O3. The limit, if only start items act.** No `other` of trace questions, however many, equals a product of three independent readings. [Lean: `degree_two`, `three_never`] For independent readings, the products of two that can be asked are exactly those of items joined by a chain of otherness. [29 tables, by computer. Written proof: a nonzero chain count needs a chain. For the converse, take a shortest chain p0...pk and its trace p0, ..., pk; the questions of 0..k, 0..k-1, 1..k and 1..k-1 add to p0(y)·pk(y).]

**O4. No limit, if made things act too.** For a start item c and a made thing u:

    c(y)·[y other to u] = [y other to T_c(u)] xor [y other to T_(T_y(c))(u)]

So every query of F4 and F9, nested to any depth, is an `other` of finitely many questions "is y other to this made thing?". Any table, any start, no independence. [Lean: `step`, `every_query_is_asked`. All 74 tables with 2 to 4 start items, by computer. `obelisk-lang`: all 15 products on two tables, 16 things.]

**O5.** If every turn between present things is performed and kept, all these made things are present. [Lean: `all_present`]

**What this says about the register**
- R1 is not a further operation if made things may act: F18's turn supplies it. If only start items act, it supplies one layer, inside one joined part.
- The constant 1 is the comparison of two items that are other.
- D6 still holds: that turns are performed at all is the law, and is not derived.

**Premises**
- The turn (F18). The view "is y other to it?" (F21 leaves the view open). `other` is free (F9's cost table).
- O4 needs y itself to act. Decision 2 (a trace is a new item) makes made things items. That items made from y act is then the same rule as for any item, but it is a premise.
- Several made things are needed. One is not enough: on one pair a single one asks 5 of the 8 questions that are 0 on nothing.

**Earlier work**
- `consciousness/operand/README.md`: XOR and turns with a comparison feeding another comparison. One parallel layer gives the even rules on two bits, two layers give all. This is O3 against O4 in one small case.
- `port-holonomy-3e80/Proof.md`: "Sequential firing bits are L A^T D x for invertible triangular L". This is O1 in matrix form. It also has the "or" of a trace (its first-mark function).
- F9's note: "Higher degree needs a pairing's result fed back as a new reading".
- F18's note: turns are Clifford operations. That fixed ones stay at degree two is known mathematics.
