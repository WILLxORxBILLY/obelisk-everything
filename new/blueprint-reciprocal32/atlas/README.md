# Blueprint 32 · One success bit, one cyclic relabelling

[Live atlas](index.html) · [Tour plate](tour.svg) · [Linear obstruction plate](witness.svg) · [Complete census](rotations.csv) · [Replay](replay.log) · [Linear ranks](cyclic.log)

## Theorem on the raw relation

Use the [raw reply bytes](../raw.bin) supplied by [reducibility](https://github.com/WILLxORxBILLY/obelisk-everything/tree/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free). The 64-bit little-endian reply at index $8k+a$ supplies success bit 47, next key bits 48–57, and committed letter bits 58–62. The 231 live keys have nonzero reply difference from the unchanged-key baseline on at least one request. The other 793 are fixed on all commands. The atlas uses the bytes directly for inspection. The [packet proof](../cuts/) and compiler account for their actual use.

Take only the 1,848 live packets for the remainder. Operation $R$ exchanges each successful push with the corresponding pop at the child. All rejected and idle packets are fixed. Let $C$ advance the request by a single fixed 8-cycle on labels, common to all keys. The only terminal sensor is the original success bit $f$. Each command costs one in this abstract alphabet. A suffix can be chosen to distinguish a specified pair. There is no prior-answer branch in that suffix. For **every** such $C$ the following claims hold.

* The full continuation quotient has 1,848 classes, so 11 bits are necessary and sufficient if arbitrary packed encoding and nonlinear continuation are allowed. Removing $C$ leaves exactly two classes because $f\circ R=f$. Among transitive packet actions of the form $R$ plus a single global request permutation, it is necessary to have an 8-cycle. Indeed a permutation with $b$ cycles first gives $231b$ components and $R$ has just 230 transpositions to connect them.
* The maximum over distinct input pairs of the minimum distinguishing word length ranges from 33 to 51 over the 5,040 choices of cycle. Exactly 32 rotations attain the lower end, including $(0,1,2,3,5,6,7,4)$. Ordinary successor modulo eight costs 34. These are exact counts of calls of the given alphabet. They are independent of the cost of implementing a particular permutation.
* The space of all functions $f\circ w$ for finite words $w$ spans exactly 1,840 dimensions over the binary field. Thus a fixed feature bank for linear response to any future word requires exactly 1,840 binary features, including when the unit is free but no other pins are supplied. The larger symmetry group in the separate cuts study uses a stronger menu of relabellings.

### Why one rotation suffices

$T=C\circ R$ is a tour of length $n=1848$. Start with one cycle of $C$ around each key and right-multiply by the disjoint transpositions in $R$. The key edges form a tree. Each transposition splices two cycles in distinct components until only one remains. Direct traversal independently checks this from raw bytes.

Label tour positions by $j$ modulo $n$. Write down their $f$ values around the ring. A nontrivial cyclic stabilizer of this binary word has order dividing the length and the number of ones, since its orbits have equal cardinality. Here $\gcd(1848,460)=4$. Any such nontrivial subgroup contains translation by 924. For each possible 8-cycle, fixing 0 first removes cyclic duplicates. [Independent Python replay](check.py) checks all 5,040 orders. At least 262 and at most 412 antipodal pairs disagree, ruling out every nontrivial stabilizer. Two distinct packets therefore have some shift at which they disagree. Powers of $T$ alone suffice. The fixed alternating itinerary can even record all $n$ successive success values for identification, with those observations and their acquisition explicitly charged.

To minimize depth using both letters independently, color packets by $f$ at depth zero. At each further depth recolor by the triple consisting of the old color and the two successor colors. Induction by the first letter gives equality of colors exactly on pairs agreeing under all words through that depth. [C++ replay](rotations.cc) computes the complete histogram. It assigns colors by equality of integers, with no probabilistic hash. [JavaScript](app.js) reconstructs one hardest pair from the last nonsingleton partition and follows a successor decreasing the remaining required depth by one. The standard rotation separates $(85,6)$ and $(517,6)$ first at depth 34. Every shorter word fails on that pair. Changing only the ring to the first minimizing example separates the same pair at depth 33.

### Why full distinction coexists with eight missing linear directions

Assign each request its position on the chosen request cycle. Add a key offset modulo eight, zero at the root and recursively chosen at a child so its pop has the same residue as its parent's associated push. The tree ensures consistency. Now $R$ preserves this residue, $C$ increments it, and the residues coincide up to origin with the tour positions modulo eight. The generated action preserves this partition. Each residue has 231 packets. Every successful packet has an equally successful partner in its own residue. Therefore each future function has even sum separately on all eight residue classes. These eight equations are independent. The constant one violates each, hence giving it for free cannot save a feature for outputs in this space.

For a matching lower bound, encode a truth vector as the binary polynomial with coefficient $j$ at tour position $j$. Work modulo $x^n+1$. Multiplication by $x$ is a cyclic shift and comes from a power of $T$. The span of all shifts of vectors $g_i$ is the ideal they generate. Its dimension is $n-\deg d$ for $d=\gcd(x^n+1,g_1,\ldots,g_\ell)$ by Bézout and the independent multiples $d,xd,\ldots,x^{n-1-\deg d}d$. Multiplicities of factors matter here.

Start with $f$. For $t=1,2,\ldots$ add the vector obtained by taking the $t$-fold shift of $f$ and precomposing with $R$. Those vectors and all their cyclic shifts are legitimate future responses. [cyclic.py](cyclic.py) recomputes the gcd for each cycle. In 2,696 cases the first polynomial already gives $d=x^8+1$. The other 2,344 reach that same gcd using at most six further shifted vectors. Thus the lower bound reaches $n-8$ on every cycle. A direct upper construction stores the input packet's one-hot vector modulo the eight block indicators by dropping one pivot per block after eliminating those coordinates. Pairing against any future function gives the answer because block indicators are orthogonal to every such function. Generating the coefficients for a supplied word, the nonlinear encoding and the continuation commands remain chargeable.

The structural proof uses elementary tree splicing, partition refinement and the cyclic-ideal dimension formula. Exact depths and gcd closure on this relation use finite certificates. For a fixed request alphabet the enumeration is a constant factor in the size of the explicit transition system. Even naive refinement uses at most $n-1$ strict refinements, each polynomial in $n$. Binary polynomial division also uses polynomially many bit operations. Generalizing by enumerating the cycles of a growing alphabet incurs a factorial factor. No uniform constant latency follows.

## Reading the panels and replaying

The linear obstruction panel independently reconstructs the ranks and checks each of 512 possible additional command columns from [QUOTIENT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free/QUOTIENT.md) and [WITNESS](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free/WITNESS.md). The 47-feature interface allows one conditional linear answer from the current key with pins supplied. This differs from linear answers for every future word on packets.

Run from this directory with Python 3.12 and Node.js. Add G++ for the full census and Python Playwright with Chromium for layout testing. The tests read the parent raw binary. The standalone page embeds it and needs no network.

~~~sh
python3 -B build.py
python3 -B check.py --full --browser
python3 -B cyclic.py
~~~

The first command writes the page and plates. The checks regenerate those files in memory. Without optional flags they also replay the primitive-tour proof and selected depth tests. The full check reconstructs the CSV from raw replies. The browser pass covers 320, 390, 768 and 1280 pixels. Use `--shots DIRECTORY` to inspect all plates and both screens.
