## 23.13 · Repair with a sealed output

Add an expressly supplied many-to-one repair $R$ to a finite set of $n$ predictive points. It returns every point to the same ready point $o$. All other commands act by permutations, including stationary refusals. Their directed graph is transitive. Repair changes the menu to the ready menu. The capacity calculation asks for an internally decodable predictive point at every cut through horizon $T$, beginning from **any** point. It does not require a self-timed stop.

Each ordinary command is injective internally. Each repair is injective into the next internal state together with one of $k\ge1$ fresh sealed symbols. Symbols are never read back during forward execution. The ordinary public response has no role in these injections. An inverse would have to be authorized separately and supplied the correct symbol, action and return address. If receipts are exposed as predictions or required to have a prescribed content, this accounting changes.

Write $d(y)$ for shortest ordinary distance from $o$ and $a_j$ for its distance histogram. Let $M_t$ be the minimum total number of internal states. Then
$$
 M_0=n,\qquad M_t=\sum_{j\ge t}a_j+
 \sum_{j<t} a_j\left\lceil M_{t-1-j}/k\right\rceil .
$$
This specializes and extends the time-independent capacity construction of [Algorithm §1.19, row 44](LEDGER.md) to bounded sealed output and gives the price using just the distance histogram.

Even if an adaptive controller changes which actions are issued, this is the universal simulation cost over all external commands. A controller obliged merely to choose one safe action has a different covering problem. A known actual word can also cost less.

<!-- page -->

## 23.14 · Proof of the capacity formula

Let $c_0(y)=1$. Given counts through $t$, take for $c_{t+1}(y)$ the maximum of the old count, the counts at each ordinary predecessor, and, at $o$, $\lceil\sum c_t/k\rceil$. Reachable internal sets up to each depth are nested. Each ordinary predecessor needs separate addresses for that command, and the entire reset input set needs distinct output pairs. Inputs of **different commands** may share addresses. This proves necessity by induction.

For sufficiency reserve the first $c_t(y)$ slots in each final fibre for depth at most $t$. For an ordinary command take slot $i$ to slot $i$ in the next fibre on all inputs reserved by $T-1$. This is injective since the base action is a permutation. For reset order all inputs by first depth reserved, breaking ties consistently. Send zero-based ordinal $i$ to slot $\lfloor i/k\rfloor$ at $o$ with sealed symbol $i\bmod k$. Every deadline is met by the same maps. Extend unused parts injectively into unused outputs by finite cardinality. These extensions have no prediction obligations after the horizon. There is no time input.

Since $M_t=\sum c_t$ is nondecreasing, the largest signal sent from $o$ to $y$ arrives along a shortest path. Equivalently substitution gives $c_t(y)=1$ for $t\le d(y)$ and $\lceil M_{t-1-d(y)}/k\rceil$ otherwise. This proves the claim.

For one reset $M_1=n-1+\lceil n/k\rceil$. For unlimited internal reuse with bounded memory **$k\ge n$ is necessary and sufficient**. Sufficiency uses a distinct receipt for every point. Necessity follows already by summing the eventual stationary counts. Ordinary permutations and transitivity force equal fibre sizes. All input slots must fit into $k$ copies of one such fibre.

<!-- page -->

## 23.15 · The exponential rate survives a weaker decoder

For $k<n$, let $\lambda>1$ solve
$$
                 \sum_j a_j\lambda^{-1-j}=k.
$$
The left side decreases strictly from $n$ to zero. Beyond the largest distance, divide the recurrence by $\lambda^t$. The result is a weighted average of the preceding normalized values plus a nonnegative error bounded by $n\lambda^{-t}$. A positive minimum over the initial range persists and the running maximum grows by at most a convergent geometric sum. Thus $M_t=\Theta(\lambda^t)$.

Suppose only exact frame and response simulation through $T$ is demanded. Let $D$ be a uniform pair distinguishing depth on points. At cuts through $T-D$ any reached internal state has a unique point label, even across different arrival times. Otherwise a common continuation distinguishes the two claimed points before either deadline. The same lower-bound recurrence applies through that earlier horizon. Thus this weaker cost lies between $M_{T-D}$ and $M_T$ for $T\ge D$. The exponential rate and the infinite-use threshold are unchanged.

On the actual square $n=400,D=2$. Without a sealed receipt the first seven sizes are $400,799,2395,7183,22744,72619,229426$. With all six target edges $D=1$ and the size at six is $349126$. More ordinary actions can make reversible repair **more expensive**, even though the worst pair becomes easier to distinguish.

This result concerns the predictive points. If physical return of every signed state is separately demanded, reapply the argument to those states, including their own forward distances. It is invalid to drop the eightfold sign fibre there. Nor can the terminal state certify actual chronology. [22.17](../22/UNBOUNDED.md) gives two twelve-hit histories with opposite first selections, equal counts by address and the same signed endpoint. A perfect future simulator still merges them unless a separate trace obligation is imposed.
