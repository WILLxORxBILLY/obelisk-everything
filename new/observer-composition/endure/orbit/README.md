# What survives one encounter of unknown direction?

[Local calculations](Unordered.lean) · [Lean output](lean.log) · [Finite checker](check.py) · [Counts](checks.log)

## Ask for every past fact at once

Take one actual effective hit. Form all pre-hit and post-hit cases consistent with the supplied algebra, across possible histories and refinements. No particular refinement must grant them all. A past function survives the evidence if a single readout of that evidence gives the function of the preceding state on every case. Link two preceding states whenever they have a common possible output with the same evidence. The connected components give the **finest surviving partition**. Indeed equality propagates along links, and the class of any compatible predecessor decodes the class unambiguously on attained evidence. Every surviving function factors through this partition. No target is selected in constructing it.

## Even two names can carry no prior information

Allow all current ordered grades and both actual endpoint names, withholding only their direction. Work throughout one orbit of the algebraic candidates. Suppose the positive graph is connected and has at least three positions.

**Theorem.** Only constant past functions survive this evidence. In particular removing the two names, alignment or the grade readings cannot rescue any past function.

**Proof.** Write D(ij) for the two hits ij then ji. A pre-state and its image by D(ij) have common evidence. Use ij from the former and ji from the latter. The two resulting ordered rosters coincide, since ji undoes itself. The two endpoint names agree as an unordered pair. Thus any surviving function is invariant under every such double.

To simulate a single positive 01, choose a third position 2 linked to either of the two, possible by connectivity. The following entries are **doubles** in chronological order.

| Prior 02 | Prior 12 | Sequence of doubles giving exactly the single 01 |
|---:|---:|---|
| 1 | 1 | 12 01 21 20 |
| 0 | 1 | 01 02 10 20 21 |
| 1 | 0 | 02 12 10 21 |

Each row ends at the coefficient masks 1,3,4 from 1,2,4. The [Lean decisions](Unordered.lean) check positivity at every substep and exact equality in these formal coordinates. Bilinearity extends the identities to any ambient roster. No outside position changes. A hit keeps its edge and can delete other edges only when there is a two-edge alternative through its actor. Thus connectivity persists, and every single hit preserves the putative function. This proves constancy on its orbit. These doubles prove logical implications between candidate cases. They require no executing controller.

For a component of just two positive partners there are six ordered pairs on the grade hexagon. A double advances by two, giving two classes. One can read the prior class by flipping the current class when this component was hit and leaving it alone otherwise. Isolated positions are fixed. Consequently for arbitrarily many components, within a single orbit with ordered grades and the actual unordered pair, there is exactly one independent binary class per two-position component. If the orbit is a singleton with no hit the experiment is empty.

## The exact role distinction on the eight

Now take prior questions of the anonymous comparison graph. Current evidence is its successor graph with the indicated marks, modulo simultaneous relabelling. Marks are hypothetical information. No physical access to one is inferred.

| Evidence added to current drawing | Surviving classes globally |
|---|---:|
| None | 1 |
| Either actual point, without its role | 1 |
| Both actual points without direction | 1 |
| Actor point only | 2 |
| Recipient point only | 2 |
| Both points with direction | 1,242 |

A point of unknown role may be either endpoint, so this evidence can be produced from the unordered pair. For directed evidence the inverse reconstructs the preceding graph.

The two binary partitions have distinct intrinsic descriptions. Let $g_i$ be the grades and $g_i^*$ the basis dual under B. The installed charge Q is one on each grade, preserved by each positive hit. Define

$$S=\sum_i g_i,\qquad L=\sum_i g_i^*,\qquad a=Q(S),\qquad b=Q(L).$$

These are graph calculations. In current coordinates the charge of a subset is the parity of its size plus its number of internal edges. Hence a is edge parity on eight positions. The coordinates of L solve $M x=\mathbf 1$ for current comparison matrix M. No reference basis needs to be read.

From the successor, the preceding S is the current S plus the actor. Thus the prior a is the current a plus one plus actor degree modulo two. The preceding L is the current L plus the dual at the recipient. Indeed replacing recipient j by its sum with actor i changes dual i by adding dual j and leaves dual j alone. Both recovery formulas are exact. The actor partition has sizes 671 and 571. The recipient partition has sizes 868 and 374. In order 00, 01, 10, 11 their joint sizes are 482, 189, 386, 185.

**Proof of maximality.** The [checker](check.py) uses the [shape construction](../../reach/shapes.py). At each post-shape enumerate every directed positive mark, invert that hit, and group the predecessors by the indicated partial mark in this drawing. Union each group. This handles all post-isomorphisms since each transports any inverse candidate to another enumerated mark at the same drawing, with unchanged predecessor shape. No conflicting predecessors are missed. Over 33,486 directed marks at the 1,242 representatives the resulting classes agree exactly with the stated functions. This computational proof concerns anonymous prior functions. Ordered-grade priors at an actor or recipient can carry more, including the respective vectors S or L.

At **both initial installations** every possible first hit preserves both bits without reading any mark. Equivalently, each possible incoming hit to either drawing has both old answers equal to the present ones. There are exactly nine such shapes. Across the orbit 29 post-shapes determine prior a alone or together with b, and 81 determine prior b alone or together with a. The two launch bits both start at zero. Their survival by itself certifies neither launch identity nor an event.

Restrict preceding cuts to at most d effective hits from either launch and repeat the unions. At d equal to 0, 1, 2, 3 there are respectively 2, 5, 36, 175 shapes. With no mark they give 2, 2, 1, 1 classes. With the unordered pair they give 2, 2, 2, 1. This is a bound on when ambiguity arises across cases. No device is given a clock.

## The distinction fails to compose without retained evidence

Even a full ordered list of actor points and a terminal drawing cannot carry a nonconstant anonymous prior function across two or more hits. A surviving function must already survive one hit, since two aligned one-hit cases can be extended by the same positive suffix. The only nonconstant candidate up to recoding is a. The first two rows below contradict it. For recipient lists use the first and third rows, contradicting b.

| Prior ordered grades | Hits to E | Prior ab |
|---|---|---|
| 2,3,4,8,16,32,64,128 | 10 01 | 00 |
| 1,2,4,8,17,34,64,128 | 15 04 | 11 |
| 17,34,4,8,16,32,64,128 | 40 51 | 11 |

All three start on the orbit by reversing the displayed hits. Their terminal ordered grades agree. Append any common positive suffix for longer lists. In contrast a supplied accumulated bit for either statistic suffices by adding its changes modulo two at the actual cuts. The examples prove one extra binary distinction necessary in this terminal evidence model. No acquisition, storage or routing for that bit is inferred.
