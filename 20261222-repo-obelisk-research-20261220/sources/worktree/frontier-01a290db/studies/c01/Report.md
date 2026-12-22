# Closed reversible storage for the attach-and-turn machine

Prepare the full candidate set (V), admit arbitrary supplied words in the nine attachments and six turns, and report nonemptiness at any stop through horizon (T). Charge every slot of a finite device with one fixed permutation per command, one fixed readout, and no discarded record. The formula also covers preparing any reachable set, or reporting the entire set.

Let (Q_r) partition the 113 reachable sets by their replies to every suffix of length at most (r). Start with nonemptiness and refine using all command successors. The successive counts are 2, 44, 113, so the partition is discrete at depth 2. For full-set readout take every partition discrete. Initialize (m_0) with one slot over ([V]) in (Q_T) and zero elsewhere, or one per class for arbitrary preparation. At step (t<T), each command maps Q(T−t) to Q(T−t−1). Let π drop the longest tests. The exact minimum is

    m(t+1,C) = max over g of the sum of m(t,B) for all B with g(B)=C
    g runs over π, each attachment and each turn
    D(T) = sum over C of m(T,C).

Different classes cannot share a slot because a common suffix separates them. For a fixed command, injectivity forces every colliding predecessor slot to survive separately. Conversely keep old slots with their coarser labels, add enough slots to meet each maximum, then extend each command’s previously assigned injection independently. Earlier assignments stay legal under coarsening. In each target class they consume exactly as many slots as they remove from demand. Complete each final partial injection to a permutation.

From (V) alone, the first six public costs are (1,1,1,20,121,445). All four contracts grow as (Θ((T+1)^5)). At full resolution turns move slots within each size and attachments can add only larger predecessors to a target’s own multiplicity. Induction down the six sizes bounds the maximum at each size by a polynomial whose degree increases by at most one per size. Conversely (A_{1000}A_{0100}A_{0010}A_{0001}A_{1100}) gives the chain (16,8,4,2,1,0). Each link's attachment also fixes its target, so five successive accumulations give at least (T choose 5) slots over failure even with only (V) prepared. The public recurrence has (T-2) full-resolution steps before coarsening, which preserves total mass. This identifies the repeated irreversible loss that prevents a fixed finite closed apparatus. A slot index needs (⌈log₂ D(T)⌉) bits.
