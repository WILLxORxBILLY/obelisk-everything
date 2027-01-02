# Blueprint 35 · Can the interaction expose its own substitute?

**A perfect replica can remain indistinguishable. A serial replica has a necessary intermediate discrepancy. An existing turn can store it in the recipient itself.** The difference between those statements is access to a particular interaction. We can characterize that access exactly for a family with arbitrarily many moving copies, compile a single returning comparison, and give an imitation schedule when access fails.

## 1. Start with a real turn

Work on the E and U installations from the December lineage. E has the eight coordinate vectors. U has grades $(14,13,11,7,16,32,64,128)$ in E coordinates. The supplied ten-case witness in Blueprint 34 gives columns for the original eight. Let $e(v)$ be the XOR of columns selected by grade $v$. On the even columns the charge is $q(v)=|e(v)|/2\bmod 2$. Counting a double occurrence twice gives
$$q(v+w)+q(v)+q(w)=|e(v)\cap e(w)|\bmod 2=B(v,w).$$
This is the use of otherness and charge. The original witness was reconstructed to realize the form. It supplies a consistency check, with no independent claim that this installation is forced. [Foundation.obl](native/Foundation.obl) runs cancellation, change and Force. From actual returned intersections the compiler rebuilds the packed rows $(22,41,73,134,97,146,148,104)$, checks all 256 grades and 65,536 pairings, finds 120 charged grades and 6,720 ordered charged hits. The native port declarations use the independently pinned form after this agreement check.

The F18 grade action is $T_u v=v+B(u,v)u$. Alternation gives $T_u^2=1$ and $B(u,T_u v)=B(u,v)$. A charged actor preserves charge by polarization. Take $x=p_0,y=p_1$ and pay one successful `produce(p0,p1)` for $a=x+y$ of charge one. In both installations $a=3$. On $x,y,a$ all distinct pairs are positive. A turn fixes its actor and exchanges the other two. The interpreter yields the following table with the indicated row acting on the column.

| Acting grade | $x$ | $y$ | $a$ |
|---|---|---|---|
|$x$|$x$|$a$|$y$|
|$y$|$a$|$y$|$x$|
|$a$|$y$|$x$|$a$|

Call $T_a$ the pulse. This is a name for an ordinary turn. It requires an actual operand and invocation. Call $x$ old and $y$ moved.

## 2. The exact negative result

Fix what the receiver can offer and what comes back at **every** boundary, including availability, refusal, restoration, signs and any exposed activity record. Treat a step as deterministic after resolving inputs, and allow an agreed coupling of those inputs. Two initial states agree on all pointwise resolved futures iff they belong to a relation pairing equal current replies and related successors for every offered step. For necessity take agreement on every word, inspect words of length one and prefix each suffix by the step. Sufficiency follows by induction, including a finite adaptive experiment choosing its next offer from the observed prefix. [Diagonal.lean](lean/Diagonal.lean) proves both directions and adaptive preservation. For hidden choices, one mimicking run per experiment suffices to defeat guaranteed separation. Pointwise equality for all coupled resolutions is the stronger statement used here.

Apply this to a shared resident and a bank of copies in the same state. When the interface admits replication of every local change and return before the next visible boundary, relate $s$ to $(s,\ldots,s)$. The shared site computes once. The copies compute independently, using matched inputs, and return equal replies. The diagonal is closed. Joint computations on these equal visible values agree by substitution. This includes reversal with matched records. Extra Boolean logic, more repetitions, or signed word evaluation cannot break it. Counting the extra internal writes would break the hypothesis by exposing an additional observation. Replication can cost more physical work even when it has no observable cost.

This gives an admitted countermodel to unconditional identification. It covers **synchronized substitution**, including a substitute allowed to mirror a marking operation. It does not grant that ability against genuinely exclusive writes. For a fixed finite observation bank the exact test is disjointness of the two sets of attainable transcripts. Equivalently the source bit is constant on every nonempty transcript fibre. An empty fibre supplies no evidence. Force over the collided fibre returns free. No probability or prevalence is involved.

### A failure even with a changing Graph

[The named Graph audit](alias/AUDIT.md) proves the complete collision criterion for one effective turn. At recipient $j$, actor $i$ toggles precisely the star from $j$ to $N(i)\setminus\{j\}$. Distinct nonempty stars coincide only for the same centre with equal actor rows or for the single edge between two candidate centres with both corresponding neighbourhoods exactly those centres. Empty stars also collide. The named E and U deltas identify all 24 and 40 positive directed requests **under the single-request promise**. Adding an equal actor at a separate address permits a different actor with the same nonzero delta, value, product, target and inverse. Four named slots are necessary and sufficient for that nonzero, same-recipient ambiguity.

The audit also attains the one-preparation, one-bit repair if only one candidate can be marked and the trial is bound to the resulting current value. Its uniform inverse uses the actual resulting triple. Mirroring the preparation defeats it. A declared endpoint that reveals the source answers a different question. No such endpoint is extracted from a generated grade here.

## 3. The gap forced by a serial change

