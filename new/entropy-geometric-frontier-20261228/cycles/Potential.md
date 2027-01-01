# The charge that must survive

## The quantifiers

Begin with reachable states, labelled edges and additive charges. Every edge of the graph has to be allowed from the actual retained configuration. Include in the state any memory that can rule out a continuation. Projecting that memory away before joining edges can manufacture false cycles. Parallel edges can carry different charges. The identity of a source-bound event is an assumption about the interface. Computing the same bit elsewhere does not authenticate it.

**Cycle criterion.** On a finite graph all possible walks cancel asymptotically per step iff every reachable directed cycle has zero charge, iff within each strongly connected component there is a potential $h$ such that
$$
                  h(y)-h(x)=c(x\to y).
$$
Use a separate coordinate for every required balance. The finite statements also hold in any additive abelian group. For the limit use real coordinates. Integrate from a basepoint. Appending a common return makes any two such integrals agree. Conversely a potential telescopes. Removing closed excursions leaves a simple path, so for $n$ states and coordinates bounded by $b$ the total discrepancy is at most $(n-1)b$, sharp on a transient chain. A nonzero reachable cycle can be repeated after a fixed entrance. This gives necessity without any scheduler distribution. The [Lean proof](lean/Lean.md) treats integer limits. Normalizing within a fibre requires divergent visits. The test alone cannot ensure a single visit.

Here is the exact consequence for the primitives. On a reversible graph containing the reverse of each arc, charge departures by $\sigma(x)e_{R(x)}$, where $e_j$ just denotes the column for label $j$ and $\sigma$ is a nonzero sign. Every two-step return forces
$$
             R(y)=R(x),\qquad \sigma(y)=-\sigma(x).
$$
These conditions suffice since the signs alternate within a fixed label. Even a stationary call is fatal if credited. Removing misses does not fix the actual current inversion sign. From the calibrated opening AC, A twice gives two hits, restores even the sign and earns $+2$. The mask parity instead alternates on every hit. The native [same-carrier test](native/Native.md) separates them. A permutation and its inverse being executable does not assign their credits.

## No finite hidden repair preserving every service

Suppose a proposed extension still admits arbitrary repetitions of an offending closed block from the same reachable boundary. Each implementation, possibly of variable duration and with internal choices, preserves the block's specified net charge. After $j$ complete copies the sum has advanced by $j$ times that nonzero charge. No boundary state can recur if every implementation cycle cancels. Hence $K$ copies need at least $K+1$ different boundary states. A chain indexed by copy count shows the bound on those boundaries is sharp. This argument applies even if different lengths use different lifts. A globally finite extension cannot succeed. A growing counter can prevent recurrence while accumulating a linear imbalance forever. A controller that delays indefinitely can dilute charge per tick without solving charge per completed request.

Consequently a remedy must change the admitted repetitions, the accounting, or the claim being guaranteed. A necessary and sufficient **local** witness on a fixed finite recurrent graph is precisely the potential equation above. Its existence can be tested, without installing a scheduler. All comparisons here are conditional on which events have charge. In particular crediting terminal relative sign, the carried sign before a macro, every attempted call, and every actual hit gives four distinct tests.

## A sharp price on a prescribed return

Let a finite cyclic trace carry increments $c_0,\ldots,c_{n-1}$. Set $H_i=\sum_{j<i}c_j$, including $H_0=0$. A closing trace is impossible in a universally cancelling graph unless $H_n=0$. When this holds, the least number of attained states realizing the trace while preserving a reading $R_i$ is
$$
                  |\{(H_i,R_i):0\le i<n\}|.
$$
Indeed equal states cut out a closed subwalk and so have equal heights. Conversely retain exactly those pairs with the witnessed transitions. Every allowed recombination cancels by telescoping. With labels consisting of increment, old and new reading, every step is a partial injection. With height alone the increment suffices. The construction admits the trace. It may admit other traces. It assumes actual label access and permission to restrict service. It supplies neither. If another controller already has state $Z_i$ and the augmented edge label includes the old and new $Z$, the least additional alphabet is the maximum number of distinct required pairs above one $Z$. This follows by indexing locally. It can be a very different cost from storing an autonomous clock.

Even if a finite implementation follows repeated copies of the trace through different internal states, some repeated lap boundaries cut out a recurrent segment of whole laps. Heights restart every lap. The same lower bound and determination of within-lap height by the actual recurrent state hold on that segment. Across disconnected implementations with hidden initial offsets the argument is per implementation. A programmed deterministic autonomous cycle generating the primitive 512-letter sign tape already needs at least 512 states since its halves differ. Such a state determines the outgoing sign.

**Largest compatible extension on the same phase sites.** Keep every original advance, and give each outgoing choice from site $i$ the same charge $c_i$. A further edge $i\to j$ is compatible iff $H_j=H_{i+1}$, since the original ring fixes the potential up to a constant. If it fails, that edge followed by the chronological return has charge $H_{i+1}-H_j$. All passing edges may coexist freely. Writing $n_v$ for the number of sites of height $v$, there are $\sum_v n_v^2$ allowed ordered edges including the originals, and $\prod_v n_v!$ compatible permutations. Each height class receives exactly its size in departures. These are counts of possible extensions in this contract. Native admission of arbitrary extra edges is not asserted.

## From height to the December defect

Take the actual inventory of a closed trace. On a cell of stock $n$ with positive and negative counts $p,q$ write $m=(p-q)/n$. In the declared real counting representation let $P$ average on retained cells, $T$ multiply by the sign and $L=(I-P)TP$. Then
$$
 D=PT(I-P)TP=L^*L=P-(PTP)^2,\qquad
 D_f=1-m_f^2,\quad U=\frac1N\sum_f\frac{4p_f q_f}{p_f+q_f}.
$$
The two signed directions in a mixed cell are orthogonal precisely at cancellation, when $(2P-I)T$ gives the historical quarter-turn. The average binary ambiguity is $C=E g(m)$ with $g(m)=h_2((1+m)/2)$ in bits. For any refinement $J$ of $F$,
$$
 U_F-U_J=E(m_J-m_F)^2,\qquad C_F-C_J=I(\sigma;J\mid F).
$$
The square expands using the weighted mean on each old cell. The entropy result is the chain rule. Both losses vanish exactly when all subcells keep the same mean. Since every cancelling controller implementing the given lap determines $H$, the values at $(H,F)$ are **sharp upper bounds** for anyone seeing the controller and $F$. The partial translations attain them. This is a geometric information cost of enforcing balance. An observer denied those states can retain the original ambiguity.
