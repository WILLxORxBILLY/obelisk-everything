# A floor without any separate turn deadline

The joint optimum g* satisfies

    2.867179447844… ≤ g* ≤ 2.902100955050.

The displayed decimals round outward. [Lower certificate](evidence/floor5) · [Upper certificate](evidence/cost6) · [Free comparison](lower.cpp) · [Search transcript](evidence/floor5.log)

## Warm exit necessity

At every boundary the next unknown could be any state. A starting frame without three-turn exposure obliges an [absence-priority path](../discovery-joint/ADVERSARY.md) to wait at least four turns before its first hit. After that it needs at least two more turns by [the two-frame lemma](../discovery-joint/TWO.md), plus 19 reads on the same path. This exceeds the combined cap. Therefore every exit of any indefinitely viable controller is among the 4,104 candidates. In fact the stronger negative-information screen removes none. We allow every candidate as an endpoint, even when viability is unknown.

## An optimistic instrument

Give the player all readings at every frame free of charge. A real controller is simulated by ignoring extras. Carry surviving supports and the known hit span. A newly observed grade splits the supports by membership. Every support carries the same number of sign extensions conditional on this record. Each independent hit halves that number, regardless of which sign is chosen. Both sign branches have equal future values by the [character argument](../discovery-recursion/STATE.md). Therefore add both membership branch costs in support units. With no further observation available, charge one move per remaining support and minimize over every original turn. Exit prices are constant on each of the 89 comparison orbits. This is a candidate lower certificate, imposing no symmetry on competitors.

After five moves keep all current information, then grant an extraordinary advantage. Stop testing the object. If the current rank is short, still charge the least number of moves forced by rank alone. From rank zero at least three more turns are needed, since the current chart is exhausted and the next two charts together give at most three distinct supported grades. From rank one at least two turns are needed, since one new chart gives at most two. From ranks two and three at least one is needed. Rank four needs none. After those moves grant the entire identity for free. Drop *every* physical budget constraint. Allow arbitrary extra movement to finish at the cheapest candidate exit including the exit price. Early rank-four branches likewise get unrestricted parking. Five here is a relaxation horizon. It is never a maximum on a real turn count.

For exact relative prices b, parking at f costs the minimum of path length plus b of its endpoint. The program builds lengths through ten and verifies the final inequalities p(f) ≤ 1 + p(g) on **every** edge. Since p is also bounded above by the exit price at each candidate and attained by finite paths, chaining proves the unrestricted parking minimum. The one to three compulsory moves take a minimum over every first step followed by optimal parking after the remaining compulsory moves.

## Certificate interpretation

Let L be this operator in conditional mean units, summing the 270 support costs and dividing by 270. Policy iteration on a shared arithmetic graph finds exact rational values λ and b. The final zero-improvement pass of [the solver](exchange.cpp) checks every equality L(b)ᵢ = λ + bᵢ, and the parking inequalities are checked at that same b. This yields E[turns + b(exit) | history] ≥ λ + b(entry) for every actual warm trial, even with memory, randomization and arbitrarily many turns subject only to the sum cap. The intermediate terms cancel on summing. The bounded endpoint and single cold trial do not affect the limiting mean. Exact integers, not rounded equality, control all branches.

The residual interval is real. Free observations, the rank-only continuation, the candidate superset and the witness's supplied reading priority can all create slack. The result answers whether the old value can be beaten. It does not determine the exact new optimum.
