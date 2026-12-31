# C · What must still be outside?

## C1 · The reset contract

An inverse exists for every gate. How is its controlling operand supplied without leaving an uncharged record of that operand? Applying a point-dependent inverse to two different children of one parent can itself erase information. The receiver price in B does not answer this question.

Install a blank durable register of $Y$ symbols. At the terminal cut copy a deterministic function of the reached leaf into it reversibly, for example by addition modulo $Y$. This release must distinguish all 32 frame names, algebraic rejection, and the **attempt number of a contact refusal**. It may refine any of them. It persists through reset. It is outside the receiver. No other delivered transcript or control history persists. The article prices that register even if one symbol suffices on a particular run.

Return must pop each issued command and **actual reply** in reverse through the corresponding inverse permutation, leave the receiver blank and preserve the release and payload. At a branch the parent question may be reacquired at most once, from the same original table by another authenticated scan. It must be guaranteed to complete on this reverse interface. Denote the worst number of extra scans by $r$, and worst forward plus extra scans by $H$. An unsuccessful forward attempt counts. Each scan includes local cleanup. A fresh call supplies a value, never retroactive evidence of occurrence. If the new call can be denied, the adversarial all-denied path gives the zero-reacquisition lower bound unless stronger progress or alternative evidence is supplied.

We require a permutation for each **fixed** external release and returned control input, also on unused addresses after completion. The choice to query and its name at a possible merger are public functions of the release and the parent, the same for both candidate children. State may determine these controls reversibly because they can be reconstructed after the step. The comparator cannot silently consult the discarded child address during cleanup. This restriction specifies a clean stack operation. We allow different tables of gates in forward, export and reverse modes, with external phase changes and no step counter.

<!-- page -->

## C2 · The exact grouping test

**Theorem 18.5.** In a deterministic query tree, fix a set $G$ of terminal words that share the required public answer. On the trie of these words mark each prefix having two occupied next letters. The cost for $w\in G$ is exactly its number of marked ancestors. No mark can involve a contact refusal since that outcome is separately labeled by age.

**Proof.** At a marked vertex two different children must go to the same parent for one fixed release. Without exterior discrimination these transitions violate injectivity. Because the decision to read cannot itself export the missing bit, both use the read. The original successful question supplies exactly the necessary distinction. At a vertex with a single occupied child the release and parent select that child's command unambiguously. A failed query is always undone this way, even if a retry would succeed.

For each fixed label, commands at different parents map to different parents. At a split, for each fixed returned bit only one child is admitted. Hence all edges assigned the same control form a partial injection. Use the actual inverse reply permutation on that edge. Complete unused addresses by closing paths. Equivalently at the hardware cut compute the query from the unique parent, capture its rooted control, apply the inverse, and erase the control using the now-present parent. This is a partial-domain construction. On an unpromised child with an incompatible response one may close the injection arbitrarily. It does not implement a many-to-one update on the whole state space.

Partition each public class into groups satisfying the pathwise budgets $r$ and $H-|w|$. The fewest groups give the exact release alphabet. This is finite search for any finite tree. Subgroups of a working group remain feasible. An exact cover can therefore be obtained from any cover of that size. Different questions at a split are permissible if they separate its two attained sides and inverse decoding is supplied. The displayed criterion concerns the parent-query interface.

<!-- page -->

## C3 · A closed frontier for one extra outcome

**Theorem 18.6.** Suppose at least $2^p+1$ ordinary outputs are required. Each successful delivery is binary and refusal can first occur at any question. Require its attempted age. If one question tree of depth $p+1$ has a complete binary prefix to depth $p$, then splits just one leaf and has one ordinary leaf per output, it simultaneously attains the following sharp bounds. Here $H\ge p+1$, $r\ge0$, and $a_t=\min(t,r,H-1-t)$.

$$
 D=b(3\cdot 2^p+1),\qquad
 Y=2^p+2+\sum_{t=0}^{p-1}2^{t-a_t}.
$$

