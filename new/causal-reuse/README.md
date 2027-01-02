# A causal realization of report 1948 and a 34-contact comparator

**Result.** In the stationary closed hidden-qubit model of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md), the [1948 assignment](../phase-orbits/README.md) occurs on a legal causal branch, including its spectator, Fourier signs and intermediate splits. Report 1948 gives a known cat on every nonzero refinement of the construction. The circuit for this report alone is heralded.

A different use of the same raw sign measurement gives **unconditional exact coherent comparison in at most 34 calls, with mean at most 23**. The previous [38 construction](../triangle-decoder/README.md) was optimal when purchasing fresh exclusions at fixed worst-case prices. Here a contact that compares old signs is also the first visit to a new coherent history. Combined with the [eleven-call exclusion](../phase-lift/README.md) this gives

$$12\le N_*\le34.$$

![The 1948 schedule and the unconditional decision](reuse.png)

[Report 1948](REPORT.md) · [Reproduction and pins](HANDOFF.md) · [Run](replay.txt) · [Ledger](LEDGER.md)

## Interface

A raw comparison on two disjoint occupations with bits h and $h\oplus r$ reports r, preserves the bits and applies the arbitrary fixed unknown unitary $M_{r,h}$ on one shared hidden qubit. There is no fine record. Free tools are paired preparations, signed exchanges of Majoranas, even endpoint products, sharp pair measurements, discards and classical feedforward. A routed occupation sign is $B(i,j)=-i\gamma_i\gamma_j$. Its negative eigenvalue means one. Disjoint oriented pairs can be routed to named modes by signed permutations, using a spectator endpoint to correct orientation if necessary. Undo temporary frames with their actual inverses. No inverse on memory is used.

Work in the basis $G_a=(|0000\rangle+(-1)^a|1111\rangle)/\sqrt 2$. A fresh four-mode block opens two paired Bells by a contact on one member of each. A known Bell repair identifies the two alternatives with repeated occupations. A capital visit complements both occupations and restores them. The report remains the same. The signs in the proof label a coherent expansion, and are available to the controller only through the indicated measurements.

## 1. Make two exclusions and begin a third

Use the two independent fresh issues of [27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md) on the same memory. Independence here concerns the fresh blanks and opening reports. The outputs can be entangled. Each issue uses the following words.

| Matching opening sectors | Chronological word | Retain |
|---|---|---|
| First two | xX yY Xx | x,y |
| Last two after first split | xX yY zZ Yy | y,z |
| First and third after first split | xX yY zZ yY Zz yY xX | x,z |

Each gives zero simultaneous minus amplitude for its retained signs. Both the earlier proof and the independent polynomial expansion in [control.py](control.py) cover every fixed unused history. Name the two pairs $(a,b),(c,d)$, so $ab=cd=0$.

Open a new block by xX and keep its report r. We will spend one more raw contact to compare a and c. On equality that contact will have sector r and act as y in the six-call word xX yY Xx. On difference we can already finish.

## 2. Two links and the raw comparison

Index the four ports of the two input blocks by consecutive groups of four endpoints $0,\ldots,15$. The vacuum matching has edges $(i,4+i),(8+i,12+i)$ for $0\le i<4$, all positive. Products of four endpoints in each port have eigenvalue bits a,a,c,c. This is the standard cat frame of [the triangle construction](../triangle-decoder/README.md). Write $J_i=B(4+i,8+i)$. Read $J_0,J_1$ for bits k,l. Their product with $J_2J_3$ is exactly the product of the two middle port parities.

Use $J_2$ as the first occupation and $J_3$ as the second, reversing the second sign by $k\oplus l\oplus r$. This is a known change of frame. The raw report is therefore

$$s=r\oplus a\oplus c.$$

The comparison selects a sector coherently on the whole input. It does not disclose either individual sign. Known temporary frame changes cancel around the raw map.

**Difference.** When $s\ne r$, read $J_2$ sharply. The fourth tag follows by the product equation. On the two outer ports we have the usual retained comparison with sign a and known matching tags. The hidden update conditioned on the measured first bit is common. Discard x. Read a by the two pair measurements of one port. If a is one then b is zero. Otherwise c is one and d is zero. Return that known plus block. This costs three calls beyond the original two issues.

**Equality.** When $s=r$, the unmeasured $J_2$ bit h is the new y history. Complement both occupations for Y, undo, then finish Xx on the fresh block. The exact same-sector identity applies. To see why the input need not be fresh, expand each h projector as $(I+(-1)^hJ_2)/2$. Let t select the power $J_2^t$ and let x now denote the sign of the completed x block. The memory coefficient of the term $x=t=1$ is proportional to

$$R(L-R)L-L(L-R)R=0,\qquad
L=M_{r,1}M_{r,0},\quad R=M_{r,0}M_{r,1}.$$

