# One exclusion per deletion

[Report 13](REPORT.md) · [Capacities](../repair/CAPACITY.md) · [Lean](Issue.lean) · [Exclusion contract](../exclusion/PROMISES.md)

## W1. Uniform comparison

Fix $m\ge1$ and $a=m+1$. A clocked $D_m$ program must exclude a wrong colour on a circuit with at least half the tapes enabled and a single nonblank colour. Normalize other answer codes. No correctness is required on any failed promise. $S$ means deterministic polynomial search for an enabled seed of a disclosed circuit $F$ with density at least half. Let $H$ be its binary length with $n\le H$ tape bits, using explicit padding as in [Report 10](../guard/ONE.md). Solve $n=0$ directly. Set $D=4mn$, $\delta=1/D$.

Take $a$ distinct equal-length prefixes. Let $F_i$ be their residual circuits, $h$ the remaining length and $p_i$ their densities. These numbers are unknown. For each ordered pair $i\ne j$ a single deterministic polynomial issuer on the disclosure and tuple produces a nonempty polynomial list of tests. A test on uniform coins emits two packets of $L\ge1$ suffixes and a validity flag. Compute
$$Z=\big(\sum_u F_i(X_u)-\sum_u F_j(Y_u)\big)/L.$$

* A uniformly indexed position on either side has exactly the uniform suffix distribution **before** conditioning on the flag. Correlations are unrestricted. Failure of the flag has probability at most $\delta/4$.
* Pass on this tape if flagged valid and $2D L Z>L$. Only this integer comparison is executed.
* If $p_t>p_i+\delta$ for every $i\ne t$, then for each loser $i$ some test from $i$ against $t$ **never passes**. This blocking requirement is absent without a separated leader.

The issuer gets neither $t$ nor the indices of the good tests. Every literal, initialization, evaluation and flag computation is charged. No trusted advice or oracle gate is admitted. An actual polynomial solver can of course be inlined with its clock. Having a separate successful instruction list for every input without a uniform generator does not suffice.

## W2. Construction

When $t$ is separated, every test from $t$ against another row has $\mathbb E Z=p_t-p_j>\delta$. Since $Z\le1$, its chance of exceeding $\delta/2$ is at least $\delta/2$. Removing bad flags leaves at least $\delta/4$. Let $M$ be the total number of tests. Repeat each on
$$R=4D\lceil\log_2(2M)\rceil$$
independent tapes. A row qualifies if **every** one of its tests passes at least once. Emit the first qualified row or blank if there is none. Every loser is impossible by its one blocking test. The leader fails with probability at most $M(1-1/(4D))^R\le1/2$. Thus whenever a wrong deletion could lose more than $\delta$, this query is legal. One call returns an index to discard. Otherwise **any** deletion costs at most $\delta$ from the maximum, including on all-blank, mixed or sparse queries. No invalid answer is taken as evidence.

Start from the empty prefix. Extend every retained prefix by both bits. While more than $m$ remain, apply the procedure to the lexicographically first $a$ and delete one. Extension cannot reduce the maximum density by averaging. At most $m$ deletions per level cost at most $mn\delta=1/4$ in total. Thus some leaf has density at least $1/4$, hence one. Check the at most $m$ final words on the original gates, choose the first passing one and fill its full tagged assignment. The clock allows failure off promise. [Lean](Issue.lean) checks the counting, blocking, deletion and accumulation steps.

**Disclosed classes.** Identical suffixes with $L=1$ and constant true flags suffice for nested residual supports at each depth. These include thresholds of arbitrary signed binary weights, even when the implementation hides the partial-sum order. With a polynomial menu of bijections it suffices that for each separated leader each loser maps into it under some listed alignment. Every other alignment may admit wins for the wrong side. Even $B$ polynomially many exceptional points are allowed. Use $\lceil2DB\rceil+1$ distinct XOR translates of a common uniform suffix before alignment, or the entire cube if smaller. In the first case the exceptional fraction is below $\delta/2$ and in the second the exact signed gap blocks. Aggregation also permits exponentially many opposing points. These are promises, with no assumed recognition from the syntax.

## W3. Exact strength without assuming exclusion

**Uniform W1 tests for every half-dense circuit and every tuple exist if and only if $\mathrm{prBPP}=\mathrm{prZPP}$.** Zero error here means every nonblank answer is correct on the promise and at least half the tapes answer.

**Forward.** For a Boolean circuit promised acceptance at least $2/3$ or at most $1/3$, put it and its complement in two rows, use zero for the other $a-2$ and pad with ones up to a power of two at least $2a$. This makes the whole circuit half dense. On the specified tuple the leader is ahead by at least $1/3>\delta$. The W2 circuit **before calling the solver** is already a zero-error sampler for the right bit. Uniform simulation covers each promise machine. Conversely defaulting after amplification gives the easy inclusion.

