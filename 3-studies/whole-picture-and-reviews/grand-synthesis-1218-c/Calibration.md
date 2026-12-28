# A six-reading affine model of the signed encounter

[Grand synthesis](Synthesis.md) · [Try a sensor](Atlas.html) · [Symmetry proof](Weave-braid.md) · [Timing proof](Weave-limits.md) · [Coherent test](Weave-sector.md)

This is a new calculation on the 32 installed selectors of [G009](G/READ.md). It assumes an extra calibrated site reading. The original machine reports only a receiver. Throughout, a contact samples the state **before** rotation and advance. A letter is a command j in the cyclic group of order three. All bit arithmetic is over the binary field unless marked otherwise.

## 1. Separate a prediction from its physical realization

A physical world is a law mask r and a site x = 3g+i, where 0 ≤ g < 16 and 0 ≤ i < 3. The two low bits of g give the quaternion axis, bit 2 gives the sign, and bit 3 the frame. The missing charge has index i. The receiver a is bit g of r. The [fixture](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/thread-synthesis/machine.json) assigns a code q = (a,b,c,d,z) to each world. After cycling (b,c,d) to the left j places, call the resulting triple (u,v,w). The updates are

    q' = (u, 1+a+z+w+u(v+w), a+v+z+u(1+v+z), 1+a+u(1+w+z), 1+z)
    p  = j + 1 − 2a mod 3
    e  = 1 if g ≥ 8, otherwise −1
    k  = 1 + (i+ep mod 3)
    g' = g XOR 8 XOR k XOR (4 if g mod 4 is neither 0 nor 1+(k mod 3), else 0)
    x' = Dₚ(x) = 3g' + k − 1.

The lookup (r,x) ↔ (q,x) is bijective. Every q occurs with every x. Each of the 4,608 physical edges gives the stated q successor. The three q updates are permutations. Even the fixed receiver experiment 00001000 separates all 32 q's. Equality of code is therefore necessary and sufficient for identical receiver futures. For K=a+b+c+d, the incidence table (r,q) consists of two complete 16 by 16 blocks of multiplicity three indexed by K. Any function both of r alone and q alone is constant on each block, and conversely. [Edges](lift.py) · [Bijection](certificate.py) · [Block checks](bridgecheck.py) · [Separator](joint.py)

When q is known, setting j = p − 1 + 2a mod 3 implements any desired pulse p. So does seeing a in time to choose j. With a known only after the command, this remains an equivalence argument *within a q fibre*. Two worlds in that fibre always allow the same compensated command. It does not provide a universal early controller.

## 2. Identify the site with a signed operation

Choose site 0 as identity. Write group multiplication in chronological order. The three right moves are represented by

    D₀ ↔ (I−J)/√2       D₁ ↔ −(1+I)/√2       D₂ ↔ (1+J)/√2.

Here I,J are quaternion units. D₀² is the central sign c, which toggles bit 2 of g. Put L=D₁ and R=D₂c. They obey LRL=RLR. These are exactly the signed generators used in [the three-encounter closure study](../encounter-to-closure-dec18/Bridge.md). They act by quarter turns on the signed axes under conjugation. The axis permutations generate all six permutations, and the squares supply the four even sign changes. The kernel on axes consists of real unit quaternions ±1, both present. Thus the image has 48 elements. The [full product check](group.py) identifies all 2,304 products with the site table. Every site is hit exactly once from 0. [Signed.lean](Signed.lean) verifies the normalized integer labels, their distinction and the 144 generator edges by kernel reduction. This identifies a group action. The knot closure observable and the 24-member paired color family have extra hypotheses.

For any added Boolean sensor f define H as its left periods, the elements h such that f(hx)=f(x) for every x. The complete right futures of x and y agree iff y belongs to Hx. Every group element is a positive pulse word, and substituting z=xg in f(xg)=f(yg) proves both directions. The exact receiver-plus-sensor memory has **32·[G:H]** classes. Requiring the site summary also to admit arbitrary prefixes replaces H by the intersection of its conjugates. This two-sided count concerns the site component. [Law orbits and full proof](Weave-braid.md)

## 3. Read once along a path, then compute any fixed pulse future

Use h(x) = bit₂(g) XOR [i=0]. Record h at the initial site and after each pulse in 01011. Write S=(s₀,…,s₅) in time order. Mask m denotes the XOR of the coordinates at its set bits, starting at bit zero, with 64 denoting constant 1.

**Theorem.** S bijects the 48 sites with all binary six-vectors except one affine four-dimensional plane. The three pulses are affine permutations in these coordinates, and central sign is bitwise complement. No point in the entire six-dimensional cube is fixed by all three. Six is the minimum possible number of binary coordinates.

