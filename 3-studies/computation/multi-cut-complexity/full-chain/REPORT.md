# What the full chain charges

**One Boolean answer, a reusable record and a list of answers have different costs.** For the 18-bit broadcast they cost, respectively, one AND for the decision, 18 bits for the full continued gradient record and **152 ANDs** for simultaneous output of all signed transition bits. Every intermediate gradient is affine. One product can create this entire discrepancy. This rules out billing the decision for either the schedule or the simultaneous output.

There is a positive result for decision itself. The opposite-pair entropy game with one output has threshold exactly multiplicative complexity. With w free output bits and an arbitrary decoder it has a different, precisely defined threshold. I obtain the complete width curve on all 13 decisions, including **4, 4, 3, 2, 1, 0** on HC₃. Sections 5–6 give the proof and the finite certificates. No superlinear scalar bound or resolution of P versus NP follows.

All new proofs here are mathematical arguments with executable finite checks. No Lean command ran. The [input manifest](inputs.sha256) names the 28 requested files and additional sources by exact path. I included broadcast8 from the previous [suite](../obelisk-algorithm/cases.py) as the thirteenth case beside the twelve listed. I use the saved output polarity, so clause8 is UNSAT on activation bits. HC₃ is directed cycle parity, not existence. For entropy, complementing either target makes no difference.

## 1. From ports to a paid Boolean operation

