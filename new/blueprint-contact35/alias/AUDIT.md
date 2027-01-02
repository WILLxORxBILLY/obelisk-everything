# What one named Graph cut proves

[Twins in E](SameCut.obl) · [Twins in U](SameCutU.obl) · [Three-port controls](Minimal.obl) · [Checker](check.py) · [Exact output](replay.log)

## A collision even when the raw Graph changes

Assume that a fixed set of named slots has a symmetric loopless comparison matrix $G$. One positive three-argument turn at actor $i$ and recipient $j$ changes exactly the undirected edges
$$\Delta(i,j)=\{\{j,k\}: k\in N(i)\setminus\{j\}\}.$$
Here $N(i)$ is the set of neighbours *before* the turn. The two rows at each toggled edge change symmetrically. This follows from the interpreter loop, or by expanding the Gram matrix after replacing the recipient by its sum with the actor.

**Complete classification.** Two distinct positive requests give the same output Graph precisely in these cases.

1. Both actors have degree one, giving empty deltas. A silent request or omission can also give this Graph.
2. For nonempty deltas and the same recipient, the actors have equal rows.
3. For nonempty deltas and distinct recipients $j,v$, both actor neighbourhoods equal $\{j,v\}$. The two actors can coincide.

Indeed an empty star has no edges. For a nonempty star with known centre, adding the centre back to the leaves recovers the actor neighbourhood. If distinct proposed centres occur, each edge in the difference must touch both of them, so there is just the single edge between those centres. All three converses follow by substitution. This criterion uses named, aligned pre/post Graph output and a single positive request. It does not infer whether a request happened from an unchanged Graph.

On the original E and U installations, rows are pairwise distinct and each degree is at least three. Thus the raw named pre/post Graph, if available under that promise, distinguishes all 24 and 40 directed positive requests respectively. A known recipient together with equal actor rows breaks identifiability even at nonzero delta. This needs at least four named vertices since two equal actors are nonadjacent and must share two distinct neighbours. The complete bipartite graph on two pairs attains four. Three names suffice for a nonzero delta with *different* recipients, as [Minimal](Minimal.obl) shows. In that example the named vector of live profiles separates the two recipient updates despite identical Graphs. A stale comparison still reads zero at the changed edge. The same file shows an effective leaf-actor turn with unchanged Graph.

## A minimal active test and its exact failure

Add one explicit ninth port $p_8$ carrying the grade of $p_0$ to each original bank. The extra occupation is supplied. Let $b=p_0$, $c=p_8$ both have grade $v$, and $p_1$ have grade $x$. Then $B(v,x)=1$. Compare the trial $b\to p_1$ with $c\to p_1$. The same target changes to $x+v$ in both trials. The actor profiles, hit, product, target, full pre/post Graph and undo agree, including every other named slot. This is a one-write collision without requiring a delayed second update. If signs are added with identical initial actor signs and the same sign rule on values, the same equality follows by substitution. The native trials here test grades. Which actor's address appeared in the instruction would answer the question directly if supplied. It is excluded from the disputed observation. The comparison target in the fixture comes from literal endpoint incidence, independently of the trial result.

**One-sided writable access suffices.** While $x$ is actually present, turn $c$ by $x$ once. Now $c=v+x$, and both actors still hit $x$. On the two possible single source-bound trials the target becomes respectively $y=x+v$ and $y=v$. The scalar $B(b,y)$ is one and zero respectively. Native Force certifies both answers and derive returns the single reading. A single preparatory turn and a single reported bit are individually necessary and sufficient *within this experiment* if the unprepared service exposes only values, products, profiles and the raw Graph, the disputed trial is fixed, and no independent nominal source report is admitted. The original collision rules out zero preparation. Two possibilities rule out zero communicated bits. This is an exact noiseless result. It needs separate access to $c$, a fixed identity of the disputed source, and actual use of the current marked value. Neither occupancy nor that coupling follows from scalar comparison.

**Uniform profile inverse.** From the current triple alone, compute
$$x=b+c,\quad a=x+y,\quad x'=T_a(y),\quad c'=T_{x'}(c).$$
Here $a$ is the actual used grade, $B(a,y)=1$, hence $x'=x$ and $c'=v$. Both branches use this same expression with two XORs and two inverse grade turns. The choice bit must be retained to separate the two histories after unmarking. The mutable-address Graph audit performs the corresponding explicit inverse in each branch. No generated $a$ becomes a named Graph operand. Per branch there are four logical grade turns including preparation and reversal, one decisive comparison and two XORs. The separate Graph cross-check uses four named turns. The positive product in the unprepared control is an additional paid produce per trial, unused in the repair.

**Mirroring breaks the test.** If both proposed actors receive the preparation, they both have grade $v+x$. Either trial gives $y=v$. The *changed* Graph is again identical in both trials. The native echo control refutes coverage. If the trial ignores the prepared state and reads the original named profiles, both answers likewise coincide. No address is carried through a hidden update by this construction.

## Native semantics

The [pinned engine manifest](../../blueprint-dec21/archive/engine.sha256) identifies the Rust sources. Line numbers refer to those bytes.

* In engine.rs 482–561 and 1214–1261, bare ports read the original comparison space. A probe on a line case instead reads nominal endpoint membership. With the left alternatives $p_5\to p_0$ and $p_5\to p_8$, only the former can compose with $p_0\to p_1$. In the closed three-line case, including the successful result, the common left endpoint fails reuse by permission mismatch. Reading the actual junction suffices. These are existing nominal observations. Supplying the correct source line is an extra binding condition.
* In engine.rs 1341–1376 the three-argument turn returns a fresh Graph. The two-argument turn returns a Profile. A Graph is serializable by the caller (3433 onward). It has no direct scalar comparison in the dictionary. The checker rejects Graph comparison, generated Graph actors and generated line endpoints. An explicit current profile is therefore essential. The run compares these two lanes independently.
* Production in engine.rs 1434–1448 returns a Profile from the two supplied values. Witness reads coordinate line data. Composition checks nominal junctions. Signed enactment at 1536 onward operates on supplied words. Compile and reuse refine supplied cases by their enabled actions and observations. None of these automatically extracts the historical actor address of an equal-value positive request.

Run `python3 -B alias/check.py` with `OBL` set to the pinned interpreter. The checker runs the three original programs and all 36 individually inverted judgments, including the permission mismatch, plus three rejected interface casts. It independently evaluates the Gram update and the criterion for all labelled simple graphs through five vertices starting at two. This census is a control for the written proof.
