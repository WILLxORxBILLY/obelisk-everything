# A route fixed by one question per resident

[Raw search](raw.py) · [Retention and synthesis](route.py) · [Full data](evidence/route.json) · [Grade term](plant.py) · [Native ledger](evidence/native.log)

## State the extremal question without supplying a rule

Use the two original installations. A step is an actual positive F18 update. Erase waits and misses. Ask for the maximum **algebraic** separation that the two participants in the first step can attain, measured in positive-graph distance, then the smallest number of steps through that separation. This asks how long the original pair can be made intrinsically unable to change each other by their mutual encounter. It does not optimize the time a withheld opportunity could remain unavailable. Withholding could last forever.

The maximum distance is six by the [independent diameter census](distance/README.md). Its significance is a sharp bound of five intervening effective writes before the pair can again hit. The pair is fixed by the first step, with no predesignated name. The budget counts the opening. Eight hits are necessary and sufficient to attain six for that same pair.

The extra preservation question tested here is deliberately small. For each resident z let

$$m_M(z)=\min_{y:\ M_{zy}=1}\deg_M(y),\qquad q_M(z)=m_M(z)\bmod 2.$$

These minima always exist on the connected charts. Each resident has one answer. **Preserve** means that after every step on the outward path a single relabelling-compatible readout of the present graph with z marked can tell the previous answer at that same z. The readout may see the entire graph. It receives no prior graph, time, history, actor, recipient or law label. Equivalently require this question at the top of the reduced stack at each nonroot when reversals are admitted. It says nothing about an erased detour.

This question was found by testing which distinctions the rejected words lose. Its motivation is the smallest number of comparison neighbours possessed by any of a resident's positive partners. The parity compression is a result of the classification below. It is an explicit operational demand, independent of the existence of the eight.

## The sharp result

**Theorem.** Of all eight-hit routes attaining distance six for their own opening pair, exactly one orbit preserves q. All realizations of that orbit together admit a common readout. They in fact permit reconstruction of the entire reduced directed past, inversion and renewed branching by current comparisons alone. The unique successful movement pattern has this representative.

~~~text
U          07 01 10 31 63 46 26 52
Distance 1  1  1  2  3  3  4  5  6
~~~

There are eight possible openings in this pattern and 128 labelled paths. Neither a unique sequence of named contacts nor a duty to move follows. A service whose outward paths consist precisely of all optimal q-preserving solutions, closed under prefixes, relabelling and exact reverse, has its entire set of positive moves determined. If dead ends or unrelated behavior may be added, only the successful paths are classified.

There is a smaller way to state the demand without choosing a parity convention. Require that any two residents the **new** graph makes interchangeable have had the same minimum neighbour degree in the previous graph. This excludes the same twelve classes. Conversely the winning graph sequence preserves every old resident distinction that is a function of the preceding rooted graph.

## Proof by exact exhaustion

**Search before imposing memory.** In the ambient algebraic orbit mark one unordered pair. Quotient simultaneously by table isomorphism and transport of both marks. Starting at the two diameter-six shapes with their unique diametral pairs, breadth-first search on this space visits 27,250 marked classes. Since each positive assignment is algebraically involutive these distances are exact lower bounds for every history, without requiring actual permission to return. From the E opening and the two inequivalent U openings the remaining distance is seven. Recursively enumerate all labelled hits that decrease the remaining distance by one. This visits every shortest solution, even if the actual service has hidden restrictions and even if only a single one of these words could occur.

| Opening orbit | Directed choices | Shortest suffixes per opening | Total words | Relabelling classes |
|---|---:|---:|---:|---:|
| E | 24 | 6 | 144 | 3 |
| U ordinary | 32 | 28 | 896 | 7 |
| U matching | 8 | 48 | 384 | 3 |

The checker groups histories by their sequence of marked arc classes and verifies each resulting group against **whole-word** transport by every launch automorphism. The latter check is essential. Independent reorientations of successive shapes need not be a single physical relabelling. Every representative has nine different prefix shapes.

**One contradiction suffices per rival.** If a post-hit automorphism exchanges residents r and s, the two rooted post-hit observations coincide. F15 forbids different previous answers there. The table lists *all* distinct minimum-degree pairs merged at each offending cut, after identifying copies by relabelling. A dash means no unequal minima were merged.

