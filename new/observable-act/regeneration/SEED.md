# 06 · Remove the installed phase ramp and inward wiring

Place the same seven-symbol cell at every site of an integer line. Put one root mark at the origin and initialize all remaining sites to the same blank. Each cell can distinguish its own two ports, follow either for two edges, compare, and update its own grade. No site needs a coordinate, distance, assigned direction to the origin, even/odd label, periodic phase initialization, external clock, or schedule. Swapping the local names of two ports simply swaps the corresponding stored port references. Supply an atomic local operation and repeated opportunities for effective acts as specified below.

**Theorem.** The uniform rule below has exactly one enabled site initially. Every finite legal prefix has a further productive act. In every infinite sequence of productive acts each site changes infinitely often. The (k+1)st root change occurs at some inclusive index J with

    (k+1)² ≤ J ≤ 2k²+k+1.

Every intervening integer is attainable. Each admitted act uses one productive F18 turn on one eight-coordinate resident, tolerating one arbitrary flipped coordinate per resident since the last clean encoding. The entire reachable event order follows from local contacts. A complete stop remains possible under the original unrestricted semantics.

## Construct the local rule by eliminating the proof coordinates

Let d be distance from the root and u the number of local changes. In the proof use h=d+2u as in [Return](WAVE.md). Between a parent and child the difference u_parent−u_child is zero or one. At a local minimum the inward difference is one and the outward difference zero. The extra inward test requires the second inward difference to be one as well. Therefore we can remove d and h entirely from the device. Retain only p=u mod 2 and a role. A blank has p=0.

| Local symbol | Clean representatives | Meaning |
|---|---|---|
| 0 | 3 | Virgin |
| 1, 2 | 56 / 199 and 202 / 219 | Root with p=0,1 respectively |
| 3, 4 | 45 / 73 and 21 / 126 | Parent through first port, p=0,1 |
| 5, 6 | 115 / 179 and 14 / 144 | Parent through second port, p=0,1 |

* Root requires both neighbors to have its own phase. On admission toggle phase.
* A virgin requires exactly one nonvirgin neighbor. Provisionally call that port the parent. For an already oriented site use the stored parent port.
* The parent must be nonvirgin and have the opposite phase. The other neighbor must have the site's own phase. Unless the parent is the root, require the next site beyond the parent to be nonvirgin with the site's own phase. On admission keep the parent port and toggle phase, so a virgin becomes oriented with p=1.

The root is initially the only site satisfying all tests. The visited sites together with the original root always form an interval, by the virgin rule. Thus a first parent points inward and remains correct. For a virgin with either neighbor already marked the same rule applies, and one with neither marked could not be a height minimum. At distance one the initially marked but still unchanged root has p=0, preventing premature growth. Inductively these tests are equivalent to the height rule on **both** rays simultaneously. Any instruction reading a neighbor's role needs only to know blank, root, or other. Local port names need not be aligned.

The [synthesis](seed.py) searches the actual comparison form. It constructs pairs with disjoint comparison supports, joins the pairs needed for toggles, requires a separate blank capable of both first directions, and separates all noisy symbol sets. The [cell rank lower bound](CELL.md) requires two representatives per requested destination and one for the never-requested virgin. Thus 13 is optimal for this seven-symbol interface with productive single-turn writes. This is no lower bound on the number of symbols for all conceivable architectures.

[Native decoder](data/SeedDecode.obl) · [Local admission](data/Bud.obl) · [First write panel](data/SeedWrite0.obl) · [Second panel](data/SeedWrite1.obl) · [Swift repair](data/seed.core.json) · [All 122 requests on 113 received grades](data/seed.json). The ordered-contact panel operates after parent selection. The generator checks reflection on all 16,807 five-site symbol assignments and tests actual local choices against an independent height rule after each update.

## Sharp timing and a radius obstruction

As in the [tape event proof](TAPE.md), the predecessors of (v,h) are the site's preceding event, adjacent events at level h−1 and, when present, the inward grandparent at level h. Initialization deletes nonexistent events. This time there are two sites per positive distance. The strict past plus the root consists of h+d≤2k, giving k+1+2Σ_{i=1}^k i=(k+1)² events. The maximal preceding ideal has every event below 2k. At each height h there are h+1 events, giving Σ_{h<2k}(h+1)=2k²+k. The same downward-closure argument gives all intermediate lengths and extendibility. The root's unbounded returns imply the same for each fixed site. With charge 2⁻ʰ the total is 4. Neither that charge nor any timer is an input to the rule.

There is a simple reason a second contact matters. In the same unit-gradient architecture a virgin's parent can have made at most one visit while the virgin remains unchanged. If the first visit is ever allowed, then a radius-one rule seeing just the three displayed symbols must permit it with a once-visited parent and a virgin child. A sequence can march from the root indefinitely taking only first visits. The radius-two rule blocks that escape without a fairness hypothesis. The obstruction assumes no additional messages, changing parent payloads or hidden parent states.

The [snapshot decoder](CLOCK.md) still applies to one ray. For a query at distance d convert the live p into the former phase by XOR with floor(d/2) modulo two. This conversion belongs to the observer who walks from the root. For the lower bound use the radial alternatives on both sides. No virgin test is granted in that **phase-only** contract. With access to roles one would have extra observations.

## What the single seed does and does not supply

A useful extension in a larger alphabet is a computation on the half-line, mirrored on the two sides. At even distance 2i use a cell for letter i. At distance 2i+1 use a cell for a pair of adjacent letters. Infer type from the parent's type at first visit. A virgin read as a data source supplies blanks. The first root event emits an initial head letter. At level 2n+1 the odd sites collect adjacent letters of row n. At the next even level the two overlapping pairs provide the three letters for any radius-one transition. The root uses a left boundary and the first pair on either identical half. The unit gradient guarantees the required level. Beyond the first-visit cone the prior letters are blank by finite propagation. This implements the ordinary half-tape simulation of [the computing tape](TAPE.md) for a program compiled into the larger rule. The seven-symbol code above implements the control process alone. A larger alphabet needs a separate encoding and fault analysis.

The strongest unconditional fact about launch here is **uniqueness of the enabled productive site**. The local operation still has to occur. The empty history and the first legal change are both compatible with a description of the initial grade and its allowable turns. This [original obstruction](../primitive/BARE.md) is preserved even after all the other choices of site have been eliminated. Assuming maximal legal execution suffices because every finite prefix is extendible. Simply naming a trace maximal would supply that progress premise.