**Reverse.** Under the equality, estimate any conditional Bernoulli mean to precision $\eta$ with a flag. Use a mesh step $s=1/\lceil2/\eta\rceil$ and grids at offsets $0,s/2$ in $[0,1]$. At each threshold use a promise gap of radius $s/6$. Sample means on $O(s^{-2})$ independent trials give a prBPP comparison via Chebyshev. Use the assumed prZPP comparison program with the gap supplied by a unary parameter. Repeat, taking the first nonblank answer. At most one threshold across both grids is off promise. A complete grid gives the largest affirmative threshold or zero, accurate within $s+s/6$ even if one answer was arbitrary. Use the first complete grid. On failure set a sticky invalid flag and use a default. At least one grid is wholly legal. Repeating logarithmically in the number of thresholds divided by the desired failure probability suffices by the union bound. This is a flagged version of [Report 10 §2](../guard/LISTS.md#2-keep-at-most-m-prefixes-without-learning-which-is-good).

Here is a balanced construction with disjoint packets. Take the least power of two $L\ge16D(h+1)$, or enumerate the row exactly if smaller. For each row start one token at every prefix of length $\log_2 L$. At each remaining depth do the following.

1. Estimate both child densities of each token to $\eta=1/(32D(h+1))$, clamping to $[0,1]$. Keep running after any failure.
2. For each token take the difference of its estimates. Choose signs successively, preferring plus when possible, keeping the partial signed sum in $[-1,1]$. This works since each difference is in that interval.
3. Use **one fresh common bit** to take all indicated orientations or all their complements. Never redraw based on success.

A uniformly indexed token is uniform initially and remains so by conditioning on the past and the current estimates. This holds on failures too. On a valid run the mean of the true conditional densities changes by at most $1/(2L)+\eta$ per step. Initially it is the row density and finally it is the observed fraction. Its total absolute error is at most $1/(16D)$. Require both sides' flags. Failure per estimate at most $\delta/(16L(h+1))$ suffices for at most $4Lh$ estimates, using fresh randomness and conditional bounds. Every valid comparison of a lower row against a higher one fails. Thus one item per pair suffices. No estimate from the hypothesized program is presumed to be deterministic.

**Under $S$** take deterministic estimates from [C3](../repair/CAPACITY.md#c3-building-the-tree-from-additive-estimates). For a given initial token the sequence of common bits maps bijectively to its remaining suffix. Recover the next common bit by replaying the signs from earlier choices and comparing with the next raw bit. Thus the packets partition the suffix space. Within each packet sort successes first, breaking ties by token. Use rank within the packet as the leading bits, then the common bits. Forward and inverse take polynomial time per word. If two means differ by more than $\delta$, every higher packet contains more successes than every lower packet. Hence the two pullbacks in this common order are nested. This gives W1 with one always-valid single-point test per pair after the charged internal work. It does not compute a globally sorted order.

## W4. Conservative capacities

Assume a fixed $D_m$ exists. The following uniform universal tasks are equivalent.

1. $S$ on all disclosed half-dense circuits.
2. W1 on every eligible tuple, allowing flags and polynomial menus.
3. W1 with one invertible single-point matching per pair, always valid.
4. [Report 12 C2](../repair/CAPACITY.md#c2-a-sufficient-certificate-with-no-colour-labels) capacities covering the leaks of every fixed implementation at the prescribed large arities, root at most $2^h/q$ in that report's notation.
5. Those capacities only on the **specified** [G1 wrapper](../repair/GRID.md#g1-a-fixed-implementation-already-tests-the-whole-search-problem) on its public-answer family.

The chain $1\Rightarrow3\Rightarrow2\Rightarrow1$ is W2–W3. Item 1 gives 4 by C3. Item 4 gives 5 on extending the wrapper by the given solver. For $5\Rightarrow1$, descend the positive complementary capacity by choosing the first child with positive free space. At a leaf it gives a point outside the planted predicate. G1 and the [almost-full reduction](../guard/ONE.md#12-almost-every-seed-can-work-and-the-same-uniform-problem-remains) give $S$. An arbitrarily chosen solver on this easy family could leak nowhere, so the wrapper matters.

This locates the gap for general syntax. The restricted W2 algorithm need not estimate densities on unrelated circuits. For directly computable capacities on another class see [the port construction](PORTS.md).

## W5. Total clock

With at most $P$ ordinary gates per item including its flag, tape length at most $r$, maximum width $L$ and $G$ source gates, W2 uses at most $RMr$ fresh tape bits and
$$O\big(RM(P+L(G+1)+L\log(L+2)+\log^2(DL+2))+aMR+a^2\big)$$
gates by ripple sums, an integer threshold and a priority encoder. Normalize to AND/NOT at constant factor. Write **every** reference. With $N$ input bits, $A$ ANDs, $T$ NOTs, $w$ payload bits and $u=\lceil\log_2(N+2+A+T)\rceil$, the [original serialization](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) uses
$$\sum_{z\text{ in }(N,A,T,w)}|\gamma(z+1)|+A+T+u(2A+T+1+w)$$
bits counting multiplicity. Per deletion charge generation, all bit writes, one solver execution at that size, reply normalization, logging and prefix edits. Multiply by at most $mn$ and include initialization, decoding and checking the final $m$ words. No unknown solver gate is nested inside a question. W3 charges $O(hL)$ estimates per side, $O(1/\eta)$ thresholds each, the separate hypothesized simulation with repetitions, and unrolling into ordinary circuits. One paid product per printed AND gives a [Build](../../Algorithm.lean) upper bound for Boolean formation, separate from this time budget.

Transcripts can be exponentially numerous. The bound is for generating and executing one transcript for **every** permitted reply sequence. Equal strings can be cached. Fixed implementations must repeat their answers. W2 tolerates even inconsistent replies on repeated invalid questions.
