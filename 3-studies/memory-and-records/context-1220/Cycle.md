# Can the three records supply their next operation?

[User question, Dec 19, line 3987](/Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T18-30-09-01a290db-219f-7a70-8ab0-31f8737c689f.jsonl#L3987) · [Prior three-letter construction](/Users/will/Developer/obelisk-v6-wt/observer-01a290db/Notes.md) · [Formal checks](Encounter.lean) · [Finite search](encounter.py) · [Graph enumeration](graph.py)

## What the records select

Use the existing four labels modulo four. Choose a path with three sites. On an edge write the pivot first and use the [existing crossing](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) B(a,b)=(2a−b,a). Writing the other endpoint first produces the inverse in the original order. Each edge will use the middle site as pivot.

An edge is available if applying its crossing twice would change that pair. This is a test of the operation itself. It is equivalent to unequal low bits, since B² adds 2 to both labels for an odd difference and otherwise fixes both. The test is a supplied permission. Performing the test physically without altering the pair would be an additional implementation question.

Take all 48 triples containing both parities. The minority parity occupies one site. The enabled edges are exactly those incident to that site. Any enabled edge can act. There is no prescribed word, branch history, or instruction counter. The minority moves across the chosen edge. One or two contacts are available at each state. Nothing here forces a first event.

Let m be 1 when a pair agrees, and c be 1 when both edges are available. For every allowed choice,

    c′ = 1−c
    m′ = m XOR c

When the minority sits at an end it moves into the middle and its own high bit changes. The other two labels still agree or still differ. When it sits in the middle, either move changes one of the two majority high bits. Agreement reverses. So m reverses after exactly two contacts in the sense m(k+2)=1−m(k), regardless of branch. A duplicate appears within two contacts from every distinct triple, then disappears again. A permanent reference would require something else.

## How the original signed operation returns

Write the two replies (m,m′). Consecutive replies transform by (a,b) ↦ (b,¬a), exactly the input exchange followed by pointwise disagreement with the input in the [reply construction](/Users/will/Developer/obelisk-v6-wt/axiom-return-1220/Probe.lean#L7). The square complements both replies. Choosing both outer pivots instead reverses the cycle in the original coordinates. We recovered the action of a composite. We did not recover permission to execute its factors separately.

    (0,0) → (0,1) → (1,1) → (1,0) → (0,0).

This equality of actions admits a converse without a graph. For any relation R and binary observation m, consecutive observations undergo this signed exchange on every two-step path iff every two-step path complements m. Where all successors have the same m and each state has a successor, this also gives a code of the current state. [Lean check](Encounter.lean) · [Axiom output](lean.log).

Four different future streams occur. The [Core receipt](receipts/relative.json) verifies four reusable states with the two total actions “use the preferred edge if available, otherwise take the other”. If instead a request names left or right and may be refused, the observer must remember which edge is available. There are now six reusable states, the equality flag times three possible minority positions. [Named-action receipt](receipts/named.json). For example 102 and 021 have the same agreement stream under successful middle-pivot contacts, but only the first allows a left contact now. This is why knowing every future answer to one question can still leave an agent unable to act.

## How much was chosen?

Give each of the three endpoint types (equal, opposite, different parity) any subset of two pivot choices. Use the same policy under reflection of the path. This is 4³ local policies, allowing stasis or ambiguity. Require a successor everywhere on the 48 states and require every infinite run to keep changing the agreement answer. Exactly two policies pass. An equal edge allows repeated stasis. An opposite edge permits endless exchange of the same two different labels. Allow both directions on a mixed edge and one can undo a non-answer-changing move forever. With neither, a central minority cannot move. Either single choice on mixed edges alone works. The requirement of recurrent changes is explicit. [Exhaustive check](encounter.log).

The old three-letter result allows arbitrary ordered crossings and seeks a match at a fixed horizon. The present two-contact bound adds the local availability rule and concerns a first visit. A match after one move can disappear at a later move. These bounds answer different questions.

## Arbitrary connected graphs

Here is a stronger question. Can *any* observation invariant under a common relabeling of the four labels count each completed contact modulo four, regardless of which enabled edge acts? A common relabeling means t ↦ ±t+c. Vertex identities and the wiring stay available. No absolute high-bit frame is available.

**Result of this pass.** Take a connected simple graph on n≥3 named sites, one minority low bit, every such initial labeling, and one permanent pivot endpoint per edge. Allow any incident mixed edge. For a traversal x→y put b=1 if x is the pivot and b=0 otherwise. A phase advancing by one on every step exists exactly under two conditions.

1. The number of vertices is odd.
2. On every cycle the signed increments 1−2b sum to zero modulo four.

When it exists the phase is unique up to a common shift. This is a written general proof. The Lean file checks the three-site mechanism and the abstract response reduction. The Python check independently constructs all frame-free states for n=3,4,5.

**Proof.** A mixed crossing exchanges the low bits and toggles the high bit of the carrier that was not the pivot. The minority travels from x to y. The majority bit that moves from y to x toggles exactly when b=1. On factoring out the label frame, a state consists of the minority position and the high bits of the majority up to their simultaneous complement. Indeed a common relabeling can put the minority at label 1. Its remaining stabilizer interchanges 0 and 2. The orientation chosen by this normalization is immaterial.

Traversing an edge and coming back by its same fixed crossing toggles both high bits. Keeping x fixed, this toggles one majority bit in the quotient, and a phase must advance by two. Any other majority bit can be toggled this way. Walk a simple path up to its predecessor, perform the out-and-back, then undo the path. Each inverse uses the same edge three times because the crossing has fourth power identity. Every such step is legal since the minority stays incident. The prefix avoids the target site. The prefix and its undo cost a multiple of four. The resulting change toggles just that majority bit up to the frame.

Toggling all n−1 majority bits returns the same quotient state. Thus 2(n−1)=0 modulo four. For odd n write M for the parity of the majority high bits. Every phase must have the form

    φ = 2M + p(x)   mod 4.

Substitution into the rule φ′=φ+1 forces p(y)−p(x)=1−2b. Path sums give p exactly when all cycle sums vanish. Conversely this formula is frame-independent and advances on every allowed step. Connectivity determines p up to one constant. This completes the proof.

**Consequences.** The raw bit M complements across every two-step path exactly when pivots agree on their role at each vertex. Two successive crossings toggle M when exactly one departure is the pivot. This requires each vertex to be the pivot everywhere or nowhere, hence a bipartition. A site-dependent correction p is more permissive. For example every oriented tree admits p. A triangle always fails. A four-cycle with one reversed edge fails despite being bipartite. On even graphs the raw high-bit parity may still work in a marked frame. Common relabeling prevents any frame-free phase. For the three-site path with the center as pivot, choose p=0 at the ends and p=1 at the center. The majority high bits are different when there is no match, so shifting φ by two gives exactly 2m+c.

If an invariant Boolean reading on these states complements after every two moves, a phase can be reconstructed. Each state has a predecessor, since its crossing can be undone. All next readings therefore equal the complement of that predecessor’s reading. Consecutive answers give the signed exchange above. Conversely the high bit of any advancing phase complements in two moves. Thus the graph criterion also decides existence of *any* such invariant bit. It does not supply first motion, a chosen pivot frame or access to the full graph.

**Check.** The graph search solves the phase equations directly on orbits of actual labelings, then compares that result with solving just the edge potential equations. It covers 20, 624 and 55,248 connected labeled graphs with fixed pivots at sizes 3, 4 and 5 respectively. The counts admitting a phase are 12, 0 and 3,120. [Enumeration](graph.log) · [Raw parity argument](notes/E06.md) · [Independent attack on necessity](notes/E08.md)

## The exact cost of knowing what can act

In every graph admitting the phase above, observe only its high bit. If a request always makes some legal contact, **four** reusable states are necessary and sufficient. Indeed all contacts advance the phase, and all four phases occur along a run. Their first two answers are distinct. There is no need to identify which edge acted.

If a request names a particular edge and the observer must also predict permission, the exact count becomes **2n**. The allowed edge set is the star of x. Two different vertices can have identical nonempty stars in a simple graph only if their only neighbor is each other. Connectivity and n≥3 exclude that case. Thus permissions determine x. For each x both values of the observed bit occur, because changing one majority high bit adds two to the phase. That proves the lower bound.

Conversely x fixes p(x), and the high bit of the phase then determines M. The pair (x,M) decides every permission and updates deterministically under any permitted edge. This proves sufficiency. The 2n count is for named sites, named edges, this one observable and reuse under the same requests. Requiring the identity of every original label would change the target.

[Five-site Core checks](named_graph.log) · [Construction](named_graph.py). A directed path with inconsistent pivot incidence and a directed square with an attached leaf both have 40 states up to the label frame. The frozen Core gives four states for successful contact and ten for named requests on each. In the first interface the executable uses the first enabled edge. The proof covers every legal selection.
