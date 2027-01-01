# 72 · The least compositional record of joint use

[Local cut theorem](REPORT-71.md) · [Lean composition](succession/Composition.lean) · [Independent enumeration](succession/compose.py) · [Seam tests](succession/seam.py)

**An ordered history is unnecessary. Per-port counts are insufficient.** The missing retained object for a whole family of requests is a partition of some of the ports. Furthermore its blocks need no occurrence identifiers. This is a state quotient for a specified interaction interface under F14–F22. It does not introduce that interface into the original words.

## The universal property

Let $L$ contain $n$ working legs. A realization is a finite sequence of elementary footprints $S\subseteq L$ as in 71. A component denotes a family of possible realizations between two specified boundary states. Use nondeterministic alternative (union) and independent series (all concatenations through a compatible cut). Queries are feasibility and, for any nonempty $U\subseteq L$, whether **every** realization uses all the legs of $U$ together exactly once and never touches any of them otherwise. Other legs are ignored. We distinguish an empty family from a family containing the empty realization.

For a feasible component keep only

* $Z$, the legs absent in every realization.
* The set $T$ of legs used exactly once in every realization, partitioned by the relation that two legs use the **same elementary step in each realization**.
* Everything else is the complement of $Z\cup T$.

Equality of the positions of the unique uses in each realization is an equivalence relation, hence so is its intersection over the family. Positions are used in the proof. They need not be represented in the record. The query holds precisely when $U$ is contained in one block. This is **universal** simultaneity. Two different blocks may occasionally move together.

**Combination rules.** Write the two records as $(Z,\mathcal P)$ and $(Y,\mathcal Q)$. Drop empty blocks.

| Operation | Absent | Blocks |
|---|---|---|
| Alternative | $Z\cap Y$ | $P\cap Q$ for every $P\in\mathcal P,Q\in\mathcal Q$ |
| Series | $Z\cap Y$ | All $P\cap Y$ and all $Q\cap Z$ |

The infeasible record is neutral for alternative and absorbing for series. The record with all legs absent is the series identity. A single actual nonempty footprint starts as one block with the rest absent.

Proof for series fixes a required set $U$. Give a step weight zero if disjoint from $U$, one if it contains $U$, two otherwise. A path has sum one precisely for the desired joint use. If all concatenations have sum one, hold a right realization fixed. Every left sum is the same by cancellation. Likewise every right sum is the same. Consequently one side always supplies the joint step while the other is always absent. This gives the block rule, including the singleton case. The alternative rule follows by intersection. [Lean](evidence/sc-compose.txt) proves the general constant-sum decomposition, joint case, alternative and distinguishing suffix.

**Minimality.** Two feasible records differing in $T$ or its blocks can be separated immediately by a singleton or pair query. For $i$ in the symmetric difference of the absent sets, append one use of $i$ and ask the singleton question. Only the component entirely silent there succeeds. Feasibility separates the extra empty record. Thus equality of records is precisely interchangeability in all contexts built from these two operations and observations, assuming the corresponding test suffixes are permitted. Every adequate compositional implementation maps onto these records on its reachable states. Conversely the displayed operations compute the quotient. The proof uses neither a history tape nor a global order on unrelated components.

The independent series premise matters. Suppose one upstream branch uses the port and a second branch omits it. Their matching downstream branches respectively omit and use it. The correlated whole always pays once. Combining the marginal families permits zero and two. Retain the intervening branch condition, or use a matrix of summaries indexed by actual input/output boundary classes, composing by series along matching entries and alternative over the common index. The latter is exact when that boundary is sufficient for splicing. Dropping the shared distinction before composing is an error.

## Sharp storage laws

Choose $s=|T|$, partition it arbitrarily, then put each remaining leg in $Z$ or the complement. Every record is realized by a single word, one transfer per block, and two more transfers containing all the remaining non-absent legs if any. With Bell numbers $B_s$, the number of records including infeasibility is

$$1+\sum_{s=0}^n {n\choose s} B_s\, 2^{n-s}.$$

| Working legs | Classes | Worst-case fixed bits |
|---|---:|---:|
| 2 | 11 | 4 |
| 3 | 38 | 6 |
| 4 | 152 | 8 |
| 5 | 675 | 10 |
| 9 | 562,596 | 20 |
| 10 | 3,535,028 | 22 |

