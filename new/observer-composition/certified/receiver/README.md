# When the product used for reuse may have changed

[Proof checks](Pair.lean) · [Exact table](chains.json) · [Finite lower bounds](prices.py) · [Literal compiler](calls.py) · [Resource records](ledger.json) · [Run](verify.sh)

## A four-product, sixteen-history promise

Use [Origin 47 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa555f632e02617086443eea09d8c7a774493dc7/new/relational-origin/REPORT-47.md) and the [receiver experiment](../../resident/scalar/README.md). The public rank-six alternating matrix has rows 36,20,11,4,2,1. The common transfer $L=B$ is known. In orthonormal comparison coordinates let $T_i(x,y)$ sum the profiles $v$ of list $i$ for which both $v\cdot x=v\cdot y=1$, using binary addition.

| Index | Cubic ID | Active profiles before padding | Common status |
|---:|---:|---|---|
| 0 | 0 | 1,2,4,8,16,32 | frame $E$ |
| 1 | 75 | 14,13,11,7,16,32 | frame $U$ |
| 2 | 656 | 1,2,8,11,31,47,52,59 | excess |
| 3 | 800 | 1,2,4,7,31,47,55,56 | excess |

[search.py](search.py) independently recomputes all four IDs, positive charge, odd coordinate weight, unit, diagonal, basis reuse and the full failure counts. Of 4,096 uniform selector and operand pairs each excess product fails on 1,728, exactly $27/64$. All four products pass every basis-selector reuse test. The experiment assumes this four-element family. A promise of positivity of a single actor alone does not establish that family.

A chain fixes $x,y$ and a reader $z$. It supplies the two bits
$$
 z\cdot m,\quad z\cdot n,\qquad m=T_i(x,y),\quad n=T_j(x,m).
$$
The indices $i,j$ are hidden and arbitrary, but the **ordered pair stays fixed across chains**. There is no requirement they agree. Retain the actual $m$ across the boundary. Include no other data in the decision. Charge two product calls and two scalar readings per scalar chain. A vector of $k$ fixed readers may share the same two product calls for $2k$ readings where explicitly stated. We require an observed unequal pair for any witnessed refusal. Genuine service at the level of **product values** means $i=j<2$. Physical slot identity is stronger.

### One chain can certify the first product in spite of arbitrary replacement

Use $x=22,y=59$ with readers $15,35$. The first results are respectively 18,27,9,58. Here are the actual two-bit projections.

| First product | First bits | Repeat with 0 | Repeat with 1 | Repeat with 2 | Repeat with 3 |
|---|---|---|---|---|---|
| 0 | 11 | 11 | 10 | 01 | 00 |
| 1 | 10 | 11 | 10 | 01 | 00 |
| 2 | 01 | 00 | 00 | 00 | 00 |
| 3 | 00 | 11 | 11 | 11 | 11 |

Every first product is identified. Equality occurs exactly on the two good histories. In particular a replacement by a genuine product after an excess first call **cannot launder the earlier failure** through this numerical contract. A constant installation needs only reader 35 here, returning $11,00,10,01$ for the four rows. That single reader suffices to identify even the two excess cases and exhibits the actual discrepancy on both. Under the independent replacement promise it fails, for instance on the first row and third column of repeats.

In this menu two readers are sharp even for the weaker task of observing a discrepancy on all fourteen failures. Exhaust all $64^3$ ordered triples. For each form the 16-bit incidence mask of unequal outputs in row-major order. The required mask has every bit except 0 and 5, hexadecimal FFDE. None is equal to it. The same enumeration gives 9,216 single-reader triples distinguishing the two genuine products and rejecting the two excess products in the stationary experiment. Of these 3,072 also distinguish both excess products. In the ordered experiment 104 of 4,096 selector and operand pairs would have the required equality pattern with full output and 96 of these distinguish the first four possibilities. For those, enumerate unordered pairs of distinct readers. Exactly 15,360 panels distinguish the first product and give the required mismatch pattern. Just 24 additionally meet both the positivity and zero-correction conditions below. These computations use literal products as a finite decision table. No source acquisition by a table lookup is claimed.

### Both installations can be learned and separately checked

Use three scalar chains, in this order, taking the coordinates as binary integers.
$$
 A=(57,17,11),\qquad B'=(53,20,7),\qquad C=(22,59,35).
