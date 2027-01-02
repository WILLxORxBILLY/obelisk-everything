# A deterministic compiler for the unrestricted stationary hidden qubit

## Statement

Use exactly the [Papers 25](../25/Six.md) interface. Each raw contact takes two disjoint occupations a,b and an inaccessible memory m to

$$ |a,b\rangle |a\oplus b\rangle_{\rm report} U_{ab} m .$$

The report is classical. Within one report the alternatives stay coherent jointly with the memory. The four $U_{ab}$ are completely arbitrary unitaries on the same qubit, fixed across calls. There is no additional fine record. The controller may use only paired preparations, signed Majorana exchanges, even pair products, sharp pair measurements, discards, raw contacts and classical feedforward in a known signed frame. No charged input, matrix advice, private inverse, postselection, threshold test, or restart is required.

**Theorem.** At most **42 raw contacts** suffice for exact coherent comparison with return to the named data wires. Every nonzero transcript succeeds. The delivered instrument on the two data occupations is $\rho\mapsto \Pi_r\rho\Pi_r$ for each parity r, tensored with identity on any external reference. The cost of the specified three-packet circuit has mean $51/2$. With the [nine-contact exclusion](../26/Mask.md) the minimum deterministic worst-case cost in this model lies in $[10,42]$. The optimum remains unknown.

## 1. Issue two contacts at a time

Use labels x,y,z for three possible live blocks. A fresh block consists of two pairs of modes in $(|00\rangle+|11\rangle)/\sqrt2$ each. Compare a member of the first with a member of the second. The first report r is fair conditional on the past. The two possible occupations of the first member, denoted by the lower-case label, have equal amplitudes. The second member is that bit XOR r. This follows from independent preparation and norm preservation for each occupation. Nothing requires independence of the internal memory.

The token x means issue this contact. Capital X means issue on both complemented occupations. Implement the complement with an even product of endpoints, then undo it with the true inverse. Each visit is made on the same two modes. A repeated label has exactly the original report. For a reverse pair Xx apply the complement only around the first visit. These instructions apply only after the first lowercase opening of a block. Their known signs cancel even if memory is entangled, since the raw map preserves the sharp occupations. At the end correct the second Bell block if the report is one. An even endpoint product interchanges 00 and 11 with one relative sign, removed by a one-mode phase. The occupied strings are then $|0^4\rangle$ and $|1^4\rangle$ in the known frame. See [the exact signs](physical.py).

A packet must supply two live blocks with no component on $G_1 G_1$, where
$$G_j=(|0^4\rangle+(-1)^j |1^4\rangle)/\sqrt2.$$
This is a subspace constraint. Neither sign has to be measured in preparing the packet.

## 2. Force the usable pair by otherness

Open xX then yY. Let r,s be their reports. If they differ, open zZ with report t. The controller uses these literal chronological words.

| Opening reports | Full word | Retained blocks | Other block | Contacts |
|---|---|---|---|---:|
| 00, 11 | xX yY Xx | x,y | none | 6 |
| 011, 100 | xX yY zZ Yy | y,z | x | 8 |
| 010, 101 | xX yY zZ yY Zz yY xX | x,z | y | 14 |

After two differences, $r\oplus s=s\oplus t=1$ forces $r=t$. This is the Obelisk decision on the entire surviving report fibre. The controller never asks for x,y,z as classical values. In the last row the occupations of y are **replayed coherently twice** after the opening of z. One can also destructively fix y by a sharp occupation read and replay both contacts on that known block. No branch is rejected. Simply deleting the intervening memory action is invalid.

For any matching sector write $A=U_{0,r}, B=U_{1,1\oplus r}$, relabelling r to the matched value when needed. A two-contact pair with first bit 0 implements $L=BA$ and first bit 1 implements $R=AB$. Matrices act on columns, latest on the left. A reversed pair interchanges L,R. For four memory products $H_{ij}$ indexed by the two retained bits, the forbidden coefficient is
$$ (H_{00}-H_{01}-H_{10}+H_{11})/4 .$$
This formula is conditional on any fixed computational history of the unused block, with common normalization from that block suppressed.

**Adjacent match.** In the first row four times the coefficient is
$$R(L-R)L-L(L-R)R=0.$$
Cayley–Hamilton reduces the two differences $RL^2-L^2R$ and $R^2L-LR^2$ to the same commutator times $\operatorname{tr} L$ and $\operatorname{tr} R$ respectively. These traces agree. In the second row the same equality holds with the whole first block as an arbitrary right factor. This recovers the matched case of [Papers 26](../26/Construction.md).

**Separated match.** For a fixed middle bit y write E for its two-contact update, either product in the other sector. Define
$$P=EL,\qquad Q=ER,\qquad C=QP-PQ.$$
The initial four contacts implement P or Q according to x. The next eight implement QP or PQ according to z. The last two implement L or R according to x. Thus the exact expression to kill is
$$4D=LCP-RCQ.$$

For any two-by-two matrices P,Q,
$$P C P=\det(P) C,\qquad Q C Q=\det(Q) C.$$
Indeed $PC+CP=(\operatorname{tr} P)C$ by expanding the bracket and substituting Cayley–Hamilton for $P^2$. Multiply on the right by P and use Cayley–Hamilton once more. Exchange P,Q for the other equality. Now $\det P=\det Q$ by multiplicativity. Hence
$$4ED=PCP-QCQ=0.$$
E is invertible, so D vanishes. There is no inverse pulse. This is why the last two replay contacts of a full sixteen-slot expression can be removed. The trace of P may differ from the trace of Q. The calculation covers zero commutators as well.

