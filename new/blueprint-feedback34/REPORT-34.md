# Blueprint 34 · What must survive a second look?

Suppose a reader must tell whether something changed. Why should it have to preserve every possible later value, if the answer it owes is only one bit? Because any two values coincide in their answer for some baselines but differ at a baseline the later reader cannot rule out. The amount of past that can cross between the readings determines which distinctions survive. On the actual eight-value boundary, preserving one bit about the past buys **no reduction in the eventual six readings per interaction**. Preserving three buys a reduction to three.

There is a second cost. When the permitted comparison table changes, finding which distinctions to let through can itself be computationally hard. A single added interaction in the nine-site test increases the optimum from fifteen to seventeen readings. The same obstruction scales to an NP-complete allocation problem even at a two-step horizon. In contrast the optimal one-error affine reader on an ordinary rank can be generated in polynomial time. All three results use the same test for a missing distinction.

## 1 · What is forced

**Layer and question.** Start with the actual eight occupied profiles and declared continuations of [Blueprint 33](../blueprint-demand33/REPORT-33.md). The targets here are acquisition, exact return and the result of a performed operation. They are distinct from issuing it. The case bank is finite. A Boolean query is forced exactly on a nonempty attained record fibre where all its values agree. Empty, free and determined fibres are distinct. If a pair agrees on the record but differs on an allowed continuation, the record must split. This is the comparison, closure and minimum repair algorithm of [§§2.2–2.4 and 4.1](sources/e5cac119-ALGORITHM.md).

~~~text
ten-case witness → other / change / comparison → B and charged turn test
E or U + declared grammar and calibration → 44 words → 231 rollback keys
     → generated 64-bit replies → computed labelling × eight requests
     → first received word (15) → second received word (20)
          ├─ paid rank conversion → feedback → 24 reports → rank + error
          └─ shear → A reads 6 → B turns → A reads 22 → inverse
                       → retained reports → correction → raw input + motion
actual ordered pairs → Core closure → size of each permitted later class
     → assign a paid baseline label → local codes + common translation
     → joint receiver → requested answers, past and fault
~~~

### First derive the geometry and the admitted domain

The [concordance witness](sources/98bd9bd46-receipt.json) supplies ten eight-bit rows. For each coordinate make its query on those cases. Form $e(x)$ by XOR of selected coordinate columns. [Ten.obl](native/Ten.obl) establishes cancellation and computes pairwise `change`. Each column has even weight, hence so does every $e(x)$. Taking parity of intersection and half-weight parity gives
$$B(x,y)=|e(x)\cap e(y)|\bmod2,\qquad q(x)=|e(x)|/2\bmod2.$$
The symmetric-difference cardinality identity gives $q(x+y)=q(x)+q(y)+B(x,y)$. The program recovers rows $(22,41,73,134,97,146,148,104)$ in E coordinates. [acquire.py](acquire.py) checks all 256 charges and 65,536 pairings against the separately installed grammar geometry. There are 120 charged grades. This is a consistency bridge. The historical witness was itself built to realize the form, so it does not derive that specific installation from empty data.

E uses unit roots. U uses $(14,13,11,7,16,32,64,128)$. In each bank the first two roots $p_0,p_1$ compare positively and their paid product has grade 3. Both roots and 3 are charged. The F18 operation $x\mapsto x+B(a,x)a$ preserves charge for $q(a)=1$ and is involutive by self-silence. In particular turning by 3 exchanges $p_0,p_1$.

Independently [the demand generator](../blueprint-demand33/compiler/demand.py) starts at hit mask 5, uses A through D twice each on positive hits, toggles the other four axes and requires the silent E at position five. The supplied five calibration bits are $(1,0,1,1,0)$. This produces 44 words. The original compiler reconstructs axes, transitions, refusal, signs and unlabelled rollback. The [execution log](../blueprint-demand33/logs/demand.log) records 22 Core calls, 12 interpreter programs and 53 individual reversals of judgments. In this run they are regenerated, including the 47 decision outputs and all 65,536 reply bytes. Search over the admitted keys regenerates the [one-product sender](../blueprint-demand33/SENDER.md). It assigns distinct eight-bit labels to 231 live keys. The packet has that label and three request bits. All eight requests, including stationary cases, belong to the contract.

### Recover an actual product domain without postulating new histories

Let $D_{15},D_{20}$ be the systematic binary distance-three codes with data columns the first 11 or 15 nonunit positive binary numbers and check columns the four or five powers of two. Each actual received record has the unique form
$$y=D_{20}(D_{15}(\ell+256u)\oplus e_1)\oplus e_2.$$
Here $\ell$ is a live eight-bit label, $0\le u<8$, and each fault is zero or one unit in its own block. Syndromes recover the outer and inner error in that order. The first reciprocal action permutes the live balls with their errors retained, so this description survives that action. There are $231\cdot8\cdot16\cdot21=620928$ possible $y$.