$$

Define $c(0),c(1),c(2),c(3)=11,00,01,10$ respectively. Chains $A,B'$ give **exactly $c(i)$ on the first responses and $c(j)$ on their repeats**, despite each second operand depending on $i$. In particular one unequal pair occurs iff there is a substitution. Check by substituting the four eight-entry lists into the two formulas above. [Lean](Pair.lean) performs that calculation by kernel reduction and proves injectivity. The result separates a change of product from failure of idempotence. The two constant excess histories fool this test of constancy. Chain $C$ gives an unequal response on both, so all fourteen failures now have a visible discrepancy. The same proof file checks the complete combined verdict and the previous two-reader theorem.

These prices are exact.

* Identifying the ordered pair requires four binary readings. Two scalar chains suffice. Even access to both complete output vectors of **one** fixed chain cannot identify all sixteen. For each of the 4,096 input pairs the first results either collide or some first result gives fewer than four distinct continuations. This finite obstruction allows arbitrary processing of both returned vectors.
* Identifying the ordered pair **and** witnessing every refusal requires three scalar chains even adaptively. With only two, all sixteen transcripts have to be occupied. Four transcripts have equal readings within both chains. At most two of those can be genuine. Stopping early cannot circumvent this saturation.
* With a uniform ordered pair the minimum adaptive mean is $2+2/16$ complete scalar chains, or **4.25 product calls**. Stop after two except for the two constant excess codes. On these execute the third. For the converse let $s$ leaves stop after one chain and $l$ leaves take more than two. With $s=0$ at most twelve length-two transcripts contain any discrepancy, so $l\ge2$. With $s>0$, the prefix inequality for four outcomes gives $4s+(16-s-l)\le16$, hence $l\ge3s$. Either way $l-s\ge2$, proving the bound. This tariff requires whole chains, with an available causal issuer and transcript. The shipped words use the fixed schedules.

These finite conclusions fit [Certification-gap §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18575f70025eba1ed052a6643610476b18308455/new/joint-acquisition-frontier/Certification-gap.md). A bare scalar trilinear question is affine in the ten defect bits. The second input in our chain is a hidden vector computed by the first product. Even on a stationary source its projection after reapplication can be quadratic in those bits. A fixed chain need not define an affine fibre in the unknown form. Also, the four-product promise excludes 1,020 calibrated rivals. The ten-query exact lower bound for the full calibrated population and scalar-only access remains intact.

### What is physically computed

[Five](Five.obl), [Nine](Nine.obl) and [Excess](Excess.obl) use one and the same gate schedule with different initial comparisons. E and U receive two additional equal positive profiles 16. Their duplicate contributions cancel. Thus the circuits are size-matched at eight opportunities per product, including both redundant calls. This padding identifies the **product's** frame but explicitly prevents claiming it uniquely identifies the installed list. The other two populations use all eight original positive residents.

For a chain $(x,y,z)$ actually launch $L^{-1}y$ with common middle actor $L^{-1}x$. Every installed resident $v$ receives its own signal working slot. The word adds the launch to zero, applies $T_v,T_{L^{-1}x},T_v$, subtracts the launch and adds the difference to the accumulator. There are eight such bodies per product. The ordinary correction for the even-size aggregate in [the three-turn identity](../../resident/native/README.md) is zero on every chosen first input and every possible repeat input. [The checker](search.py) verifies both correction coefficients on all sixteen histories. This optimization uses the stated candidate family. The code applies a general $L^{-1}$ to the actual first result, using public binary projection and charged routing as in [the earlier compiler](../../resident/native/echo.py). It then issues a fresh second product with that value as the launch. The public scalar reader $L^{-1}z$ projects each corresponding result. All comparisons in the decoding circuit use routed values. No table of the hidden permutations, predicate result or first product is installed.

[The native compiler](calls.py) builds all actor constants from the six public axes with charged sums and uses only positive F18 actors. Encode a bit by 0 or 32. The extracted first and repeat bits remain live registers. To AND two rails $32s,32t$, form actor $1+32s$, send $32t$ through $T_{33}$ to obtain $t$ on axis 1, and take the difference of that value under the constructed actor. The result is $33st$ because $B(1,32)=1$. Then $T_1$ puts it on axis 32. Both possible actors 1 and 33 have charge one. Thus the program ANDs all the equality bits and masks a frame-selection bit with the result. Route the acceptance rail to each of the six axes. Add 15 times the gated rival bit to the first four. This emits **the actual six frame values as live profiles** for a successful candidate, and six zeroes on refusal. They are available for use before undo. No literal named Port or authentic physical connection is created by this computation.

