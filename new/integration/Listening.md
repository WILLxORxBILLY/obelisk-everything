# Can the history supply the missing probe?

## 1. What is forced

**A record of actual positive turns can answer a question that no further comparison of the endpoint can answer.** Here is an exact criterion. It works for a tree on m sites with one edge named twice, where m is divisible by four and at least eight. It also gives sharp costs on the [eight-name swap](Swap.md).

* **Cases X** are arbitrary finite chronological words of seed names, with repetitions. The names are the tree edges with one duplicate E,F. Compare by intersection parity. A command acts on each current target by the total turn. Silence leaves it fixed.
* **Record S** includes the one-probe equivalence class as a mathematical condition. Equivalently compare only words already known to agree on every such test. Start a fixed bank of old positively attainable targets. Whenever one or more fire, retain the actor name once in order. There is no entry for an entirely silent command. Neither the firing subset nor an external step number is needed.
* **Target T** is the complete response Z on arbitrary extensions. Equality means the same total action on all enlarged profiles. The extra bit constructed below can be calculated without the one-probe record. Its sufficiency for Z is conditional on that record.
* **Allowed operations and costs** are specified separately for construction, observation and memory below. No command selection or automatic retention is assumed.

Give each site its vector of memberships in the initial target pairs. Call sites with the same vector a class.

> **The record determines Z for every word exactly when some class has odd size.**

In particular **two intersecting, distinct old pairs suffice and one old pair always fails**. The two lifts of the same pair still give only one membership test. Two disjoint pairs fail too.

### Proof

The map from formal name parities to even subsets sends each name to its endpoints. The unduplicated tree gives a basis, by removing leaves. Its duplicate adds precisely the kernel direction h=E+F. The comparison is the dot product on site subsets. Every positive product of pairs is a pair, and every site pair can be built along its tree path. A turn on pairs exchanges the two sites of the actor, including the cases in which the pair contains both or neither.

Let r be the tree lift of the full site set. The radical is exactly the span of h and r, since a subset orthogonal to all pairs has constant membership. For two words in one fibre their response difference K has DK=0 by letting an old name listen to each arbitrary column f. Also fᵀKf=0 by self-listening. Thus K is alternating and supported in the radical. The only possible nonzero difference is

$$
K=rh^\top+hr^\top.
$$

This is the necessity argument of the [entropy reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21a08a821c8c86e6ca44d517bc5bed8b10248145/new/entropy-geometric-frontier-20261228/reduction/README.md). It uses no classification.

For a site subset J let f_J record which tree edges have exactly one endpoint in J, including both copies of the duplicate. Let g select F alone. Then

$$
g^\top K f_J=|J|\pmod 2
$$

for the nonzero K. **There is an internal calculation of the reading** gᵀZf_J. Move J by the successive transpositions. Toggle one bit when F has exactly one endpoint in the current J. Indeed a firing exchanges membership at those endpoints and adds the actor's comparison row to the column. This is exactly the response recurrence. The bit is its F coefficient. The column f_J for odd J could never be made by an old item, since it pairs to one with r. The recurrence needs no such item.

Take J to be an odd class. If no target fires, the actor exchanges equal membership vectors, so it changes neither the transported J nor the bit. Deleting every such occurrence is exact. This proves sufficiency. [Listening.lean](Listening.lean) checks the deletion theorem for arbitrary unions of signature classes. It also proves a general converse for recovering a whole machine state. A filtered log determines that state on all words iff each deleted step fixes it after every prefix. Necessity compares the prefix alone with the prefix plus the step.

Conversely, if every class is even, match sites in pairs inside each class. For each matched pair route its sites to the duplicate edge by a tree word, perform EF, and undo the routing in reverse order. In the rival history use EE instead. Routing exists since tree transpositions generate all permutations. Neither central command fires on any watched target. Both versions restore all target profiles. **Even retaining the separate firing flags and timing of every named positive event fails.** No silent actor name is read.

To check the gap, conjugation transports E to the tree lift a of the matched pair and F to a+h. This holds on formal parities by uniqueness of the tree lift and invariance of h. On every enlarged space conjugation transports turns to turns. The doublet response is

$$
ah^\top+ha^\top+hh^\top .
$$

The matched pairs are disjoint, so all cross terms vanish. Their sum of lifts is r, and m/2 is even, cancelling the last term. The rival response is zero. This proves necessity and attainment in the same one-probe fibre. For m congruent to two modulo four the last term survives and this argument fails. In fact the charge of the full subset is then one (half the even weight mod two refines the dot product), excluding this wedge by the entropy charge identity.

## 2. What is supplied

