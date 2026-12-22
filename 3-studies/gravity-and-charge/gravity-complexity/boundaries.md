# When do passive counters determine the packet total?

A candidate packet either fires once or stays silent. The known binary incidence matrix $A$ has one column per packet and one row per counter. Each counter reports the **exact integer sum** one, with no packet identifiers, signs or arrival times. A supplied binary history $x_0$ satisfies $Ax_0=\mathbf 1$. It witnesses feasibility. The actual history may be any binary $x$ with the same readings.

The question is whether all such histories have the same $k=\sum_j x_j$. At fixed $n>0$ this is equivalent to agreement on the [neutral coefficient](prediction.md) $u=k/n$ at unit gain. There are no further restrictions on histories. In particular, an unobserved packet of degree zero can always be toggled, immediately giving ambiguity.

## Count incidences

If all packets touch exactly $d>0$ distinct counters and there are $R$ counters, then $dk=R$. This holds for arbitrary counter arity. More generally, if rational weights $w$ solve $A^T w=\mathbf 1$, then $k=w^T Ax=\sum_i w_i$. Linear elimination checks this sufficient condition. For a weighted total $a^T x$, the corresponding test is $A^T w=a$.

**Joint and split readings differ.** Joint readings count every firing at every incident counter. If packets have degrees two and three only, they give $2k_2+3k_3=R$, where $k_d$ counts fired packets of degree $d$. If each counter also reports separate counts by packet degree, sum each channel and divide by its degree to recover both totals. Likewise at common degree, readings split by early and late arrival, or by sign, recover the corresponding subtotals. Knowing these attributes of the *candidates* alone leaves open which ones fired.

## At most two counters per packet

Assume positive packet degrees. Make the counters vertices of a graph. A two-counter packet is an edge. Mark each vertex that has an available one-counter packet. The unmarked vertices are required.

Fired edges form a matching $M$ covering every required vertex. Conversely any such matching extends to a history by firing one singleton at each unmatched vertex. Parallel edges and multiple singleton choices have no effect on the possible totals. Thus

$$
k=|M|+(R-2|M|)=R-|M|.
$$

Compute two maximum-weight matchings with edge weights $(R+1)c(e)+1$ and $(R+1)c(e)-1$, where $c(e)$ counts required endpoints. Covering one more required vertex outweighs any change in matching size. Feasibility guarantees both optima cover them all. The two runs therefore maximize and minimize cardinality among admissible matchings. Equality of the sizes decides agreement in polynomial time by [Edmonds' weighted matching algorithm](https://www.math.u-szeged.hu/~hajnal/courses/MSc_Optimalizalas/Edmonds.pdf#page=1).

## At most two packets per counter

Now use packets as vertices, with no upper bound on packet degree. A one-input counter fixes its packet to one. A two-input counter requires opposite bits on its endpoints. Within each connected component a valid assignment is the baseline or its bitwise complement, since changing one bit forces every neighbor to change. A fixed bit rules out the complement. Every remaining component flips independently.

Agreement holds exactly when each freely flippable component contains as many baseline ones as zeros. A graph traversal suffices. The same test works for any weighted total by comparing the two weight sums on each component.

## What extra information would settle the question?

With one packet touching two counters and a separate singleton available at each, the readings $(1,1)$ permit either one firing or two. Even a processor with every counter and unlimited time cannot tell which occurred. A designated valid baseline can be the same in both worlds. Reading a packet identity at each hit would let the processor count distinct firings directly. In the [uniform prediction](prediction.md), a calibrated local measurement of $u$ would also reveal $k=nu$.

The counter problem asks whether the data force agreement. Choosing the true history, measuring the mixed table and enforcing a physical update rule are separate tasks. A polynomial decision procedure would supply no missing observation.
