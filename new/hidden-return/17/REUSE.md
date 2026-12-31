# D · The price of releasing a comparison too soon

## D1 · The algebraic promise

Use [Reuse-rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md) in dimension six. In orthonormal coordinates the symmetric cubic $C$ satisfies $C(x,x,z)=g(x,z)$ and the unit is calibrated separately. Define $g(M_xy,z)=C(x,y,z)$. The diagonal gives $x*x=x$. It does not give the extra unit equations by itself before reuse.

The packet's argument works. Idempotence at basis and pair sums forces all basis left multiplications to commute by expanding the square in characteristic two. Bilinearity extends commutation to all inputs, and commutativity then gives associativity. Each element is idempotent, so the finite Boolean ring has an atom basis. Invariance makes distinct atoms orthogonal, and nondegeneracy gives their unit norms. Conversely a common orthonormal frame gives the required product. The conclusion applies to the **one calibrated operation** in the premise.

Write each candidate as coordinatewise product's cubic plus a defect. Repeated arguments kill the defect and contraction with the unit vanishes. Thus it is an alternating trilinear form on the five-dimensional quotient. Send the first five coordinate vectors to $1,2,4,8,16$ and the sixth to $31$. A ten-bit integer $d$ lists the coefficients in lexicographic order on triples of quotient axes, least significant first. The raw answer on $(x,y,z)$ is
$$
 \operatorname{parity}(x\mathbin{\&}y\mathbin{\&}z)
          \ \oplus\ \langle d,\bar x\wedge\bar y\wedge\bar z\rangle .
$$
The wedge mask comprises binary three-row minors. This notation encodes determinants over the binary field. There is no identification here with a real Clifford operation.

<!-- page -->

## D2 · Distinct objectives need distinct panels

![Frames, rejection and identity](atlas/05.png)

The [independent expansion](turns.py) reproduces 1024 candidates, 52 passing basis reuse, 32 valid, and 255 minimum three-pair whole-map panels. We now allow a **single raw cubic bit** per question, chosen on one stable candidate. Deduct its known coordinate term to normalize. No free pair-map defect or dynamic reprogramming of the candidate is permitted.

**Theorem 17.12.** On the 52 rows, identifying the frame or rejecting every false candidate costs six scalar replies, even allowing adaptive choices. The [five pinned calls](data/panel.json)
$$
 (1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)
$$
give distinct raw words on all 32 valid candidates. The false rows occupy only 00011 and 11111, ten in each. One further fixed call $(1,14,22)$ gives zero and one respectively on their valid residents $0,1023$, and the opposite on every false occupant. This proves sufficiency. The lower bound counts 33 required outcomes. Under a valid promise alone five are sharp.

<!-- page -->

## D3 · Identifying which operation failed

**Theorem 17.13.** Exact identity on all 52 costs six adaptive or seven fixed scalar replies. Insisting on the five pinned calls first raises the worst total to nine, including with adaptation.

For the last assertion either mixed code contains eleven possibilities. Four more bits suffice by $(1,2,8),(1,4,16),(1,6,24),(1,8,20)$. For adaptive redesign the depth bound follows from 52 leaves and the explicit [tree](data/panel.json). At a node branch on raw XOR reference. The independent [minor checker](checks/audit.py) follows every candidate to its own leaf within six. There are 103 nodes. This also minimizes A5's chronological price at one forced entrance since a binary tree with at least 52 leaves needs at least 103 nodes.

For the fixed upper bound take
$$
\begin{gathered}
 (1,4,26),(1,8,18),(2,8,16),(2,9,21),\\
 (2,13,20),(3,4,9),(4,8,16).
\end{gathered}
$$
For the lower bound even six arbitrary affine bits are impossible. Their joint kernel contains a four-space disjoint off zero from the 471 nonzero pair differences if they separate. The following finite exclusion is reproducible in [Rust](checks/audit.rs).

Start with span $\{0\}$. At depth $\ell<4$ append a nonzero vector of leading bit at most $6+\ell$, strictly above earlier leading bits, zero on all those pivots. Add its translate of the current span and prune intersections with the differences. This covers every four-space by binary elimination in increasing pivot order, reserving the required higher pivot positions. Counts of surviving prefixes including the root are $1,48,1128,6840,0$. Thus no such kernel exists. The [input](data/panel.txt) begins with precisely the 52 independently classified integers. Adaptation genuinely lowers the fixed linear information requirement.

<!-- page -->

## D4 · Two extra points forced by early delivery

**Theorem 17.14.** At one entrance common to all 52 candidates, demand frame identity or rejection and A5 chronological rollback of every delivered bit. The exact minimum with separate scalar deliveries is **67 points**. Permit one additional normalized question that combines two scalar evaluations locally before either is delivered. Then **65 points** suffice and are necessary. Both protocols have worst delivery depth six. Costs are for deterministic reversible receivers, with no rereads, coalescing of earlier deliveries or free past labels.

