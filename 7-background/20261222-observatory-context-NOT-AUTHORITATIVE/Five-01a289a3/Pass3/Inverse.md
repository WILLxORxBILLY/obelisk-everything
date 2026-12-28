# Reconstructing the previous world from this one

In the [merger theorem](Local.md) we used an exponential family of spatial powers to lower-bound the cost of a single disappearing difference. A smaller calculation in the **time** direction gives a constructive inverse and an exact account of what one observer can know. This crosses P038's beginningless histories, J066's observable quotient, and the separate clocks in C014–C032.

## The time shift is linear on what a site sees

Keep the same named sites, binary field and rule $D_{t+1}=D_t^2$ at every integer time. Fix one site and write $b_t=D_te_v$. Every finite relation among these observed columns propagates forward:
$$
 \sum_i c_i b_{t_i}=0 \quad\Longrightarrow\quad
 \sum_i c_i b_{t_i+1}=0.
$$
Indeed all the finitely many matrices are powers of the earliest one, hence commute. Put $H=\sum_i c_i D_{t_i}$. The hypothesis says $He_v=0$. Then $0=H^2e_v=\sum_i c_iD_{t_i}^2e_v$ by characteristic two. No commutation between *different histories* is required.

Thus $T b_t=b_{t+1}$ defines a linear operator on $V_v=\operatorname{span}\{b_t:t\in\mathbb Z\}$. Every generator has a predecessor. So $T$ is surjective even when $V_v$ is infinite. This is the precise place where a finite rank will convert a possible merger into an inverse.

## Exact local equivalence

For one site of one beginningless history the following are equivalent.

1. Only finitely many distinct neighbors have occurred up to the present.
2. The space $V_v$ has finite dimension.
3. The site's entire neighborhood sequence is periodic, in both directions.

For 1 to 2, negative-time columns are supported on a finite set. Among a finite consecutive string through time zero there is a dependence with latest nonzero coefficient at a time $j\le0$. Solve for that term, then shift the relation repeatedly. This includes the entire future in the old span. For 2 to 3, $T$ is an automorphism of a finite binary vector space. The sequence is the orbit of a single vector under its integer powers. For 3 to 1, take the union of the finitely many finite supports over a period.

If there are $d>0$ possible past neighbors, parity gives $r=\dim V_v\le d-1$. The orthogonality argument in the [time integration](bridges/Time.md), applied to each finite collection at a common earlier time, further gives $2r\le d$. A nonzero orbit has period at most $2^r-1$. The zero orbit has period one. A uniform finite bound on $d$ everywhere gives a global period dividing the least common multiple of the possible individual periods. Finiteness **at each site** suffices for an inverse without giving such a uniform bound.

## An algorithm with no clock input

From the current matrix alone form
$$
 b_0=D_0e_v,\quad b_1=D_0^2e_v,\quad b_2=D_0^4e_v,\ldots
$$
Stop at the first dependence $b_j=\sum_{i<j}c_i b_i$. If $j=0$, all these columns, including the predecessor, are zero under the finite-rank promise. Otherwise $c_0=1$. If it vanished, applying $T^{-1}$ would contradict the minimal choice of $j$. Apply the inverse to the dependence and isolate the unknown:
$$
 \boxed{b_{-1}=b_{j-1}+\sum_{i=1}^{j-1}c_i b_{i-1}.}
$$

The calculation terminates at $j=r$ because the span of the forward columns is invariant and finite dimensional, hence closed under the inverse too. This gives the same previous column in every admitted history through the same named present. It requires no knowledge of the period or of the contact list in advance. Each test uses finite neighborhoods, though the required radius in the current graph can grow to $2^r$. A readout restricted to a fixed radius, an anonymous quotient, or an interface unable to obtain a complete neighbor list is a separate problem.

A current fixed graph in the merger example also gives a dependence immediately. Without the finite-contact promise, the same computed inverse selects the fixed past and misses the other past. Termination alone cannot certify the premise. This is a counterexample to using the observed recurrence as proof of what actually occurred.

## A connected world with no global return

Keep the idempotent background $P$ and triangle $Q$ of the [connected construction](Local.md). Partition its countably many cells into blocks, one of each size $m_p=2^p+1$ for integers $p\ge2$. On that block use the two translations by $\pm2^t$ modulo $m_p$ at every integer time $t$. Negative powers exist since the modulus is odd. Let $A(t)$ be the direct sum of the corresponding cycle adjacencies. As before,
$$
 D_t=P+A(t)\otimes Q,\qquad D_t^2=D_{t+1}
$$
with the second term extended by zero to nonordinary sites. The background joins all blocks by finite paths. Every instantaneous degree is at most eight. Every ordinary site contacts only its own finite block and its two local hubs. The other sites have constant neighborhoods.

A block returns exactly when $2^t\equiv\pm1\pmod{2^p+1}$ for a positive elapsed time $t$. The first return is $p$ because $2^p\equiv-1$ and $1<2^t<2^p$ for $0<t<p$. Thus the whole named world never repeats. Distinct phases of a given ordinary site have disjoint nonempty transient supports, so its neighborhood span has dimension exactly $p$. The inverse procedure takes unboundedly many steps as one ranges over sites.

## One observer, then several

Give a sensor at one ordinary site in each of finitely many chosen blocks. It reports just whether that neighborhood is at the designated phase zero. With the single action of waiting, one sensor of period $p$ distinguishes all $p$ phases by the time of the next pulse. The joint minimum reusable memory is exactly
$$
 L=\operatorname{lcm}(p_1,\ldots,p_s).
$$
The tuple has period $L$, and two positions giving the same full future must agree modulo every $p_i$. A counter modulo $L$ attains the bound. The argument is J066's shift quotient applied to a concrete P038 dynamics. Two repeated period-three sensors still cost three states. Periods three and four require twelve. Adding a period-five sensor requires sixty. Any finite sensor family sees periodic time in a world that has no common return. The unrestricted family requires infinitely many predictive classes. Commands that reset relative phases, labels inaccessible to a sensor, and asynchronous sampling all change this conclusion's premises.

[Exact program](inverse.py) · [Results](inverse.log) · [Native finite receipt](receipts/periods.json). A connected ring containing blocks of periods two through eight has 3,605 vertices and period 840. The program reconstructs every previous neighborhood using only future columns and compares it with the independently generated previous matrix. The separate 60-phase test compiles all three observation menus with Obelisk. The countably infinite example follows by the displayed construction.
