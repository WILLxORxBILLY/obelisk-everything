# From a single possible hit to the whole positive relation

[Exact checker](check.py) · [Counts](checks.log) · [Grant depths](depth.json) · [Earlier unrestricted calculation](../../REPORT-52.md)

At E there is a sharp way to derive the full freedom of positive encounters. Start with the possibility of **one** positive encounter. Require that current comparisons determine possibilities anonymously, and that an available encounter survives another available hit that leaves both its operands untouched. Every positive contact throughout the raw orbit is then possible. Neither an inverse, an ability to exchange roles, a scheduler nor eventual execution is needed as a premise. U gives the same result from one ordinary opening. U also has an exact exception.

## Hypotheses and objects

Use only the eight supplied grades and pairing of the experiment. E has the unit grades in low-bit order and the rows of B are the masks $(22,41,73,134,97,146,148,104)$. U has grades $(14,13,11,7,16,32,64,128)$. A directed positive hit $ij$ adds grade i to j in the binary vector space and changes no other grade. For the current comparison table M write $M^{ij}$ for this simultaneous row and column addition. The hit exists as a *candidate* exactly when $M_{ij}=1$. A candidate need never be realized.

Assume that the positive possibilities at a reached history depend on M alone and commute with relabelling the eight positions. This excludes an external frame, a latent history distinction and access to grade coordinates beyond the comparisons. In particular it demands agreement for two histories arriving at isomorphic tables. Call the unknown set of those possibilities $A(M)$. It may be empty. This is a description of possible extensions of a history. No list of authorized pairs is supplied. Each member means the history admits that actual next update. Misses and waiting, if present, change no grade. Nothing in the argument requires a miss to be enabled.

Consider the following five independent tests in the sense that a formulation may include any selection of them. Some selections imply others.

| Test | Implication given that $ij$ is possible at M |
|---|---|
| D | Every possible $kl$ disjoint from $ij$ remains possible at $M^{ij}$. |
| S | Every possible $ik$ with $k\ne i,j$ remains possible at $M^{ij}$. |
| C | Every possible $ki$ with $k\ne i,j$ remains possible at $M^{ij}$. |
| X | The direction $ji$ is possible at M. |
| I | The inverse, the same directed $ij$, is possible at $M^{ij}$. |

D, S and C together are exactly **persistence of possibilities at untouched operands**. They ask nothing about a pair containing the changed recipient j. They allow new possibilities, and apply only to a change that was itself possible at this very history. In C the other hit would write to the actor i. Reversing the order of the two operations need not give the same result. This distinguishes C from a requirement on commuting updates alone. None of these tests follows merely from the grade formula.

## Finite theorem with sharp premise sets

Assume one E hit is possible or, in the U experiment, one ordinary U hit is possible. The E positive arrows are one orbit. Ordinary U arrows are the 32 directed edges across the sets 0347 and 1256. The eight other U arrows are the two directions of the four matched edges 07, 34, 16, 25.

**Theorem.** Among the 32 subsets of the five tests, precisely the supersets of at least one of

$$\{D,S,C\},\quad\{D,C,I\},\quad\{D,S,X\},\quad\{D,C,X\}$$

force the entire positive relation. The four maximal failing sets have these exact least models. The three numerical columns count isomorphism classes of tables with a marked possible arrow, the sum of possible directed arrows over one representative per shape, and shapes with at least one such arrow. They refer to one launch at a time.

| Tests | Marked | Arrows | Shapes |
|---|---:|---:|---:|
| Any forcing set | 25,203 | 33,486 | 1,242 |
| D S I | 13,711 | 19,196 | 1,232 |
| D C | 12,499 | 17,201 | 1,110 |
| D X I | 501 | 1,050 | 42 |
| S C X I from E | 6 | 32 | 3 |
| S C X I from ordinary U | 42 | 110 | 14 |

D C reaches one further terminal shape. The other rows have no additional terminal shapes. D alone gives exactly the D X I row, and D S gives the D S I row. These are statements about least models from the stipulated seed, not universal implications between tests without that seed.

**Proof.** Use all positive F18 moves only to construct an ambient finite set of candidate tables. This is an upper bound by induction on any permitted path. The checker starts at E, closes by row and column addition, and merges tables by exact isomorphism. It also locates U. A walk-count filter helps find matches. Every accepted match checks all incidences. Every shape is included once, giving 1,242. Because labels are arbitrary, all possible choices of the next move from any representative are covered. In this ambient graph even a path starting at U can reach E by reversing the candidate steps.

Now mark one directed positive pair. Quotient these marked tables by exact isomorphism as well. For each of the 25,203 classes use a Boolean variable for possibility. The seed fixes one variable to true. Each test adds implications with one or two positive premises. For example C gives

$$[M,ij]\land [M,ki]\ \Longrightarrow\ [M^{ij},ki].$$

Use the same isomorphism for the table and its mark when inserting the conclusion. For two premises use the possible pairs at the **same** representative, with all relative operand positions. Equivariance makes it sufficient to fix one representative for the first arrow and run through every possible second arrow there. No two choices made at different hidden histories are being combined under the stated hypothesis.