Read $x$ from zero-based coordinates 8–10 of **received** $y$. It may differ from $u$. Define $W(x)=D_{20}(D_{15}(256x))$ and let $k$ be $y\oplus W(x)$ with its now-zero three coordinates removed. [bridge.py](bridge.py) generates the map and inverse. Adding $W(v)$ preserves both old error positions and permutes all eight requests. Thus for every attainable $k$ all eight values of $x$ actually occur, independently. There are exactly 77,616 such $k$, strictly more than half of the seventeen-bit space. The shear does not correct, discard or retime either old error.

### Cause the change and measure its effect

In a shared installation B toggles a coordinate on A's three movable rails in an unspecified invertible affine chart. Its expression in A's chart is $z=x\oplus v$, with $v$ nonzero. Offsets cancel and every nonzero $v$ can be a basis image. In a split installation B issues its operation to an independent triple so that $z=x$. The decoder receives neither the chart, $v$, the routing choice nor the other triple. All 64 pairs occur. The generator realizes the seven displacements in A coordinates, without installing an entire change-of-basis oracle.

Choose a set bit $i$ in $v$, fan it into the other set positions by CNOT, turn it by 3, undo the fanout. Each affected target picks up the difference of old and new control, equal to one. The reverse sequence with orientation reversed restores the rails. [TurnsE](native/TurnsE.obl) and [TurnsU](native/TurnsU.obl) evaluate all 56 nonzero moves each and their inverse. They use real terms `produce`, `turn` and `compare`. The binary grade CNOT is lowered by the existing E/U turn library. The signed test uses the separately declared section
$$\eta(a,x)=\sum_i a_i(x_i+\sum_{j<i}B_{ij}x_j),\qquad
s'=s+B(a,x)(s_a+\eta(a,x)+d),$$
over binary scalars. Here $d$ selects inverse orientation. Since $\eta(a,a)=1$ on each actor, flipping $d$ undoes the sign exactly. The grade interpreter has no such sign channel. The supplied positive orientation of 3, the chart section and the inverse instruction are priced host data. [driver.py](driver.py) verifies CNOT copies even a pivot with unknown sign into a clean canonical target. This narrower guarantee matters. Post capture copies three bits first, then fans out from those clean copies. It never assumes a signed unknown can be accumulated into any nonblank target.

[Core](generated/core.json) takes the actual pair bank and the verdict $[x\ne z]$. Neither side alone covers the verdict. It finds the unique repair of three additional coordinate probes when the old coordinates are given. [Fibre](native/Fibre.obl) proves joint coverage, exhibits free fibres and derives the Boolean formula on the three discrepancies. The compiler lowers the formula returned by the interpreter into [Correct](native/Correct.obl). These tests do not infer a choice of an operation from a missing distinction.

### A one-bit demand forces a 23-bit clean image and 28 noisy reports

Limit observations to a fixed earlier block on $(k,x)$ and a fixed later block on $(k,z)$. No other transfer, adaptive query, issuer information, or final access to the restored rails is available to the receiver. Preserve $y$ and answer whether $x\ne z$ under one arbitrary scalar-report error. Fix $k$. If two later encodings for $z\ne z'$ had intersecting one-error sets, take $x=z$. Earlier answers coincide and verdicts differ. Therefore every pair of later encodings is at distance at least three. This conclusion holds even for pairs whose actual verdict for another $x$ is identical. Different $y$ already demand separation. All $77616\cdot8^2=4967424$ clean triples need separate radius-one balls. The clean width is at least 23. At length 27 the required 139,087,872 reports exceed $2^{27}$. Fixing $k,z$ also gives eight earlier possibilities, so five earlier bits fail since $8\cdot6>32$.

**Attainment.** Six earlier and 22 later bits meet both bounds. Use the five-bit check columns 1 through 28 permuted to put $3,5,6,1,2,4$ first. Encode $x$ systematically in those six places and add the low three bits of $k$ in the last three. This makes the early syndrome the low part of $k$. Later send the remaining fourteen bits of $k$ and the three bits of $z$, plus five correction positions with columns $8,9,10,12,16$. These form a basis, so their values uniquely zero the total syndrome using only $k,z$. Correct once, read $x$, recover the low $k$ by the early syndrome, read the rest and invert the shear. The 29 explicit outputs are $y$ in 20 bits, $x\oplus z$ in three, the error syndrome in five, and the one-bit verdict.