The last two rows price asking *arbitrary subsets* of nine or ten legs. They are not surcharges on the two pinned programs. [Enumeration](evidence/sc-classes.txt) realizes all records through six legs and tests all 22,801 pairs of feasible four-leg classes against explicit paths and 15 queries per choice.

**One fixed demand.** Project onto its answer and its zero-use test. For a feasible component the three possibilities are uniformly absent, uniformly joint once, and all other cases. Series has absent as identity, two joint uses give the third class, and the third is absorbing. Alternative preserves two equal classes and maps unequal feasible classes to the third. This is the smallest possible compositional monitor, since immediate release and one further joint use separate the three. Infeasibility adds one class. For a single actual stream one can saturate the weight sum at two. The three states cost two bits. Total reversible updating of just that saturated monitor is impossible since two different states merge on a joint use. In contrast, an interlock preventing partial and duplicated deliveries before they occur only needs the two live states of 71. Permanently excluding a new issue by never rearming is not a reusable solution.

## Joining successive contacts

Local jointness at both ends of a gap does not prove the continuity of its data. Even the child of a genuine encounter could be copied and the store replaced. To state an exact relative test, model one inter-use connection by a network of actual possible data routes. Include old copies as possible sources. A read can be supplied along any feasible route in the model. Freeze the rest of the request, or split by the context in which that route is feasible. Removing a data connection suppresses just the routes using it. Replaying another configuration is not this intervention.

Specify the necessary **physical connections** of the retained side between its previous committed output and the next use. This is the same kind of designation as the request to use the actual actor rather than a substitute, not a readable number carried by the payload. A path respects relative lineage through this interface if it uses every designated connection. In a directed, successive storage chain these are ordered cuts. One may require just the latest producer, or additionally every retained segment. They are different demands.

**Seam criterion.** With at least one feasible supply route, every possible delivery respects the specified lineage iff removing each required connection separately leaves the receiving input undriven from all permitted sources. For a graph this is ordinary reachability after deletion. A surviving path is exactly a counterexample. Equivalently, intersect the sets of crossed connections over all possible routes. For independently concatenated route families these mandatory sets combine by union, and for alternatives by intersection. As above, preserve shared boundary correlations. A branch that copies the payload after the genuine producer and bypasses its maintained link passes a test of the producer alone but fails the retained-link test.

**Access lower bound.** In the black-box availability menu with $s$ independently bypassable links in series, a known viable baseline and questions of the form “would any route remain if this subset were cut?”, exactly $s$ interventions are required in the worst case. Compare the intact chain with that chain plus a parallel detour across link $i$. Only cutting exactly $\{i\}$ separates them. On the intact answer path an adaptive strategy must therefore ask all singletons. This bound concerns certification of a stable route menu. It does not authorize trying $s$ alternate physical histories of the current call. An enforced single-carrier connection can discharge this obligation by construction. [Tests](evidence/sc-seams.txt) compare deletion and direct path intersection on 1,364 boards and inject both types of replacement independently at 9,152 gate inputs.

**Composition theorem.** In the working-data model with complete independent splicing at the specified cuts, a credited finite script has relative exclusive succession on every completion iff

1. each requested boundary is feasible and satisfies 71 on the relevant completing alternatives,
2. each retained inter-use connection satisfies the seam criterion, including demand, witness and response channels where required,
3. each body realizes the specified partial input/output relation on those same transfers and the declared opening and retirement domains.

For necessity embed any local violation between its compatible prefix and suffix. For sufficiency start at the given original interfaces. At each request the mandatory connection supplies the continuing version, local jointness consumes that request exactly once, and the product through the same connections establishes the next continuing version. Open attaches a new relative site on that transfer. A genuine negative response establishes the next response state without changing grade. Retirement terminates the connection. Induct over any requested composition. In a concurrent implementation independent steps may commute. Overlapping uses require serialization or an actual proof of the same joint property.

This construction does not test whether extra detached copies exist. If copies are present but never eligible, the required property can still hold. Nor can it detect relabeling or substitution wholly below the last accessible connection. A stricter question requires a strictly finer intervention. One root with an unobservable alternative below that root is already the minimal countermodel. No signature of the current value can decide between those two realizations.
