# What it costs to learn the future in one run

**Finding F0.** For total F18 turns with individual positive prices, one fixed word simultaneously achieves the minimum cost on every branch of any exact deterministic interrogation of an affine population. The price is the weight of a minimum basis of observable comparison rows, with weights given by shortest routes to the sensors. This is a written extension of [the unit-cost result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/participation/reach/README.md#L5-L77). The [affine window calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/reduction/cost/README.md#L9-L86) treats neighbouring F19 rewrites. The basis argument is standard linear algebra. No external priority claim.

## Contract

Use a finite binary vector space with alternating bilinear $B$. Write $\ell_b(x)=B(b,x)$. The initial population is the entire known affine set $x_0+K$, meaning each point is admissible. Read the fixed sensor rows $S$ at time zero and after each command. All finite words over a fixed bank $A$ are legal, each letter $a$ acts by $T_a x=x+\ell_a(x)a$ and costs $c_a>0$ even when silent. No hit flag. No state reset. Keep the transcript and do classical inference for free. The task is to determine the **initial** class under all future sensor queries, not to restore the target or minimize storage.

Give sensors distance zero. A route starts at an actor and ends at a sensor, with positive comparisons along the way and only actors in between. Its price sums the costs of turns at all vertices except the terminal sensor. Let $d(a)$ be the minimum, infinity if unreachable. An actor already read is at distance zero. For a threshold $t$, let $r_{<t}$ be the rank of the rows at distances strictly below $t$ restricted to **directions** $K$. Write $r_\infty$ for the rank of all finite-distance rows and $r_{\le t}$ for inclusive rank.

## Theorem and proof

The optimum is

$$C=\int_0^\infty(r_\infty-r_{<t})\,dt
=\sum_{d<\infty} d\, (r_{\le d}-r_{<d}).$$

The sum is over distinct distances. The integral is a finite staircase. Restriction to $K$ is only for computing initial information. Distances use the original actor incidence, even for dependent rows.

**1. Which distinctions can reach the view?** For any two starts follow the same word. The current discrepancy at $b$ is updated by adding $B(b,a)$ times the discrepancy at $a$. Consequently equal readings of every reachable actor and sensor stay equal there. Conversely, distinguish a pair by taking a least-distance differing row and running its cheapest route, farthest first. Every intermediate row initially agrees. The path has no chord, since a shortcut would save strictly positive cost. The discrepancy propagates to the sensor. Equivalently, the final reading pulled back to the block's input equals its first actor row plus a combination of strictly closer rows. This follows by expanding the sensor backwards through the path, adding each predecessor once. Thus the future classes are exactly the attained joint rows and there are $2^{r_\infty}$ of them. The extra fixed-length record needed beyond the initial display has $r_\infty-r_{\le0}$ bits if freely installable.

**2. A bound on each adaptive branch.** Freeze the chronological word on an actual terminating branch. For $t>0$ give an analyst all initial rows at distance below $t$. Log one current pre-turn bit for each occurrence of $a$ satisfying

$$d(a)-c_a<t\le d(a)<\infty.$$

This data simulates every reading inside the threshold throughout the word. A turn touching an inner row $b$ has $d(a)\le c_a+d(b)$, so its bit is either already inside or logged. A disconnected actor cannot touch the inner rows. In particular two starts agreeing on the granted data follow the same sensor transcript and hence the same adaptive branch.

All log rows for the frozen word are linear on the initial space. If there were fewer than $r_\infty-r_{<t}$ entries, their common kernel in $K$ together with the inner rows would contain a difference visible in the eventual quotient. Adding this difference to the actual branch input is allowed and produces an indistinguishable rival on that branch. This contradicts success. Integrate the bound. Each occurrence contributes over an interval of length at most its own cost, so this branch costs at least $C$. No probability or common stopping time was assumed.

**3. Attainment without resetting.** Sort rows by distance. Retain each row increasing restricted rank. After the free sensor rows, run the cheapest route of each retained actor. Every earlier block used only actors whose initial values are now known, including dependent ones via the given affine offset. Pulling a row back through that prefix changes it by a sum of those known rows. In the current block the final sensor therefore gives precisely the desired initial bit up to known terms by step 1. Equal-distance ties are harmless because every internal vertex is strictly closer. The total price is the sum above. Equivalently every basis must take at least $r_\infty-r_{<t}$ rows of price at least $t$, and this basis meets all those inequalities.

## A four-site audit and a broken hypothesis

On the path $q-a-b-c$ with adjacency as the pairing, read only $q$. Prices $(2,3,5)$ give distances $(2,5,10)$ and ranks $1,2,3,4$. Price **17** buys the word `a · ba · cba`. With equal unit prices the same word costs six. A single pair differing only at $c$ costs ten to separate, three at unit prices. The six-turn sequence costs $3c_a+2c_b+c_c$. For example, after five turns zero and $q+b$ still agree on every displayed bit. With readings $u,v,w,t$ at prefix lengths $0,1,3,6$, the initial four readings are $u,u+v,v+w,w+t$. [Native trial](Path.obl) and [receipt](native.json) use case indices 0 and 5 for this collision.

**N0. Remove the affine promise.** In standard paired coordinates, take sensor 1 and actors $a,b,c=2,6,10$ (integer bit masks, low bit first). All three hit the sensor. The four input masks $0,1,5,13$ give sensor zero and triples $000,100,110,111$. At unit cost the shortest fixed word costs three. Any two turns concern at most two initial actor readings because each update is a linear combination of the commanded rows and the sensor. Every omitted coordinate has a pair differing only there. Three distinct letters recover the triple by subtracting known earlier updates. **Adaptive cost is two.** Test $b$ first. For answer zero test $a$, otherwise test $c$, correcting by the known first bit. One binary read cannot separate four possibilities. This is minimal by support size for a strict adaptive worst-case saving with a common initial display and unit costs. With at most three classes, after the first informative step at most one child still needs work, so its suffix can be used on every branch. This uses total commands and free retention of earlier readings. In step 2 above, the illicit operation on a sparse population would be adding an arbitrary kernel difference.

## Verification scope

[Cut.lean](Cut.lean) proves simulation for a finite-valued natural distance assignment obeying the route inequality, an interval width bound, the concrete distance inequalities and the decoder. The written rank, real integration and optimality arguments extend beyond that formalization. [test.py](test.py) compares constructive cost to Dijkstra search on the remaining live difference spaces. The latter computes the largest invisible invariant subset on the **ambient** space before intersecting with the initial promise. It checks the nonaffine example separately. [Exact output](exact.json) counts runs, including repeated parameters. No tests here measure physical time or show that a command executes autonomously.
