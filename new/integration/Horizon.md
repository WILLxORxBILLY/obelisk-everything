# How long would an unrestricted collision have to be?

**Update.** [Directed](Directed.md) excludes the four-answer case on two stars and raises the lower bound on combined collision length there to 34.

## 1. What is forced

The [search](horizon.cpp) tests arbitrary pairs of words, including unequal lengths and different reductions. Measure length by the **sum** of their scheduled seed counts. Minimize over all placements of the targets in a shape. It is enough to test one sign mask per orbit of possible nonempty discrepancies from [Six](Six.md). This is an independent finite search with no common reduction or one-probe hypothesis.

| Bank | Combined lengths excluded | Necessary length of a collision |
|---|---:|---:|
| Six-leaf star and one unused site | [through 32](logs/hor32.txt) | at least 34 |
| Two disjoint three-leaf stars | [through 22](logs/hor22.txt) | at least 24 |

An equal-list pair has equal site permutations. Each command is one transposition, so the sum must be even. In particular the first bound tests more than the shortest two-probe witnesses on this menu, which cost 24 in total.

### Search invariant

Represent signed permutations by the tokens at the eight sites and seven sign bits at the sites, with the eighth fixed by even parity. A breadth-first traversal from identity using the eight given names reaches all 5,160,960 states, with diameter 24. This diameter concerns the transformation alone. A short replacement for a transformation can change its positive lists.

Fix an initial placement and a candidate sign difference on the starting tokens. Transfer the mask to sites by the placement. Write D for this pure sign change, U and V for the two words already processed as signed transformations, in chronological multiplication. Keep

$$
T=U^{-1} D V .
$$

At termination T must be identity. Appending a to the left word changes T to aT. Appending b to the right word changes T to Tb. The code uses inversion to implement the first update. If the remaining continuations are X and Y then X⁻¹TY must be identity, hence T=XY⁻¹. The breadth-first distance to T is therefore a lower bound on remaining cost.

Alongside T keep the two placements and six queues. On each list cancel the longest identical prefix. At most one side has a remainder if a completion is possible. When a new symbol enters on the opposite side it must match the oldest pending name. Every command produces at most one name per list, so the two maxima of outstanding lengths, one per direction, add to a lower bound. A side owing at least one matching symbol must continue. If both owe, either can be processed first since this is a search through two independent inputs. If neither owes and the answer differs we have found the required collision. Otherwise a nontrivial completion needs both words to continue, because every command fires somewhere. These facts justify choosing a single side to branch on. There is no imposed delay limit other than the total word budget.

## 2. What is supplied

Three reductions speed up the exhaustions.

1. **Symmetry.** Sort leaves within each star. The two stars may be exchanged when testing a flip on just one. The tree automorphism (1 3)(2 4)(5 7)(6 8) takes the first center to one of 1,2,5,6. It permutes the actor names, preserves F, and acts on both words together. The starting placements are enumerated independently of the future acts.
2. **First command.** Choose a shortest witness across the placements. Every list initially seeing its first left actor a starts with a, hence the right word also contains a. Everything before the first right a stays silent on those lists. If all those commands commute with a, move a to the front. No firing order changes on those lists, and a stays silent on every other list through the crossed prefix. Removing the common first a gives a shorter witness at the transported placement. Therefore some noncommuting command must be silent on every reporting target at the start. The search tests this necessary condition only at the root.
3. **Internal commutations.** Among remaining shortest witnesses choose lexicographically least words. Adjacent commuting commands reported together on no list can be exchanged without changing the separate words of reports or the endpoint. A smaller letter that could have been moved left through such exchanges is forbidden until a noncommuting letter or a shared reporting list prevents the move. Each swap is checked at its own prefix state. The first-command test applies to the lexicographically least representative too.

These are pruning arguments for a shortest witness, not assertions that all rival words have the properties of the chosen representative.

## 3. The minimum repair

For the bounded domains just tested, no extra reading is needed on either surviving shape. To control the search, replace the bank by 13,15,24,46,48,68 and require a sign flip on 1357. The same code [finds EFGH against GHEF](logs/horizon-control.txt). This is independently checked by Six.fails282. In particular the search is capable of admitting genuinely different orders.

## 4. The next irreducible reduction

An unrestricted counterexample on a surviving shape must both exceed the corresponding bound and evade the common reduction exclusion. The [component test](Runs.md) applies at arbitrary lengths. Erasing or shortening a word based on its signed permutation alone does not preserve that test. The bounds here are computer-assisted finite results, with no claim of a pumping theorem or formal certification of the C++ search.