The two check bits
     
    u = s₀+s₁+s₂+s₄          v = 1+s₁+s₃

never vanish together. In the first frame they take values 01, 10, 11 for i=0,1,2. In the second frame interchange i=1,2. Thus the visible charge plane with its three active values is recovered **inside** the six-bit code. The forbidden value 00 removes 16 points, leaving three parallel sets of 16. Their union spans the cube affinely, since a proper affine subspace has at most 32 points. Each action therefore has at most one affine extension. Its six output masks in order are

| Pulse | s₀′ | s₁′ | s₂′ | s₃′ | s₄′ | s₅′ |
|---|---:|---:|---:|---:|---:|---:|
| 0 | 2 | 65 | 120 | 92 | 44 | 116 |
| 1 | 56 | 28 | 108 | 75 | 2 | 4 |
| 2 | 44 | 11 | 66 | 1 | 56 | 77 |

[Chart.lean](Chart.lean) checks separation, image, each update, complement and absence of a common origin. [Integer validation](joint.py) checks the oriented charge identification. Each affine map sends the 48 points onto themselves, hence has full rank and permutes the remaining 16. The lack of a common origin prevents making these particular maps simultaneously linear by affine recentering. It makes no assertion about arbitrary recodings.

The first bit outputs h. Affine maps compose, so every fixed pulse word has an affine answer on S. The six coordinates occur as prefix answers and their complements are also available using the central move. Their span is the full seven-dimensional affine space. A fixed pulse question and a fixed physical command question differ when a is unknown.

**Loss of a reference.** Suppose the clock and pulses remain named, but one may consistently swap the two sensor names over a whole run. The six-sample equality pattern then determines S up to global complement. Exactly the central pair remains, for every future, since c commutes with every pulse. The five differences sᵢ+s₀ for i=1,…,5 realize the 24 classes and the moves descend affinely. Five bits are sharp. This recovers the rotation quotient without an absolute sign, an instance of [anonymous measurement](../measurement-memory/README.md). Letting the clock itself float would be a different equivalence.

## 4. Exact acquisition under four timing conventions

The [decision tree proof](Weave-limits.md) handles both the full world and the weaker target of just the installed law. With known q six contacts suffice. With current a available in time, use the same pulse word 01011. Its six receiver answers distinguish the 32 q's while its six marker answers distinguish the 48 sites. These two decoder inputs separate independently. Each marker sample is essential even if the other five are retained. Pairs of starting sites differing only in that bit are

    (0,28)   (0,44)   (0,17)   (1,25)   (0,14)   (0,30).

To choose a separating panel, every pair contributes a clause requiring one differing position. These six singleton differences subsume all the other clauses. [Native finite decoder](receipts/six.json) and the reduced force checks [allowed](receipts/necessary-0.json) and [forbidden](receipts/necessary-1.json) agree. The force extension checks one representative unit component with and without a ban. Python establishes that these are the six actual components.

If j precedes both replies, all current possibilities factor into a code set times a site set at every node. Filter each set by its own answer, then apply the corresponding permutations. Try all three choices, require every nonempty answer branch to succeed, and memoize the two sets and deadline. No policy wins in six. A seven-contact policy wins, with 256, 576 and 704 worlds terminating at depths five, six and seven. Testing every fixed schedule gives zero wins among 2,187 eight-contact prefixes and 72 among 6,561 nine-contact prefixes. The last command cannot change the final sample. One winner is 00010002 followed by that sample. [Trees](codes.json) · [Weaker target](law.py) · [Law results](law.log)

**A tighter shared-command obstruction.** The second wave found an 18-lane witness. The minimum size of a *fixed list of worlds meeting every eight-contact law collision set* is actually **14**. List [these fourteen starts](cover.json), in (q index, site) coordinates, one per independent lane. Any adaptive common-command controller realizes a word on this assignment. For that word at least one listed lane admits a different law producing the identical reply history. Replace that lane. Every command and reply stays unchanged by induction, but the target changes. Nine contacts are necessary and sufficient for 14 or more such lanes. Individual commands take seven in parallel.

For the minimum list size, [13 words](packing.json) have disjoint sets of starts with law-changing rivals. A putative 13-member list must take one from each set and none outside. Remove worlds outside those sets, merge identical coverage columns, then choose a still-uncovered word with the fewest eligible columns. Branch on each covering column, removing its entire disjoint set from eligibility. Failure of every branch proves impossibility. [The independent verifier](exactcover.py) constructs the full 2,187 by 1,536 incidence table from the physical law and visits 49,621 distinct search states after reduction to 162 columns. [Log](exactcover.log). The integer optimizer only proposed the certificates. This proves minimality for this form of proof. Smaller lane counts might already require nine by another argument.
