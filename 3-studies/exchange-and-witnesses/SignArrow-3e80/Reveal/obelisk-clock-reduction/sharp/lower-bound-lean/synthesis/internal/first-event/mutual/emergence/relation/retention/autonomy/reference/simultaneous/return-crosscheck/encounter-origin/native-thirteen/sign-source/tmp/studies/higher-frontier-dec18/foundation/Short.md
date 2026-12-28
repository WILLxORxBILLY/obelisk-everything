# Shortest guaranteed order witness

[Main proof](README.md) · [Independent check](short.py) · [Binary sensor results](short.log)

Assume the common-double and return conditions D and R from [the theorem](Probe.lean#L390). To test L, compare the two readings in each row. To show order matters directly, use the last column instead. All trials start fresh. An empty trial reads the initial condition.

| Suffix | Test L | Test order |
|---|---|---|
| Empty | Idle against AA | AB against BA |
| A | A against AAA | ABA against BAA |
| B | B against AAB | ABB against BAB |
| AB | AB against AAAB | ABAB against BAAB |

**One difference in either column forces the entire eight-state law.** If all four pairs in either column agree, every order swap in every context is invisible.

Indeed D and R give W and I, so every reading factors through the eight quaternion codes. Each column visits all four opposite pairs once, with the order column beginning at $ij$ rather than 1. For the second column the unordered pairs have positive representatives $1,i,j,ij$. For the third they have $ij,j,i,1$. Any possible future distinction between a state and its opposite therefore appears here. Neither an inverse nor a visible sign is needed as a trial input.

**Both bounds are sharp.** A detector that returns 1 only at the identity sees no return at any length from one through three. It sees BAAB return and ABAB fail to return. Thus observing order by comparing permutations can require four moves per trial. For the number of binary equality tests, start with every reading zero. The four desired pair equalities are independent linear constraints on eight bits. Fewer than four binary equality probes along the all-equal path leave some assignment violating a desired equality. That assignment gives the same transcript. Four comparisons are necessary and sufficient, including adaptive choices in this query language.

There is no contradiction with the single comparison in [the two-slot experiment](Composition.md). There one can directly compare the returning slots. Here a sensor can fail to register a particular slot difference until a later continuation.