**General construction.** Let raw width be $n$ with $d$ movable bits and a full independent later $d$-bit value, times a more-than-half-full common field of width $n-d$. Define $p,r$ least with $2^p\ge d+p+1$ and $2^r\ge n+d+r+1$. For $d\ge1$, $n-d\ge p$, $r>p$ and $m=n+d+r\ge 2^p+2^{p-1}$, the same construction attains the sharp affine total $m$ and initial length $d+p$. Take the first $d$ nonunit columns plus the $p$ units below $2^p$. Use the later basis $2^p$, $2^p+2^j$ for $0\le j<p$ and the higher units through $2^{r-1}$. Complete the columns with unused labels through $m$. The size hypotheses guarantee all these columns exist. Filling the syndrome with the first $p$ common bits gives the same inverse. Every binary difference occurs, so affine separation implies the full-cube sphere bounds. Matrix synthesis, including the basis dictionary of $2^r=O(m)$ masks, is polynomial in the explicit width.

**Exact nonlinear work of correction.** With free affine gates and paid binary products, recovering *all* $n+d$ field bits costs exactly $n+d$ products for this panel. On permitted reports the syndrome is in $0,\ldots,m$, closed under taking subsets of set bits. All its monomials are generated with one product per nonunit positive mask. For error column $h$, XOR the monomials on supersets of $h$. At syndrome $s$ this counts subsets between $h$ and $s$ modulo two, giving $[h=s]$. Thus $m-r=n+d$ products suffice. Conversely any affine function constant on one radius-one ball is constant everywhere because the point and its neighbours span. No nonzero linear combination of the recovered fields is constant on the clean domain. Therefore they contribute $n+d$ independent directions modulo affine functions. Each product contributes at most one. For the fixture the full recovery core uses 23 products. The interpreter-derived verdict adds two for an implementation total of 25 products and 234 XORs. The lower bound is for returning the full fields. It does not force a particular circuit to materialize them just to answer the weaker verdict.

[Window theorem](WINDOWS.md) extends this to successive restored contacts. [Allocation theorem](ALLOCATION.md) solves the eventual problem for arbitrary finite comparison tables, and proves the three-label hardness boundary. [Rank theorem](PLATEAU.md) and [exact reader](parity/README.md) treat a different operation, a passive handoff permitting feedback but no intervening perturbation.

## 2 · What is supplied

The root installation, generation grammar, sign section, channel law, role separation and allowed continuations are inputs. The graph experiment supplies which supports can actually arrive. It asks a different question from the rank-eight actor operation. The original compiler has no native address cast, appointment service or identity test on a hidden copy.

**Fixed versus adaptive.** For a passive third handoff, 23 bits fail volume for 620,928 messages with one fresh error. [The fixed study](fixed/README.md) rules out 24 for any systematic scheme, for every fixed affine map, and even for arbitrary nonlinear encoders copying at least 13 of the 20 raw coordinates. The census tests all 77,520 subsets of size 13 and 125,970 of size 12. At 12, 44 subsets pass this necessary test. No existence conclusion follows. Twenty-five always suffice. A general 24-bit fixed encoding is unresolved here.

On an ordinary rank, 24 adaptive **affine** answers recover all 620,928 possibilities including the fault. Their exact capacity is 655,360 versus 524,288 fixed affine. The optimal reader's two-threshold recurrence and its exchange proof are in [the appendix](parity/README.md). [RankInput](native/RankInput.obl) computes the rank from raw pins using both corrections, the computed label order and binary arithmetic. If $i$ is the live label index and $j_1,j_2$ the two error indices including zero, the rank is
$$8(16(21i+j_2)+j_1)+u.$$
Inverse integer division recovers the fields. Lookup of the 231 labels takes an explicit chart of 231 bytes or regeneration. Conversion costs 324 binary products and 796 XORs. [Rank](parity/Rank.obl) then costs 2,260 products and 3,737 XORs including its test channel and receiver. This pair of generated circuits has separate native tests. The inverse chart and re-encoding are host arithmetic here. Rank conversion is not an affine question on the original pins. The 24-read scheme does not issue the two-time intervention.

## 3 · Minimum repair and execution ledger

A later encoder needs the distinctions in the coarsest continuing signature on the possible baselines. For a simple equality test a within-group value is its own class and every outside value is equivalent. This supplies a constructive repair and a way to price discarding a distinction. If an operation also owes exact return of the outside input, that input must survive somewhere. Computing the equality flag alone cannot discharge that obligation.

The two-time implementation keeps both actual sources intact after undo and retains an explicit witness of the reported path. [Signed tapes](driver.py) install a particular frame image by conjugation. The split and shared tapes differ only in the addressed target triple and its local controls. Both execute the same instruction shape, with the same A-side read masks. Giving the decoder the tape choice would reveal the answer. It has no such input. On the two-time contract A's only retained earlier answers are the six recorded ones. The invariant $k$ is stable source content, not an echo of the six scalar answers.

