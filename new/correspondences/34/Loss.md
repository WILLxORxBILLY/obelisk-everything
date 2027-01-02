# Where exact detection must lose information

What changes if we insist on finite memory and remove the excess bound? Consider the same graph and terminal test as in [Orbit](Orbit.md), now with deterministic maps that need not be injective. Work on the **interval graph** of all shortest paths with both directions of its edges. All walks in that graph must be classified. Reaching t does not end an experiment until a cut is taken. If the apparatus forces immediate termination there, the walk model changes.

Specify a set J of directed edges on which the update must be a permutation. Other directed edges may also be reversible. Let H be the maximum number of **downward** steps along a directed J-walk starting anywhere, with H infinite if unbounded. Count the empty walk too.

**Exact tradeoff.** A finite M-state detector accepting precisely shortest walks exists iff

$$\boxed{J\text{ is acyclic and } M\ge 2+H.}$$

This includes the case of requiring reversibility in arbitrary directions on a large part of the graph. It measures the number of available states, without an additional accessible record.

**Necessity.** At each v let $G_v$ and $B_v$ be the sets of side states reached by shortest and strictly longer prefixes from s. Both are nonempty, since one can insert a bounce. They are disjoint by testing a shortest suffix from v. Set $b_v=|B_v|$, so $1\le b_v\le M-1$. An upward injection v to w must have $b_w\ge b_v$, since bad prefixes stay bad. A downward injection v to w must have $b_w\ge b_v+1$, since even a good prefix becomes bad and those images cannot merge. Telescope along any J-walk. Every nonempty directed cycle in this graph has a descent, proving both conditions.

**Sufficiency.** For acyclic J reserve at v a block of $1+$ the maximum number of descents along any J-path **ending** there for the bad states, and one further state zero for good. Start in zero. On each required upward edge send zero to zero and inject the bad block into the next bad block. On a required downward edge inject zero and the entire bad block into the next bad block. There is enough room by the defining path inequality. Extend each partial injection arbitrarily to a permutation on M states. On remaining edges keep zero only on good upward transitions and send everything else to one reserved bad state at the destination. Induction on walk length now proves that the terminal zero test works. Some reserved states may be unused. A topological pass computes all block sizes in linear graph time, followed by at most M table entries per directed edge. ∎

### Consequences

* At least one direction of **each** undirected interval edge must be noninjective. With two states the upward tables are forced to carry good to good and bad to bad, and **each downward table must merge both into bad**. This is unique up to relabelling at each vertex. A two-state irreversible flag therefore attains both the minimum number of states and minimum number of noninjective tables. These statements concern logical injectivity, without inferring heat or a thermodynamic law.
* Requiring only the descending direction of every edge to be reversible already costs exactly $D+2$ states, even allowing arbitrary ascending maps. Unlike the unary result of [33](../33/Meter.md), this price arises under directed feedback. Requiring only upward reversibility costs two. Requiring both directions of even one interval edge costs infinitely many. If the goal is merely to maximize the number of reversible edge tables, orient each edge once. The formula gives the memory penalty for the chosen orientation.
* For an n-cube between opposite corners there are $n2^{n-1}$ necessary noninjective directions. With two states the rule simply sets the flag if a toggled coordinate was already on. This presumes knowledge of that coordinate. For the **n-window singleton task** we need even less. With an independently coupled OR bit, update
  $$b\gets b\lor B(q,z)$$
  on each delivery before the turn and keep the bit across resets. Under 33 saturation the second turn of every non-singleton window sets it, and the first never does. Nonempty windows are guaranteed by rank. Thus zero certifies **exactly one** per window at *unbounded* excess without knowing the basis. A one-state rule fails by triplication. In original Boolean operations OR is the XOR of the two inputs and their product, obtained with other and change. Overwriting the old b is a separate irreversible operation, and a computed stream of prefixes requires the very event access at issue.
* Reversible implementation with a finite unreleased environment only moves the obstruction. Include all that environment in the side state and apply the bounce theorem. Even if the receiver reads only one flag bit, accommodating slack $2h$ takes at least $h+1$ states in the joint reversible system. An infinite log, reset into an outside sink or trusted inhibition of an edge changes the hypotheses.

[The independent check](loss.py) enumerates all 256 required-direction sets on a diamond and every deterministic two-state table, allowing both possible accepting labels. It separately constructs and explores the reachable good/bad product of each feasible larger detector until closure. A single positive or negative walk sample would not check the unbounded specification.

### How much of the incoming payload must survive?

Allow d distinct inputs. Require exact detection on every walk and exact decoding of the input on every shortest walk. For acyclic J the minimum becomes

$$M=d(1+H)+1.$$

Indeed every good block has at least d states by a common shortest suffix, so the descent inequality gains d instead of one. A bad block needs at least one state. Reserve d good states per vertex and $1+dH_v$ bad ones, where $H_v$ is the largest descent count ending at v. Preserve good labels on ascents and use the same injection construction on required directions. Other bad transitions may collapse to one state. This gives the matching upper bound.

If the input must be decoded even on **every rejected walk**, the minimum is instead $d(2+H)$. A single bad prefix and common suffix now demand at least d distinct bad states at each vertex. Carrying d disjoint copies of the binary-decision construction suffices. Both variants remain impossible at finite M for cyclic J. These are deterministic memory laws with only a terminal readout. This isolates the cost of keeping source *data* even on failed acquisitions. No value label identifies a physical bearer.