First there are at least $2^p$ internal nodes. Each can fail after a different prefix. A same-age group at depth $t$ contains at most $c_t=2^{a_t}$ prefixes by binary branching in C2. A complete layer has at most $2^t$ prefixes. Each age $0,\dots,p$ is occupied at least once by the depth lower bound.

To see why an unbalanced tree cannot save a release symbol, start with $m_t=2^t/c_t$ symbols in layers $t<p$ and one in layer $p$. For $m_t=1$ none may be removed. The sequence $c_t$ is nonincreasing from the first $m_t>1$ onward. If the total is reduced by one or more, write $s$ for the total deficits below $m_t$ over earlier layers. They lose at least $s c_p$ addresses. Additional earlier cells beyond $m_t$ add no capacity. At most $s$ cells remain in all layers $t\ge p$, each worth at most $c_p$. Total coverage is then at most $2^p-1$. If all $m_t=1$ use the age bound alone. This proves necessity. For attainment group failures at depth $t<p$ by retaining the first $t-a_t$ bits. The remaining full suffix uses at most $a_t$ fresh calls. The last age has one prefix. Every ordinary leaf has its own output.

<!-- page -->

## C4 · Rank-six release prices

![Joint reset table](atlas/03.png)

Put $p=5$. Even with arbitrary legal binary questions the minimum is 97 receiver points per payload. With no new calls the durable release also needs 65 symbols. Four guaranteed extra scans and nine total suffice for the smallest 39-symbol release. The [25 explicit plans](data/combined.json) match the theorem. The six-scan cap can already admit some rereads on earlier failures. Charging the sum of separate worst counts would miss this.

With only the reverse cap, the sharp release sizes for $r=0,1,2,3,4$ are $65,50,43,40,39$ for the joined tree. The two 34-leaf optima have $67,50,43,40,39$. At zero every leaf including refusal needs its own symbol. For the others C3 supplies the common lower bound, and the [group witnesses](data/frontier.json) attain it. These statements use separate forward and return caps, without imposing a further combined cap on the 34-leaf implementations.

At ordinary release with $r\ge1$ even the two distinct algebraic rejection leaves can share their final symbol. The clean inverse calls their separating question. Thus a coherent final matched test can reach $432/2704$ for all three designs. This is after the receiver log has been uncomputed, and only if nobody actually kept its path.

<!-- page -->

## C5 · Precise relation to regular history

Follow [17.1–3](../17/REGULAR.md). In each row put the actual hidden installation, binding and refusal obligations. The delivered prelude is regular, with designated inverse letters and a regular reset language $R$. For each row form $(R\cup R^{-1})^*L_i$, add reverse inverse edges inside strongly connected components, and take freely reduced words. Rows are forced together when their resulting languages have common intersection. The proof in 17 uses Herwig–Lascar simultaneous separation, an external theorem. A reduced word in this calculation is not a callable inverse.

For a finite installed continuation menu with a fixed cap, require **one** tree, one durable assignment and legal inverse controls on the whole reached set. Check all histories, including bad-source alternatives. On an honest deterministic table use C2. With finite adversarial routing use the actual obligations and test universal successors, discharging or decreasing the remaining bound every time. Removing rows preserves a solution. If services can be independently installed per entrance point and need return only to that point, 17.1 now decides existence without a prelude cap. Indeed every forced set must have such a service, and a finite separator creates only points with forced row sets. Globally shared hardware parameters must be fixed first. For freely programmable point gates disjoint forests combine them. Minimize total addresses as in 17.2 by enumeration once a finite witness exists. Do not identify reset to the query root with erasure of an arbitrary prelude.

The frontier here is forced even with arbitrarily much finite prelude processing. Use the disjoint languages $(a b^i c)^+$, one for each candidate, independent of the failure opportunities. Some positive power of each loop fixes the same blank. A one-point prelude conversely suffices. For a different source that is readable during the prelude this example need not apply.

A putative certificate of the **original** frame fails if switching is allowed. The joined program on 0 and 1023 gives the common first five bits 00000. Change the entire bank from 0 to 1023 before the last call. The transcript 000001 equals the legitimate 1023 transcript. All six scans can pass and every later table answer can agree. Any continuation demanding different origins fails the common-tree test.
