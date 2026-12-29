# One integer controls all eight signs

## 1. What is forced

**A reversal of just one star is impossible.** This holds for all chronological words and does not use the stage bound, a probe promise, a sampling law, or synchronization. It eliminates the four-answer case of [Clock](Clock.md). For the last possible six-target shape, either all six lists always determine the response, or some common record has two responses differing by reversal of every token. The second possibility would prove that seven are necessary.

Use the [signed action](Six.md). Orient the F edge from site 1 to site 3. For each initial token i let qᵢ count its F crossings in that direction minus those in reverse. Its sign bit is qᵢ modulo two. The sum of the eight integers is zero since every F exchanges two tokens.

A list for the target ij determines **qᵢ + qⱼ as an integer**. Start with the occupied pair ij. At each reported name swap membership at its two sites. A silent command cannot change the occupied pair. At an F report add 1 if the occupied endpoint is 1 and subtract 1 if it is 3. If F was silent either neither token crossed or the two crossed oppositely. The sum is right in both cases. This calculation needs no way to identify which of i,j moved.

For two words with equal lists, let d be the difference of their q vectors. Write the stars in center-first order. The six equations say that the triples of leaves have the opposite differences to their respective centers. Hence

$$
d=(t,-t,-t,-t,s,-s,-s,-s),\qquad -2(t+s)=0.
$$

Over the integers s equals −t. Reduction modulo two now gives one bit across **both** stars. Working modulo two from the outset loses this constraint. The lists already determine the final permutation by distinct signatures. Thus the response differs exactly when t is odd. [Lean](Oriented.lean) verifies signed summation over arbitrary lists of exchanges, the integer elimination, parity and the numerical lower-bound implication. Recovering the directed readings from actual actor names is the occupied-pair argument above.

This also gives a specific seventh target test. Any further pair within or between the stars has even sign discrepancy in the simultaneous reversal. An extra F parity by itself cannot separate that case. An **integer** F sum on two leaves of the first star changes by −2t. Its residue modulo four suffices. One bit beyond its already known parity suffices, if any uncertainty remains.

### All target graphs

On any fixed graph d changes sign across every edge. An odd cycle forces zero throughout its component. Each bipartite component, including an isolated vertex, contributes one variable with coefficient the difference in its part sizes to the single zero-sum equation. This describes the linear constraints only. Realization by equal ordered lists is a further condition.

For example the star with seven leaves has coefficient −6 and hence no ambiguity. For the six-leaf star the coefficients are −5 and 1. The unused token must carry five times the center difference. This explains why its [actual collision](Star.md) requires more than the cost of simply flipping all eight signs. Each odd difference there gives at least 12 total absolute units, requiring at least six F commands across the words. The parallel E edge must supply the opposite flow, since after removing both edges the two sides disconnect and the final placements agree. The same counting bound applies to E.

## 2. What is supplied

There is a sharp test of exactly how much order the proof is missing. Take stars 12,25,27 and 48,68,38. Keep five lists whole. For target 38 retain the ordered list on E,F and the ordered list on all other names separately, forgetting only their interleaving. Even attach to **every** retained letter its direction and the site of the stationary target member, computed before splitting the list.

| Target | ACHEFBDGCHEF | EFAHBGCDEFGH |
|---|---|---|
| 12 | EFGC | EFGC |
| 25 | ACEFG | ACEFG |
| 27 | AHBGC | AHBGC |
| 48 | BDEF | BDEF |
| 68 | CDGH | CDGH |
| 38 | **HHEF** | **EFHH** |

The sixth list runs two closed excursions from 38. HH moves 3 to 7 and back, EF moves 3 to 1 and back. Site 8 stays occupied. All decorations therefore agree after the split. Both words have length 12. Their scheduled counts of C and G differ. The final placement in site order is 61875243. The sign masks are 226 and 29. On the A-only column the response masks are 117 and 69, distinguished by the E coefficient.

**These words are distinguishable in the original problem.** Their value is that even erasing just this block order from one list suffices to break recovery. This also defeats methods using only the six ordinary lists together with the separate directed E,F records. [Lean](Interleave.lean) checks the exact words and response masks. [Both lifts and all decorations](logs/timing.txt) are checked in Python.

This pair has minimum combined length for an all-sign reversal with equal placements. The relative signed transformation must be the all-sign identity permutation, at distance 24 in the eight generators by the [complete breadth-first computation](logs/repeat32.txt). Concatenating the first word with the reverse of the second realizes that transformation. This lower bound does not assume equality of any histories.

## 3. The minimum repair

On the two cases in table order the weakened record has least twin (0,1). The bit “H first on 38” resolves it. [Native execution](Timing.obl) takes the common weakened record as constant after the independent list check and reads the actual extension answer. [Receipt](logs/timing.json) · [all five reversed controls](logs/timing.txt).

More generally, **if one designated history has to be stored as the two decorated lists above, the minimum bank size is exactly seven**. Every bank of six already excluded with full lists still fails. The two-star graph is transitive on its six edges. A common routing prefix transports this collision to any designated edge. Its reports, including directions and stationary sites, prepend identically. The seven-leaf star suffices even with all seven lists split this way. The signed F sums are available and the final pair at each target follows by toggling membership at the endpoints of all its reports in any order. Distinct signatures then give placement. This is a theorem about loss of interleaving only.

## 4. The next irreducible reduction

For the original problem, apply the integer rule separately to each [matching component](Runs.md) of duplicate occurrences. Indeed recolor just that component F and all others E, preserving equal lists. A failure requires a component with odd t. It must contain at least 4|t| occurrences since each contributes two signed units. Moreover, summing t over all components gives zero by the bridge argument. At least two components have odd t. In particular there must be at least eight duplicate-edge occurrences across a competing pair.

At equality for a component of four, each token occurs once. Give a left occurrence the sign + and a right occurrence − when computing differences. Up to negation the positive tokens are the first center and the three leaves of the second star. The negative tokens are their complements. Every exchanged pair joins opposite signs. A center and leaf of one star must occur together or on opposite histories, since otherwise their channel sees two F entries against none. This leaves just two possibilities.

* One occurrence exchanges both centers and the other history uses three leaf pairs across stars.
* Two occurrences on one history each exchange a center with one of its own leaves. The other history has the two remaining cross-star leaf pairs.

The first follows if the centers meet. Otherwise each center requires its own leaf and the cross pairs must be opposite both. [Enumeration](interleave.py) verifies 12 and 36 labelled assignments for fixed sign orientation before quotienting. No restriction to four occurrences has been proved.

The unrestricted [search](oriented-search.cpp) now needs only the all-sign difference. The same [distance, queue and symmetry arguments](Horizon.md) exclude every combined length through **32**, over all placements. Combined length is even, so a collision requires **at least 34**. The exact open question is whether any matching component can carry an odd integer under the six full list orders. Neither the shorter split-record collision nor the general integer constraint decides it.
