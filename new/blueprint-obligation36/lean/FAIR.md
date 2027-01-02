# Exact silent recurrence in Lean

[Fair.lean](Fair.lean) uses only Lean 4.36.0 and Std. From the Blueprint 36 directory run

~~~sh
lean lean/Fair.lean
~~~

The checked run exited 0 without warnings or admitted goals. The ten `#print axioms` reports list only standard Lean dependencies from `propext`, `Quot.sound` and `Classical.choice`.

## Which trajectories must separate?

Include the true registers, versions and any control information constraining the future in a state. An edge is a triple of source state, action label and destination state. Let $G$ retain exactly those legal edges that evade the specified separation. In a two-world product this can mean matching exposed replies, with any other legal conditions imposed on the paired transition. Include any earlier receipt needed to determine separation at a later step in the state. No test in the theorem establishes that a proposed graph is physically installed.

The state set has a supplied exhaustive finite list. Action labels may be arbitrary. A finite list $R$ consists of pairs of edge predicates $(P,Q)$. Each pair **requires** that if $P$ holds infinitely often then $Q$ holds infinitely often. Choosing $P$ always true requires a colour $Q$ infinitely often. A source-state trigger can require particular enabled opportunities from that state. An unconditional requirement on a command label can be met at different hidden states. The latter need not imply the former.

`exactRegion` and `exactLasso` prove equivalence of three statements.

1. There is an infinite path in $G$ from the initial state meeting every requirement.
2. There is a reachable nonempty strongly connected edge support $H$ inside $G$ such that if any edge of $H$ satisfies $P$, some edge of $H$ satisfies $Q$, for every pair in $R$.
3. There is a finite stem in $G$ followed by a nonempty closed walk in $G$ such that each trigger seen on that walk has a corresponding response on it. Repeating this walk forever witnesses avoidance.

A strongly connected support here has a centre accessible from the launch, with paths in the support from that centre to the source of each edge and from its destination back to the centre. With conditional requirements a proper subgraph of a maximal strongly connected component may be needed. For instance, let one state have two self-loops labelled $a,b$. Require that infinitely many $a$ events imply infinitely many $c$ events, and offer no $c$. The whole edge set fails the test, yet the $b$ loop alone passes it. With only unconditional colours, enlarging an admissible support inside a component cannot destroy a response.

**Proof structure.** By induction on a finite list, `cutoff` discards all finitely recurring states and triggers from a sufficiently late tail. `recurrent` uses the edges actually traversed there. Their endpoints return to the centre by recurrence. For each trigger the required response occurs on a tail edge. `tour` and `extract` build a finite closed walk through a chosen edge and all required response edges, using the actual connecting walks. All trigger tests refer to the support, so detours cannot create unsatisfied triggers. `repeatLoop` uses the stem followed by a modular index into the closed walk. The seam works because its terminal and initial states agree. A predicate holds infinitely often exactly when it occurs on that walk. A finite span in the formalization stores a length and two functions. Only states through the endpoint and actions strictly before the endpoint are inspected.

The equivalence covers an empty requirement list. It still requires a positive-length cycle. An execution that may stop is a separate issue. If arbitrary stopping is legal, even the zero-step history is admissible. If only maximal paths count, a finite evading path must end where **no legal edge at all** is available. A vertex with only separating exits is not such a dead end.

## What return access changes

`reversible` takes an exhaustive finite list of all legal edges $F$, a silent subgraph $G$ of $F$, and a launch $x$. Every state reachable from $x$ in $F$ must admit a legal return to $x$. This holds for a fully inverse-closed installation, and also allows a return to use several actions. A reversible grade formula by itself does not imply that the actual legal controller allows that return.

For **each legal edge** $(u,a,v)$ require that if source $u$ recurs infinitely often, that exact edge occurs infinitely often. Under these requirements an infinite silent run exists exactly if

* $x$ has at least one legal outgoing edge, and
* every legal edge out of every legally reachable state belongs to $G$.

Indeed, `saturated` shows that every active source in the recurrent support must use all its legal outgoing edges. Each target also has an outgoing edge in the support by strong connectivity. The set of active sources is therefore closed under all legal transitions. The return path puts $x$ in that set, so it contains every reachable state. Conversely `complete` uses all legal edges at reachable states as the required support. It is nonempty by the first condition, silent by the second, strongly connected by return access and fair by construction.

Thus a reachable separating edge forces separation on every infinite run satisfying this exact requirement. In a live returning graph, applying the converse to $G=F$ gives at least one infinite fair run without imposing avoidance. This avoids a vacuous positive inference. The theorem supplies no bound on how many times a finite silent loop may be repeated before taking the separating edge. It derives neither the occurrence of an infinite run nor the fairness requirement from the language.

The arguments specialize the usual finite-state recurrence and generalized Streett acceptance test. Their purpose is to expose precisely which occurrence obligation would convert possibility into inevitability for the declared installation. They introduce no native word, time source, probability or physical verifier.
