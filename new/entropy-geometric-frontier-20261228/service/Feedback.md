# Disclosing the choice without losing equilibrium

## D.1 A controller without a lookup table

Let $t=1/\sqrt2$, the positive solution of the equal-variance equation $t^2=1-t^2$. Assume a stream with the four historical taps accessible before outward issue. Use exactly the paired choice of C.1. If the current sign is hidden until after the choice, or can be altered adversarially afterwards, this construction is inapplicable. We do not add a predictor or a scheduler.

For the new path alone, apply B.4 independently at each occurrence of $(\chi_i,\sigma)$. Select the unique allowed orientation with $\eta_{i'}\sigma$ equal to the next aligned increment. With 128 visits per class the excess is 90, giving 109 aligned and 19 opposed per new row. This realizes the coarse optimum in one lap with 238 switches in the actual order. It does not minimize the number of switches. On a stream with the same limiting four shares, it converges to the absolute entropy equilibrium. The rule knows no phase addresses.

To keep disclosure harmless as well, work locally on an **old** row. Use $z=\eta_i\sigma$ and write $n$ for arrivals so far, $b=\sum z$. Aim for sign means $+t$ among stays and $-t$ among edits in this old orientation. This enforces the same $+t$ orientation on every new row after multiplying by its own $\eta$. If both scores converge to the maximum with these oriented new cells, the same means are necessary on all positive-share subcells by equality in conditional averaging.

The required cumulative edit totals for sign $z$ are uniquely determined up to sublinear error by two equations. Total signed count is $b=t(n-2q)$ and edited signed count is $-tq$. Thus
$$
 q_z(n)=\tfrac14(1-zt)(n-b/t),\qquad z=\pm1 .
$$
The formula is solved from the observations and the chosen equality condition. No input frequency appears. On arrival of $z$, include it in $n,b$ and edit iff the current actual edit count $U_z$ before that decision satisfies
$$
 U_z+1/2 < q_z(n).
$$
Equivalently test the sign of $2n+2zb-8U_z-4-(2b+zn)\sqrt2$ by integer operations and one square comparison with sign checks. This algorithm uses its own delivered-event counters. Selection must actually execute. If it can be refused, re-evaluate the test below with the actual menus. One may reserve a trial increment and commit only on service. Mandatory activation does not follow.

## D.2 Exact deterministic availability, even for a moving demand

At each step there is an interval $[l_j,h_j]$ of permitted binary increments to $U_z$, with endpoints zero or one. The other sign gives $[0,0]$. On its own arrivals forced stay, free choice, forced edit give the three possible menus. Define $q_z(0)=0$ and let $\delta_N$ be the maximum of zero and the two expressions over $0\le i<j\le N$,
$$
 q_z(j)-q_z(i)-\sum_{i<a\le j}h_a,\qquad
 \sum_{i<a\le j}l_a-q_z(j)+q_z(i).
$$
Then tracking to $o(N)$ is possible iff $\delta_N=o(N)$, separately for both signs. The rule above with forced decisions obeyed attains it, with every absolute error at most $\delta_N+1/2$. This is an exact causal criterion even though future demand can go down.

For necessity subtract the tracking errors at the endpoints. For a final shortage go back to the last step not taking the upper increment, or time zero. At that step the rule must have taken zero with shortage at most half. Every subsequent step took the upper increment, giving the bound. For excess go back to the last step not taking the lower increment. The two sign tracks never compete on a single step. This proves the claim. It presumes a specified stream, without guaranteeing what future menu a control decision will induce.

With both choices always available on its own arrivals and limiting $b/n=u$, the condition reduces to $|u|\le t$. Indeed the slope of $q_z$ must be between zero and the available fraction $(1+zu)/2$, giving exactly those inequalities. Conversely linear approximations with $o(N)$ errors also hold uniformly over prefixes through $N$, so every interval shortage is sublinear. For periodic inputs at the historical frequencies all errors are bounded. No convergence assumption is needed for the interval theorem itself.

At the packet $u=1/16$ for all four old rows. They have equal share and the same limiting edit fraction, so new row margins converge to equality. Sign cancellation is preserved pointwise. Both $S+C$ readings therefore converge to $2g(1/\sqrt2)$, and the further defect loss tends to zero. For the periodic input the conditional errors are $O(1/N)$ on positive cells. The gap in either entropy sum is $O(1/N^2)$ since the linear terms at the common tangent cancel. At the first 512 steps the uncalibrated rule makes 235 edits with one pair of new margins off by one. This is **not** an admissible finite optimum under the exact-margin constraint. [The replay](local.py) retains that failure.

If the four identical source proportions are already certified, divide the required edit slope by each sign's arrival slope. This gives exact fractions
$$
 r_+=(17-9\sqrt2)/34,\qquad r_-=(15+7\sqrt2)/30 .
$$
On the $j$th occurrence of a row and sign edit precisely at increases of $\lfloor j r_z+1/2\rfloor$. This second controller is calibrated. All lap margins now agree exactly. On one lap the two counts are nine and fifty, hence the 236-switch construction is attained without a phase table. [The exact comparison](phase.py) uses integer squares. This policy retains additional counts. The observer experiment credits the sign against the new row and edit bit only. Releasing all online counters, the phase index or each actual decision transcript is a further refinement.

## D.3 What must survive reversible reuse

A fixed archived input order is a single known word. If that phase source and a reversible way to access it persist, a controlled permutation can be driven by the phase on the finite lap. This is a supplied reference and control. A known reversible recurring lap cannot implement the irrational limiting law exactly. The local rules above instead use growing counters, or a declared sequence of finite approximants. With the original input records still available each counter update can be reversed using the previous count or the commanded decision. For the uncalibrated controller in particular, incrementing the edit counter is not generally injective unless the branch is recoverable. Keep the branch, or uncompute by recomputing from the retained input prefix. No erasure is assumed.

A sharper resource law holds when the same reader must cope with unknown input order. Fix the entire $(\chi_i,\sigma,j)$ stream, so the second leg remains fixed at each index. In each of the four streams $(\chi_i,\sigma)$ allow all arrangements of 68 aligned and 60 opposed original choices. Preserve the same orientation and the positive 45 optimum at output. There are
$$
 A=\binom{128}{68}^4,\qquad B=\binom{128}{109}^4
$$
input and output histories. If no other record contains these choices, a reversible batch transformation preserving the output sequence needs exactly $\lceil A/B\rceil$ additional states, **199 bits** in fixed binary storage. This holds even if one insists on exactly the minimum edits or exactly the optimal disclosed split. Necessity is counting. For sufficiency connect input and output strings with the specified joint counts in each stream. To go from 68 to 109, flip 41 opposed to aligned for minimum edits, or flip nine aligned and fifty opposed for the disclosed optimum. Each bipartite side has constant positive degree by within-stream permutations. Counting edges from any left subset shows its neighbourhood has size at least $B/A$ times the subset size. Replicate each output $\lceil A/B\rceil$ times and apply the finite marriage theorem. The matching gives an injection, extendible on a sufficiently large finite ambient register. This is a sharp batch capacity statement, with no claim about a streaming circuit of that size.

Across $L$ independent blocks replace $A/B$ by $(A/B)^L$. A bounded closed apparatus cannot handle these arbitrary histories exactly with no exit. Keeping the switch sequence with the output makes the map injective immediately. Feeding back only the delivered sign cannot reconstruct the missing order because it is fixed throughout this test. This distinguishes the information price of changing a command from the cost of retaining a sufficient operational comparison.
