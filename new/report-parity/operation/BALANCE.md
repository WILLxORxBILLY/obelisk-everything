# Perfect balance of partner meanings can conceal the bit

The [two histories](LAST.md) with exactly two remaining tables can keep growing under remarkably tight balance constraints. One can arrange all of these facts **in the same histories**.

* The first 44 acts are exactly the earlier certificate. Every later stage therefore has [at least seven immediately decisive partners for each individual](READY.md).
* At every prefix, the counts of the 14,400 ordered types of joint interactions differ by at most **one**. Each type specifies both operands' meanings in both histories.
* Pick an individual, however late it was born. It has 64 compatible joint partner values. Keep 128 counts, one for each value in each operand order. At **every prefix** its largest and smallest counts differ by at most **one**. Each count tends to infinity.
* In either history considered separately, the 120 ordered types of meaning pairs have counts differing by at most three. Three is optimal with this 44-act prefix. After the first 360 acts the spread can stay at most one forever.
* The fraction of currently available partners that would give away the bit in one act tends to **7/15**, uniformly over all individuals, on either side and in either order. None of those acts ever takes place.

This is a counterexample to necessity. We exhibit sequences of [originally allowed acts](TOGETHER.md). The proof uses joint meanings and birth ranks to describe the sequences from outside. No individual has to compute those data. This construction does not derive a scheduler or make an assumption that any actual history is balanced.

## Making the first block

The [six-site geometry](TEN.md) has 15 possible meanings, each meeting eight others. There are 225 joint values. An ordered type is a pair of joint values with positive comparisons in both coordinates. There are $225\cdot64=14{,}400$ types, also the product of the 120 ordered types in either history. Each output has 64 ordered decompositions. For each compatible first operand $u$ of output $z$, the second must be $u+z$.

Use each type once per block. To start, the 44 prescribed acts make 44 new joint values, with no repetitions. [The finite construction](balance.py) adds 171 more to reach all 225, using the order of missing targets in [the first certificate](Data.lean). At this point each type left to use has both its operands present. No previous act has used that type. For each input value use the first representative, counting the initial roles as representatives.

For the sharper single-history claim, picture a bipartite graph with 120 vertices on each side and one edge for each joint type. The first 215 edges have degrees at most three by construction. The explicit list completes them to a three-regular graph in 360 acts. The remaining edges split into 117 perfect matchings. Use these in sequence. Each matching increments every marginal count exactly once. The original 44 steps already include a marginal count of three and another of zero on each side. For subsequent blocks use any decomposition of the full graph into 120 perfect matchings, for example cyclic shifts. The [finite check](logs/balance.txt) uses cyclic shifts after block one and checks the stated one-count tail.

## Which individual performs each act?

Order the representatives of **each** joint value by birth from index zero. Give every ordered type the same list of pairs of indices. The first few are

$$
(0,0),\ (0,1),(1,0),(1,1),\ (0,2),(2,0),(1,2),(2,1),(2,2),\ldots
$$

In block $k$ from zero, take pair number $k$. If $h=\lfloor\sqrt{k}\rfloor$ and $t=k-h^2$, use $(\lfloor t/2\rfloor,h)$ for even $t$ and its transpose for odd $t$. Before block $k\ge1$ there are at least $64k$ representatives of **every** value. Both requested ranks are available. Every ordered pair of ranks occurs exactly once. Thus all products are fresh, and every particular pair of individuals compatible in both histories eventually acts in both orders. Single-order freshness is the one in [OnlyThoseTwo](../access/OnlyThoseTwo.lean).

At each prefix the occurrence numbers of two types differ by at most one. For a fixed individual of rank $r$, counts in the first role are row $r$ counts in this enumeration and counts in the second role are column $r$ counts. After $h^2$ entries all rows and columns below $h$ have count $h$ and all others zero. During the next $2h+1$ entries the old indices each increase once per role. Index $h$ alternates between column and row and gets both at the final diagonal. Thus for the **same rank** any two counts at lengths differing by at most one differ by at most one, even across the two roles. [Shell.close](Shell.lean) proves exactly this bound. The square boundaries also give divergence, and at any point in block $k$ each such count is at most $\lfloor\sqrt{k}\rfloor+1$.

## How many decisive partners go unused?

In block $k$ every joint value has $64k+O(1)$ representatives, with absolute error at most 65. A particular individual has $8\cdot7=56$ partner values positive only on the given side and $8\cdot8=64$ positive in both histories. Every one-sided product remains fresh. At most $64(\lfloor\sqrt k\rfloor+1)$ of the shared partners have been used by this individual in a fixed order. Consequently the proportion of **ready** choices that would settle the bit tends to $56/(56+64)=7/15$. The error bound is independent of the individual.

After exactly 215 acts the bank has one of each joint value. In each history there are 26,785 ready ordered pairs, of which 12,600 would immediately settle the bit. Equal counts at this stage alone do not imply equal counts at other stages.

## Scope and replay

[Shell.lean](Shell.lean) proves availability bounds for the ranks, bijectivity and exact visit counts for all lengths. The finite first block, both projections and nine sample blocks are independently checked by [Python](balance.py). [Rounds.obl](native/Rounds.obl) reads all 225 single-world comparisons and forms every one of the 120 positive products. [The bridge](native/rounds.py) decodes each output from the five seed replies and checks all 14,400 simultaneous uses and output multiplicities. The infinite construction above combines the counting proof with the finite certificate by hand. See [verification and limits](INDEX.md#balance-and-sampling).

The [current framework step 97](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0605a94a27440c893baa5da7def0466a8e22efe3/framework-20261223/CHAIN.md) reports results on unbounded reach for exhaustive runs from two actors. The [Lincoln summary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0605a94a27440c893baa5da7def0466a8e22efe3/framework-20261223/checks/pending/README.md) already discusses attainable limiting shares in one complete run. Here exhaustiveness is only for the common acts. We bound every prefix, every individual's partner counts, and both projections simultaneously. The [separate study of counts in fixed slots](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8603751698c6f035f2d77d6814be566526b9cca/new/open-exploration-20261228/events/Counts.md) replaces a target on each turn. Here products accumulate.
