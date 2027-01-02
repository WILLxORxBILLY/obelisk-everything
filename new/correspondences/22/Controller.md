# Ten free endpoints realize both native comparison forms

[Boundary theorem](Boundary.md) · [Core X, §§3–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f143930a54a68abc8b9d849fb4825bb4eb383bc0/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md) · [Papers 21](../21/Bank.md)

## Charge is a choice, then the comparison is forced

In an even disk with ten free vertices, each logical grade is an even subset modulo complement. It has a unique representative avoiding a marked vertex 9. These are the even subsets of 0 through 8. Their dot product is nonsingular since an orthogonal vector is constant and nine is odd. The marked charge $q(x)=|x|/2\bmod2$ polarizes to this form by counting the intersection twice. It has $36+84=120$ odd grades. Ten is the smallest number of free vertices on an even disk carrying an eight-dimensional nondegenerate quotient.

**A physical mark or equivalent refinement is extra.** Without the mark this formula changes on complementation. In fact no permutation-invariant quadratic refinement exists. All two-element sets would have a common charge c. The otherness of two overlapping pairs is one and their sum is a pair, forcing $c=1$. Five disjoint pairs sum to zero in the quotient but their charges would sum to one. Distinct marks give ten distinct refinements since the difference on a pair containing just one mark is one. Four binary answers are necessary to specify which of these ten by arbitrary yes/no queries. We do not assume the underlying geometry is permutation invariant.

Map the eight original unit grades linearly to the following little-endian masks of length nine.

| chart | images in order |
|---|---|
| E | 363, 235, 366, 249, 129, 144, 33, 399 |
| U | 252, 380, 249, 366, 318, 303, 33, 399 |

Every image has weight two or six. Taking all pairwise intersections mod two gives exactly the respective row masks (22,41,73,134,97,146,148,104) and (230,217,185,118,110,157,155,103). Each list is independent. These finite identities, checked by [control.py](control.py) and [Bridge.lean](Bridge.lean), prove full isometry including F18 by linearity and polarization. The maps are different placements. A single fixed set of physical operators cannot have two different Gram matrices.

Both take $h=3$ to the pair 78. Its centralizer W is the same native hyperplane in both charts, radical $\langle h\rangle$. In the endpoint picture W consists of an even subset on seven vertices 0–6 and either both or neither of 7,8. Each coset modulo h has exactly one odd member since h is odd. There are 63 noncentral odd actors. In this discussion support counts the **minimum number of free endpoints**, allowing complement, not edge length, power or pulse weight.

## The controller

| issued mask | E free endpoints | U free endpoints |
|---:|---|---|
|5|02|02|
|48|04|04|
|58|01|01|
|64|05|05|
|104|36|56|
|252|35|35|
|197|2469|2469|

Strings representing these patterns exist by the disk theorem. For 197 the marked representative is the complementary six-set. Turning a pair acts as that endpoint transposition. The six pair actors in each chart form a tree on the seven vertices and generate their symmetric group. Mask 197 adds h and a four-subset of the seven in the marked representative. Conjugating by permutations gives every such four-subset plus h. Turning one against another with intersection exactly one gives an arbitrary six-subset of the seven (partition it into two triples and add the remaining vertex to both). These $21+35+7$ grades exhaust the 63. This proves individual generation without enumeration.

**Minimality.** To reach all 63 starting at one issued grade, the active set must span W: the pairs span the even space on seven and a four-subset plus h supplies the remaining direction. Hence at least seven independent issued actors are necessary. The same lower bound even with a separate initial grade follows for full transitivity: displacements lie in the actor span, and the affine span of the orbit is W since a hot triangle of pairs sums to zero. Pair-only actions preserve size, so at least one nonpair actor is necessary. A six-subset avoiding h can only generate pairs and other such six-subsets with the pairs: two distinct six-subsets meet in five, hence add to a pair. Thus with six pairs, the exceptional actor must be of the displayed type. Seven actors and one four-endpoint exception are sharp here.

