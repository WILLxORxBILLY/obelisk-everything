# 53 · Which encounters remain possible?

[Ten experiments](reach/index.html) · [Plates](reach/evidence/plates.pdf) · [Opening theorem](reach/Slack.md) · [Route](reach/Route.md) · [Forests](reach/Forests.md) · [Evidence map](reach/ATLAS.md) · [Publication](releases/README.md)

**The eight can take away each other's ability to cause a change.** Every effective first encounter in U removes positive comparisons. Eight hits can separate the two who first met so far that even the most favorable subsequent course needs five other changes before they can affect one another again. This constraint survives every possible restriction on who may meet.

**Permission to meet remains independent.** There is a precise place where an extra condition becomes necessary. To keep the opening identifiable the system must sometimes withdraw an encounter even though both of its participants and their mutual comparison stayed untouched. The opposite condition, that all such possibilities persist, can force the whole positive relation starting from a single possible hit.

The new obstruction concerns the history itself. Even if every ordered grade is available and the recipient knows the launch, **one additional positive hit suffices to disguise the opening pair of every shortest history using more than one pair**. No assumption of free offers enters the inference. Each competing word is possible in some completion of the same static data. Proving an opening requires evidence that excludes its competitors.

## 1 · Begin before any list of possible encounters

[Report 52](REPORT-52.md) studied a plant with every raw offer available. Remove that premise. D1–D3 and F1–F3 allow a distinction to be asked. A comparison can have an answer even if no action occurs. D4 and F15 test whether a specified answer survives in the supplied record. Neither chooses the answer that must survive. F18 defines a transformation, and F19 requires an admitted interaction to execute a rewrite. [The actual definitions](reach/ATLAS.md) distinguish possible extensions of a history, selection of one extension, and consequences if it happens.

Fix only the two installed banks of the experiment. Positions 0 through 7 name continuing residents in the proof. E has the eight unit grades in low-bit order. U has grades $(14,13,11,7,16,32,64,128)$. In both, B has row masks $(22,41,73,134,97,146,148,104)$. This is supplied binary alternating structure. It requires more than F2. Form the current graph $M_{ij}=B(g_i,g_j)$. A live ij means i acts on j. A hit adds $g_i$ to $g_j$ when positive. All other grades stay fixed. Count effective hits only. Waits and silent attempts change nothing. No other changes to this graph are included.

Let X range over prefix-closed families of actual finite histories satisfying these conditions. It can consist of the empty history. At any possible prefix h, among all refinements containing h, the intersection of possible next hits is empty and the union is exactly the positive directed pairs at h. **Proof.** Truncate at h, or append just the candidate of interest and take prefixes. Both respect the same update equations. A zero comparison cannot give a hit. Even insisting on one further change leaves every individual choice avoidable whenever there are two candidates. The first construction proves absence of compulsion. It never requires an unrestricted physical installation.

For any target q on such cases, a record R can carry it across the declared continuations exactly when no two joined cases with the same R disagree on q, including future legality if demanded. Apply F15 to the joint cases of F20–F22. If competitors can live in different refinements and the refinement is unknown, test the union. Restricting that union by the very claim to be proved would give a circular certificate.

## 2 · What a hit physically removes in this model

A positive $a\to b$ toggles the edges between b and every other neighbour of a. The acting edge stays. Each common neighbour therefore loses contact with b in the precise sense of **effective change**. The ordinary U opening 01 removes two edges and adds two. The matched U opening 07 removes four and adds none, turning 7 into a leaf. These exhaust U by symmetry. E initially has no triangles. Its first hit creates two edges without deleting any.

A single hit can shorten a graph distance by at most one. In a new shortest path the new edges all touch b. Replace one new edge by the old two through a, or two consecutive new edges together by two through a. The old walk is at most one longer. No assumption about actual undo enters. Every policy, even one with access to the full history, obeys this bound. At distance d a pair needs at least $d-1$ intervening hits before its next mutual hit.

~~~text
U        07 01 10 31 63 46 26 52
d(0,7) 1  1  1  2  3  3  4  5  6
~~~

The final grades are $(13,4,43,71,16,32,91,142)$. The path is 0, 4, 5, 2, 6, 1, 7 with 3 attached to 5. In the candidate algebra 40 50 20 60 10 shorten it to one edge and then 07 can hit. Any restriction can only delay that recovery. No hit count bounds the elapsed wait.

[Distance and equality proof](reach/distance/README.md) classifies the 1,242 possible graph shapes. Six is maximal. A pair somewhere can reach six after seven hits. For the **actual opening pair** eight hits are necessary. The [marked search](reach/Route.md) follows the same two residents throughout.

## 3 · A sharp price for identifying who opened

Consider a nonidentity terminal roster and a shortest positive explanation of length d. On an independent binary roster its initial run on one pair has at most three hits, since three alternating hits exchange the operands. The first outside hit either commutes to the front or involves a third resident. In the latter case only two comparison bits remain free. All 24 positive overlapping cases admit a replacement that starts on another pair, takes at most one extra hit and restores every ordered grade. The unchanged suffix still works. For a pure one-pair endpoint the first ambiguity costs exactly two extra hits, if a different opening is available in the algebra. [Full proof and cases](reach/Slack.md).

The terminal tree makes this distinction concrete. From U both of these give $(4,13,43,71,16,32,91,142)$.

~~~text
07 10 30 63 46 26 52
13 07 30 13 63 46 26 52
~~~

