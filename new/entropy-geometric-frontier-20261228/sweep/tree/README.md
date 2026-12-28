# Which swap menus work in every order?

Grant a finite set of records and a menu of total transpositions, for example the [conditional F18 exchanges](../../weight/twins/README.md). Choose a list of commands. Repeat exactly that list, counting the record **before every command**, including silent ones. This is a supplied schedule under [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) and [F20](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md). The order may be chosen arbitrarily at the start. Varying it from round to round is a different experiment.

## The shortest sweep

**Theorem.** On $n$ records, a connected list needs at least $n-1$ positions. At that length the ordered product is one cycle if and only if the graph is connected. This holds for any ordering. At each fixed phase in the list, every record occurs once in the first $n$ repetitions from any start.

**Proof.** Color the vertices with bits. Record a single root bit and the XOR across each edge. Connectivity means that a coloring silent across every edge is constant, so this code is injective by taking differences of colorings. Counting gives the length bound. At equality every pattern of edge XORs occurs.

Take a bit reading $f$ invariant under one sweep. A cut can be chosen separating the first endpoints $a,b$ and crossed by no later edge, by prescribing the XOR pattern $100\ldots0$. If $f(a)\ne f(b)$, the orbit of $a$ after one sweep is across the cut but can never be at $b$ at a sweep boundary. Nor can it get back across the cut from any other position. This contradicts finite permutation return. Thus $f(a)=f(b)$. Drop that swap. The remaining list still preserves $f$ and still admits every pattern. Induction gives agreement across every edge. Taking $f$ to be a cycle indicator proves the claim. Conversely an invariant cut prevents a single cycle.

At a fixed phase the record in repetition $j$ is $P T^j x$ for the sweep permutation $T$ and prefix permutation $P$. The cycle visits all records and $P$ merely permutes them. In particular an ordered tree of 293 proposed exchanges yields 294 records at each phase and $293\cdot294=86,142$ ticks before the joint phase and record return. This says nothing about mixing inside a record.

[Tree.lean](Tree.lean) proves these claims in cut form, including the general forest implication in `fixed_each` and phase counts via `phase_bijective`.

## Arbitrary multiplicities

**Theorem, written proof.** For $n\ge4$ and a nonempty finite multiset of genuine transpositions, the following are equivalent.

1. Every ordering has one cycle as its sweep product.
2. Every ordering repeated unchanged gives equal long-run record frequencies from every start, even ignoring phase.
3. The simple support is a tree, every multiplicity is odd and the edges with multiplicity greater than one form a matching.

For $3\Rightarrow1$, cut the tree at an edge occurring once. Rotate the list cyclically to put that edge last. Rotation conjugates the product. The remaining actions are on disjoint sides. Their two sublists have one cycle each by induction, since the base cases with no single edge are a singleton or two vertices exchanged an odd number of times. A single transposition joining disjoint cycles splices the cycles. Then $1\Rightarrow2$ follows from phase counting.

For $2\Rightarrow3$, disconnection fails immediately. A closed walk using available copies through at least three distinct vertices can trap a trajectory. Insert every unused command at a visited vertex different from its two endpoints. The inserted commands are silent there. If this walk misses a vertex the ordering fails. A proper simple cycle gives such a walk, as do two repeated edges sharing a vertex by going out and back along each.

A Hamiltonian cycle with extra copies also fails. In the same construction reserve one vertex at which no extra command is inserted. There is always another eligible vertex since $n\ge4$. This makes the visit counts unequal. For a bare cycle, number the edges $e_i=(i,i+1\bmod n)$ and run $e_0,e_2,e_1,e_3,\ldots,e_{n-1}$. The first sweep takes 0 to 2, the second takes 2 back to 0. Vertex 0 occurs once and vertex 1 twice in these two sweeps. This proves acyclicity. On a tree an even bridge can be grouped into a single consecutive block that cancels. Start on a side whose opposite has at least two vertices. The grouped bridge can reach only the incident vertex of the opposite side and leaves the trajectory back on its original side. This proves odd multiplicity and completes the proof.

The triangle shows the small-size exception. Its three different swaps in any order give equal aggregate frequencies from all starts, although the product always has a fixed vertex. With all 2,288 proposed packet actors used once, one can instead trap a trajectory on a four-cycle. One can even trap a trajectory on a 16-cycle visiting all eight curved profiles, inserting the unused commands only on flat visits. Then all curved counts agree at one each, with total curved frequency $8/2288=1/286$. Mixing the initial law at the trapped start with any positive fraction below one of uniform starts on the same list gives full support and equal curved counts in the period average, while still missing equal record weights. The packet sign law can be applied by conditional disintegration. This example makes no claim of a raw reversible lift.

## A quarter period

Let $T$ be a permutation of a finite population and let $h$ be a bit with $h(T^2x)=1-h(x)$. The observed pair $(h(x),h(Tx))$ becomes $(v,1-u)$ from $(u,v)$ after one step. This cycles all four bit pairs. Bijectivity therefore equates their counts. The signed mean and lagged signed product sum both vanish. [Quarter.lean](Quarter.lean) proves all of this. On a 512-cycle with half-period reversal, use the 128th power for $T$. Each pair has 128 occurrences. This is a counting result for one complete population. It also applies to visits along a full enumeration of that population.

## Checks

With the [pinned toolchain](../../Verification.md#reproduce), run `MATHLIB=/absolute/path/to/mathlib bash replay.sh` and `python3 -I verify.py`. [Lean log](lean.log) covers 12 dependency reports in two files. [Finite check](verify.py) and [log](verify.log) cover all 447,032 words of lengths one through seven on four vertices and one through five on five vertices. The two robustness tests were grouped independently by edge multiplicity, then compared to the written criterion. The tests include the triangle and both 294-record traps.