Each y coefficient vanishes separately. Therefore the y block may remain unmeasured, entangled and subsequently discarded. No one needs the value of E. The proof is an operator identity on every initial memory vector, and hence extends to any reference, mixed input and earlier correlated packet. It also extends to any common invariant direct sum of blocks of dimension at most two. Different decompositions for the two sectors are insufficient for this particular argument.

[Lean](Deadline.lean) verifies the bracket, determinant, cancellation and report logic. [factory.py](factory.py) independently expands the literal words with four generic matrices, retaining all exponents, initial columns and final rows. The zero identity for the shortened word extends to singular matrices by polynomial continuity. The physical proof uses unitarity for the claimed contact and probability laws.

## 3. Convert three exclusions into one positive block

Prepare three packets. No further call touches an earlier completed packet. The support now has signs $(a,b),(c,d),(e,f)$ in the G basis with
$$ab=cd=ef=0.$$
Old entanglement is allowed. Later linear maps on the remaining systems preserve each earlier support inclusion.

Use the retained comparison of [26](../26/Construction.md). To spell out the physical transition, label each mode by left and right endpoints with vacuum sign $-iL_j R_j$. Measure the four $-i R_j L'_j$ across two blocks. If their negative bits are t, let p be their XOR. Correct the surviving outer pairs using the indicated left endpoints, including a spare spectator endpoint when p is odd. The product is even. The vacuum contraction for each t has magnitude 1/4, since no nonempty subset of the measured pairs stabilizes vacuum. The product of the two old signs fixes the outer sign given the join sign. Represent the first repeated flip by all four left endpoints and the second by all four far right endpoints. Both commute with the reads. The first crosses the correction with sign $(-1)^p$, the second commutes. On corrected vacuum the two flips agree and their product fixes it. Up to a common phase and known measured factors the corrected map is
$$|i^4,j^4\rangle\ \longmapsto\ \tfrac14(-1)^{pi}|(i\oplus j)^4\rangle.$$
Summing the four terms gives zero unless $a\oplus b=p$, and otherwise gives $G_b$ with magnitude $1/\sqrt8$. A one-mode sign when p is one retains $G_a$. All sixteen tags are used. A destructive single read measures the two left pairs, whose signed product gives the G sign. These operations are linear on correlated inputs. Conditional on the tag each surviving assignment determines the deleted bit.

Run the following force decision, keeping the first sign in a comparison.

1. Compare a,c. If different, read a and return b for a=1 or d for a=0.
2. Otherwise compare b,e. If different, read b and return a for b=1 or f for b=0.
3. Otherwise compare a,b. Equality forces both zero. Return a.
4. On difference read a. If one, c=1 forces d=0. If zero, b=e=1 forces f=0. Return that forced block.

The earlier cases use the identical implication that the other member of a pair containing one must be zero. Each branch has a physically surviving $G_0$. A one-dimensional pure marginal factors from all spectators. The controller never assumes the six signs were classical. Linearity gives the same result on the entire good support. [triad.py](triad.py) exhausts the finite game.

## 4. Return and price

After preparation, for ordered data endpoints $d_1,\ldots,d_4$ put $T=d_1d_2d_3d_4$. Read the four signed data-to-left pairs and apply the signed data-to-right exchanges of [25](../25/Six.md#return-the-original-data-wires). The corrected operator for signs $t_i=\pm1$ is $(I+T\prod_i t_i)/(2\sqrt8)$, on the original data wires. Report $-\prod_i t_i$. The product of data occupation signs is $-T$. There are eight tags for each answer, giving precisely the claimed two projectors. The [basis check](physical.py) verifies the full linear map with a common phase for surviving columns, which also fixes its action on arbitrary references.

The three contact bills have conditional law $(6,8,14)$ with weights $(1/2,1/4,1/4)$ even after any prior memory history. The mean is $3(6/2+8/4+14/4)=51/2$. The maximum 42 has probability $1/64$. If a common contact count is required, pad each completed packet to 14 on an isolated sharp pair. Such padding acts only on the environment of already isolated outputs. No failure flag or restart appears.

Without reuse allocate nine four-mode blocks (18 two-mode Bell preparations), three spectator modes and no auxiliary raw contacts beyond the stated bill. At most 21 complemented calls with their 21 inverse corrections, nine Bell frame repairs, three joins of four pair reads, one destructive read of two pairs, and four data reads with four return exchanges suffice. Each join needs at most four indicated endpoints plus the parity spectator if needed, and at most one sign correction. The padding option may use two further sharp modes. Only finitely many reports, mode labels and sign flags need to be live. This counts operations, without assuming a conversion to clock time, routing cost or energy.

## 5. Why this evades the earlier no-go

[Split](../26/Split.md) forbids a universal cancellation on the two independent histories first opened in different sectors. We never need that cancellation. We open a third history and retain two histories with a **common** opening sector. The intervening block is an operator that must be replayed. Merely taking the matching labels and ignoring the gap generally leaves a phase error. The determinant equality is the additional invariant that permits the replay. See [closure](Closure.md) for the physical boundary.