With the graph alone and both launches possible, exactly 67 shapes have a unique shortest history. They form a canonical reversible forest of 4,322 ordered histories including the two starts. The tree above is its unique deepest shape. It has one explanation in seven hits and 150 reduced explanations in eight, in a common terminal drawing. The eight-hit example here agrees even on the ordered grades. An external time bound has never been inferred from those grades.

## 4 · When a question forces the next possibilities

Use the smallest natural participation question at a marked resident z. Did z belong to the unordered pair of the first hit? Require this answer from the current comparison graph after a first hit and after a second on a different unordered pair. Use anonymous possibilities, so every relabelling of an admitted history is admitted. Assume no inverse, fixed order, clock or selection rule. This is a two-hit requirement only.

**Theorem.** On these banks, preserving this binary question at every z already makes the two directed hits and their order recoverable. At E any nonempty opening family permits all 24 opening directions by symmetry. After 01, of 26 positive directions on other pairs, only **12, 14, 21, 41** can follow. They were all silent at launch. All four can coexist. Hence all 18 originally possible arrows avoiding the changed resident 1 must disappear as next possibilities.

**Proof.** At every launch the post-opening symmetries fix the directed hit. After the second hit reject a word if any automorphism moves the opening set. Such a permutation makes two possible answers at a single marked resident. On E the [22 witnesses](reach/formal/Exact.lean) cover every other positive continuation under consideration. In all three opening types each surviving terminal alignment fixes both directed hits. To combine words also compare *different* paths to the same terminal shape. The [exhaustion](reach/opening.py) groups candidates by terminal shape, transports both marks by every isomorphism and checks the following sharper property. Different surviving histories at that shape, unless identical after alignment, demand different opening sets. This proves the assertion and supplies a decoder. The first and second levels have disjoint shapes.

| Which openings are possible | Eligible next arrows per opening in isolation | Maximum joint two-hit words | Maximal choices |
|---|---:|---:|---:|
| E | 4 | 96 | 1 |
| U ordinary only | 14 | 448 | 1 |
| U matching only | 24 | 192 | 1 |
| Both U types | 14 and 24 | 480 | 8 |

In the last row three terminal shapes compete. At each choose either an ordinary or a matching predecessor. The two sides respectively contribute the same 32, 64 and 64 words. Subtract 160 from 640. The choices are independent and every other compatible class can be included. Exactly two of the eight maximal choices achieve at least twelve continuations for every U opening. None achieves thirteen. The [joint result](reach/evidence/opening.log) differs from 320 U words identifiable against all shortest competitors without knowing which choices were made.

## 5 · The competing physical requirement

If two disjoint hits can both open, and each stays possible after the other, both orders end at identical ordered grades. Their opening sets differ. Thus the question above and this persistence requirement cannot coexist, even with full grade readings. Each nonempty anonymous opening family here contains disjoint choices. Immediate repetition and opposite direction on the same pair have been excluded only from the two-hit question.

An even stronger converse follows if possibilities depend anonymously on current comparisons alone. Let a possible hit stay possible after another possible hit that leaves both its participants unchanged. Start with just one possible E hit, or one ordinary U hit. Then **every positive hit is possible throughout the algebraic orbit**. The [least implication closure](reach/persistence/README.md) forces all 25,203 directed mark classes in twelve or eleven logical rounds. No inverse, scheduler or clock is needed. With inverse and a nonempty U opening there are exactly two proper exceptions, both confined to the four matched pairs. They have 81 and 1,296 ordered rosters over the same 81 ordered tables.

Current comparisons being sufficient is consequential. If the original launch table can be remembered, allow just the currently positive arrows that were positive at launch. Persistence and inverse hold, yet E 12 after 01 is withheld. After E 01 13 a current symmetry takes the allowed 01 to the withheld 53. The [checked example](reach/opening.py) rules out such a memory in the comparison-only theorem.

## 6 · How much can actually be built?

For arbitrary lengths, if each admitted move permits its own undo and the graph must retain the full history after cancelling adjacent repeated hits, the [forest theorem](reach/Forests.md) classifies every anonymous current-graph service. The reverse hit must be fixed by every symmetry of its destination and each nonroot shape must have one parent. These conditions suffice. Even maximality leaves about $5.057\times10^{917}$ joint choices.

To select an informative construction I optimized the separation of the opening pair and then the number of hits. Of 1,424 shortest solutions in thirteen relabelling classes, just one class preserves the following prior question at each resident throughout. Was the smallest degree among its positive neighbours odd? I selected the statistic after examining the losses. [All 128 binary variants](reach/Route.md) show exactly which distinctions it needs. The winning class is the eight-hit U route in section 2. Its 128 labelled words and their reversals have one decoder on 521 cuts.

The [compiled term](reach/plant.py) implements that conditional decision by comparison-derived counts. [Forward and reverse](reach/controls/Return.obl) restores the original grades. After 07 the term [withholds 16](reach/controls/Suppressed.obl), while [raw 16 changes the recipient](reach/controls/Unfiltered.obl). The compiled term needs access to all eight operands, intermediates and an issued evaluation. A physical mechanism making every change pass through it is still absent.

The exact remaining distinction is between a necessary exclusion for a demanded record and a cause that makes the excluded interaction impossible. The first follows from preservation. The second already occurs for a zero comparison. For an untouched positive pair the primitives allow both continuations. Nothing in the record forces the world to keep it readable.