For a normalized question mask $q$ compute the weight of $q$ and count false rows giving one. Counting nonzero distinct decomposable masks gives

| Weight parity | False ones | Masks |
|---|---:|---:|
| Even | 0 | 15 |
| Even | 8 | 60 |
| Odd | 10 | 80 |

This tiny certificate can be checked by enumerating triples $1\le i<j<k\le31$. Set each minor bit iff the three restrictions to its coordinates have eight distinct subset sums. Deduplicate, drop zero and evaluate on the [twenty failures](data/reuse.json). See [seam.py](seam.py). The zero question adds no information.

Every normalized bit thus disagrees with valid row zero on at most ten false rows. A rejection path **must** differ from row zero somewhere or zero follows the same path. That one question restricts the entire leaf to at most ten false candidates. This remains true for arbitrary adaptive trees. Hence at least two rejection leaves and 32 valid leaves, costing $2(34)-1=67$. The identical argument works with any valid baseline and a known cap on disagreements. [Lean](proof/Seam.lean) proves this path bound and its sum-of-squares consequence.

<!-- page -->

## D5 · Two matching executable trees

Use normalized masks $75,149,294,568$ first, corresponding to
$$
 (3,5,9),\ (3,5,17),\ (3,9,17),\ (5,9,17).
$$
All twenty false rows return 0000. Each four-bit word contains exactly two valid candidates differing by 1023. The zero pair is $0,1023$. Any nonzero word needs only mask 1 to finish.

At 0000 there are two options.

* **Separate.** Ask masks 1 and 62, using $(1,2,4)$ and $(1,14,22)$. The two valid candidates give 00 and 11. The false group splits into 01 and 10, ten each. All 34 leaves and every proper prefix give exactly 67 points.
* **Local XOR.** Ask their normalized XOR, mask 63. All false rows give one. Both valid rows give zero, and mask 1 now distinguishes them. There are 33 leaves and 65 points, the binary lower bound even with arbitrary questions.

The [permutations and all runs](data/seam.json) use one gate per normalized reply. Local XOR is an additional delivery capability. Mask 63 is absent from the 155. Implementing it uses two actual scalar evaluations, coherent or classical local accumulation as appropriate, reliable routing, and cleaning all local work. At a valid zero-prefix row the displayed schedule can use **seven** source evaluations for six deliveries. Caching one would itself require accounting. No inverse right, local XOR service or authentic cubic port follows from these finite tables.

One can plant either service at an unavoidable regular collision by assigning the 52 rows distinct positive loop languages as in A7. Their common blank forces the same prices. A one-point prelude attains them by using the query root as blank. Thus even an arbitrarily large finite regular prelude cannot remove the local two-point gap.

<!-- page -->

## D6 · Reference price and limits of certification

**Corollary 17.15.** In a uniform matched test on these 52 labels, record the deterministic sharp terminal log of the preceding chronological service. With clean coherent evaluation the maximum squared overlap is
$$
 F_{\rm separate}=\frac{32+2\cdot 10^2}{52^2}=\frac{29}{338},
 \qquad F_{\rm joined}=\frac{32+20^2}{52^2}=\frac{27}{169}.
$$
Each different chronological leaf forces orthogonal retained records by sharp return instructions. C1's projection gives at most the sum of squared leaf masses, attained by writing just the leaf and keeping each live label. Separate delivery bounds every rejection occupancy by ten. Their squares sum to at most $10\cdot20$. With the local XOR all twenty share a leaf. The constructions attain both bounds. A clean controlled realization on a matched label register is a conditional capability. If a line leaks distinguishable information before combination or a classical meter keeps its inputs, the second score need not hold.

[Blueprint's defect monitor](https://github.com/WILLxORxBILLY/obelisk-everything/blob/36a7d15fd0f4e3af1460d0b1a02f823c83002516/new/blueprint-resident/adversary/README.md) supplies a scalar of $M_x^2+M_x$ and asks for rejection. Our single call measures the cubic itself and must also name the frame. [Origin 47](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa555f632e02617086443eea09d8c7a774493dc7/new/relational-origin/REPORT-47.md) finds only two physically admissible failures under its special positive bank restrictions. The other eighteen have not been authorized by our larger mathematical adversary class. [Entropy's recurrence test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffdca289a35b368ed4b19a78ad8c19805fb91dcc/new/entropy-geometric-frontier-20261228/reuse/Cycle.md) allows no fresh access and constrains the order of signed conditional rotations. A later question changes the experiment. A return of functions never executes our inverse gates.

All prices in D require a single fixed calibrated product serving every question. An arbitrary reply generator can impersonate a good row. The scarce resource is access to the actual continuing operation on which the conclusion is demanded.
