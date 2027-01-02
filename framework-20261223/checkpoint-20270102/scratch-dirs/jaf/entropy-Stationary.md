# How far is the packet from a stationary calibration?

[Exact costs](stationary.log) · [All attaining index permutations](stationary.json) · [Independent construction](stationary.py)

## A fixed histogram can require uncalibrated steps

Take a permutation $D$ on a finite report alphabet with positive integer counts $c_x$ and total $n$. Ask that the next report equal $Dx$. Define
$$
 e=\tfrac12\sum_x |c_x-c_{Dx}|,\qquad
 b=\#\{\text{cycles of }D\text{ with constant counts}\}.
$$
If $D$ has just one cycle, set $b=0$ instead. Among stationary processes with those one-time frequencies, the minimum probability of a departure from the requested update is $e/n$. The same lower bound applies to any path with the prescribed limiting frequencies, taking liminf of error fractions. For one closed tour of exactly those $n$ occurrences, the minimum number of departures is **$e+b$**. Arbitrary transitions are permitted at the counted deviations. Under constrained actuators these are lower bounds.

Indeed the good flow $x\to Dx$ is at most $\min(c_x,c_{Dx})/n$ from its two marginals. The incoming and outgoing empirical marginals differ in at most the two path endpoints. The bound sums to $1-e/n$. Match the smaller number of copies along each edge and pair unmatched outputs with unmatched inputs. This is a permutation of individual copies and attains the stationary bound as a circulation. Its cycles have their own occupations. Realizing the mixture as one stationary trajectory is an additional demand.

For a single closed tour every balanced target cycle that is a proper component must lose at least one more good edge or it stays sealed. To attain the bound, stack the counts on each cycle in horizontal layers. A partial layer gives directed runs of consecutive occupied positions. There are $\sum_x(c_x-c_{D^{-1}x})_+$ such runs in total over all heights, equal to $e$. Insert each full layer of an unbalanced cycle as a complete lap at any run vertex. For a balanced component take all its layers as consecutive laps cut once to make one run. Concatenate all runs and close the tour. Only the joins can fail, proving equality by the lower bound. If there is just one balanced cycle use uninterrupted laps. At $k$ repeats of the histogram the price is $ke+b$. The stationary and single-tour problems thus have an explicit finite-size difference.

A single deterministic infinite path can attain the limiting lower bound when deviations are free. Use the attaining tour for $k$ copies in block $k$ and connect consecutive blocks. Omitted closing edges and new joins cost at most one per block. Block lengths grow linearly while cumulative length grows quadratically. Hence all prefixes converge in frequencies and error rate. This construction has no prescribed stationary starting distribution.

## Installed instance

For the actual 64 ingress profiles the two fixed points have counts 14 and 9. Each other orbit has unequal counts. The cost is $e=190$, $b=2$. Thus at least $95/256$ of stationary updates disagree with $D$. Even with free reordering, a single tour with the same histogram needs 192 out of 512. The supplied phase order actually misses 506 times. The attaining index lists solve the ordering relaxation. They do not replace that order, preserve its nine-window overlap or provide new legal turns.

For record 10 (zero-based index 9), its swap has masses 192 and 194 and its fixed point has mass 126. Costs are two for stationary flow, three in a single tour and 330 in the prescribed order. The 63-state equal census instead has zero stationary cost and eleven distinct orbits, hence eleven necessary departures on a tour using each state once. One orbit can never give that ensemble. These are separate optimization problems for separate report alphabets.

[Beal 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d0451f303016912be60b19a78c582bb9c72a5a32/new/fork-beal/after/joint/REPORT.md) studies the public colour and a supplemented private tag on a common input. [Hidden Return 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2dea1b93648c52dce8ec7322b332930272285d80/new/hidden-return/19/REPORT-19.md) lifts all seventeen using a protected decoder of the live point. [Blueprint 20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9a15a078bf35ac3e6473a85f9567bf7e7d946f79/new/blueprint-lease/REPORT-20.md) charges one capture for repeated scalar requests. None requires that projected calibration itself be the chronological successor. Exposure of the whole history, service of a public label and equality of an update on an edge have different tests.
