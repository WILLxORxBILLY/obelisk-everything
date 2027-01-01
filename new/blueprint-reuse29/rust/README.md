# From one attainable exchange to a reused two-site test

Run `python3 -B check.py` here with Python 3.10+ and Rust 1.90. This builds [Reuse.rs](Reuse.rs) in scratch with overflow checks, runs its finite panel, independently checks all totals by summing over left subsets in Python and verifies [the log](replay.log) and [the graph table](graphs.tsv) byte for byte. Only `--record` replaces the saved results. No external crates or downloaded tables are required.

## Exact interface

Start from the known resident zero at 0001 in [the reconstructed balanced wiring](../wiring/README.md). A chosen matching of a given exchange must be **retained under a fresh label and reinstatable exactly on demand**, including the inverse. Distinct labels may take different choices on the same visible link. The schedule names the labels. An available reading is a single specified detour-order bit of the current resident. Conditioning keeps only histories with the required answers. Each fresh matching has count one and subsequent use of that label has no new multiplicity. The caller supplies this storage, read access, reinstatement, order of operations and preparation. No rule of the minimum-cost metric supplies them. In particular, this is a checked Rust semantics for those obligations. It does not authenticate a physical contact.

## Deriving both coordinates

For each of the 3,240 unordered pairs of ternary words the checker tries the 256 sign masks. At each half-position the direct-owner condition and parity fix the permutation. The cost is the sum of transposition distances between successive permutations, anchored at identity at both ends. The 402 singleton cost-two links give a shortest singleton return by breadth-first search.

| Leg | One-sector raw masks |
|---|---|
| 0001 → 0021 | 48, 112, 240 |
| 0021 → 0022 | 192 |
| 0022 → 0000 | 240 |
| 0000 → 0001 | 192 |

With bits numbered from zero, the optional mask is 48 XOR the first j sites of [6,8), for j in {0,1,2}. The fixed return contributes 240. The resulting bytes are 192, 128, 0. Subtract the known start and the fixed return by XOR to observe the optional mask. Thus site 6 gives x = [j ≥ 1], and site 7 gives y = [j ≥ 2]. In a pair of excursions the two return constants cancel. The code transports both detour owners with the literal permutations in all three sectors, checking every leg and its inverse against the XOR implementation. Zero and all-one starts cover both local orders at every position because the transformations are coordinatewise. A mixed start is also tested.

The three sectors initially give 27 triples per label. Require x = 1, y = 0 on each of sectors one and two by reading positions 14, 15, 22, 23. This fixes both to j = 1. Three alternatives remain in sector zero, each with exactly one extension. Removing any one of the four tests leaves six, and inverting any one leaves three with the wrong sector value. The code factors these local filters once before iterating the product, which is valid because each new label is initially independent. On reinstatement every fixed sector is restored along with the first sector.

## Exact count preservation

Write V for total vertices, E for edges, and D = V + E. Assign one trit per vertex and one per edge, even when two trits happen to agree. Pin each left vertex to y = 0 and use u = x. Pin each right vertex to x = 1 and use v = y. The two permitted trits on either side encode the vertex bit bijectively. For edge e the two physical tests are

    x(left) XOR x(e) = 1
    y(right) XOR y(e) = 0.

To read either XOR, run the first excursion and then the second on the same current resident, read one coordinate and undo both in reverse order. Each undo runs the four actual legs in reverse with the same matching. The code checks exact 24-bit return on every test. Singleton tests use just one excursion and its inverse. A direct prefix implementation separately flips each site in [origin, origin + j) and agrees on every probe.

| u | v | Required edge pair (x,y) | Edge trit |
|---:|---:|---|---|
| 0 | 0 | (1,0) | 1 |
| 1 | 0 | (0,0) | 0 |
| 0 | 1 | (1,1) | 2 |
| 1 | 1 | (0,1) | absent |

Every independent vertex subset therefore extends in one way, every other subset in zero ways. Choices at different edges are uniquely determined once the vertices are fixed. The reduction preserves exact counts for arbitrary finite simple bipartite graphs, including isolated vertices. The checker independently exhausts both sides for 0–2 left and 0–3 right vertices. The graph number has adjacency bit i·right + j. It compares every projected assignment multiplicity against the independent-set predicate. Python then checks each total by summing 2 raised to the number of unblocked right vertices over all left subsets.

## What is charged

One possible schedule acquires each label on its first outward excursion, performs four sector checks there plus the vertex pin if applicable, and returns by the inverse. It then performs two paired probes per edge. This uses D fresh choices and 4D + V + 2E scalar readings, 2D + 8E excursions counting inverses, and 8D + 32E visible link traversals. Each traversal costs two transposition-distance units in each of three sectors. The total metric cost is 48D + 192E. These are successful full-schedule costs. The permitted order of measurements and their outcomes are separate from the metric.

The declared implementation needs a prepared visible word and a 24-bit resident. A concrete label store can use five bits for the current unfiltered triple and two bits per retained trit after its sector tests. Reinstatement reconstructs the two fixed trits by the declared pins. Rejected triples cannot be discarded on a branch that still needs undo. A fully reversible store can keep all five bits per label instead. The graph and schedule are external inputs. Expanded probes take O((V + E) log(D + 2)) bits for label addresses and constant-size instruction fields. A cursor uses O(log(D + 2)) bits. If all readings must be returned, allocate their full bit count as an additional transcript. A filter on histories is a query on a population. Reversing the resident alone cannot restore rejected histories or erase measurement records. The finite Rust panel explicitly spends exponential enumeration work to check the linear-size construction.

## Closed controls

The complete 2 × 3 graph has 11 solutions among 177,147 trit tuples. It uses 61 readings and 280 visible traversals in this schedule. Across all 104 graphs the panel makes 14,191,449 equation checks on 1,022,200 retained-label tuples.

On a single edge, reusing one globally fixed matching gives zero solutions. Allowing the two edge probes to draw different auxiliaries gives nine. Also drawing the endpoints afresh gives 80. The required labelled contract gives three. Deleting the four equations in order (left pin, right pin, first pair, second pair) gives 4, 5, 6, 6. Inverting either paired answer preserves the total three but changes the forbidden joint assignment. Omitting the return correction gives one. Moving the interval origin and the observations together preserves all 756 tested readings. Leaving the observations behind produces 297 disagreements. This separates a consistent change of coordinates from a change of the observable.