Only $B(64,104)$ changes, from zero to one. Only actor 104 changes endpoint placement. At least one pairing and one placement must change if the common input is an issued grade and one wants independent outcomes: with the same Gram table, the evolving coefficient vectors on the ordered bases would be identical. Six common physical placements and one changed endpoint attain both minima. This does **not** mean that the eight original preparations coincide.

## Exact joint synthesis and the physical limit

The actual algorithm starts at $(5,5)$ and applies one common address a at a time:
$$(x,y)\mapsto(T^E_a x,T^U_a y).$$
No query determines which chart is installed. Breadth-first search visits all 3,969 ordered targets. The counts for lengths 0 to 13 are

~~~text
1 4 9 18 41 105 246 508 811 897 757 432 126 14
~~~

Each next layer exhausts all seven continuations and discards just previously attained ordered pairs. This is exact shortest synthesis by induction on length. [control.py](control.py) also replays all paths forwards and backwards. In these **fixed placements**, requiring 5 among seven, six pairs per chart, one exceptional actor in each, one changed placement and one changed comparison, the optimum worst length is 13. Indeed the exceptional index must agree and cannot be 5. The six pair masks together with h must have rank seven. Enumerating all such choices from the 17 common pair candidates and 27 permitted common exceptional candidates leaves 896 menus. Their exact worst lengths and counts are in [control.txt](control.txt). Core X's original seven use **three** four-endpoint actors in each placement. Their worst joint length is only 11. This is a support versus time trade, not a speedup or a global optimum over all markings.

[Both](E.obl) [native files](U.obl) make the seven labels and h from the original eight by the same 14 straight-line turn expressions, check all intermediate grades against eight actual comparisons, generate the shortest path tree as shared terms, then check both projections of all 3,969 outputs. Deliberately reversing the failed coverage test must fail. This tests arithmetic, not an independent contact sensor. With retainable values and a supply of target copies, keeping every intermediate costs 22 grade slots before a working target, 14 prepared targets and 14 attempted setup turns. A query then needs a separately initialized 5 and at most 13 turns. Uncompute by reversing the known path if the result was only borrowed. Target copying, coherent release, routing and reading are separate operations. A simple explicit lookup uses 3,969 words of at most 39 address bits plus four length bits, or store a predecessor per state. A single perfect chart discriminator suffices if one can query 64 against 104, but none enters the program.

**Signed extension under the extra coherent contract.** Put $J_aJ_x=(-1)^{\eta(a,x)}J_{a+x}$ with $\eta$ the strict lower triangle of B plus identity. This is associative by bilinearity and has the required commutator and squares. In a compatible unitary representation an odd lift is skew and $R_a=(1+J_a)/\sqrt2$ is unitary. Its conjugation is identity on a cold target and $J_aJ_x$ on a hot one. This follows by expansion. The inverse negates the hot result relative to the forward hit. In the complex disk sector one may choose the skew lifts of the eight logical basis strings, fixing phases to square to minus identity, then multiply them in ascending order. The anticommutations give exactly this eta. These are choices of representatives, orientation and control. The physical sector is complex dimension 16; no equality with a specified real hardware representation is inferred.

Using signs actually produced by applying this rule to the 14 setup turns (positive input roots), 104 and 252 acquire a minus in both charts. [native.py](native.py) retains these signs and performs a separate exact breadth-first check of **all 15,876 pairs of signed noncentral odd targets**, with maximum forward distance **14**, including 18 pairs at that distance. It checks every signed edge with the true inverse. The graph has finite size, at most seven edges per vertex. Grade-only reversal cannot certify this signed inverse. Every control actor commutes with h after preparation. Root preparation need not preserve h.

This gives a common short control alphabet for conjugating an independently available coherent rotation around 5 to either oriented axis pair. Continuous universality additionally requires an angle resource and the hypotheses of Core X. A measured classical chart flag can choose a table and still erase cross-chart coherence. Nothing in the binary predictions detects dephasing of a superposition of chart labels. The lattice supplies logical representatives, not their dynamical issuance, common phase or authenticated occurrence.
