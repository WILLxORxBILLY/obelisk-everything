# One unchanged success sensor, two sharply different prices

## 1. What is forced

Use Blueprint 32's exact 65,536 bytes. Each address $8k+j$ has a 64-bit little-endian reply. The next key is the ten-bit field beginning at 48 and success is bit 47. The 231 keys having a nonidentity reply give 1,848 live packets. Exactly 460 are successful. For every motion the reverse command at the other key is unique. Swap the endpoints, fixing stationary packets, to get R. These checks are repeated from [raw.bin](raw.bin) by [contour.py](contour.py). The [prior proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/70c02c9b01758eabfea55867b6a43cb0cfe19f79/new/blueprint-reciprocal32/REPORT-32.md) supplies the interface and its larger control results.

**Exact question.** X is the entire live packet set. S is a stream of consecutive success bits, starting before the first move. T is the initial packet itself. Fix one permutation F before the run. The same F runs after every read. No external phase, response-dependent command, extra result column or prepared hidden copy is given to the reader. A read horizon k passes exactly if all length-k strings differ. A collision is an actual obstruction since the same reader state and input cannot force different answers. Reuse means iterating this same action.

| Allowed repeated permutation | Exact minimum reads |
|---|---:|
| R then a fixed cyclic permutation of the eight requests, identical at every key | 234 |
| R then ordinary increment | 236 |
| Any permutation on the live set, even requiring one orbit | 15 |

The minima answer a different question from pair-specific words in the peer report. No assumption about the relative probability of the packets is made.

### Restricted result

Every eight-cycle occurs exactly once as $(0,a_1,\ldots,a_7)$ for a permutation of 1 through 7. For each of the 5,040 orders the executable certificate verifies a single 1,848-cycle under R followed by the relabeling. Hence all possible streams are the rotations of one bit word. Test injectivity of all circular k-factors by exact byte strings, with equality resolving any hash conflicts. The test is monotone. Binary search from the information bound with an upper endpoint at a whole cycle is exact. The complete histogram is

| k |234|235|236|237|238|239|240|241|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|Orders|216|816|1224|1384|1016|64|304|16|

For the cycle $(0,1,4,2,3,6,7,5)$ the distinct addresses 2376 and 1634 agree for **233** bits. The 234th bit separates them and every 234-window is unique. [Certificate](windows.json) contains the full observed words, collision prefixes and positions for three orders. This is a finite exhaustive theorem. Materializing all k-windows of M starting positions uses $O(Mk)$ bits plus indexing per trial. A deterministic comparison sort takes $O(M k\log M)$ bit comparisons per trial. Searching all orders has a factorial factor if the request alphabet grows.

### General population bound and exact criterion

Let there be M states, s with success. In any reversible machine starting from all M states, a time column contains exactly s ones. This also holds for each step of a predetermined sequence of permutations. If M distinct k-bit records are required, write $W_k(M)$ for the sum of the M smallest Hamming weights of k-words, filling weight layers in order. Necessarily

$$M\le 2^k,\qquad W_k(M)\le ks\le kM-W_k(M).$$

At k=14 even the most favorable choice uses $14+2(91)+3(364)+4(1001)+5(377)=7177$ ones. There are only $14(460)=6440$. A shorter separating record could be extended to 14, so none exists. At 15 the lower sum is 6678 and 6900 are available.

For a **single repeated permutation**, an exact abstract feasibility test is a balanced subset of M distinct length-k arcs in the binary de Bruijn graph, each directed from prefix to suffix of length $k-1$, exactly s beginning in 1. Require weak connectivity of nonisolated vertices for one orbit. Necessity follows by walking the records around each orbit. Conversely take Euler tours in the balanced components and assign packets bijectively to arcs by first bit. The next arc has the previous suffix as prefix, proving all k observed bits match the assigned arc by iteration. Success is the original sensor on the assigned packet. This is an existence characterization. Enumerating all arc subsets is not asserted efficient.

### Exact attainment and a sharp joining cost

[necklace.py](necklace.py) selects the following rotation orbits of 15-bit words. Read low bit first.

| Weight | Period | Orbits | States | Low-bit ones |
|---|---:|---:|---:|---:|
|1|15|1|15|1|
|2|15|7|105|14|
|3|15|30|450|90|
|4|15|71|1065|284|
|5|15|14|210|70|
|5|3|1|3|1|
|Total|||1848|460|

The low-bit count of an orbit is its period times its weight divided by 15, by rotation. Match the success-zero and success-one populations separately in increasing order. Simple rotation now attains the lower bound with 124 cycles. For one orbit, join two different cycles by exchanging successors at two states differing only in the low bit. Their next 14 bits agree, so this changes no length-15 record. In fact every new transition still has the required overlap of fourteen bits. Such an exchange merges exactly two current cycles. The file selects fourth-weight necklaces adjacent to the period-three anchor and fifth-weight necklaces with a predecessor of weight four. It finds a spanning tree on the actual selected orbits by testing all adjacent pairs. [code.json](code.json) gives every binding, all 123 exchanged suffixes and the resulting tour. The program checks all 27,720 observations in both constructions. Any exchange of two successors can decrease cycle count by at most one. Thus 123 is optimal from this initial decomposition under this operation. The resulting whole cycle is odd as a permutation. It cannot belong to Blueprint's alternating-only controller. The short cycles together are even. Full symmetric reachability would allow the long cycle, but says nothing about short synthesis by those particular generators.