| Forward stage | E issued turns | U issued turns |
|---|---:|---:|
| Shear into $k,x$ | 189 | 273 |
| First six observations | 108 | 156 |
| Challenge once | 1 / 19 / 37 | 1 / 27 / 53 |
| Last 22 observations, canonical copies first | 666 | 962 |
| Undo challenge | 1 / 19 / 37 | 1 / 27 / 53 |
| Undo shear | 189 | 273 |
| Test-channel XOR harness | 252 | 364 |
| Compute answer, copy, clean scratch | 4,923 | 7,111 |
| Total with harness | 6,329–6,401 | 9,141–9,245 |
| Excluding only artificial injection | 6,077–6,149 | 8,777–8,881 |

The counts include silent turns. An operation on a separate triple is still charged. Preparing the grade-3 actor costs **one positive produce** in addition to the tape. It is reused by the inverse and retained thereafter. If a clean product register must be physically deallocated, a reversible preparation interface must be supplied. The tape does not provide one. An already present clean grade or a signed orientation is an installed resource. Reverse execution costs another forward tape length. A physical channel replacing the harness does not automatically supply inverse action. Reconstructing a logical received word from the decoded syndrome is different from undoing the cause of a physical flip.

* The signed machine uses 367 mutable roles, namely 20 input, 3 private alternative, 28 answer rails, 28 test fault pins, 29 XOR targets and 259 clean work roles. There are eight fixed roots and the charged pivot. With arbitrary binary caller targets, 287 mutable roles require initialized zero values. The 28 test pins are externally supplied with Hamming weight at most one. These roles model independent occupied profiles even if equal, never a free duplication of one occupied port. The bit-sliced Rust model uses eight grade bits and a sign per role. The grade-only language has no authority over physical slot equality.
* The clean source has 620,928 possibilities. The two-time motion with its new fault has 144,055,296 possibilities, requiring at least 28 packed bits if the receiver alone must preserve that whole record. The actual capture has 28 bits. The exposed return buffer is a separate, redundant 29-bit XOR interface. Storing only the old input and a verdict is a different post-processing contract. The verifier's disjointness bitmap uses $2^{28}$ bits, or 32 MiB. It is absent from the deployed machine.
* The program has a 36-byte header and four bytes per operation for actor index, destination and orientation. Examples range from 25,352 to 25,640 bytes for E and 36,600 to 37,016 for U. All 28 installed test choices occupy 870,848 bytes. A serial tape reader needs a position including halt (13 bits for E, 14 for U), direction, and a chosen tape or equivalent hard wiring. Bank, seven routes and shared/split connection are installation parameters, equivalent to one, three and one bits for the finite options. No free scheduling, secrecy mechanism or unit-cost physical random access is established. A full arbitrary affine frame would carry more parameters than the one basis image used here.
* Materialized derivation costs, correction gates, fault opportunities, issued turns, physical slot counts and register bits have separate units. A comparison folded into a measured linear form is paid through the actual accumulating turn sequence. The language proof harness additionally compares all 367 output grades to eight roots at both cuts, 5,872 comparisons per full example. Those are testing access, unavailable to the deployment decoder. [Logs](logs/driver.log) record orientation and fixed-actor counts.

## 4 · Next irreducible reduction

For shared versus independent installation with a guaranteed single pulse, the effect of the operation is identifiable without knowing the basis image. Physical history in a richer installation class remains underdetermined. Compare split with omission, or a genuine shared turn with two independently driven copies kept synchronous. For the latter take both copies in identical states and apply corresponding turns to both, including signed inverses. Every exposed A value agrees after every issued instruction, by induction on the operation list. Any later query chosen from that visible past must also agree. This remains true with perfect measurements. The second copy and coordinated drive are extra resources for the countermodel, not assumptions about the original fixture. Similarly, if a grade-only window admits a doubled involution before observation, the grade can be unchanged. An independently observed sign may refine that case.

There must be at least one additional observable distinction on each such two-history fibre to recover occurrence. If a trusted binary record that differs on the two histories is actually available, it suffices on that fibre. Under one fresh error on a separate binary channel a single differing bit would itself need protection. This is an information condition, not a dictionary implementation of source binding. A stopped execution with no next issue satisfies every static equation. Nothing in the comparison law forces the next pulse.

The one-fault premise matters independently. For [Ambiguity](native/Ambiguity.obl), incoming 413,913 with no displacement and flips at positions 1 and 2 has the same report 13,294,219 as incoming 243,673 with displacement 7 and flip at position 3. Both inputs are live and the verdicts are opposite. The earlier two faults in $y$ remain part of both records. This third-window failure is on two *additional* flips. The [atlas](atlas/index.html) exposes the collision and the invisible substitutions.