Suppose two initially equal residents are distinct, aligned in one comparison space and updated **one target at a time**. At the first effective change to either from $v$,
$$ B(v,T_u v)=B(u,v)^2=1.$$
This holds for every effective actor, even when the route later detours. Two views of the same resident always compare with themselves and give zero. Thus the first effective serial write creates a positive pair. It need not create a recorded comparison. An observer permitted only before and after the two writes may see zero both times. The joint chart, seriality, initial equality and access to current versions are essential qualifications.

### The recipient can be the receipt

At an accessible cut let $L,R\in\{x,y\}$. Issue **one** turn of the current left on the current right. If equal the right stays on the two-grade orbit. Otherwise it becomes $a$. All future pulses preserve the orbit and fix $a$. For arbitrary $j\ge0$,
$$ 1+B(a,T_a^j T_L R)=[L\ne R]. $$
No read, blank register or decision at the cut is needed. The stored difference is a physical distinction of the resulting grade in the declared profile model. For E, left 2 and right 1 produce 3. The late pulse by 3 leaves 3. Two views already at 2 give 2. Repeating the same contact can erase the marker. Unrestricted later actors can also erase it. The continuation restriction is part of the theorem.

Without any contact or equivalent capture a delayed and an early schedule can finish with both values moved. Zero writes cannot leave this historical evidence under arbitrary subsequent pulses. Among idle, self, pivot and live left acting on the right, Core finds the live left as the unique one-turn solution for the terminal pivot read. The future record has two classes under further pulses and this read. Allow all three actors and the orbit splits, since $T_x$ sends $y$ to the marker and fixes $x$. The three grades are then necessary and sufficient.

If neither input may change, install a separate scratch at $a$. The two successive actions by $L,R$ give $T_R T_L a=a$ for equal inputs and $R$ otherwise. The same pivot comparison now has positive polarity. Two such one-actor writes are necessary as a single one ignores one of the two independent inputs. The versions must match across the two reads. A genuine common pulse between the two reads can otherwise give a false positive. Rust constructs this failure for all 6,720 charged openings. Reverse in opposite order with the original actor versions.

### Many views

At a stable cut with $n$ independent bits, equality observations are edge XORs. Silence forces unanimity iff the selected graph is connected. A disconnected component can be flipped. Even an adaptive strategy needs $n-1$ edges on the silent branch. A directed star attains this in place using an unchanged centre and one turn per leaf, then $n-1$ pivot comparisons after any pulses. Their pattern gives all relative bits. A common flip is invisible.

There is a stronger time-dependent invariant. Interleave arbitrary pulses and directed contacts, targeting each site by at most one contact. Compare with the mathematical history omitting contacts and keeping pulses. A marker exists at the end iff some contact would have seen unequal bits in that comparison history. Before the first such contact every cross is silent. Its target then becomes a marker, cannot be retargeted, and is fixed by every remaining pulse. This proves both directions and explains the retargeting counterexample. [Relay.lean](lean/Relay.lean) proves the list theorem, reachability and grade inversion. A bank-wide read can find the marker. It need not be at the end of a path.

## 4. How the algorithm actually generated the answer

Following [Algorithm §§2.2–2.4 and 4.1](inputs/ALGORITHM.md), the supplied problem is a distinction on admitted continuations. Neither a true-source instruction nor a prewritten transition oracle enters the solution.

1. [compiler.py](compiler.py) runs the unchanged interpreter on the two installations, identifies grades by comparison columns of actual `turn` outputs, and submits the recovered actions to Swift Core. The pulse-only closure, full closure and diagonal collision are separate calls. It runs the compiled composition on all nine pairs. The mirror record fails on cases 0 and 2.
2. Finite repair searches the allowed writes over both possible tails and decodes its selected result. Native `derive` independently returns `other(bit(1), read(0))`. The checks include `covers`, positive and free `force`, double contact, cleaning and the partial observations that lose the distinction.
3. The [time-window reduction](TEMPORAL.md) replaces exponential schedule enumeration with a path or a constructive evasion. Core independently discovers the required probes on the five-site case, with and without corruption. The chosen paths generate the actual reader. Its optimal Boolean cost is proved separately.
4. [race.py](race.py) obtains a larger action space from a second set of real native comparisons. Swift closes it, and the compiler executes the resulting ten action decoders to build its search edges. The [live relay](RACE.md) is synthesized from these edges. Python performs graph search, Rust performs a separate shortest-path check, and Lean checks the generated word and its all-length propagation. Calling these searches a new `.obl` instruction would misstate the implementation.

**What is forced.** The first serial discrepancy, the stable marker under the declared tail, the minimum access criterion, and the propagation theorem below. **What is supplied.** Occupation, a common chart, declared legal requests, binding to current versions, and the opportunities at which the program can act. **Minimum repair.** For the diagonal obstruction some operation must leave that relation in observable future behaviour. The next two sections price this exactly in two specific interfaces. **Next irreducible question.** Which installation law would itself oblige an offered contact to occur in the separating interval? A stopped run and a complete mirror remain admitted if that obligation is absent.