[Prefix counts](necklace.txt) grow to 1,389 at 14 and 1,848 at 15. At the last cut an identifying reader needs 1,848 distinguishable states, or 11 packed bits. An 11-bit prefix index at each **known** depth is enough, by numbering attained prefixes within each layer and tabulating the next index. Separate depth costs four bits without an external read count. A literal complete 15-layer array with two branches for each of 2,048 indices and 11-bit outputs costs 675,840 bits, plus a terminal decoder or output relabeling. A 15-bit shift register and a 32,768-entry decoder is another choice. An unobserved cyclic offset identifies the current packet, not the pre-offset initial state.

## 2. What is supplied

For the general result the program can implement a new packet permutation, or the owner can reversibly encode the packet. Neither is in the restricted R-then-cycle class. This is a price for changing the controller. A prepared encoder that sees the address can itself identify it. The acquisition task is for a **separate reader** with only success access. If the installer has only the success stream it cannot simply pick the matching codeword for free.

### Contact-level experiment

Use a 15-site [transfer ring](Theorem.md). For a 15-bit codeword v place its first bit in $H_0,H_1$ and its other fourteen bits in $D_4,D_5$ in cyclic order. There is no selector stream. The data-exchange block of f moves the head onto the next resident without changing the bit carried at any absolute position. The relative word rotates. At the boundary the comparison $B(43,t)$ is 0,1,0,0 respectively on those four grades. XOR across sites is therefore precisely the current success. At a known head address a single comparison suffices. A fixed whole-ring reader spends 15 comparisons and 14 XORs per service, requiring a stable service cut. Sampling halfway through a transfer does not enjoy this guarantee.

After **45** positive F18 writes the entire ordered ring returns. This includes the last advance after the fifteenth read. [scanner.py](scanner.py) tests all 1,848 preparations, 83,160 writes with inverse checks and exact ordered return. It also verifies the transfer at every symbol. The hidden physical phase is real. For a period-three code, three moves return the logical word but the head still changed address. The success traces determine the packet and do not identify an arbitrary unmarked physical offset. The 45-turn implementation is the 124-cycle map. It does not implement the merged tour.

[ingress.py](ingress.py) gives the alternative preparation. Extend the binding to a total permutation on 15 bits by exchanging the current image of each live address with its requested code. Already installed images remain disjoint. Zero-pad a captured 13-bit address with two bits. A direct table costs 122,880 bits before recovery information. The total permutation requires 491,520 bits if explicitly stored. The in-place circuit uses 1,847 transpositions, 1,026,221 elementary Boolean reversible gates and twelve clean helpers. Its straightforward 27-wire ring compilation needs 3,060,231,425 selectors. This is an intentionally explicit upper bound. The scanner additionally requires a loader and 15 committed tag initializations. Reversibly copying from retained address wires, transferring ownership or erasing them are different operations. The abstract injection is reversible on its image. No source capture or physical transducer follows from it.

## 3. Actual cost and checks

[bill.py](bill.py) reconstructs the 460 successes and 230 opposite pairs, and the earlier collision cube 00001011 on keys 76,67,124,115. Its clean-helper gate implementation of $p(1+x(1+y))$ restores the helper and passes both output seeds. A transposition follows a path flipping differing bits then reverses all but its last edge, conjugating that last swap. Each edge is a NOT controlled on all remaining address bits. Negate zero-literals, compute successive conjunctions into clean bits, toggle, reverse conjunctions and restore literals. With d controls this costs $2d-3$ Toffolis for $d\ge2$, plus twice the zero-literal count. One control uses CNOT. A cycle is the product of star transpositions in listed order. The packed test evaluates the R, meter and two cyclic command circuits on every address with both meter seeds.

For comparison use thirteen address bits, a running parity meter and eleven clean helpers. Each period XORs the current success into the meter, moves and relabels. Two successive meter readings give success by XOR. Its initial bit must be known or read. With the same 25-wire compiler, program length L and $L+23$ sites, count the final move, then reverse every step. This counts the grade machine only.

| Repeated macro | L | Reads | Out and back turns |
|---|---:|---:|---:|
| Best restricted witness |343,692,473|234|165,846,831,075,558,549,540|
| Ordinary increment |343,692,473|236|167,264,325,358,255,631,160|
| Unrestricted merged tour |2,072,052,497|15|386,406,143,631,818,094,870|

The last bill is **larger** despite far fewer reads. These are exact counts for specified constructions, calculated from gate multiplicities without running the expanded rings. A coded 15-wire roll using 42 CNOTs is priced separately in [necklace.txt](necklace.txt). The short scanner avoids that program using the head-relative code. For general explicit permutations on M states with b-bit addresses, $O(Mb^2)$ elementary gates suffice by this method, with $O(b)$ scratch. Precomputation, moving a physical decoder, reader work and long lists still matter. There is no standard-complexity separation.

## 4. The boundary

Even an optimal one-bit success stream cannot certify a unique original material trajectory. The encoder, address owner, admissible macro class and observation cuts must be bound. No operation in this certificate infers their actual occurrence. See [the return and service proof](Service.md) for the independent cost of continued operation.