**Which events are retained matters.** The joint log assumes the same actor is applied to each target and a shared occurrence is recorded once. Two independently preserved trees need not explicitly encode that correspondence. Distinct E and F are supplied as construction names. Deciding positivity does not itself label the actor. The criterion concerns fixed banks, with the unrestricted menu for the lower bound. With F removed, the F coefficient is always zero. With a single available actor A its response is already decided by the old action when A has a partner. The matching argument then has no basis.

**Profiles alone can fail throughout.** On eight sites take
`A B C D E F G H = 12 34 56 78 13 13 15 37`.
Use W=ABCD, U=EFGHEFHG and V=EEGHFFHG. Here r=ABCD. The following table uses the positive trace starting at E. Read C against the moving item immediately after each positive step. The last column tracks the site initially at 1 and toggles on its participation in F.

| case | word | fired names | C after each firing | bit |
|---|---|---|---|---|
| 0 | WU | AB | 00 | 0 |
| 1 | UW | GHHGAB | 111000 | 1 |
| 2 | WWU | ABABGHHG | 00001110 | 1 |
| 3 | WUW | ABAB | 0000 | 0 |
| 4 | WUWU | ABABGHHG | 00001110 | 1 |
| 5 | WVWV | ABABGHHG | 00001110 | 0 |

Cases 4 and 5 have the same multiset of commands. At every position they use identical old profiles. Even all old initial targets, all intermediate old profile comparisons and adaptive tests computed solely from those profiles give identical answers by induction. This does not extend to intermediate readings of arbitrary added columns. V cancels by involutions and W squares to identity. U is an involution by the silent doublet calculation in [Swap](Swap.md), so WUWU realizes the swap difference. Their responses differ by the wedge.

**Joint force test.** Supply the family index 0,1,2 for each successive pair. It already determines all final old readings on E. On the six ordered cases, each family leaves both answers possible. The least false and true witnesses are respectively (0,1), (3,2), (5,4). Index 3 is infeasible. The least collision is (0,1). Adding the XOR of the C readings moves it to (4,5). On cases 0–3 the XOR alone is the answer. No constant one or paid Boolean product is needed. This is a one-bit repair of the two original swaps, without extra items, names of fired actors or a supplied clock. It requires access to the successive positive products of this target.

[Native judgments](Listening.obl) reconstruct the positive chains with produce. For the joint monitor they use four readings from the supplied event logs on A and E. In these six logs the twin reports occur in adjacent pairs with E first. Record whether the marked site is on 13 at the second event and whether that event is F, twice, padding absent events with zeros. XOR the two ANDs. [Generator](listening.py) computes these inputs from the logs separately from the target response. The native model is file scope. It does not establish availability of an event stream.

## 3. The minimum repair

* **Frozen answer.** The attainable ambiguity has size two. A single bit suffices and zero fails. For odd J this bit can be collected using the joint log. If the only available inputs are projected histories, the collision above forbids any formula, no matter how much memory it uses.
* **Acquisition.** Among fixed positive targets two are necessary and sufficient on this family. A and E already intersect at site 1. No preparatory products are needed. For a common suffix the wedge remains unchanged since DK=KD=0. The two runs have the same projected permutation (the action on pairs is faithful here). They therefore give equal subsequent increments to the bit. For the C reading, equal final E profiles also give equal increments. This preserves a difference under a common suffix. Reading the original answer after an arbitrary unknown suffix is a stronger demand. Case 3 is a prefix of case 2, so without a boundary that demand fails.
* **Online memory.** With only the sequence of reported names on A,E as input, exactly **16 deterministic states** are required to output the bit for site 1 on all finite histories. Store the site's current position and the bit. This bound counts all state including the output, with no side record. For necessity [the finite certificate](logs/listening-test.txt) gives sixteen reachable prefixes, one for each position and bit. Opposite bits separate immediately. For each of the 28 pairs of positions at the same bit it gives a common suffix accepted after both prefixes with opposite final bits. Prefixes of opposite initial bit at the same position use the same occupied triple, so these suffixes work in both rows. Each suffix symbol meets the current triple on both sides, hence is actually reported. [The checker](listening.py) tests all 120 pairs directly against the response. This lower bound concerns a specified bit on every word. It does not charge four bits to distinguish two fixed cases.
* **Seed cost.** On this tree the least total length of two one-probe-equivalent words with unequal responses is **24**. The least maximum is **12**. For a swap whose two blocks act equally on old profiles the least length per order is **16**. See [the lower bound](Cost.md).

## 4. The next irreducible reduction

**Resolved in [Triangle](Triangle.md).** Does the ordered positive construction on each target separately determine the missing bit **without identifying which firings occurred together**? For the specified eight-name menu, quantify over all pairs of finite words agreeing on the one-probe record and on both individual positive traces. Must their responses agree? This asks whether the common occurrence information used above can itself be dispensed with. No self-enactment or probability law follows from the existence of the monitor.
