# A signed transfer rule for the original actors

The [packed controller](evidence/packed.bin) takes a 12-byte persistent [state](dispatch.h) on the measured ABI. Each invocation consumes raw ternary readings, emits actor indices and returns the original historical state number. The ten physical slots need never be exchanged or individually reoriented. The reference corrections are internal.

For a permutation g of basis actors preserving comparison B, write C for the ordered sign product on the original masks. The difference D(x,y) = C(gx,gy) + C(x,y) over GF(2) is symmetric with zero diagonal since B and charge are preserved. Define z(g,x) as the sum of D over unordered distinct basis pairs in x. This is the unique quadratic correction vanishing on basis vectors with polarization D. Consequently

* z(gh,x) = z(h,x) + z(g,hx), since the two sides have the same polarization and vanish on the basis.
* For basis actor a, y = turn(a,x), the physical turn sign B(ga,gx) C(ga,gx) equals B(a,x) C(a,x) + z(g,x) + z(g,y). This follows immediately for a stationary grade and by polarization otherwise.

The corrected action (x,s) ↦ (gx,s + z(g,x)) thus respects ordered multiplication and intertwines all eight positive turns. The gauge at a reader is transported intact through a whole word. A new transfer by h needs only a permutation of the old ten slot codes and one XOR per code to combine its stored sign delta with the old gauge. The accumulated actor map is gh. All 48 induced permutations of the 4,320 signed states are checked bijections and stored in the decoder. There is no measurement at handoff.

[Pack](pack.py) verifies composition at every grade. It passes all 51,840 actor/reader/symmetry cases through [native force, covers and derive](evidence/Transport.obl), including refutations of the uncorrected rule. Omitting the correction changes 13,440 signs. The packed image contains a 12-byte header, 64 entry bytes, 74,724 instruction bytes, 190,080 terminal bytes, 384 permutation bytes, 2,304 composition bytes and 414,720 decoder bytes. The uncompressed image was 11,528,840 bytes.

[Physical simulation](test.cpp) replays 16 templates × 48 actor maps × 4,320 signed inputs, even including relabeled cold starts and stabilizer duplicates. It shuffles physical slots and varies initial signs for each trial, checks returned indices and all ten exit grades and signs, and chains 200,000 objects. Dropping the incoming sign corrections corrupts 3,102,305 identifications in this seeded test. Timings use a separate trace with prerecorded responses and no device latency. They include ID decoding. The packed warm dispatch incurs extra CPU overhead. [Raw paired samples](timing.log).

## Native discovery and scope

[Native compilation](native.sh) binds the discovered two-write roster to the earlier compiler. Swift Core minimizes the retained hit record per tick via repair. Rust Obelisk proves cover, refutes every retained bit deletion and derives five output bits per action. It verifies all used physical port prefixes including the two nested register turns. Reversing motion order fails. The 24th tick separates states 1784 and 2004. [Clock checks](native/verify_clock.log) · [Repair and change costs](native/compile.log). This circuit is for the prepared-menu experiment. For the perpetual controller the original engine checks the transport law, the finite search and compressed executor run externally.
