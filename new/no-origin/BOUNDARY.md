# Exactly what a finite local law must add

## Two independent obstructions

A local description specifies complete contexts and permitted next contexts. It may encode anonymous tables, a finite controller, finite register and finitely many recent observations. Assume concatenation at matching complete contexts, discrete consecutive transitions, and no global boundary requirement. A move here counts as an act. If silent motions are allowed this theorem applies to the chain of acts only after proving the proposed context graph correctly describes that projection. There is no presumption that static Obelisk supplies a time graph.

1. **Erasure.** When every condition on performances is satisfied with none, even a unique admissible hit can be left unperformed. All static formulas keep their values. A static assertion of distinct ends or a positive comparison cannot imply a token.
2. **Repetition.** Whenever a complete context repeats on a positive segment, that segment can tile a history backwards without a first act. On a finite graph with K contexts, any path with at least K hits repeats by pigeonhole. Thus **any finite local law that admits arbitrarily long runs admits a beginningless run**. This holds even for a new finite alphabet of records or an arbitrary fixed finite lookback. A one-sided initialization convention or a special global acceptance condition changes the hypothesis.

Both constructions are concrete. The first keeps all incidence data and uses the empty relation. The second works even for purely active runs. In particular requiring activity alone leaves repetition intact.

## An exact conditional first-act criterion

Add the requirement that **actual histories are maximal at both ends** among permitted paths, including singleton paths, and allow finite chains, rays in either direction and two-sided chains. The actual system and this requirement are independent inputs. In a finite context graph the following are equivalent.

* Every maximal history contains an actual first transition.
* The graph is acyclic and has no isolated context.

An isolated context gives a maximal singleton. A positive directed cycle repeated both ways gives a maximal two-sided history. Conversely acyclicity bounds the length by K−1. Every maximal path is then finite, and a singleton can be maximal only at an isolated context. A positive finite path has a first hit. This proof does not designate an initial vertex. Without maximality every context permits an empty history, including in an acyclic nonisolated graph. Without an actual instance a classification of models remains a conditional statement.

Equivalently one can rank contexts by the maximum length of an incoming path. Rank strictly increases at every hit, so a given rank bounds the past. A lower-bounded real quantity with arbitrarily small increments would not suffice. Acyclicity alone on an infinite graph also fails, as witnessed by successive integers on the whole integer line.

## Sharp cost on the actual relation

Restrict changes of law to removing directed anonymous shape transitions, with no new contexts. The graph derived from turn is symmetric. Every loop must go and at least one direction of every nonloop pair must go. On a component with more than one shape this is sharp. Pick a total order and keep every increasing direction. Each shape retains at least one incident edge, and a strict increase prevents recurrence. This charges distinct directed shape transitions, counting a loop once and each parallel family once.

In the cube component exactly **10,942 of the 21,884 visible directions** must go at minimum, in addition to all 759 loops. In the full eight-port universe five isolated shapes remain after loop removal. No deletion-only law meets the criterion on all of them. Excluding zero alone still leaves the other four matching shapes.

Even minimizing deletions and demanding a unique source **cannot select an origin**. For any proposed shape order by increasing undirected distance from it, breaking equal-distance ties by an auxiliary total order. Orient every edge forward. Each other shape has a neighbour closer to the proposed source and hence an incoming edge. The construction has optimal cost for every choice of source. [orientation.py](orientation.py) checks all 1,242 choices with a breadth-first order. [Orient.obl](data/Orient.obl) demonstrates the one-edge choice collision. Local exclusive direction is necessary at minimum deletion cost, and a longer directed cycle would still violate the global condition.

## Exact finite resource for avoiding the second obstruction

Fix a finite legal visible path v₀,…,vₕ of positive length. A complete context now consists of a shape and an auxiliary value. Permit a restricted transition law on the **used** contexts that must realize this path and admit no beginningless extension anywhere. The minimum auxiliary alphabet size equals the largest multiplicity of any one shape in this word. A repeated complete context permits pumping. Conversely, tag each occurrence by its ordinal among visits to that shape and keep just the successive tagged edges. The resulting chain has no repeated context. This attainment pays for a path-specific transition table and excludes unused contexts. It is neither a universal controller nor an initialization law.

For Q shapes and H hits at least ⌈(H+1)/Q⌉ auxiliary values are necessary, and for alternating returns on a single edge this strengthens to ⌈(H+1)/2⌉. Fixed-width binary storage costs the ceiling of the base-two logarithm of the alphabet size. In contrast to the earlier reversible receipt bound, these tags are part of a restricted dynamics that makes repeated contexts illegal. An indefinitely extensible chain in finite anonymous observations therefore needs unbounded complete context or a genuinely nonlocal boundary condition to rule out every beginningless history. Neither is supplied by local otherness.

## Verification limits

[Boundary.lean](Boundary.lean) proves the static empty expansion for arbitrary permission, two-colour contradiction, leaf seam test, construction by a predecessor function, rank bound, exclusion of infinite past by natural rank, positive first step of a finite maximal path without isolates, and pumping a repeated interval. [Axiom output](Boundary.log) lists dependencies. Finiteness, counting, graph and orbit computations, optimization and the physical interpretation use the arguments and independent executable checks here. No claim of a Lean proof of the entire study is made.
