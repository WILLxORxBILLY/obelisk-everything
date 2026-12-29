# How little of the actual history suffices?

For each individual in the record, including the initial roles, keep **only which roles occur oddly among its leaves**. Keep these answers as an unordered set, forgetting all repetitions, the individual identities, operand order, chronology and even how one individual was produced from another.

**Exactly the same starting tables are possible as with the full history.** In fact, if another table can produce even a superset of these vectors, it can replay every act of the original history in the original order. This is a statement about identifying the table from positive acts. Starting values, negative comparisons, numbers of enabled choices and likelihoods are outside this test.

## Proof

Use the [formal role parity space](../before/GEOMETRY.md). Its basis consists of the original position tags, even where meanings coincide. On a rival table $H$ compute

$$q_H(x)=\sum_i x_i+\sum_{i<j}H_{ij}x_i x_j\pmod2.$$

Every original has charge one. A positive product of two charge-one items has charge one, since

$$q_H(u+v)=q_H(u)+q_H(v)+u^\top H v.$$

Necessity follows. Conversely if the entire set has charge one, every actual step has two parents and one child in that set. Substitution gives $u^\top H v=1$ for every step. The identical syntax preserves presence and freshness, and [positive permission](FAIR.md) suffices for replay. This argument requires the record to retain the parents. A lone final result is insufficient.

[Support.lean](Support.lean) proves `History.replay_iff` and `History.forget` for the original `Later` predicate, over two forms on a common additive space with the displayed polarization law on the rival side. The rival must satisfy the four permission hypotheses. The history being tested need only be legal. Using the formal basis and the explicit polynomial above specializes the theorem to arbitrary Boolean tables. The same assertion holds for infinite histories in the sense of all their finite prefixes, by the same stepwise argument.

## Exact finite information

The entry vector of a table has $\binom n2$ coordinates. Each appearing parity $x$ supplies one row $(x_i x_j)_{i<j}$ and one right side $1+\sum_i x_i$. Thus if these rows have binary rank $r$, exactly $2^{\binom n2-r}$ labelled tables pass, when all tables are initially allowed. Initial unit vectors supply zero rows. Repeated occurrences of an old parity cannot remove a candidate, even if the tree has never occurred before. A new parity can also be redundant.

Equivalently the [act row](LAST.md#why-44-is-optimal) for $u,v$ is the XOR of the rows for $u$, $v$ and $u+v$. Induction shows the spans agree in both directions. The lower bound of $n+\binom n2$ distinct parities for exact identification is attained for each connected table by the history construction there. These rank and size consequences are hand arguments.

These vectors summarize a given history for one question. The framework does not supply an individual with an inventory of everyone else's leaves. Nor does every labeling of a history have the same probability under a measure one might choose.