In v7 history/support/forcing/axiom, [Axiom.lean](/Users/will/Developer/obelisk-v7/research/v7/history/support/forcing/axiom/Axiom.lean#L14) and [One.lean](/Users/will/Developer/obelisk-v7/research/v7/history/support/forcing/axiom/One.lean) use the raw table off the diagonal and the identity on coincident anchors. Take a distinct from b and c. F and G independently choose either anchor order at ab and ac. Each of p,q independently equals b or a response S_{t,Ft}(Gb) different from a, with t outside {a,b}. Put M_p = S_{a,S_bp(a)}, L_p = F M_p and R_p = M_p F, using identity for both shifts at b. The proposed axiom is

    F S_xy G L_p(z) = S_{Fx,Fy} R_q(z)    iff    b=c or z=a.

The theorem axiom_iff expands the order choices. Axiom.fourth gives a fresh d=S_ab(e) on a distinct triple, S_ab(d)=e, S_ed(a)=b, S_ed(b)=a and d≠S_ae(b). The [source README](/Users/will/Developer/obelisk-v7/research/v7/history/support/forcing/axiom/README.md) explains the infinity consequence with a triple and the rational model. For (∞,0,1) the fourth answer is −1, and interchanging the last roles gives 2. Restrict S_{1,−1} to {∞,0}. This restriction satisfies the unary law s(x)=y iff x≠y. Applying that law to the entire rational carrier would be wrong.

[forcing](../../forcing/README.md) uses a pair with equal record and unequal target. Independent copies are an extra hypothesis of the forcing amplification. Pairwise disagreements determine labels only up to simultaneous flip. [one-law](../../one-law/README.md) gives the two orientations and the signed flip/mark construction. We choose a reference and use the central sign bit of Z^u X^v Z^u X^v, namely uv. Charging one such scalar crossing with affine control and feedback is exactly charging one AND. This says nothing about charging a whole vector operation as one crossing.

[OneOther.lean](../../obelisk-core/replay/original-complexity/OneOther.lean#L35) translates the cyclic hit of a successor into NAE. For a clause with signed literals l,m,r, the six tests are three underlying literal guards (x,x,¬x), then (u,u,¬u), (l,m,u), (¬u,r,ref). With ref=0 take u=¬(l∨m). Conversely XOR readings with ref and use the guards. The auxiliary is keyed by clause. Theorems size, reduction and matchingReduction give 6 times the clause count and equisatisfiability, the last with a reversing orientation on an involution. They supply no minimum circuit size or multiplicity preservation.

**Exact circuit bridge.** For truth-valued hits with free XOR, constants and reuse,

    hit(x,y,z) = x ⊕ z ⊕ (x ⊕ y)(y ⊕ z)
    uv = hit(u,0,v) ⊕ u ⊕ v.

Replace gates in topological order. Both paid counts coincide even for multiple outputs. A network of existential constraints has different semantics. [foundations.py](foundations.py) checks 533,520 grid instances with independent samples in the rational model, the two orientations via anchor symmetry, all local gadget assignments and the pin. [bridge.py](bridge.py) substitutes hits at every paid wire on all 926,464 input rows. The native projective and word checks are in [port.reply](native/port.reply).

## 2. Critical records, preparation and saturation

[Critical.lean](../../consciousness/critical/Critical.lean) uses a nondegenerate alternating B over the binary field. For T_q x=x+B(q,x)q, the pullback of probe B(p,−) adds B(p,q)B(q,−). Let L_h span p and the menu labels within h positive-pair edges. Theorems propagation, criterion, all_words, lower and attains identify indistinguishability with x+y in the perpendicular of L_h. Full inputs require M_h=2^dim(L_h) symbols. A subset uses just its occupied classes.

[Names.lean](../../consciousness/critical/Names.lean) uses B(x,y)=x·y+par(x)par(y). In even dimension append parity as a spare coordinate. A named turn exchanges its coordinate with the spare. Different names give noncommuting swaps. For p=j=7 (A+B+C) and all named controls the ranks are 1,n−2,n. Initially only the n−3 outside names pair positively with p, then all remaining names enter. Thus the single-trajectory cost for this linear probe is n+1 at full rank.

**Preparation is a separate experiment.** From zero and the units, allow any named turns and at most b uses of j. In the even extension a conjugate of j toggles four positions at odd intersection, changing weight by two. Permutations allow each next even weight up to n. In original coordinates this gives X_b of weight at most 2b+2. The [critical study](../../consciousness/critical/README.md) supplies this reach argument. [Threshold.lean](../../consciousness/critical/Threshold.lean) proves the difference and half-volume thresholds for the ball. Splitting supports gives all nonzero differences of weight at most 4b+4. At b*=ceil(n/4)−1 these include every nonzero vector, and the ball has more than half the cube. Both linear and arbitrary fixed-width lossless encoders need n bits. Full occupancy arrives at n/2−1. Actual turn closure in foundations.py gives [these counts](controls.log) through n=18, including 37,163,247,256 at n=8. The archived [critical-binomial](../../obelisk-core/replay/critical-binomial/README.md) six-bit quotient fails at b=1 on 15 and 16. The suffix pin y_i=0 following hit(x_i,x_i,y_i) reads x_i. All pins together force 2^n classes even though each answer is a wire.

[Saturation.lean](../../minimum-recovery/critical-cover/Saturation.lean) and its [study](../../minimum-recovery/critical-cover/README.md) use an XOR-closed marking family covering required distinctions W. For nonzero v choose j with v_j=1. Replace every other report bit i by bit i XOR v_i times bit j and delete j. Only 0 and v go to zero. Thus a minimum width d uses all 2^d−1 nonzero reports and every width uses at least that many. If d−1 marks always miss t sites each minimum report occurs at least t times. The full-cube decision covers in [controls.json](controls.json) attain uniform multiplicity 2^(n−d) on **differences**. Here d is the codimension of exact periods, which may differ from the prior sign-normalized dimension. Section 5 explains which distinctions to use.

## 3. Propagation and signed intermediate observations

The [propagation study](../../Otherness-Propagation/README.md) separates three hypotheses.

* [Confinement](../../Otherness-Propagation/Confinement.lean) confines a deterministic rule equivariant under every turn to its supplied span. [Memory](../../Otherness-Propagation/Memory.lean) forces XOR on positively paired inputs given one nonzero answer distinct from both entries, hence the three-cycle. [Branch](../../Otherness-Propagation/Branch.lean) gives two-step spanning for a covariant relation with a live nonzero change. The script checks the XOR cycle and the sharp orthogonal-successor example at a representative start in each dimension. Named controls are external data.
* [Controls](../../Otherness-Propagation/Controls.lean) identifies joint irreducibility with a connected spanning active menu. For spanning menus the stable subspaces are exactly spans of component unions. [Schedule](../../Otherness-Propagation/Schedule.lean) gives one fixed all-probe prefix schedule for finite spaces with injective linear controls and joint irreducibility. [Price](../../Otherness-Propagation/Price.lean) counts at least five changes per quiet edge for seven positions, hence at least 30 swaps. We check the five sweeps on all 63 nonzero probes in the adjacent-edge basis and exhibit loss at sweep boundaries.
* The general price formula is the **written proof** in [Reach.md](../../Otherness-Propagation/sessions/Reach.md). For one nonzero linear probe, all initial states, no copy or restart, elementary moves, an initial reading and readings after moves, the optimal worst-case cost of at least 2^s traces is C_s=Σ_h(s−dim L_h)_+ for attainable s. On a branch only moves exactly at distance h can add rank to the accumulated transports of L_{h−1}, at most one each. A rank-k adaptive leaf has 2^(n−k) inputs, so some branch must reach rank s. Reversed shortest paths to successive new basis labels attain the sum.

**Simulation barrier.** For any prescribed word, the state at each prefix is P_i x with P_i a known binary matrix. Every linear reading and its change are XORs of the original inputs. The entire list costs zero ANDs. If the record has full rank, a fixed XOR left inverse reconstructs x, so computing f from these readings has *exactly* c(f) cost by composition in both directions. For a path form on even n labels the endpoint probe has ranks min(h+1,n) and costs n(n−1)/2 moves. The product of the first two probes costs one AND, and its gradients contain both probes, up to constants and linear recombination. All continued gradients are free. The path checks cover every fixture dimension. Adaptive choices need not be linear functions of the input. The attaining schedules already work without adaptation.

### Experiment on each decision

Write G(x)_i=f(x+e_i)⊕f(x) and label a transition by the sign (−1)^E with

    E_i(x) = f(T_i x) ⊕ f(x) = B(e_i,x) G(x)_i.

These are target-dependent signs. Recording the bare B(e_i,x) instead already discloses all n bits via an invertible free linear map. We keep the saved affine output gauge. Adding an affine function shifts gradient coordinates by constants and can change the edge partition. One can first subtract the constant and degree-one ANF for an affine-invariant convention.

For every possible word of length ≤h, read G initially and after every move, or read E on each traversed edge, or do both. Start with G or a constant. Refine each input by its old class, the outgoing E vector when used, and the ordered successor classes. Induction gives equality exactly on identical transcripts. A stationary partition is stable forever. For one trajectory take the outside names in ascending order, then A,D,B,D with D the fourth name. Its n+1 moves attain C_n for j. We separately compare G at both endpoints plus net sign with the full intermediate transcript including G and traversed signs. No logarithm of a nonlinear class count is substituted into the linear price formula.

| Case | n | AND | G classes from h=0 | Edge classes from h=0 | Two endpoints | All prefixes of one word | Edge rank by depth |
|---|---:|---:|---|---|---:|---:|---|
| broadcast18 | 18 | 1 | 4,262144 | 1,66049,262144 | 16 | 262144 | 16,96,152 |
| broadcast8 | 8 | 1 | 4,256 | 1,79,239,247 | 16 | 256 | 7,21,27 |
| matching18 | 18 | 9 | 262144 | 1,10354,262144 | 262144 | 262144 | 17,152 |
| reused | 6 | 2 | 10,64 | 1,25,61,64 | 52 | 64 | 6,23 |
| disjoint | 6 | 2 | 10,63,64 | 1,25,55,63,64 | 28 | 63 | 6,22 |
| graph_2_3 | 16 | 4 | 18,65536 | 1,2065,24385,65393,65519 | 180 | 65536 | 16,210 |
| graph_3_1 | 12 | 5 | 14,1313,3935,4083 | 1,77,701,3550,3974,4005 | 112 | 1766 | 12,141 |
| hc3 | 6 | 4 | 25,51,64 | 1,10,43 | 52 | 59 | 6,20 |
| loop6 | 6 | 3 | 64 | 1,22,63,64 | 64 | 64 | 5,14 |
| clause8 | 8 | 7 | 10 | 1,10 | 10 | 10 | 8 |
| crown6 | 12 | 6 | 4096 | 1,754,4096 | 4096 | 4096 | 11,65 |
| crown8 | 16 | 8 | 65536 | 1,6680,65536 | 65536 | 65536 | 15,119 |
| triple18 | 18 | 2 | 5,134142,262047,262125 | 1,32862,131067,260970,261906,261954 | 25 | 121375 | 16,118 |

Both together gave the G counts at every tested depth, including the single-word prefixes. This is empirical. Class sequences run through stability. Edge rank starts at depth one, measures joint output span modulo affine functions, and runs to closure for quadratics and through depth two otherwise. [results.json](results.json) includes all intermediate counts, pulled labels and gradient ranks. HC₃ and loop6 differ at the start and under signed edges even though both reach full gradient separation. On clause8, the 9 points of extended weight 8 permute among themselves, with the remaining points forming one silent class.

### Exact joint signed cost and its failure as a decision bound

For any family of quadratic decisions' individual transition bits along fixed words, the joint number of ANDs equals their linear span dimension modulo affine functions. Indeed, all circuit outputs belong to the affine span enlarged by the paid gate functions. Conversely each edge is one linear times one affine form after a linear substitution. Select an independent subset of the actual edges and XOR-reconstruct the rest. The same holds for a single word with all intermediate edge readings. [encoders.json](encoders.json) records independent indices for our word. For broadcast18 there are 18. For arbitrary f the rank lower bound still holds for joint output. A fixed endpoint needs only c(f) by linear substitution and invertibility, and a net sign needs at most 2c(f) by cancellation of all intermediate values.

**Exact family separation.** Let n be even, split the ordinary coordinates into two nonempty parts A and B and set f=(⊕_A x_i)(⊕_B x_i). Append the spare z_p=⊕ x_i. Modulo affine functions, f equals Σ_{i∈A}z_p z_i. The named swaps generate all permutations of n+1 slots. Hence the orbit consists of fixed-size partial stars. Differences of orbit elements span exactly the edge readings over all words by telescoping along paths from identity. Holding the center fixed and exchanging two leaves gives the sum of any two incident edges. Connectivity of the line graph generates every even edge set. All differences are even.

In the space of quadratic functions modulo affine terms the complete graph on n+1 slots has exactly the full stars as generating relations. Each star vanishes there because the slots sum to zero. The stars span dimension n by connectedness, and edges on the n ordinary variables are independent, proving completeness. Every star has even size n. Thus the image of even edge sets has dimension **binom(n,2)−1**. This is the exact joint cost, with scalar cost one. A single sufficiently long predetermined trajectory can visit every required directed edge since the generators are reversible. The same joint lower bound then holds without resets.

There is also a blind spot in the opposite direction. All signed edges are unchanged on adding any function constant on extended-weight orbits. The indicator of weight at least n−1 in the ordinary cube is such a function. Its odd support n+1 gives degree n, hence cost at least n−1. [certificates.py](certificates.py) checks this perturbation on each fixture. Exact gradient **values** everywhere determine f up to a constant by integrating along cube edges. These barriers do not rule out a functional using that full information.

## 4. Higher-order realization has two different source results

**Calibration.** [Realization.lean](/Users/will/Developer/obelisk-v7/research/v7/minimum-recovery/lifting/Realization.lean) proves step_twice, same_calibration, coherent_calibration, trial and no_decoder. It does not state the binomial bound. From [Four.lean](/Users/will/Developer/obelisk-v7/research/codex-studies/minimum-recovery/four-probes/Four.lean) and [Twist.lean](/Users/will/Developer/obelisk-v7/research/v7/minimum-recovery/lifting/Twist.lean), let σ exchange 992 and 512 on ten-bit profiles. The other law is σ(σx⊕σy). Each law acts reversibly by keeping x and replacing y by the result. They agree on all 4,096 ordered original name pairs, hence on superpositions supported there by linearity, including a reference system. The first pair of rows 1 and 4 yields 448. Composing with row 5 gives 992 versus 512, with bit 5 equal to 1 versus 0. Mode-independent static information and calibrated pairs cannot decide that trial.

We rebuilt the table, checked every original pair and all 1,048,576 involution inputs for the alternative. For each fixture set the mode to f(x). The fixed trial then returns 1⊕f(x) with identical calibration for both answers. Producing the mode already costs c(f). If supplied as a wire, the trial is a free NOT. This experiment tests the calibration premise without inferring a free physical realization of the mode.

**Future-sufficient matching summaries.** The source is [Higher-order-realization.md, Theorem 2](/Users/will/Developer/obelisk-v7/research/codex-thread-outputs/01a266e7/realization/Higher-order-realization.md#L91). For t≥2, D=16t−16 occurrences in 4t−4 blocks, r=2t−2. The opposite anchors force a shortest-path center of weight r with no cross-block mixing. Pin t−2 ones and t−2 zeros. The remaining candidates are t-subsets of 2t. The exclusion indexed by S lies at distance 2t−2|T∖S| from T and therefore kills precisely S. The t pins of T test its survival. All subsets of the N=binom(2t,t) candidates can survive. This gives **2^N states or N bits** at fixed width, with potentially exponential prefixes in D. With q exclusions the corresponding count is binom(N,q).

We check actual pair involutions and alternating-component distances for t=2,3,4. Each suffix selects exactly one slot. With t=3 there are 20 slots. Use the first n as the bits x, the next as f(x), and exclude unused slots. [controls.json](controls.json) records masks and counts. On each full cube all 2^n prefixes are distinguishable by raw pins. Encoding the entire survival vector costs exactly c(f) by projection and reuse. Any fixed raw suffix costs zero. With all N slots independent even the whole list of individual pin answers costs zero ANDs while requiring N stored bits. A variable address is a separate multiplexing problem. These embeddings deliberately supply a slot layout, and do not derive one from a general SAT computation.

## 5. Orthogonality, entropy and constructive escape

[Asymptotic.lean](/Users/will/Developer/obelisk-v7/research/codex-studies/minimum-recovery/asymptotic/Asymptotic.lean) defines q perpendicular at infinity to a sequence of pairs when, for some threshold depending on q, all subsequent pairs agree on q. For an exhausting panel sequence, escape and closure identify the double complement with finite signed-formula closure. If S⊆T and S is so closed, classes gives S=T iff their sequence complements agree. Ordinary orthogonality collapses to the diagonal in the presence of fixed-string equality tests. Applying the sequence statement to P and NP is the [written countability and closure argument](/Users/will/Developer/obelisk-v7/research/codex-studies/minimum-recovery/asymptotic/README.md) using standard complexity definitions. It gives P=NP iff their sequence complements agree.

[Entropy.lean](/Users/will/Developer/obelisk-v7/research/codex-studies/minimum-recovery/entropy/Entropy.lean) gives the weighted sign inner product 1−2p for disagreement rate p. Binary entropy reaches one iff this is zero. Theorems recover_bits and tree_recovery reconstruct entropy from the disagreement 2p(1−p) and weighted branch splits. The opposite-pair conditional entropy argument is the separate [entropy-chain composition](../../obelisk-core/replay/entropy-chain/README.md). For a fair pair x,y with opposite f, a panel Q either gives identical answers and leaves one bit, or distinguishes them and leaves zero. This also computes the maximum over arbitrary input laws, since a collision gives one bit and a decoder gives zero.

For the **fixed** first m uniformly clocked programs, E_m is the maximum over all valid opposite SAT pairs. Zero means a finite truth table on those particular outputs suffices globally. Its fixed size makes the resulting program polynomial time. If every prefix has a collision then choosing one per prefix gives eventual agreement for each fixed program. This is the precise conditional equivalence in [duality](../../obelisk-local/docs/duality.md). Finite samples and clock cutoffs give no such infinity claim.

### Bounded panels

Fix a finite domain, a nonconstant target and a panel class. Use zero for a constant target. Let c(Q) count all ANDs in one shared encoder. Allow an arbitrary decoder of at most w output bits and define

    J_w(f) = min { c(Q) | f = g ∘ Q for some truth table g, width(Q) ≤ w }.
    E(s,w) = min_Q max_{f(x)≠f(y)} [Q(x)=Q(y)],  with c(Q)≤s and width(Q)≤w.

Then **E(s,w)=1 iff s<J_w(f)**. Indeed, a panel has no collision exactly when each occupied fibre has a unique target label. Assign those labels to get g, extending arbitrarily off the image. With one output the decoder is identity or negation on a nonconstant target, so J₁=c(f). The same threshold holds for any positive width with an affine decoder. With decoder gates counted in the budget, exact decision is also equivalent to paying c(f), by composing circuits and by using f itself. A colliding pair witnesses failure even of free decoding. For an individually billed decoder, failure may instead consist of a wrong decoding on already separated inputs.

With a mandatory prior record R, replace Q by (R,Q) in the collision test and minimize the incremental cost with exactly the allowed access to R. This gives joint probe-repair complexity. A restricted library minimizes over permitted selections. Charging selected probes individually changes the objective if they share gates. Unbounded output width with free decoding gives J_n=0 by the identity. Taking one pair against **all** s-gate panels also fails even at s=0, since a differing coordinate is free. The correct lower-bound order is **for each panel there exists a pair**. A set of cheap scalar probes is generally not closed under finite formulas at the same budget.

### What a kernel proves

For a set X of legal inputs define

    W_f(X) = { x⊕y | x,y in X and f(x)≠f(y) }.

An affine panel with linear kernel K recovers f exactly iff K misses W_f(X). On the full cube its complement is the period subspace P of f, so the minimum linear width d=n−dim P. In a general s-gate w-output circuit take the raw masks on input bits in the two operands of each gate and all w output forms. Ignore constants and earlier gate coefficients. Their common kernel K has codimension at most 2s+w. Equal raw readings force all computed wires equal by induction. Any v in K∩W_f gives a collision by taking an origin x with opposite answers at x and x⊕v. This condition is sufficient for escape, and need not be necessary for nonlinear panels. It guarantees escape on the cube if 2s+w<d. The stronger normalized single-output derivative test can ignore the affine bypass when looking for *nonconstant* changes.

On X_b the full difference set in Section 2 pertains to state recovery. For decisions we compute the opposite subset exactly by XOR convolution of the two indicator columns, or direct enumeration for sparse columns. Here are the results. The first difference count uses the critical budget b*. The last column gives gate costs for successive widths starting at one, stopping at the first zero. Larger widths stay zero.

| Decision | d | Opposite differences at b* | Opposite differences on cube | J₁ through J_d |
|---|---:|---:|---:|---|
| broadcast18 | 2 | 196608 | 196608 | 1,0 |
| broadcast8 | 2 | 192 | 192 | 1,0 |
| matching18 | 18 | 262143 | 262143 | 9,9,8,8,7,7,6,6,5,5,4,4,3,3,2,2,1,0 |
| reused | 4 | 60 | 60 | 2,1,1,0 |
| disjoint | 4 | 60 | 60 | 2,1,1,0 |
| graph_2_3 | 5 | 63488 | 63488 | 4,3,2,1,0 |
| graph_3_1 | 6 | 4032 | 4032 | 5,4,3,2,1,0 |
| hc3 | 6 | 63 | 63 | 4,4,3,2,1,0 |
| loop6 | 6 | 63 | 63 | 3,3,2,2,1,0 |
| clause8 | 8 | 0 | 255 | 7,6,5,4,3,2,1,0 |
| crown6 | 12 | 4094 | 4095 | 6,6,5,5,4,4,3,3,2,2,1,0 |
| crown8 | 16 | 65534 | 65535 | 8,8,7,7,6,6,5,5,4,4,3,3,2,2,1,0 |
| triple18 | 3 | 229376 | 229376 | 2,1,0 |

[results.json](results.json) saves an opposite pair from the raw kernel at **all 54 strict prefixes** of the saved circuits on the full cubes. The panels expose all paid wires through that prefix plus the raw output bypass. These are particular panels. For HC₃ at prefix three, 24 and 56 collide even in the critical ball. At clause8 the threshold ball of 163 inputs contains no 255, so all 255 nonzero differences occur but none is opposite. On each critical crown ball the only nonzero direction outside the opposite set is the all-ones word. For the crowns that direction pairs complementary half-weight inputs with equal answers. Every other difference is opposite by exhaustive calculation. Thus one can discard exactly one bit there with linear encoding.

**Petersen.** [self-study](../../obelisk-local/docs/self-study.md) distinguishes historical probes from a decision theorem. [The pinned pair](native/petersen.json) uses the masked Petersen parity formulas with 15 edge variables. Native SAT and independent enumeration give 64 and 0 solutions. The historical columns 1–11 are supplied, and the computed twelfth splits the pair. At fixed ordered literal slots the third sign of clause 8 alone separates them at zero ANDs. In the family parameterized by ten vertex demands, satisfiability is even total demand, also affine. Necessity follows by summing all equations. For sufficiency eliminate leaves of a spanning tree, setting off-tree variables to zero. The four sign extensions of the replaced clause preserve it by conjunction. Thus any demand-panel kernel containing an odd vector supplies an explicit opposite pair (zero and that vector), while the parity panel has no such pair. Neither representation is the general raw SAT language.

## 6. Proofs of the exact width curves

[panels.py](panels.py) checks the exclusions and [certificates.py](certificates.py) evaluates all 92 attaining encoder/decoder pairs on their full cubes. [encoders.json](encoders.json) uses the same masks as the frozen solver, with bit zero the constant, then input bits and prior ANDs. The decoder tags are defined in decode. A width bound allows fewer outputs. The scalar minima were rechecked using [solver.py](../solver.py), including the four independently RUP-checked HC₃ exclusions from [Turn 1](../REPORT.md).

**Degree bound.** An arbitrary w-bit decoder has degree at most w. Eliminate paid variables in reverse order. Each appears at most once in a multilinear term, and replacing it by two affine factors raises degree by at most one. Thus s≥deg(f)−w. For both graph cases, triple18 and clause8 the saved target is a product of d independent affine forms, verified on the full table. Combine d−w products in the encoder and finish by free decoding. For reused and disjoint the two operands of the last AND are already available after one gate. Their raw linear width is four. These facts give every entry in those rows.

**Quadratics.** For these decisions the polar rank and exact period codimension both equal d=2k. For 1≤w<d,

    J_w = k − floor((w−1)/2).

The raw-mask bound gives the result for odd w. Suppose even w attains equality 2s+w=d with s positive. The 2s gate input masks and w output bypass masks must all be independent. In these coordinates the record has the form z⊕G(y), with y the 2s gate coordinates and z the w free ones. Restrict y=0. The decoder h is quadratic on the entire z cube. Its polar form is nonsingular, since a radical direction would give a constant derivative of f in a z direction, contradicting full polar rank on these d coordinates. Now differentiate f=h(z⊕G(y)) along each z direction. These derivatives are affine. At z=0 they give all polar rows applied to G(y) plus constants. Invertibility makes G affine. Then f has polar rank at most w, a contradiction. This forces the extra gate. For attainment send the accumulator of s Dickson products plus the affine tail, and the two factors of each remaining product. At w=d send a linear quotient.

**HC₃.** Here f=abc⊕def. Two useful checks go beyond the raw dimension bound.

1. For any subspace U in the kernel of all gate operand masks, the panel on a coset x+U is Q(x)⊕L(u) for u∈U, with L independent of x. On the full cube L must be injective on U if f has no period. Up to translating u within U, the restriction tables u↦f(x+u) therefore have at most 2^(w−dim U) types, indexed by the cosets of L(U). This is a general necessary condition for a shared encoder. With two gates a plane U exists. All 651 planes have at least four types (357 have four, 294 have five). Width three allows only two. This excludes two gates at width three.
2. For width two a nonlinear decoder accepts exactly one corner after possibly complementing f. An affine decoder would already need four gates. Suppose there are three. Translate the accepted corner to zero, then change the output basis so one equation H=0 uses only the first two products. H cannot vanish identically since then a scalar output suffices. Write W for the affine span of the inputs, constant and first two paid functions. On H=0 the other equation J=0 must hold exactly on the selected target T, either f or its complement. Equivalently 1⊕T must equal A·B modulo W on that slice for A,B in W, allowing zero product.

   We enumerate all possibilities. An affine change fixing 111 in each triple preserves the target, and the two triples can be swapped. First product masks up to basis change form a plane. Its two projection dimensions, sorted, give (0,2), (1,1), (1,2), (2,2). These classify it since the kernels of the two projections intersect trivially and can be aligned by a common source basis, then the images by independent invertible maps. Constant shifts and changes of factor basis affect the product only by affine terms. The second product is enumerated over all planes in seven coefficient dimensions. A dependent product would give a shorter circuit. For each nonzero H in W vanishing on T, restrict to H=0 and deduplicate by the entire restricted W, H and T. The four first-plane representatives leave 105, 948, 177 and 125 checks. Linear membership excludes zero product. For the rest enumerate every plane on the eight nonconstant generators, reducing the product modulo restricted W. No match occurs. Dependence introduced by restriction only duplicates possibilities. [widths.json](widths.json) records these counts.

At width four, one gate leaves at least four operand-kernel dimensions. Pick a four-space U. Injectivity makes each coset map bijectively onto all 16 output words. Thus the total target weight must be divisible by the four cosets. HC₃ has weight 14, impossible. Width five needs at least one gate by linear width. For upper bounds, compute the two cubics for widths one and two, send abc,d·e,f at width three, send ab,c,de,f at width four, send ab,c,d,e,f at width five and expose all six bits at width six.

**Scope.** The restriction-type test can see a failure missed by counting input classes. It only applies where the operand kernel persists. Once the paid mask span fills the input, it gives no further exclusion. This is a precise limitation on this method. Arbitrary target-dependent nonlinear functionals and the existence of a separating sequence against all polynomial programs remain open.

## Reproduction and trust boundary

Run `sh replay.sh` in this folder with the existing Python 3.12 and frozen parent dependencies. [replay.log](replay.log) records the generation run. [receipts.sha256](receipts.sha256) covers the report, inputs manifest, scripts, logs, certificates and native requests and replies. The replay checks both earlier receipts and input hashes before and after computation. It checks this folder's receipts when present. To keep the archived log intact, run to the terminal.

[Native checks](native_checks.py) use only the pinned executable with argument `run` and JSON staged here. They repeat requests with the expected digest, check the archived critical and Petersen replies, re-solve all 256 activation formulas and compare native finite memory partitions with independent refinement. Native finite accepts at most 512 cases. For n≤8 it receives the entire cube. Above that it receives the invariant weight-at-most-two domain, with all named actions. Boolean checks add both ends of every full-cube prefix witness and check all paid wires, outputs and pulled linear readings. [native.log](native.log) gives actual sizes and receipts. Full-cube continuations, all width certificates, the projection arguments and the matching tests are Python or mathematical checks. The frozen binary is an independent check on the stated domains. No build, kernel replay or change to either earlier turn was required.