Starting from the seed, insert precisely the consequences of known facts until stable. Each insertion is necessary in every model by induction. Each new fact also concerns a reachable shape, since it either stays at the present table or follows a move already proved possible there. Conversely the final true variables, with all others false, give an actual candidate service. Take all finite paths using those variables and allow stopping at any prefix. The checker scans every directed hit and co-possible pair again, verifies all required implications and checks reachability from the stipulated launch. Hence failure to fill the table gives a countermodel. This proves the finite method.

For an independent depth check, the seed has height zero. Every other variable must have the minimum over its concluding implications of one plus the maximum height of the premises, using infinity for missing facts. Finite heights give proofs by descent. Induction on proof trees bounds the assigned height above by every proof height, proving exactness. The checker verifies these equations directly on all directed hits, including every relabelled mark in each representative. The D S C computation reaches all classes in twelve rounds from E and eleven from ordinary U. Rounds measure implication depth, with no physical clock. Monotonicity and the two displayed antichains cover all 32 premise sets, which the checker verifies explicitly. This completes the proof.

## The exact U exception under persistence and inverse

**Classification.** Require D S C I and at least one possible U opening. On reachable tables there are exactly three positive services. One is full. The two proper services consist of four independently moving matched pairs. If X is also required only the larger of these two proper services remains. The statement counts possible hits, leaving actual selection open.

U is the complete join of the two matchings on 0347 and 1256. A positive matched pair initially consists of adjacent twins, meaning vertices with equal closed neighbourhoods. A hit on it leaves a parent and a leaf. The recipient loses every other incidence because the actor had exactly those same neighbours. A parent hitting its leaf restores the twin pattern. A leaf hitting its parent changes a grade and keeps the complete comparison table unchanged.

During these moves each of the original four pairs is either a twin pair or a parent and leaf. The nonleaves on opposite sides still compare completely. Distinct pairs on the same side have no cross incidence. Thus every parent has at least two neighbours besides its leaf, and a cross edge can never join twins because the other pair on each side still has a nonleaf. Consequently the matching is recoverable from the current graph alone. The six shapes correspond to the unordered counts of split pairs on the two sides, each count between zero and two.

If there is no ordinary opening, symmetry and nonemptiness require all matching openings. D and I give every independent choice of split and its inverse. Thus every twin pair admits both directions and every parent can restore its leaf. At any such cut a possible cross edge would join two nonleaves. Restore every split by the parent hitting the leaf. The cross endpoints never change, so D, S and C carry that possibility back to the U table. There an ordinary opening entails full freedom. Applying this argument to the first proposed departure from the matching patterns excludes every such departure in a proper service.

The one remaining option is a leaf hitting its parent. If permitted anywhere, restore all other splits using D, carrying that option to a one-split shape. Symmetry and subsequent independent splitting spread it to every split on every matching chart. This proves exhaustiveness. Both choices are realized by taking exactly the stated graph-defined possibilities. D S C hold, since other pairs retain their possibilities, and reversal of one pair respects I. The larger choice alone satisfies X. All cross contacts remain absent. These examples prove logical consistency of a restriction under the stated conditions. They do not supply apparatus that enforces it.

| Reachable from ordered U | Grade rosters | Ordered tables | Directed hits | Hits fixing table |
|---|---:|---:|---:|---:|
| Restore by parent only | 81 | 81 | 432 | 0 |
| Also admit leaf as actor | 1,296 | 81 | 10,368 | 3,456 |

The smaller system is the product of four three-state stars, each with two possible splits. The larger is the product of four six-cycles by the grade hexagon. Each pair has only three visible table states. The table determines which endpoint, if any, is a leaf. In either system, distinct component grade states give distinct ordered rosters. A direct traversal checks all four columns. For instance in U, 07 changes slot 7 from 128 to 142. The possible 70 in the larger service takes slot 0 from 14 to 128 without changing one entry of the table.

**Why inverse matters here.** Without I, from the matching seed D S C force only splitting of unsplit pairs. This reaches six shapes and stops at the all-split shape. Permit an additional ordinary cross contact there and close again. The checker obtains 14 marked classes, 40 arrows, nine enabled shapes and twelve reached shapes. This proper model admits a cross hit later without admitting one at U. The pullback by restoring leaves required I.

## Evidence and replay

Run `python3 -B check.py | cmp - checks.log` here with shell pipe failure checking enabled. Python 3.10 or later suffices with the standard library. The checker reconstructs the graph from the grade constants. If [the earlier tables](../../interlock/evidence/metric.json) are present, it checks the ordering against them. The ordered-incidence column in the log expands each representative by the number of slot assignments $8!/|\operatorname{Aut}(M)|$. This counts formal assignments under relabelling. It does not assert that each assignment can be reached in the restricted dynamics from one fixed ordered installation.

The JSON uses one 64-character row per graph in Report 52 order, indexed by $8i+j$. Hex f marks a zero comparison or diagonal, e a missing positive grant. The E and U rows are exact D S C proof heights, with a, b, c for 10, 11, 12. Additional keys give the listed weaker or special seed closures. D S I stores membership only, with zero for every grant. V refers to the U matching opening. The executable proof concerns finite implications and grade states. No assumption of a mandatory next action or an observer appears in the inference.
