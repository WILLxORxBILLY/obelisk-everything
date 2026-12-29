# The first send can remain recoverable forever

[General contact theorem](Fresh.md) · [Lean](First.lean) · [Native turns](Fresh.obl) · [Independent enumeration](First.py) · [Cost of running the process](Memory.md)

Fix **one** initial graph with just U–V missing. A step can use either direction of a positive comparison. Every step after the first must use a comparison the previous step made positive. This is the archived [freshness condition](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/feedback/Probe.lean#L10). Ask which facts about the first choice have to remain distinguishable if the process keeps producing its own next contact.

There are two complementary statements.

* On infinite histories we can try to read the past from the actions yet to come. This requires no assumption of a controller.
* If an operating record must itself issue an indefinitely valid continuation, equal records must admit a common infinite continuation. A distinction forced by disjoint future action sequences must then be preserved in that record. The requirement concerns every history the record has to support. A mechanism committed to only one starting choice faces no uncertainty about it.

Neither statement says the current comparison graph includes all necessary information.

## Four participants

Put values (c,c,a,b) in slots U,V,A,B, with a,b a positive pair and c = turn(a,b). The three different values are mutually positive. A turn by a different value exchanges the other two. Every indefinite history is one of the following four cycles. Each entry shows the sender. The receiver stays fixed. Columns after the first three repeat in the same order.

| Receiver | First | Second | Third | Fourth |
|---|---|---|---|---|
| U | A | V | B | A |
| U | B | V | A | B |
| V | A | U | B | A |
| V | B | U | A | B |

**Proof.** The first send must create the missing edge. So it goes from A or B into U or V. Consider A → U. It turns U from c to b, opening U–V. Using the new edge backward, U → V, creates nothing. V → U is therefore forced for continued activity. It turns U from b to a, opening B–U. By the same reasoning B → U must follow. It turns U from a to c, opening A–U. This time the state has returned exactly to the initial four values, with the first send now forced. The same calculation after swapping either pair of roles gives all four rows.

**Any two consecutive future sends, at any later time, determine the entire first send.** Their common receiver gives the row pair. The two rows for that receiver traverse a triangle in opposite orders. No ordered pair of consecutive senders belongs to both orders. The decoder needs no clock. Just one send can fail, since the two rows for U both send V → U at the second step. This proves the sharp length two.

Consequently a mechanism able to resume *all four* after their first fork must retain four distinguishable possibilities forever, even when only a single send at a time is required. A closed deterministic record must determine the next two sends by applying its own rule twice. Even a record merely required to support one common infinite schedule per value cannot merge these cases. In particular after every three sends the expression has precisely its original four slot values. Any such mechanism needs information beyond those values. Two bits suffice in addition to them, by retaining the newly opened edge, or equivalently the next required send at each return. See the [general memory calculation](Memory.md).

The available turns can really erase the distinction. After the return, reverse the newly opened edge instead of taking the continuing direction. All four resulting comparison graphs are identical, missing U–V and A–B, with no newly opened edge. All four permitted histories end. The final named slot values can be c c a a or c c b b, so the terminal merger is of comparison graphs and fresh options. The earlier three-step return is equality even of literal values.

[First.lean](First.lean) checks the transitions under the three-value law by cases, constructs the infinite histories, proves the forced sequence by induction and decodes distinct initial choices even at different dates. The model uses the three-value exchange table. Its application to the positive pair is checked with actual native turns in [Fresh.obl](Fresh.obl). The program first checks the common last two steps, then prepends the differing first turns from a single start and also checks the terminal merger. The [graph test](First.py) independently exhausts the legal actions.

## Five participants and beyond

**The receiver is exactly the part of the first send that every continuing history must retain.** More generally, for any fixed positive prefix length, any two viable histories of that length with the same receiver can be extended through the same number of further steps to identical graphs with identical last openings. Thus every report of that prefix forced to remain available throughout all possible continuations factors through the receiver. In this statement the operating state is allowed to be the graph plus its last set of added edges. This state supports all legal future choices. The claim is about what is compulsory across histories. A particular expression with extra saved history can retain more.

The [clique theorem](Fresh.md) shows that the receiver d never changes. Every future send therefore identifies it. It remains to prove that nothing finer is compulsory.

**Earliest merger for two first senders.** Let p be the other endpoint of the initial missing pair. Compare two possible first senders a,b into the same d. Choose another participant r outside {d,p,a,b}. Make these sends into d.

    a, p, r, a, p
    b, p, r, b, p

At step five d has neighbors {r,p} and only r was just added, in both histories. Every other participant is in the same unchanged clique. The two cases now have exactly the same possible futures, including an infinite one. To see minimality let K be the clique and write q for the first sender and s for the third. The table is forced for any choices.

| Step | Neighbors of d | Just added |
|---|---|---|
| 1 | {p,q} | p |
| 2 | K except q | K except p,q |
| 3 | {q,s} | q |
| 4 | K except s | K except q,s |

Each row identifies q given d and both columns. The bare graph can already coincide at step three, by taking s to be the other history's first sender. It cannot coincide earlier. This separates the times at which the current graph and the record of possible handoffs can forget.

**Arbitrary prefixes.** If the common elapsed length is odd, complete the current two-send block. At even positive time record the two successive missing neighbors (x,y). The graph lacks just d–y and the newly added edges join d to K except x,y. One more two-send block replaces (x,y) by (y,z) for *any* z different from x,y.

On at least four members of K this directed graph of ordered pairs is strongly connected. Reversing (x,y) is possible along x,y,c,e,y,x for two other distinct members c,e. So any desired next neighbor can be used immediately or reached by this detour. Route to a desired first vertex, then to its desired successor. Moreover every target pair lies on cycles of lengths three and four, by traversing a triangle or a square. Two paths to it can therefore be made equally long. Every integer at least six is a sum of threes and fours, so pick a common length at least six beyond both lengths and append cycles. Arrival at the same pair gives identical graphs and last openings. They can continue identically forever.

Thus, from one start, two bits of first-choice information are compelled at four sites, and just the binary choice of receiver is compelled from five onward. This measures a report of the **past**. At five or more sites the [four-value cost](Memory.md) of accommodating every live prefix also involves information about *recent* sends that need not survive permanently.