| Class | Word | Merged prior values by step |
|---|---|---|
| E1 | 01 12 41 64 76 36 57 25 | 7 (2,3) |
| E2 | 01 12 41 64 76 57 25 36 | 8 (2,3) |
| E3 | 01 12 41 64 76 57 36 25 | 7 (2,3) |
| U1 | 01 06 61 26 72 57 35 47 | 2 (4,5), 7 (3,4) |
| U2 | 01 06 61 26 72 57 37 43 | 2 (4,5) |
| U3 | 01 06 61 26 72 57 37 45 | 2 (4,5), 8 (2,3) |
| U4 | 01 12 51 75 27 67 36 43 | 6 (2,3) |
| U5 | 01 12 51 75 67 27 36 43 | 6 (2,3) |
| U6 | 01 12 51 75 67 36 27 43 | 7 (2,3) |
| U7 | 01 12 51 75 67 36 43 27 | 8 (2,3) |
| V1 | 07 01 10 31 63 46 24 56 | 7 (3,4) |
| V2 | 07 01 10 31 63 46 26 52 | — |
| V3 | 07 01 10 31 63 46 26 54 | 8 (2,3) |

For V3 the last contact is positive and succeeds in reaching distance six. The terminal graph makes residents 3 and 5 interchangeable. Before the hit their minima were two and three in some order. Even a complete graph read cannot recover that distinction. [Concrete Lean witnesses](formal/Exact.lean) recalculate the indicated updates, post symmetries and parity contradictions. The Python proof exhausts the alternatives.

**Necessity of the distinctions within this statistic.** For any one representative and its relabellings, a previous bit can be decoded iff no post automorphism merges unequal bits. Sufficiency follows by aligning the current graph with the representative. Its shape determines the stage because there are no repetitions. Every alignment agrees on the answer. Thus among all 128 Boolean functions on the seven possible minimum values, exactly 16 single out V2. They separate 2 from 3, 3 from 4 and 4 from 5 by the single-obstruction rows E1, V1 and U2. They are parity or its complement on 2 through 5. The other three values are free. A constant observable leaves every route. Even keeping the full old degree of z fails to single out V2, since E1 loses no such distinction. If testing only selected depths, steps 2, 6, 7 and 8 are jointly sufficient and separately indispensable for the parity test. This last statement is a diagnostic about proof obligations. The implementation needs no clock.

**One common realization.** At V2 every post automorphism fixes both endpoints of the incoming directed mark. The [forest theorem](Forests.md) gives one reversible service on those nine shapes. The ordered counts by depth are

$$1,\ 8,\ 32,\ 32,\ 64,\ 64,\ 64,\ 128,\ 128.$$

All 521 ordered cuts are distinct. The 1,040 directed transitions include both directions of traversal. Following successive parents gives the old table and hence a common decoder for q. The same argument proves sufficiency for any other old rooted-graph observable. The full-history condition is stronger than needed in the search. If an E opening or an ordinary U opening is required, the shortest fully recoverable separation costs nine. The [independent search](search.py) gives 28 and 74 arc-class paths respectively. It marks the opening pair, follows only arcs admitting unique inverse, and discards repeated shapes. A reverse breadth-first distance ignoring repetitions bounds every such continuation from below. Enumeration attains it in each case.

## How to apply the derived test

For a proposed positive ij, compute the ordinary integer third walk counts $u=M^3\mathbf 1$. Form

$$\left(u_i\bmod128,\ u_j\bmod128,\ \left\lfloor |N(i)\cap N(j)|/2\right\rfloor\bmod2\right).$$

Take the set of signatures immediately before and immediately after each of the eight hits above. Exactly 16 signatures suffice. The two sets are disjoint. The check tries every positive directed proposal on all nine shapes, then reconstructs the entire reachable service from this test alone. A silent proposal stays stationary. No time or history index is supplied. For the signature consisting of a single walk length at both ends and the full common neighbour count, lengths one and two still have ten and four signatures mixing positive grants with positive refusals, respectively. The regular opening excludes every test using only the two walk counts even at unbounded length.

The [native constructor](plant.py) uses the [prior grade relay](../encounter/emit.py) to encode comparison bits as zero or the actual proposed actor grade. The second bit of the number of shared neighbours is a carry. The third counts are built by repeated masked integer addition. Of the 15 packed positions, exhaustive projection search retains ten for grant versus hold on the nine shapes. The accepted actor term is applied to the very same recipient. Plant expressions use only `other` and `turn`. Misses are tested as well as grants. The compiler has supplied access to the actual eight and repeated use of intermediate results. It does not implement its own capture or mutual exclusion.

[Forward native program](controls/ToSix.obl) · [Forward and return](controls/Return.obl) · [Filtered 07 16](controls/Suppressed.obl) · [Raw 07 16](controls/Unfiltered.obl). The last comparison demonstrates a limit. After the first 07, the second contact 16 has wholly untouched operands. It is a positive hit, and it is refused by the derived test. If its possibility must persist, this service is impossible.