This follows by Cayley–Hamilton and equal trace. The prefix preparing the old signs can be arbitrary. The two free link reads commute with the fresh xX action. On each old sign assignment the same old ket is acted on by $I$ or $J_2$ after summing the two h histories. This is why the operator identity cancels a full ket coefficient here. It leaves the support restriction $xt=0$.

## 3. Recover the two live labels

The bit t is encoded in the twelve remaining endpoints. The following conversion is essential. Using t as a fresh independent block without proving the conversion could consume information needed for a.

In the order shown, take the ports

$$A=(0,1,2,3),\quad T=(14,15,10,11),\quad K=(12,13,6,7).$$

Flip endpoint 12 with a spare endpoint if $k\ne l$. The ket on equality after the two free tags and the power $J_2^t$ is, up to phase, a projected matching triangle with labels $a,t,a\oplus t$. Its ordered matching edges are

$$(0,12),(1,13),(2,14),(3,15),(6,10),(7,11).$$

| kl | Negative edge bits in order |
|---|---|
|00|000000|
|01|000110|
|10|000101|
|11|000011|

Here a projected matching means apply the indicated four-endpoint parity projectors to the matching state. [bridge.py](bridge.py) proves the table by finite Clifford calculation. Start from the two projected matchings, insert both measured generators, conjugate by the occupation power and the known correction, then compare all eight independent signed stabilizers including the two measured pairs. Equality of full-rank stabilizer groups gives equality of rays. No correction depends on a or t. The calculation also checks every difference frame. This does not require a literal change of state into uncorrelated blocks.

## 4. Decode

In a projected matching component a single read of one port measures two pairs and extracts the port parity. A comparison of one port from each of two components reads the four corresponding links and extracts the XOR. The untouched ports keep their original labels. The matching and its signs update by splicing the measured edges. The product of the four links equals the product of the consumed parities for aligned ordering. The [local matching proof](../triangle-decoder/README.md#2-measure-three-signs-and-keep-a-cycle) applies because all joins here use a triangle and a two-port component. To remove a triangle port pair its two lanes to one neighbor with those to the other. A known parallel-edge component is corrected to the standard cat by signed permutation, matching sign corrections and a one-mode phase if needed.

Compare T with one b port. This leaves a triangle with labels a, $a\oplus t$, b.

* If $t=b$, read K. If its bit is zero then $a=t=b$ and $ab=0$ gives a known plus on the remaining component. Otherwise read a. Zero gives $t=1$ and hence $x=0$. One gives $d=0$.
* If $t\ne b$, read the surviving b port. Zero gives $t=1$ and hence $x=0$. One gives $a=0$ on the two remaining ports, with both matching tags known.

The returned component always has a known frame. The Python checker derives and replays the tree on all 15 surviving label assignments. [Control.lean](Control.lean) checks the Boolean rule, sector alignment and cap. [E](E.obl) and [U](U.obl) evaluate the decision with other, change and force and reject the removal of each clause.

## 5. Exact instrument and cost

On every fully refined classical branch all compatible sign terms give either zero or the same corrected output cat. Hence their coherent sum factors as that cat times a vector on the remaining systems, including arbitrary inaccessible references. Both raw reports and all free tags are covered. No probable-event approximation enters.

Use the [27 return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/physical.py). With $T_d$ the ordered product of the four data endpoints, measure the four data-to-left links and apply the tag-dependent signed exchanges with the right endpoints. For signs $u_i$ the Kraus operator is $(I+T_d\prod_i u_i)/(2\sqrt8)=\Pi_{-\prod_i u_i}/\sqrt8$. Eight tuples per answer give exactly $(\Pi_s\otimes I)\rho(\Pi_s\otimes I)$, with data on the original wires. This also holds for initial memory correlations after forgetting internal tags and tracing the private environment, by completeness of preparation on that environment. No identity on private memory is claimed.

The first two issues each cost 6,8,14 with probabilities $1/2,1/4,1/4$, conditional even on prior memory. The final issue costs three on difference and six on equality. Therefore

$$N\le34,\qquad \mathbb E N=23-3\Pr[s\ne r]\le23.$$

On the all-identity device a and c are both zero, so the mean is 23 and the cap has mass $1/16$. These bounds are sharp for this controller. The construction uses at most seven four-mode blocks and spare blank endpoints for frame correction. Six occupied packet blocks plus one fresh block suffice since the y visit uses existing endpoints. Keeping a separate blank mode per odd correction also suffices. The decoder uses two initial link reads, then at most eight more pair reads, plus four data reads and four return exchanges. Wiring and one-mode signs have bounded finite cost on these fixed arrays. No hardware latency model is assumed.