The two-chain learning word stops at the two codes. Its native equality judgment means the two product indices agree, including equal excess indices. The one- and three-chain words implement the stronger verdict and frame synthesis. The checker independently tests their outputs on every ordered pair. The native Force judgment examines the full vector of first-versus-second differences. The decision uses only the paid paired readings. The host validates the stronger whole trace, including release and clean return.

| Circuit including undo | Calls | Scalar bits | Instructions | F18 | Sums | Slots | Directed pairs | Harness probes |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Short with generated frame | 2 | 4 | 540 | 198 | 342 | 98 | 225 | 3,828 |
| Learn both indices | 4 | 4 | 728 | 304 | 424 | 114 | 284 | 5,052 |
| Certify both with generated frame | 6 | 6 | 1,210 | 496 | 714 | 181 | 481 | 8,346 |

Calls count forward product acquisitions only. Each forward product uses 24 lane turns, charged again during undo. The instruction ledger includes the routing, copies, extraction and response gates and their literal reversal. Add one nil self-sum, the terminal bit-vector XOR inside Force and its judgment. The 36 extra frame projections in each synthesis trial verify the six emitted values. Harness probes in the table cover writes and final slots separately. The 22 input positions cost six calibrated axes and two eight-position populations, with 231 off-diagonal entries. Even the single-bank controls pay for the second installed bank. A slot holds six binary coordinates. Direct instruction widths are 15, 15 and 17 bits respectively. A sequential pointer through halt takes 10, 10 and 11 bits. [The full ledger](ledger.json) includes each source hash, binary schedule hash, actual profile alphabet, changes, emitted values and all intermediate first-result, relaunch and second-result triples. There is no assertion that the gate counts are minimal.

### Which alternatives survive

* In [Substitute](Substitute.obl) a five-edge first bank followed by the nine-edge second fails. Every first and second access uses a real local pair of occurrences of its specified resident as an actor.
* Single-bank controls use the same eight positions twice. The distinct-bank controls include two equal-valued copies. [Shadow](Shadow.obl) also copies the relaunch to a new slot. The equal copies preserve the observed result, including a genuine-looking frame. Individual physical continuity needs a separate witness.
* In [Bypass](Bypass.obl) a first excess product has its output copied directly onto the return wire. The second product is skipped. The positive judgment and emitted frame are spurious. Truth of the word's test is insufficient evidence of a second action.
* [Shuffle](Shuffle.obl) drops the common ordered-pair premise. The three chains use pairs $(3,3),(2,2),(0,2)$ on three installed banks. The readings are 111 and 111, the complete frame $E$ is emitted and the apparatus restores. **None** of the three actual pairs was a good history. The additional bank costs eight slots and raises the header to 435 independent entries. The run uses 1,210 instructions, 496 turns, 189 slots and 8,394 trace probes. This failure targets the three-chain policy. The shorter one-chain classification does not need persistence across independent chains.

External commands, authenticated service of those actual slots and any retained publication beyond full reversal are separate obligations. [Replay](verify.sh) requires Lean 4.36, Python and the repository interpreter in the environment variable B. It checks the six Lean declarations, independently exhausts the finite tables and executes 73 native installations, each with an opposite judgment required to fail. The interpreter checks the word on its declared arguments, with no evidence about what physically caused a received record.

### An explicit check of the promise boundary

Replace the promise by all 1,024 calibrated unit-preserving products and hold each fixed. Use exact abstract multiplication for both calls, including the genuine vector as second operand. Even **before** any physical wiring error, the repeated readings of the short panel agree on 512 products, the three-chain readings on 384. Since every one of the 32 frames passes, that leaves 480 and 352 invalid acceptances respectively. [The final check](search.py) adds the ordered distinct triples in each selected coordinate tetrahedron containing the anchor axis to the reference product. This is the [ten-bit enumeration](../../resident/scalar/README.md) forced by unit parity. These counts audit the observations alone. The native zero-correction shortcut is licensed only on the specified four-product family and these extra formal candidates need not admit positive realizations.
