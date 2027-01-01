# 64 · Two additional residents recover the archived comparison

[Intrinsic square](REPORT-62.md) · [Local progress](REPORT-63.md) · [Native bridge](enable/Bridge.obl) · [Costs and checks](evidence/en-bridge.txt) · [Atlas](enable.html#charge)

**The intrinsic four marks give the wrong volume for the archive. This mismatch can be repaired by resident comparisons, including when no act takes place.** The price below is exact for the specified source of additional profiles and for individual binary input queries. The two prices have different proofs. This is a test of what even a successful downstream calculation can certify about the preceding act.

## 1. Two volumes in the same bank

[Correspondences 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a110dfc4c5d18bf054fffa6299f500f5c461d03a/new/correspondences/10/Contacts.md) arrived after the joint pin. It identifies the archived four-slide question as $B(204,X)$ at rank eight, with polar mask 51. Among the four edges only $39,103$ admits all-one completions for this volume, with 32 ordered completions in the full ambient space. The actual outputs below use its tap convention. [Blueprint 21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa16408896f255109698a8d7a8c8550f1f79d8cd/new/blueprint-closure/evidence/audit.log) independently checks the particular marks $(3,35),(4,68)$ and the ten-element closure. Report 62 proves their general origin, uniqueness within the specified closure and orientation invariance.

Any four parents producing the two selected actors sum to $32+64=96$ in binary profile addition. Thus **no change of parents for those actors can give volume 204**. On the ambient rank-eight input the native polar columns are $(22,41,73,134,97,146,148,104)$. The mask for 96 is 6. The difference in volume is $172=96+204$ with mask $53=6+51$. Neither 172 nor 204 belongs to $W=\langle 7,32,64,3\rangle$. Restricting probes to $W$ hides this distinction between 204 and its internal representative 67, which agrees with 204 on every element of $W$.

There is a direct operational role for the intrinsic volume. The test $B(t,96)=1$ is exactly the witness of displacement in 59. It guarantees the alternating comparison of 63. It does **not** read the archived sign. In particular $B(3,204)=0$.

## 2. Exact cost in supplied resident profiles

Give the apparatus the two auxiliary endpoints and the ordered pending or realized pair $y=39,z=103$. It therefore has the square span by fusion. It can also regenerate the ten positive profiles by positive productions — recover $a=32$ and $v=64$ from their two respective pairs, then $x=y+a$. Allow additional operands only from the same supplied roster, $E=(1,2,4,8,16,32,64,128)$ or $U=(14,13,11,7,16,32,64,128)$. A number names the audited profile of an actual role, never a numeric gate input. The goal is an anchored all-one chart with first edge $y,z$ and total 204.

**Support theorem.** Exactly two additional resident values are necessary. The only minimal pair is $8,128$ on E or $11,128$ on U. Each suffices using positive production. Exactly three unordered completions then lie in the positive closure, namely $(32,172),(35,175),(43,167)$.

*Lower bound.* All constructions by fusion, turns or production from fixed values stay in their span. Reduce modulo $W$. The low three-bit part modulo 3 and 7 can be represented by a single bit, the sum of the two least significant bits. Bits 3, 4 and 7 survive unchanged. In these four coordinates the target needs bits 3 and 7 and no others. Only 128 supplies bit 7, and no single resident supplies both. The other resident must have bit 3 with zero low parity and no bit 4. Only 8 in E and 11 in U qualify. This is a support lower bound for constructing the volume **profile**, independent of the cost of discovering the contributors. With arbitrary new seeds the restriction matters. Among all sixteen seeds in $204+W$, ten allow the anchored positive chart. The other six, including 204 itself, do not under positive-only closure. [Enumeration](enable/bridge.py) saturates positive pairs until fixed and checks every completion by its six comparisons and its sum.

*Anonymous local realization.* From the interchangeable secondary endpoints take $t$ to be the one missing $y$. This is 3. Only incidence enters the following gates.

| Gate | Comparison condition | E survivors | U survivors |
|---|---|---|---|
| H | Hit $y,a,v$ and miss $t$ | 128 | 128 |
| J | Hit $t$ and miss $y,v$ | 1, 2, 8 | 11 |
| R | Survive J and hit the H output | 8 | 11 |

Every filter “hit $p$” maps a candidate $u$ to $T_u p+p$. A miss filter adds that result back to $u$. Thus rejected values stay zero. Pooling by disagreement gives H and R without indices, selected menu entries or a priority. With $P$ denoting positive production, compute

$$d=P(R,a)+P(R,t+a)=43,\qquad e=P(H,y)=167,$$
$$P(d,e)=140,\qquad P(140,a)=172.$$

Exactly one term of $d$ is live in each world. Now $(39,103,32,172)$ has all six comparisons one and total 204. Its two **produced** grades are 64 and 140. The correction is a derived operand, and 140 is not an installed next actor in either roster. The aperture has not somehow changed the service instruction. The native run checks every contribution to H and R and the common grades. Given the retained versions and $a$, the emitted bridge per bank uses 66 turns, 111 profile disagreements and 6 productions before the readout, including construction of $v$ from the pair. This is an upper bound for that program. The full scan still interrogates eight residents. Application, permission and capture are not free.

*Depth tradeoff.* If each candidate's include bit depends only on its comparisons with $W$, with a pooled XOR and any local offset in $W$, E requires **four** contributors. The roles 1 and 8 are identical against all of $W$. Including 8 forces 1. This adds odd low parity, corrected only by 2 among the remaining E roles. Bit 7 still requires 128. Conversely the pooled H and J survivors plus $z+a=71$ give 204 on both rosters. U uses only two contributors here. A single further comparison layer against H achieves the two-contributor optimum uniformly. This lower bound concerns this pooled-selector language, with no weighting or individual addressing of equal signatures. It makes no claim about arbitrary circuits. Both constructions are in the same native program.

## 3. Exact loss with individual comparisons against the input

Use every one of the 512 supplied cyclic starts, with the actual six offsets $(0,4,2,8,6,10)$ and two further offsets $(1,3)$ from Correspondences 10. The resulting 195 distinct rank-eight values span the whole bank. Prepare them as case operands in each corresponding basis. No rank-eight read is fed back to the gate. The following counts are a finite error bill with **one unit per wrong row**, without a sampling law.

| Allowed information per row | Best possible errors out of 512 |
|---|---:|
| Only the intrinsic bit $B(96,X)$ | 236 |
| All comparison bits from the square span $W$ | 230 |
| Those bits and one more resident comparison, chosen even after seeing those bits | 96 |
| Those bits and two more resident comparisons | 0 |

*Proof and reproducible certificate.* Partition the mounted inputs by the four comparisons against a basis of $W$. In a cell containing $n_0,n_1$ rows for the two possible archived answers, the least error is $\min(n_0,n_1)$. For one additional probe take the minimum over residents of the sum of this expression on its two subcells. Then add over the original cells. [loss.py](enable/loss.py) computes those minima independently on both rosters. [The 16-cell certificate](enable/loss.json) gives the key, occupancy, error before and error after one best query. Both answers occur in **every** initial cell. Reading 128 everywhere already achieves the adaptive bound. Among fixed pairs only the pair of section 2 achieves zero on its roster. Even if a per-row adversary seeks a single counterexample, there is at least one failure in every deterministic scheme with at most one additional resident read. The construction in section 2 also permits one subsequent comparison with the **constructed** grade. That is a different interface.

The joint counts of $(B(96,X),B(204,X))$ in order 00, 01, 10, 11 are 118, 138, 138, 118. Directly **copying** the intrinsic bit loses 276 rows. The best rule inverts it. Every answer class has both possible corrections. One extra unconstrained binary distinction conditional on the first bit suffices and is necessary for this single answer, provided the correction can really be produced. The scalar correction and a coherent sign measurement have different requirements. With two stable opposite literal words the same signed-conjugation compiler has to give the same answer to both, losing at least one of the two anchored challenges. The reference comparison in [Correspondences 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a110dfc4c5d18bf054fffa6299f500f5c461d03a/new/correspondences/10/Readout.md) needs actual access to additional physical operations. There is no such challenge in the native grade test.

## 4. A separate progress cost on the same 512 starts

[Seam](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c81047f170bcc0ee74dfa3381156a393cdfd3c2/new/fork-beal/after/joint/REPORT.md) supplies a mounted cyclic sequence, not the rule initiating the next phase. Bill one advance per supplied chronological successor in this control. By Report 63 on a length-$N$ cycle a cut observation $q_i$ admits exactly the moduli dividing

$$\gcd\big(N,\ \{i-j:q_i=q_j\}\big).$$

Indeed the only possible potential along the cycle is the index plus a constant, and it must descend through every identification. This is an existence test. The index is absent from the observed cut. Six even taps give the same record 36 at starts 0 and 225, so the gcd is 1. Every directed pair of consecutive six-tap records occurs exactly once. Two are loops at starts 216 and 472. Observing a genuine **changed** adjacent pair can therefore locate a phase, while an equal reading can also be a stop. A second read at an unknown gap is a different experiment.

Among subsets of the unused offsets $\{1,3,5,7,9\}$ in that eleven-position window, four additional taps are necessary even to recover **parity**. Exactly $\{1,3,5,7\}$ and $\{3,5,7,9\}$ work at four. Each already distinguishes all 512 phases. [peers.py](enable/peers.py) verifies both successes and an opposite-parity collision for every failing subset in [taps.json](enable/taps.json). The extra taps are a hypothetical change of mounted access, never provided by a future index. The obstruction uses chronology, not the clean projected calibration, the repeated dirty transformation or a number of successful activations.

**Consequences for occurrence.** Even the exact decoder and all the comparison profiles in this construction can be computed with $z$ merely proposed. A stopped world with that computation has the same answers. Substituting an equal-profile source at delivery preserves all the arithmetic. Neither recovering the archived comparison nor increasing its precision eliminates either world.
