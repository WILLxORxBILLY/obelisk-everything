<div id="Decisions"></div>

# Obelisk | What survives the third audit

20 December 2026 · Private proof and publication review · Supersedes the previous top seven

**Lead with B03a and S1.** All seven retain a defensible narrower core. The biggest change is mathematical. The earlier B03a distance exponent can be exceeded using standard ingredients in a different order. Do not lead with the old exponent. No announcement, upload or submission has been made.

|Order|Claim|Verdict and first action|
|---|---|---|
|1|B03a · permutation CNOTs|**Stronger theorem.** Submit the weight-five threshold and the weight-eight distance result together. Quantum / IEEE TIT.|
|2|S1 · rank resolvability|**Counterexample confirmed.** Start with the two-qubit channel. Include the sector law. Quantum / IEEE TIT.|
|3|01 · noisy parity|**Exact evaluation survives.** Add the sharp optimizer support and credit the earlier convex and spin mechanisms. IEEE TIT.|
|4|S10 · six fermionic modes|**Global minimum confirmed.** Lead with the short identity and stability bound. Quantum / JMP.|
|5|B03b · minimum length|**Minimum proved in range.** Include the large-prime test in the theorem. Quantum / IEEE TIT.|
|6|S2 · optimal Rényi references|**Main theorem repairable.** Correct the algebra, product argument, references and table before release. Quantum.|
|7|B03c · 15-qubit CSS code|**Uniqueness confirmed by enumeration.** Pair with the symmetry paper. The minimum length is prior art.|

This is a publication sequence incorporating the strength of the new arguments and remaining editorial work. The original [50-row comparison](../frontier-second-pass-20261220/index.html) is retained for the other results. No unexplained change in numerical scores is intended.

## B03a changes the first paper

[Problem 6.2](https://arxiv.org/html/2609.16542v1#S6) asks first whether the exponential length scale is attainable and then for the optimal tradeoff. The first question has a positive answer. There is no general optimum here.

1. At check weight and total qubit degree at most five, a path product already realizes $d=2^k$ for large $k$ with $\log_2 n=k^2/2+O(k)$. This matches the coefficient forced by Mao, Sun and Zhang's CSS lower bound.
2. At both budgets eight, for each fixed $0<\eta<1$ one can attain $d=\Omega_\eta(n^{1-\eta})$ with $k=\Theta_\eta(\sqrt{\log n})$. At fixed limiting coefficient $k/\sqrt{\log_2 n}\to c\in(0,\sqrt2)$ the argument gives every exponent below $1-c^2/2$. The coefficient shrinks as the target exponent approaches one. No linear-distance claim follows.
3. The new step is to fix all but one logical qubit of an almost-linear-distance CSS family before weight reduction. Introduce symmetry only in the outer classical factor. Otherwise a weight-reduction operation might destroy the permutation action. The [main proof](Freeze.md) works with arbitrary overlapping X supports. [A second review](FreezeReview.md) and [the torus construction](HLL.md) exploit the lifted product's special disjoint supports. Keep the graph refinements in an appendix or separate paper. The main exponent does not need them.

**What could have broken it.** Dependent X columns introduce extra homology. Dropping inner checks without controlling the syndromes can change the code. The eight-bound presentation first deletes trivial qubits, then retains a full symmetry-invariant set of syndrome sites. Direct elimination on 1,274 qubits removed 252 Z rows while preserving ranks 392 and 879 and the full 168-element logical action. In the separate overlapping-cube test, fixing an already fixed logical a second time added no constraint. The proof requires independence. [Full product test](flag.txt) · [Overlapping support test](cubecheck.txt) · [Mixed-sector test](torus.txt).

**Novelty discount.** The exact tensor-product distance calculation has a close antecedent in [Zeng and Pryadko, Theorem 17](https://arxiv.org/pdf/2007.12152#page=13). Logical gauging and weight reduction are published or preprinted tools. The contribution to defend is the joint parameter theorem under full coordinate permutations. Outside priority for that synthesis is unestablished. The current nine-bound draft is exposed to immediate improvement, including by the proofs in this review.

## What the other six retain

**S1.** The discarded qubit can purify every target on the transmitted qubit. Rank one suffices for every block even at zero error, while the transmitted qubit carries one qubit per use. This contradicts [Atif, Pradhan and Winter, Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=16) under Definition 27. Their printed finite-block upper bound also fails on the mixture of three Pauli dephasings. Do not infer that the asymptotic upper bound fails. The [new critical fixed-error formula](S1.md) is for identity main channels, with [120 exact checks](shell.txt). Release the short result without waiting for a general coherent-information formula.

**01.** Let $t=|\lambda|$. The exact auxiliary alphabet minimum is one at zero, $1+2^{n-1}$ on the open intermittent branch, and $2^{n-1}$ everywhere else. The scalar threshold is the same one as in a zero-field mean-field spin problem. The symmetry argument also has prior art. Sell the evaluation and optimizer classification for the noisy law. Do not turn a strict one-shot common-entropy inequality into a statement about the regularized exact rate. [Parity proof and corrections](Parity.md).

**S10.** On pure fixed-parity six-mode states the minimum is $23/128$. The much stronger editorial case is a direct sum-of-squares identity with a covariance remainder. [The independent expansion](quantum-test.txt) verifies all 78 Laurent terms. The normal form overlaps [Gigena et al., equations 64–65](https://arxiv.org/pdf/2612.02613#page=15). No mixed-state conclusion or nine-mode repair follows. The earlier nine-mode failure count remains 240 of 283, specific to the saved certificates.

**B03b.** The two formulas cover $2d\le W<3d$ and $W\ge3d$, subject to the arithmetic range in the proof. The large-prime condition is not monotone in $k$. At $d=3,W=10$ the large-prime part is 11,303 at both 11 and 12, while the candidate minimum rises from 6,141 to 12,285. Do not use the first passing value as a permanent cutoff. The theorem concerns generator weight and does not give bounded degree for all its constructions.

**S2.** Every unrestricted optimum in the stated two-copy example is NPT for $0<\alpha<1/2$. The proof repair removes an incorrect factor of two. The corrected conclusion still holds. In the cubed-affinity example the PPT optimum is at least $25/144$ and strictly below $3/16$. Its exact value remains open. Editors should apply the other corrections in [the quantum review](Quantum.md).

**B03c.** The independent reduction at length 15 gave 6,336 ordered cases, 224 survivors, then two orbits of sizes 56 and 168. Their logical images have orders 168 and 7 respectively. Only one realizes every ordered logical CNOT. Restrict uniqueness to binary CSS row spaces up to the stated equivalences. Credit [Koh et al., Table 2](https://arxiv.org/html/2601.20927v1#S3.T2) for the length. [Exact census](B03c_run/stdout.txt) · [Coding proof review](B03bc.md).

## Release discipline

The independent reviewers rederived the results from source texts and primary references. Added theorems in this edition are written deductions made during the audit. They are not claims that these results were present in earlier drafts or that a first-publication date has been established. Formal checks apply only to named declarations. The archive and Lean outcomes, including the separate failures, are documented in [verification](Integrity.md).


<div id="Freeze"></div>

# B03a | A stronger distance exponent

**New derivation during review.** For each fixed $0<\eta<1$ there are positive CSS families on $n$ qubits with $k=\Theta_\eta(\sqrt{\log n})$, every logical linear reversible map realized by a physical permutation, check weight and total qubit degree at most eight, and $d=\Omega_\eta(n^{1-\eta})$. This gives neither linear distance nor a single family with exponent tending to one at a fixed positive coefficient of $\sqrt{\log n}$.

Use [Panteleev–Kalachev, Theorem 1](https://arxiv.org/pdf/2012.04068#page=2) and [Hsieh–Li–Lin v2, Theorem 5.1](https://arxiv.org/html/2510.09601v2#S5). For the first input only its parameters and CSS realization matter. Credit [Williamson and Yoder, Lemmas 1–2](https://arxiv.org/abs/2410.02213) and [parallel surgery](https://arxiv.org/abs/2503.05003) for gauging. A static code suffices.

## Fixing logicals with polylogarithmic overhead

Start with constant check weight and total qubit degree, length $m$, $K=\Theta(\log m)$ encoded qubits and distance $D=\Omega(m/\log m)$. Write $U,V$ for X and Z row spaces. Choose supports $s_i$ of $K-1$ independent classes in $V^\perp/U$. They may overlap. Assign each support a hypercube of dimension $r_i=\lceil\log_2|s_i|\rceil$, placing its sites at distinct vertices, with padding. Each edge is a new qubit. Let $T_i$ send vertex sets to their data subsets ignoring padding, and $\delta_i$ be the binary cut map.

* Retain old X checks. For each vertex $v$ add the X star $(T_i v,\delta_i v)$.
* Add Z checks on all squares. For each old Z generator $z$, in every cube pair its even number of incident support vertices and extend $z$ by the mod-two sum $p_i(z)$ of paths joining pairs. Then $\delta_i^T p_i(z)=T_i^T z$.

Stars pair trivially with cycles and their two contributions against extended Z generators cancel. Old checks still commute. Squares span the cycle space since coordinate steps in a closed walk can be commuted by adding squares and identical steps then cancel in pairs.

**Dimension.** On $v_i$ vertices and $e_i$ edges, stars contribute $v_i-1$ independent cuts plus the independent old logical $s_i$ from their sum. Relations must be constant separately in each cube. The Z rank gain is precisely $e_i-v_i+1$ per cube. Every relation among old generators maps into cycles, and projection back to data recovers their full rank. The net gain in stabilizer rank is $\sum_i(e_i+1)$ on $\sum_i e_i$ new qubits, leaving one encoded qubit.

**Distance.** In an X normalizer every edge part is orthogonal to the cycle space, hence is a cut. Use its smaller vertex side. The bound $|\delta A|\ge\min(|A|,2^r-|A|)$ follows by induction, splitting into halves of size $h$ with occupancies $a\le b$. The inter-half contribution is at least $b-a$, and adding $\min(a,h-a)+\min(b,h-b)$ suffices. Stars therefore clear all edge parts without increasing weight. What remains is an old X normalizer, nontrivial in the old code if it was nontrivial in the new. For a Z normalizer, projection to data commutes with old X. If that projection lies in $V$, subtract the corresponding extended Z rows. The remaining edge parts have zero boundaries by the stars, hence are sums of squares. Both distances are at least $D$.

**Sparsity.** There are $O(m\log^2 m)$ qubits. Within each cube the pairs over all old Z generators form a multigraph of bounded maximum degree by old incidence. Greedy coloring gives a constant number of matchings. Orient each matching and extend the injection to a permutation of the vertices.

Every permutation on an $r$-cube routes in $2r-1$ coordinate stages of disjoint swaps or stays. For $r=1$ this is immediate. Group input and output vertices into pairs differing in the first bit. Join input pairs to output pairs by the requested packets. This bipartite graph is two-regular, so alternate two colors on each even cycle, including double edges. An initial first-bit swap stage puts each color into its own half and a final stage delivers them to the correct outputs. Between these stages route the two permutations recursively in parallel with the same coordinate schedule. Taking just the designated paths gives length and edge congestion $O(r)$ per matching. Reduce repeated edges modulo two. Each Z row has weight $O(\log^2 m)$ across all cubes. Data degree is $O(\log m)$ and each edge meets two stars, $r-1$ squares and $O(r)$ routed extensions.

## Return to constant weight, then introduce permutations

Apply the Hsieh–Li–Lin CSS construction with weight and incidence upper bound $w=O(\log^2 m)$. It gives length $s=O(m\log^6 m\log\log m)$, distance at least $\Omega(D)$ even discarding its amplification, check weight five or less and degree six or less. Thus $\log s\sim\log m$. No inner symmetry needs to survive. Alternatively, use [the disjoint-block construction](HLL.md) for constant overhead before the same weight normalization.

Choose $k=\lfloor\sqrt{2\alpha\log_2 m}\rfloor$ for fixed $0<\alpha<\eta/(1-\eta)$. The classical factor in [the product proof](B03a.md) has $Q=2^{k^2/2+O(k)}=m^{\alpha+o(1)}$ and $M=O(Q)$. Removing any inner qubits unused by Z preserves distance and leaves length $\Omega(D)$. The product length is between $\Omega(QD)$ and $O(Qs)$, hence $\log_2 n=(1+\alpha+o(1))\log_2 m$. Both product distances $(D_{\rm flag}d_X,d_Z)$ are $\Omega(m/\log m)$. Since $(1+\alpha)(1-\eta)<1$, this proves the stated exponent with $k/\sqrt{\log_2 n}\to\sqrt{2\alpha/(1+\alpha)}$. Equivalently, at any fixed limiting coefficient $0<c<\sqrt2$ we get every fixed distance exponent below $1-c^2/2$.

**Controls.** [Checker](cubecheck.py) and [output](cubecheck.txt) use three Steane blocks, add cubes on overlapping logicals, then repeat one constraint. Columns give imposed count, length, X and Z ranks, encoded count and sector distances searched through weight three. Counts $3,2,1,1$ show why independence matters. Routing is proved above, independent of these tests.

## What this resolves in Problem 6.2

A shorter proof already gives a sharp leading coefficient at the growth threshold. Use the $L$-qubit span of the all-plus and all-minus strings, with $L-1$ independent X pair checks on a path and no Z checks. Its X and Z distances are $1,L$. In the original product, every check weight and degree is at most five. Its exact length and distance are $QL+M(L-1)$ and $\min(D_{\rm flag},L)$. Take $L=2^k$. Then $d=2^k$ for large $k$ and
$$\log_2 n=\tfrac12 k^2+O(k).$$
By [Mao–Sun–Zhang Lemmas 5.6 and 5.7](https://arxiv.org/html/2609.16542v1#S5), every CSS family with the same fixed weight budget and $d>5$ has $\log_2 n\ge k^2/2-O(k)$. Thus the leading coefficient $1/2$ is sharp already at weight five with growing distance. This follows from the local path construction. Do not present this specialization as an independent fourth paper.

For a target distance $D_0\ge2$, the [cyclic-block construction](HLL.md) takes an even side length $s$ with $s^2$ a sufficiently large constant multiple of $D_0$ up to rounding. The subroutine before weight reduction has length $O(D_0\log(2D_0))$ and distance at least a constant times $s^2$. The fixed-weight reduction incurs constant factors. Choose that multiple to give both distances at least $D_0$. This supplies the joint upper bound
$$n_{8}(k,D_0)\le C Q(k)D_0\log(2D_0),\qquad k\ge3,$$
where the left side is minimum length with both budgets eight. There is no matching product lower bound here. The stronger uniform estimate uses the disjoint-fiber analysis. The first proof of the exponent avoids it.

**Machine checks.** The [full product test](flag.py) verifies both row counts, both ranks, commutation and all $168$ actions on the seven nonzero classes at $k=3$ [with and without the degree reduction](flag.txt). The [torus check](torus.py) verifies the face ranks and incidence bounds at nine sizes and both check types simultaneously at three sizes [in this run](torus.txt). These are example and implementation checks, separate from the existence proof.


<div id="B03a"></div>

# B03a · Independent audit of the phantom CSS tradeoff

**Verdict, 20 December 2026.** The existence theorem in [TRADEOFF.md](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/frontier/tradeoff/TRADEOFF.md) passes as a written proof using an external theorem. Both sparsity bounds can be sharpened from nine to **eight**. This answers the attainability part of [Mao–Sun–Zhang, Problem 6.2](https://arxiv.org/html/2609.16542v1#S6). For every fixed $0<\epsilon<1/6$ the family has $\log_2 n=\Theta_\epsilon(k^2)$ and $d=\Omega_\epsilon(n^{2/3-\epsilon})$, in particular $d>8$ eventually. The optimal four-parameter tradeoff remains open here. Neither a matching upper bound nor the same exponent at weight five follows.

## Proof audit

1. **Classical factor.** A full flag has $k-1$ indexed sites and $k-2$ consecutive equalities. For each missing dimension there are $F_k/3$ panels, since a binary two-dimensional quotient has three lines. The higher types each add $F_k/3$ hubs and $F_k$ equalities. Type one adds $F_k/3$ parity rows. Thus $(Q,M)=F_k(4k-5,6k-11)/3$, with maximum row and column weights three. Equality components correspond exactly to first lines. Indeed, in the quotient by a fixed line, any two distinct terminal hyperplanes share a codimension-two space. Inductively align the flags inside each hyperplane to a common flag below it, then change the hyperplane. Type-one constraints now say $f(p)+f(q)=f(p+q)$ for all distinct nonzero vectors. Taking $f(0)=0$ covers the remaining cases. The kernel is the full dual space, and transitivity makes each label occur equally often, giving $D=Q2^{k-1}/(2^k-1)$.

2. **Product and logical action.** The two $AB$ terms in the composite differential cancel. Modulo X checks each cycle has the form $(c\otimes u,0)$ with $Bc=0$. Subtract lifts of its inner boundaries, then use injectivity of $A$ to kill any residual auxiliary blocks. Nonzero classes need $D$ blocks of weight at least $a$, and the minimum tensor realizes $Da$. The dual evaluation against $c$ sends $(z,v)$ to $\sum c_q z_q$ in $\ker A^T$. For a nonzero class some evaluation pairs to one with $u$, forcing weight at least $b$. A minimum Z word on one occupied block attains $b$. This distance rule is also a specialization of [Zeng–Pryadko, Theorem 17, Eq. (64)](https://arxiv.org/pdf/2007.12152#page=13) and its dual. If $A$ is dependent, the extra homology is $\operatorname{coker}B\otimes\ker A$.

   Acting on all flags and indexed panels intertwines $B$ and induces $f\mapsto f\circ g^{-1}$. This runs over all logical linear maps, and the dual action follows by pairing. Positive CSS states are uniform sums over the corresponding cosets, so permutations implement the transformations with no phase correction. This meets [Mao–Sun–Zhang, Definitions 2.1–2.2, Lemma 2.3 and §2 phase convention](https://arxiv.org/html/2609.16542v1#S2). The ordinary HGP classification in [Theorem 2 of arXiv:2607.12948](https://arxiv.org/html/2607.12948) addresses two classical factors. The second factor here is a three-term CSS complex.

3. **One encoded qubit.** For odd $m$ and $h=(m-1)/2$, the diagonal action $(g,g^{-T})$ on orthogonal pairs of $h$-spaces gives uniform marginals, including pairs with overlap. The union bound is at most $2^{1+mH_2(1/16)-h}=o(1)$, since $H_2(1/16)\simeq0.3373$. The CSS rank sum is $2h$ even when the spaces intersect. Independent lists give weight and total degree at most $m$. [Hsieh–Li–Lin v2, Theorems 1.1 and 5.1, §§2.2, 4.1, 5.1](https://arxiv.org/html/2510.09601v2#S5) apply with $w=m$. Their CSS construction yields $s=O(m^3\log m)$, both distances $\Omega(m^2)$, check weight at most five and **total** qubit degree at most six. Theorem 1.2 alone would be insufficient for this input. This audit uses the general theorem as stated and does not independently certify all its gadgets.

4. **Exponents.** For $m\sim Q^t$, $Q\le n=Qs+Mr\le O_t(Q^{1+3t}\log Q)$ and $d\ge c_t Q^{2t}$. Since $\log_2 F_k=k(k+1)/2+O(1)$, the bounds imply the stated growth of $k$. With $\beta=2/3-\epsilon$, the necessary strict gap is $2t-\beta(1+3t)=3t\epsilon-\beta>0$. Any $t>\max(1,2/(9\epsilon)-1/3)$ suffices. Constants can depend on $\epsilon$. Equality at the endpoint is unjustified.

## Strengthening the two bounds to eight

The original bounds are valid. The X and Z weights are at most $5+3$ and $\max(5,3+6)$, and main and auxiliary degrees at most $6+3$ and $5+3$.

First delete any inner qubit untouched by Z checks. Its singleton X is a normalizer, hence a stabilizer since $a>1$. These qubits factor as independent $|+\rangle$ states. Project the checks to the remaining qubits and select independent X columns. This preserves the encoded qubit and both distances, never increases incidence, and leaves each row of $A$ of weight at most five because every remaining qubit has a Z incidence. Mixed Z weights are now at most $3+5$.

Keep every mixed equation $\sum_q B_{jq}x_q+Ay_j=0$, and impose $Ex_q=0$ only at index-one flag sites. Applying $E$ to the mixed equations shows that each syndrome coordinate, across the classical sites, is a word of $K$. Every first-line label occurs among the retained sites, so every such word is zero. This proves equality of Z row spaces by taking annihilators. The retained list is invariant under the flag action. Each index-one site has B-degree two, so its main-qubit degree is at most $6+2$. Other main qubits have degree at most $5+3$. The auxiliary bound remains $5+3$. Independent sublists can only decrease the bounds.

**Finite checks.** Ran the supplied `python3 -B exact_checks.py` and obtained $(n,k,d_X,d_Z,|G_{\rm logical}|)=(27,2,6,3,6)$ and $(29,3)$ in the dependent-column control. Also checked the change to eight by binary elimination with $k=3$, $Q=M=49$. The 18-site test factor duplicates one Steane site with a Z equality, copies its X column incidence, and adjoins five Bell pairs. Use the first Bell X check and its sums with each of the other four as the Bell X basis. This realizes row weight five in $A$. At $n=1274$ the Z list shrank from 1,323 to 1,071, the X and Z ranks stayed 392 and 879, commutation held, and the maximum check weight and degree changed from $(8,9)$ to $(8,8)$. This tests the presentation change only.

## Converse and scope

For integer $W\ge1$ and $d>W$, [Mao–Sun–Zhang, Lemmas 5.3–5.6](https://arxiv.org/html/2609.16542v1#S5) give the active graph and the stabilizer prime restriction. For the restricted image $H$, each coordinate orbit has size $|H|/|H_v|$, divisible by the entire large-prime part $L$ of the logical group order. Summing gives $L\mid n_*$. Cleaning X off $d_Z-1$ sites and Z off a disjoint $d_X-1$ sites leaves pairing rank $k$ on their complement. If the two sizes exceed the available total, partition into two smaller allowable sets and obtain zero pairing, impossible. Thus one even has
$$n_*\ge L\left\lceil (k+d_X+d_Z-2)/L\right\rceil.$$
For the product bound, uniformly moving a minimum Z support gives odd pairing probability $2^{k-1}/(2^k-1)$ against a fixed minimum X representative. The expected intersection is at most $d_Xd_Z/L$ by summing over orbits. These inequalities do not certify a growing minimum from the product alone.

The [Mao–Sun–Zhang version history](https://arxiv.org/abs/2609.16542) lists v1, and [Hsieh–Li–Lin](https://arxiv.org/abs/2510.09601) lists v2 of 5 October 2026. Web and arXiv full-text searches for the paper identifier, phantom qLDPC codes, flags, and growing distance found no direct superseding construction. That search supports no claim of priority.


<div id="FreezeReview"></div>

# Referee note on fixing logical qubits in B03a

**Verdict.** The proposed hypercube argument passes. In fact, the specific lifted products admit a simpler choice of logical operators. With a different auxiliary graph they give a binary CSS inner family encoding one qubit with distance $\Omega(s/\log s)$ at length $s$, check weight five and total degree six as upper bounds. The proof below uses the cited theorems as external inputs. It gives no priority or optimality claim.

## What could go wrong in simultaneous fixing?

Use a separate connected auxiliary graph for each X logical, with one vertex per support site and optional dummy vertices. Put qubits on edges and add X stars including the corresponding data site when present. Retain old X checks. Extend each old Z check by edge chains whose boundaries are its intersections with the supports, and include Z checks spanning each graph's cycle space. These boundary conditions give commutation.

* An X normalizer restricts on each graph to a cut, by orthogonality to all cycles. Multiply by stars on its smaller side. If $|\delta U|\ge |U|$ for each smaller side, cleaning cannot increase weight, even with overlapping supports. Pure data representatives are exactly the old X normalizers. Pure data X stabilizers are the old ones plus the chosen logicals, since only constant vertex selections have zero cut. Thus fixing removes the **rank modulo stabilizers** of the chosen list, and every surviving X logical costs at least the old distance.
* A Z normalizer projects onto an old Z normalizer. If the latter is trivial, subtract the corresponding extended old checks. The remaining edges have zero boundary by the stars, hence are Z stabilizers. Thus Z distance also survives. These statements dualize under X/Z exchange.

Cube squares span cycles by commuting successive coordinate flips and cancelling doubles. The cut inequality follows by splitting the cube into two halves of size $H$ with selected counts $a\le b$, $a+b\le H$. Induction gives at least $a+\min(b,H-b)+b-a\ge a+b$ crossing edges. Include stars even at dummy vertices.

Pair intersections separately within each check. The resulting multigraph per support has bounded degree by the old degree bound, so greedily color into constantly many matchings. Extend each oriented matching to a permutation. Route recursively through the two half-cubes by alternating colors on the cycles of the 2-regular bipartite multigraph between input and output pairs differing in the splitting bit. Each color routes a permutation in one half after input switches and before output switches. Each bit is switched at most twice, so each edge carries at most four traversals per permutation, including opposite directions. Take paths modulo two. This proves the claimed $O(n\log^2 n)$ length and $O(\log^2 n)$ weight and degree when fixing $O(\log n)$ logicals.

## Sharpening for Panteleev–Kalachev

Use [Panteleev–Kalachev, (17), (18), Propositions 1–2 and proof of Theorem 1](https://arxiv.org/pdf/2012.04068#page=14). For any large lift size $\ell$, take $b=1+x$ and their matrix $A$ over $R=\mathbb F_2[x]/(x^\ell-1)$ with dimensions $m\times u$, $u=\Theta(\log\ell)$, $m\le u/2$. The binary expansion of
$$H_X=[A,bI_m],\qquad H_Z=[\bar b I_u,A^*]$$
has bounded incidence, length $n=\Theta(\ell\log\ell)$ and distance $\Omega(\ell)$. Write $B=A(1)$ and $J=1+\cdots+x^{\ell-1}$. Here $J$ denotes the sum of all $\ell$ monomials.

Take X words $(Jv,0)$ and Z words $(0,Jw)$ for binary $v,w$. These normalize because $bJ=\bar bJ=0$. The X word is a stabilizer precisely when $v\in\operatorname{im}B^T$. Indeed $H_X^*y=(Jv,0)$ requires $\bar b y=0$, hence $y=Jz$ with $z$ binary, and $A^*Jz=JB^Tz$. Dually Z triviality means $w\in\operatorname{im}B$. This uses no division by $\ell$ and works for even lifts. Choose coordinate bases of both quotients from standard vectors. Their combined size is $k$ by (18), giving $k$ independent commuting logical operators on disjoint cyclic fibers.

Fix all but one, first X then Z. The unfixed Z words after the first pass are pure data normalizers by disjointness, and remain independent by projection. Each old opposite check meets the target block only through a single adjacent pair on one fiber, from $b$ or $\bar b$. Newly introduced checks miss the other fibers altogether. For $\ell$ a power of two a cyclic reflected Gray ordering therefore suffices on each cube, with just one extension edge per affected check. This already gives $O(n\log n)$ length and $O(\log n)$ weight and degree.

## Constant overhead for these cyclic fibers

Choose $\ell=|G_r|$, where $G_r$ is the image of $\mathrm{SL}_3(\mathbb Z)$ modulo $3^r$. These sizes grow unboundedly by elementary transvections and have successive ratios at most $3^9$ by counting lifts of matrix entries.

1. Fix a finite presentation of $\mathrm{SL}_3(\mathbb Z)$ on the six elementary generators $E_{ij}(1)$. Finite presentability also follows from the finite presentation of its finite-index level-two subgroup in [Imoto–Kobayashi, Theorem 1.4](https://arxiv.org/pdf/2212.13181#page=2). Use the cover of its presentation complex for the level-$3^r$ subgroup. Its graph is the Cayley graph of $G_r$. Lifted relator boundaries have bounded lengths and bounded edge incidence by the fixed presentation. They span the binary cycle space because the cover's first binary homology vanishes. Indeed its fundamental group has abelianization $(\mathbb Z/3^r)^8$ by [Imoto–Kobayashi, Theorem 1.1](https://arxiv.org/pdf/2212.13181#page=1), which tensors to zero over $\mathbb F_2$.
2. By [Kassabov, Theorem A](https://arxiv.org/pdf/math/0311487#page=2) the graph has uniform positive edge expansion. For a smaller side $U$, apply the Kazhdan bound $\kappa>0$ to its centered indicator in the mean-zero regular representation of the quotient. Some generator moves it by squared norm at least $\kappa^2|U|/2$, and at most $2|\delta U|$. Replace every edge by a fixed $\lceil4/\kappa^2\rceil$ parallel copies in total, retaining the old relators on first copies and adding digons pairing each extra copy to its first. This achieves expansion at least one and still spans all cycles with bounded incidence.
3. Traverse a rooted spanning tree in depth-first order, recording even-depth vertices on entry and odd-depth vertices on exit. This records every vertex once. Between successive records, including the cyclic return, at most three tree steps occur. In a descent or ascent alternate levels record, and an unrecorded ascent to an even parent can be followed by an unrecorded descent to an odd child, whose next step records. The entire tour uses each tree edge twice. Label the fiber in that cyclic order and extend the adjacent pairs along the corresponding tour segments. Both path length and congestion are bounded.

Each fixed fiber now costs $O(\ell)$ qubits with absolute bounded weights and degrees. Disjointness gives total length $O(n)$. Apply [Hsieh–Li–Lin, §4.1 and Theorem 5.1](https://arxiv.org/html/2510.09601v2#S5) with a fixed weight bound. This yields $s=O(\ell\log\ell)$, distance $\Omega(\ell)$, one logical qubit and the stated 5/6 bounds. Constants in this existence proof may be very large.

For the [flag product](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/frontier/tradeoff/TRADEOFF.md), choose $\ell\asymp Q^t$ by the ratio bound. Then the final length $N=O_t(Q^{1+t}\log Q)$, distance $\Omega_t(Q^t)$ and $k=\Theta_t(\sqrt{\log N})$. Any fixed $t>(1-\epsilon)/\epsilon$ for $0<\epsilon<1$ gives $d=\Omega_\epsilon(N^{1-\epsilon})$. The [eight-incidence presentation](B03a.md) applies unchanged. This does not give a linear-distance phantom family.

**Precedent.** Graph gauging and cut cleaning appear in [Williamson–Yoder, Lemmas 1–2 and discussion of parallel measurements](https://arxiv.org/pdf/2410.02213#page=9). [Cowtan–He–Williamson–Yoder v3, Lemma 3.3](https://arxiv.org/pdf/2503.05003v3#page=18) treat overlapping same-type representatives by branching and gauging with $O(t\omega(\log t+\log^3\omega))$ overhead. The static code proof here checks the quotient and both distances directly. The constant-overhead argument depends on the cyclic pairs and does not extend as written to arbitrary target supports.


<div id="HLL"></div>

# One logical qubit at almost linear distance

**Claim.** There are binary CSS LDPC codes with exactly one logical qubit and $d=\Theta(N/\log N)$. The following derivation uses the [Panteleev–Kalachev (PK) lifted product, Proposition 2 and proof of Theorem 1](https://arxiv.org/pdf/2012.04068#page=14) and [Margulis–Gabber–Galil expansion](https://isa-afp.org/browser_info/current/AFP/Expander_Graphs/Expander_Graphs_MGG.html). It specializes [Williamson–Yoder gauging](https://arxiv.org/pdf/2410.02213) to disjoint cyclic supports. The dimension reduction, graph construction and joint distance argument are given below. The claim needs no general quantum weight reduction theorem. It leaves the strictly linear distance question open.

## Disjoint logical operators

Take $\ell=s^2$ for even $s\ge4$ tending to infinity. PK's proof works for every lift size $\ell>1$. Use their bounded-weight $r\times c$ circulant-block matrix $A$, where $r\le c/2$ and $c=\Theta(\log\ell)$. In binary block notation, $D=I+P$ for a cyclic shift $P$ of length $\ell$, and
$$
H_X=[A\mid I_r\otimes D],\qquad H_Z=[I_c\otimes D^T\mid A^T].
$$
Here transpose includes the transpose inside each block. These are the checks of $\mathrm{LP}(A,1+x)$, up to shift convention. PK supplies $d_X,d_Z\ge a\ell$ with $a>0$ uniform. Put $B=A(1)$ (block parities), $b=\operatorname{rank} B$, $n=(c+r)\ell$, and write $Ju$ for replacing each bit of $u$ by the corresponding constant block.

The only row dependencies of $H_X$ have coefficient vector $Jv$ with $B^Tv=0$, since $\ker D^T$ consists of constants. Dually the dependencies of $H_Z$ are $Ju$ with $Bu=0$. Thus $k=c+r-2b$. The $X$ vectors $(Ju,0)$ commute with $H_Z$ and are $X$ stabilizers exactly when $u\in\operatorname{im}B^T$, by the same second-block test. The $Z$ vectors $(0,Jv)$ analogously give the quotient by $\operatorname{im}B$. Choose coordinate vectors giving bases of the two quotients. This gives $k$ independent commuting Pauli classes with pairwise disjoint supports, each one full block. No odd-lift hypothesis or splitting of the circulant ring enters. Keep one $X$ class and fix the other $k-1$. On a selected block the opposite checks restrict to the successive pairs of its cycle, one distinct check per pair. Each old row meets at most one selected opposite-type block.

## A graph for each selected block

Use the toroidal grid $V=(\mathbb Z/s)^2$ with positive unit steps $e_1,e_2$. Identify the consecutive block indices with a Hamiltonian cycle by traversing successive rows in alternating directions, then wrapping vertically. Add an undirected edge labelled $(T,p)$ from $p$ to $Tp$ for each unit shear
$$
U(x,y)=(x+y,y),\qquad W(x,y)=(x,y+x).
$$
Omit loops and retain parallel edges as distinct. Degree is at most eight and $|E|=4\ell-2s$.

**Expansion.** The degree-eight Margulis–Gabber–Galil multigraph uses the four forward permutations $U^2,W^2,U^2+e_1,W^2+e_2$ and inverses. Its normalized second eigenvalue is at most $5\sqrt2/8$ by the [AFP theorem and exact graph definition](https://isa-afp.org/browser_info/current/AFP/Expander_Graphs/Expander_Graphs_MGG.html). Each positive edge routes by two unit shears and possibly one translation. Each labelled shear edge occurs at most four times over all positive routes, as every prefix map is a permutation. Each grid edge occurs at most once. Applying the spectral bound to a centered indicator gives at least $(8-5\sqrt2)|S|/2$ crossing positive edges for $|S|\le\ell/2$, counting each edge once. Thus our graph has $|\delta S|\ge h|S|$ with $h=(8-5\sqrt2)/8>0$.

**Sparse cycle generators.** Include the grid squares. For each positive grid edge $p\to q$ and each shear $T$, include the binary sum of that edge, both shear edges at $p,q$ (zero if omitted), and the grid path $Tp\to Tq$ using the one or two positive steps of $T(q-p)$ in coordinate order. Each sum is a cycle of weight at most five. A shear edge occurs at most four times. A grid edge occurs in two squares, twice as source, and at most three times as image since both shears permute vertices and their two direction images together use each coordinate three times.

These cycles span. Sum the shear relations along a grid path from the origin to $p$. Since $T0=0$, this expresses the shear edge at $p$ modulo the relations by a grid chain with the same endpoints. Thus any cycle reduces to the grid. Modulo squares, grid cycles are generated by horizontal and vertical windings (commute consecutive orthogonal steps, cancel backtracks, translate parallel loops). Summing the $U$ relations around a vertical winding identifies it with a winding of type $(1,1)$, killing the horizontal generator. The $W$ relations around a horizontal winding kill the vertical one. This proves spanning over $\mathbb F_2$.

## Simultaneous fixing, rank and both distances

Add one qubit per graph edge. For each selected $X$ block add an $X$ star at every vertex on the associated data qubit and all incident edges. Add $Z$ checks on the listed cycle generators. Extend each old $Z$ row meeting this block by its unique Hamiltonian edge between the two touched vertices. Exchange $X,Z$ for selected $Z$ blocks. A star meets any opposite extended row evenly, and cycles meet stars evenly. Opposite old rows extend onto separate graphs, so they still commute. New graphs are disjoint. With old maximum check weight $w$ and total qubit degree $q$, the new bounds are $\max(w+1,9)$ and $\max(q+1,10)$, respectively. Each grid edge sees at most seven cycles, two stars and one old row. The length satisfies $n\le N\le5n$.

Let $t_X,t_Z$ count selected blocks. For a direct rank count, first quotient by the pure $X$ cycles on the $Z$ graphs, contributing $\sum_Z(|E|-|V|+1)$. Project the quotient to $X$ graph edges. The image is the cut space of rank $\sum_X(|V|-1)$. Its kernel maps injectively to data, since any remaining pure edge vector commutes with every opposite star and hence is a cycle on each $Z$ graph, already quotiented out. Its data image is the old $X$ row space plus the $t_X$ chosen $X$ classes, since the only star combinations with zero cut are whole graphs. Thus $X$ rank grows by $\sum_X |V|+\sum_Z(|E|-|V|+1)$. The dual formula gives total growth $\sum |E|+k-1$, hence new dimension exactly one.

For any nontrivial $X$ logical, its edge vector on each $X$ graph is orthogonal to every cycle, hence a cut. Remove those cuts using stars on the smaller shores. The data weight after this costs at most the original data weight plus $1/h$ times the original $X$-graph edge weight. The cleaned data commutes with all old $Z$ rows, since their extensions lie only on cleared graphs. If those data were an old $X$ stabilizer or a sum thereof with fixed $X$ classes, subtract the corresponding extended rows and whole stars. Only $Z$-graph edges remain, necessarily cycles by commutation with $Z$ stars, thus stabilizers. This contradicts nontriviality. Therefore $d'_X\ge h d_X$. Exchanging types gives $d'_Z\ge h d_Z$ without accumulating a loss per graph. The retained $X$ block still commutes with all checks and remains nontrivial by the kernel calculation. Thus $a h\ell\le d'\le\ell$, proving the claim.

**Cross-check.** Direct binary elimination on the stated graph generators for $s=4,6,8,10,12,16,20,24,32$ gave ranks $41,97,177,281,409,737,1161,1681,3009$, each $|E|-|V|+1$, maximum row weight five and maximum edge incidence seven. As a separate mixed-sector test, use $A_{ij}=P^{M_{ij}}$ for $M=((0,1,2),(1,3,4))$, $P$ with row $a$ supported at $a+1$, fixing the first $X$ and first $Z$ blocks and retaining the second $X$ block. For $s=4,6,8$, direct binary checks gave zero commutators, dimension dropping from three to one, retained representative independent, maximum check weight nine and total degree ten. The triples $(N,\operatorname{rank} H'_X,\operatorname{rank} H'_Z)$ were $(192,88,103),(444,204,239),(800,368,431)$. These toy inputs test the algebra only. The asymptotic distance proof uses PK's specific matrices.

## External theorem audit

[Hsieh, Li and Lin v2, Theorem 5.1 and §§5.1–5.3](https://arxiv.org/pdf/2510.09601v2#page=35) gives $N=O(nw^2\log w)$, unchanged $k$, distance $\Omega(dw)$, check weight at most five and **total** qubit degree at most six. Applying this once with a fixed upper bound $w\ge2$ on both weights above gives the optional numerical bounds and distance $\Omega(N/\log N)$ in the new length. For the separate dense $[[m,1,\Omega(m)]]$ argument choose independent checks, hence $m-1$ rows in total and $w=m$ is legal. This gives only $\Omega((N/\log N)^{2/3})$. [Their Theorem 6.4](https://arxiv.org/pdf/2510.09601v2#page=37) itself gives growing dimension.

In the CSS application [§4.1](https://arxiv.org/pdf/2510.09601v2#page=31) pads both trees to order $w$. In the local product, summing over the chain factor maps a nonzero homology class to the constant cocycle of the other tree, forcing at least its vertex count in weight. Duality exchanges the trees. Theorem 5.2 recovers the incidence maps and dimension. Lemma 5.4 pays a constant expansion factor for cleaning, with at most two attachments per boundary vertex. Apply the same argument to the transposed complex for $Z$, implicit in the final line. The sentence in §5.1 bounding every internal check-cone node by five conflicts with its own $2+4$ edge count. The advertised cap of six for qubits is consistent. The multipartite cubic expander wording in §4.1 needs parity care. A bounded-degree-three expander on the spine vertices suffices, subdividing one edge for odd order, then using their four-vertex split. Neither issue changes the asymptotic claim above, which bypasses this step entirely.

**Literature boundary.** [Golowich–Kaufman, p.14](https://arxiv.org/pdf/2311.09503#page=14) mentions dimension one, but [Theorem 32 and the discussion on p.25](https://arxiv.org/pdf/2311.09503#page=25) establish a lower bound $k\ge1$ by planting. I found no upper bound $k\le1$ there. [Parallel code surgery](https://arxiv.org/pdf/2503.05003#page=17) and [HLL §7.3](https://arxiv.org/pdf/2510.09601v2#page=42) already give routes to polylogarithmic overhead. This search did not locate the exact fixed-dimension $N/\log N$ conclusion or certify its priority. The argument addresses static codes only.


<div id="S1"></div>

# S1 | Resolvability, discarded inputs and weak side measurements

**Verdict.** Conjecture 33 is false. The [side-channel note](/Users/will/Downloads/Obelisk-Von-19Dec/Side-channels.md) passes as a written argument, including the critical scale. Below I derive a further fixed-error law at that scale for an identity main channel. The general conjecture about fibre-minimized coherent information remains open in this analysis. This review covers [U04](/Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/POST.md) Theorem 1 and the discard part of Theorem 19, without certifying the surrounding claims or Lean files.

## Source and conventions

I checked pp. 4 and 14–16 of the [local v3 PDF](/Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/arxiv_src/2306.12416.pdf). Atif, Pradhan and Winter, [Int. J. Quantum Inf. 22(5), 2440013 (2024)](https://doi.org/10.1142/S0219749924400136), [§5](https://arxiv.org/pdf/2306.12416v3#page=14), use rank **equal** to $2^{nR}$ in Definition 27. Taking the infimum makes the rank-budget paraphrase equivalent. The error is half trace norm on the output alone. Thus for the largest minimum simulating rank $r_N(n,e)$ over all attainable targets,
$$R(N)=\lim_{e\downarrow0}\limsup_n n^{-1}\log_2 r_N(n,e).$$
Definitions 28–30 use worst pure input including reference, purified distance, and admissibility requiring error to tend to one whenever the **liminf** code rate exceeds the threshold. Conjecture 33 asserts $Q\le R$. Corollary 32 asserts $R\le\widehat Q$.

Do not quote Theorem 31's printed one-shot upper bound. Uniformly mix the three qubit Pauli basis dephasings, giving $D(\rho)=\rho/3+I/3$. The output $I/2$ needs rank two at $n=1$, $e<1/6$, yet $\widehat Q=0$ since measure-and-prepare outputs are separable across reference and receiver and have squared overlap at most $1/L$ with the maximally entangled target of dimension $L$. Page 16's argument retains overhead until taking a limit. The lower display also lacks rate normalization and uses a full trace norm ball. Neither bound is needed below.

## Exact finite-block counterexample and shift

For $T=N\circ\operatorname{Tr}_K$, $\dim K=k$,
$$r_T(n,e)=\lceil r_N(n,e)/k^n\rceil.$$
A rank-$r$ input has marginal rank at most $rk^n$. Conversely purify each optimal marginal in $K^n$ times a further system of dimension equal to the ceiling, then discard only the further system. The output set is unchanged. Consequently $R(T)=[R(N)-\log_2 k]_+$. Every transmission code in either direction converts exactly by adjoining a fixed input or tracing it out within the encoder, preserving **each** capacity separately. The same conversion works for identification. U04 Theorem 19's $\Phi\circ\mathcal U_{\rm depol}$ is ill-typed for $\Phi:B\to C$ and replacement output $B\otimes K$. Insert the trace on $K$ or write $\Phi\otimes\mathcal D_k$.

For $N=\mathrm{id}_d$, truncating to the largest eigenvalues and renormalizing achieves the lower bound from testing the missing support against $I/d^n$. Hence for $0\le e<1$,
$$r_T(n,e)=\left\lceil(1-e)d^n/k^n\right\rceil.$$
Appending $I/k$ makes the channel bistochastic with identical errors. Both transmit $d^n$ levels exactly. Any decoder preserves the existence of an ensemble of Schmidt rank at most $d^n$ across receiver and reference, by applying its Kraus operators termwise. Squared overlap with a maximally entangled vector of dimension $L$ is at most $d^n/L$ by Cauchy–Schwarz on the Schmidt coefficients. Thus $1-e_{\rm code}^2\le d^n/L$ proves $Q=\widehat Q=\log_2 d$. Already $d=k=2$ has $R=0$ and $Q=1$.

## Sector audit

For $F(X)=\sum_j\operatorname{Tr}(P_jX)\sigma_j$ with a projective resolution, merge equal states first. Minimize sector rank $m$ over the vertices of their convex hull. A nonvertex on the boundary can also be dropped. Splitting its weight among vertices simply carries its conditional main input along. Regroup by vertex word, simulate the averaged conditional input for each word within $e$, and purify in its sector times the **same** auxiliary space of dimension $\lceil r_N(n,e)/m^n\rceil$. Superpose with square-root weights. Orthogonality normalizes the vector and $F^{\otimes n}$ removes every cross term. This proves the upper bound even for correlated targets. For error zero a minimizing repeated vertex forces each input marginal onto its sector, hence the whole input onto the product sector, yielding equality.

For the reverse estimate choose an exposing effect with positive gap $g$ to every other distinct letter. A repeated minimizing vertex as side target bounds the expected defect fraction by $e/g$. Projection to at most $\delta n$ defects loses mass at most $u=e/(g\delta)$. The **normalized** projected input has rank no larger and distance at most $\sqrt u$ by projecting a purification. In fact the main marginal changes by at most $u$, since tracing the side kills the cross terms. For $k=\dim K$, $0<\delta<1/2$, $u<1$ this gives
$$r_N(n,e+u)\le r_{N\otimes F}(n,e)\,m^n 2^{n(h_2(\delta)+\delta\log_2 k)}.$$
The factor counts the retained basis strings by defect positions. Take limsup, then send $e$ and finally $\delta$ to zero. A single distinct state reduces to discard. This proves $R(N\otimes F)=[R(N)-\log_2 m]_+$.

For the supremum $c$ of the positive part of the fibre minimum of coherent information, the same subtraction holds at each block with $n\log_2 m$. In a dilation put the sector input and a purification partner for the prepared state into an environment summand labelled by the word. For the upper bound take a **mixture** of wordwise minimizers times maximally mixed sector inputs. Its environmental entropy includes the entire word entropy, the receiver's at most that amount beyond the average. The preparation entropies cancel and the sector contributes at least $n\log_2m$ to the environment. Conversely a forced minimum sector contributes at most that much beyond the main environment and preparation entropies by subadditivity, even with correlations. Taking the supremum over block rates commutes with positive-part subtraction.

For $F_t=t\Delta_k+(1-t)\mathcal D_k$ the minimum is one for $t>0$ and $k$ at zero. This gives the asserted jump. With identity main channel the Schmidt bound still works by conditioning on the measured word. For varying $t_n$, uniform replacement incurs side distance at most $t_n\sqrt{n(k-1)/2}$ by relative entropy bounded by chi-square per letter and Pinsker, averaged conditionally on the input word. Charge this twice when comparing the two simulation problems. If $\sqrt n t_n\to0$ the discard rate follows. If $\liminf\sqrt n t_n>0$, the note's statistic $Z$ has conditional mean the defect fraction and conditional variance at most $1/(4nt_n^2)$. Coupling its two laws gives mean difference at most $2\sqrt{Ce}$ for a uniform second moment bound $C$. The projection proof applies with $u=2\sqrt{Ce}/\delta$. This establishes the full rate without exchanging the two limits.

## Further result | Exact fixed-error curve for an identity main channel

Let $d,k\ge2$, $\sqrt n t_n\to c\in(0,\infty)$, and fix $0<e<1$. With $\Phi$ the standard Gaussian CDF write
$$H_k(q)=h_2(q)+q\log_2(k-1),\qquad
q_e=\min\left\{1-1/k,\ \frac{2\sqrt{k-1}}{ck}\Phi^{-1}((1+e)/2)\right\}.$$
For the block channel $\mathrm{id}_{d^n}\otimes F_{t_n}^{\otimes n}$ the worst minimum rank obeys
$$\boxed{\lim_n n^{-1}\log_2 r(n,e)=[\log_2 d-H_k(q_e)]_+.}$$
This shows a genuine dependence on fixed error in the critical regime. The limit as $e\downarrow0$ recovers the full rate.

**Counting test.** Write $W_x$ for the classical output law on input word $x$, and $W_x^{(b)}$ for its average after replacing $x$ by a uniform word at Hamming distance $b$. Let $G_n(b)$ be their total variation distance. For $0<t_n<1$, the likelihood ratio $W_x^{(b)}/W_x$ is nonincreasing in the number $S$ of output matches to $x$. Indeed, average over uniform subsets of $b$ positions the product of likelihood ratios at changed sites. Writing $a=(1-t_n)/k+t_n$ and $p=(1-t_n)/k$, each factor is $p/a$ on a match and $(a+(k-2)p)/((k-1)p)$ otherwise. Therefore $G_n(b)$ is the maximum upper-tail probability difference for $S$. For any fixed word at distance $b$, $S$ is the sum of independent binomials $(n-b,a)$ and $(b,p)$, stochastically decreasing in $b$. When $b/n\to q$, the two means differ by $bt_n$ and both variances divided by $n$ tend to $(k-1)/k^2$. The bounded-summand central limit theorem gives uniform CDF convergence by continuity of the limit. Maximizing the difference of the shifted normal tails at the midpoint gives
$$G_n(b)\to G(q)=2\Phi\left(\frac{ckq}{2\sqrt{k-1}}\right)-1.$$

**Converse.** Target $I/D\otimes W_x$ with $D=d^n$. For any rank-$r$ simulator, each side diagonal block on the main input has rank at most $r$. Span their supports over words at distance strictly below $b$. The resulting projection $P$ has rank at most $r\sum_{i<b}\binom ni(k-1)^i$. Test $I-P$ and the maximizing upper tail jointly. Nearby words give zero and distant words give at most the tail probability at distance $b$. Thus
$$e\ge G_n(b)-rD^{-1}\sum_{i<b}\binom ni(k-1)^i.$$
Take $b/n\to q>q_e$ up to $1-1/k$ and send $q$ down to $q_e$. At the cap simply test the missing support across all $k^n$ words, giving $rk^n\ge(1-e)D$.

**Achievability.** For an arbitrary target $\sum_x p_x\rho_x\otimes W_x$ replace each $W_x$ by $W_x^{(b)}$, costing at most $G_n(b)$. Regroup as $\sum_z w_z\tau_z\otimes W_z$ where $w_z\le1/M$, $M=\binom nb(k-1)^b$. For each positive weight independently average $r$ pure samples from a spectral ensemble of $\tau_z$, forming $\widehat\tau_z$. These rank-bounded blocks are realizable by one rank-$r$ input by the common-auxiliary construction. At output $y$ the expected squared Hilbert–Schmidt norm of the block difference is bounded by $\sum_z w_z^2 W_z(y)^2/r$ by independence and centering. Bounding trace norm by $\sqrt D$ times Hilbert–Schmidt norm, then using Cauchy–Schwarz over $k^n$ outputs, bounds expected additional distance by
$$\frac12\sqrt{\frac{D}{rM}(1+(k-1)t_n^2)^n},$$
since $\sum_y W_z(y)^2=k^{-n}(1+(k-1)t_n^2)^n$. The last factor inside the root stays bounded. For $q<q_e$, choose $b=\lfloor nq\rfloor$ and $r=\lceil nD/M\rceil$. A deterministic realization achieves error below $e$ eventually. Stirling's formula and $q\uparrow q_e$ finish the proof.

**Checks.** Direct enumeration with rational arithmetic confirmed the shell total variation equals the largest tail gap in 120 cases ($k=2,3,4$, $1\le b\le n\le4$, $t=0,1/5,4/5,1$). For $k=d=2,c=1,q=0.2$, the midpoint tail gaps at $n=100,400,1600,6400$ were 0.158767, 0.158598, 0.158541, 0.158525. The limiting error is 0.158519 and the rate there is 0.278072 bits per use.

## Bibliography and scope

For general finite-dimensional memoryless channels, [Beigi–Tomamichel v2](https://arxiv.org/abs/2609.11771v2) state exponential decay of transmission fidelity above capacity and [Cheng–Tomamichel](https://arxiv.org/abs/2609.08998) give the generation version. A transmission code applied to half a maximally entangled state is a generation scheme and this state is included in APW's worst-case test. Either decay statement suffices with the standard equivalence of vanishing-error quantum capacities. I checked the statements, without independently verifying those proofs. No general strong converse enters the results proved here.

Targeted web searches outside arXiv for quantum channel resolvability, rank, partial trace, Conjecture 33 and counterexamples, plus arXiv full-text searches, found the [published record](https://inspirehep.net/literature/2670616) and [Emergent Mind question](https://www.emergentmind.com/open-problems/equality-resolvability-rate-and-quantum-capacity) but no matching resolution or critical curve. This limited search does not establish priority.


<div id="Parity"></div>

# Noisy parity — proof audit and sharp optimizer theorem

**Verdict.** The formula survives the proof audit for every integer $n\ge2$ and $|\lambda|\le1$. The manuscript's upper bound on auxiliary size is sharp on the intermittent branch. The two errors I found concern attribution and the operational meaning of entropy in the introduction. Neither enters the proof. Prior work contains both the general symmetry reduction and the scalar phase transition. I did not locate a source combining them to evaluate this noisy parity family.

Reviewed [parity-wyner.tex](file:///Users/will/ArkenOS/obelisk-v7-ship/papers/parity-wyner/parity-wyner.tex), SHA-256 `64e7ef1c843b8e81e1149bba4cfae3aff3f206eb69e0da1ea23da81c9abaf546`. Line references below use that version. All logarithms are natural unless a value is labeled in bits.

## Proof and pressure points

Write $t=|\lambda|$, $f(a)=((1+a)\log(1+a)+(1-a)\log(1-a))/2$, with $0\log0=0$. For $n\ge3$ take the unique interior solution $a_n$ to $a\operatorname{artanh}a=nf(a)$ and put $z_n=a_n^n$, $\kappa_n=nf(a_n)/z_n$. Then

$$
C_n(\lambda)+f(t)=
\begin{cases}
\kappa_n t & n\ge3,\quad 0\le t\le z_n,\\
nf(t^{1/n}) & \text{otherwise}.
\end{cases}
$$

1. **Entropy and feasibility, lines 44–69 and 154–245.** Walsh inversion gives $P_\lambda(s)=2^{-n}(1+\lambda\prod_i s_i)$, including the degenerate parity classes. The joint entropy is $n\log2-f(t)$. For conditional means $A_i=E[S_i\mid W]$, independence gives $Z=\prod_i A_i$ with $EZ=\lambda$ and $I(S;W)+f(t)=E\sum_i f(A_i)$. This also works for arbitrary auxiliaries using conditional expectations. The barycenter of the compact image of product laws under the free $2^n-1$ probabilities and entropy lies in its convex hull, so $2^n+1$ atoms suffice to preserve this pair of constraints. Zero-probability values are immaterial.
2. **Equality in the scalar reduction.** For nonzero product, $v\mapsto f(e^v)$ is strictly convex on $(-\infty,0]$, since its second derivative is strictly positive on the interior and continuity at zero rules out an affine interval ending there. Jensen forces equal magnitudes. At zero product, equality forces *every* bias to vanish by positivity of $f$ away from zero. The lower cost is $g_n(Z)=nf(|Z|^{1/n})$. Each prescribed $Z=z$ is realizable at that cost by uniform signs of the prescribed parity and magnitude $|z|^{1/n}$. Flipping one sign inside any nonempty proper subset and one outside cancels its moment. Mixing such laws preserves affinity in $z$ and requires recording both the selected strength and pattern. Thus the lower convex envelope is exact.
3. **Global contact, lines 284–365.** For $a>0$ let $r(a)=\operatorname{artanh}(a)/a^{n-1}$, $H=a\operatorname{artanh}(a)-nf(a)$ and $Q=H'$. Direct differentiation gives $a^nr'=Q$ and $Q'=(na^2-n+2)/(1-a^2)^2$. For $n\ge3$, $Q$ starts at zero, dips negative and then crosses zero once at $c$, diverging to positive infinity. So $H$ has exactly one positive interior zero $a_n>c$. The chord slope has derivative $nH/a^{n+1}$. For $b\ge a_n$ in the interior, $D_b(a)=nf(a)-r(b)a^n$ decreases strictly on $(c,b)$ and increases strictly on $(b,1)$. Its only possible interior extremum on $(0,c)$ is a strict maximum, because $r$ decreases there. Hence $D_b$ minimizes only at $b$ when $H(b)>0$, and only at $0,b$ when $H(b)=0$. For $n=2$, $Q>0$ gives unique contact at every interior $b$. Every supporting slope used here is positive, so equality in $E|Z|\ge|EZ|$ excludes opposite-sign cancellation. At $t=1$ the mean forces the endpoint almost surely. At $t=0$ the entropy identity forces all optimal biases to vanish.
4. **Comparisons and limit, lines 417–501.** Grouping into *any* $k\ge2$ nonempty blocks gives $C_k(\lambda)$ by projecting each block to its parity and restoring the independent uniform internal strings given the block parities. For $n>k$ and $t>0$, $g_n(z)>g_k(z)$ off zero. Applying this to an attaining scalar law proves strict ordering. The derivative check in the manuscript is correct. A uniform version of the large-system limit follows from the origin chord lower bound and the feasible mixture at $0,\operatorname{sgn}\lambda$. For all $n\ge3$,
$$
0\le t-\frac{C_n(\lambda)}{n\log2}
\le t\left(1-\frac{\kappa_n}{n\log2}\right)+\frac{f(t)}{n\log2}
\le 1-\frac{f(\sqrt{1-2/n})}{\log2}+\frac1n\longrightarrow0.
$$
In particular the estimate remains valid along any sequence of correlations.

## Stronger conclusion — every optimizer and its minimum size

The following is an additional written deduction. For $t>0$ let $(\alpha,a)=(t/z_n,a_n)$ on $n\ge3,\ 0<t<z_n$ and $(1,t^{1/n})$ elsewhere. Every optimizer induces **the same distribution of conditional mean vectors**. Its mass at zero is $1-\alpha$. For each $r\in\{-1,1\}^n$ of product $\operatorname{sgn}\lambda$, its mass at $ar$ is $\alpha/2^{n-1}$.

Indeed the contact analysis forces the scalar support and weights. Even at $t=z_n$, the mean forbids residual mass at zero. Equal magnitudes force $A=aR$ on the active event. Every nonempty proper subset $J$ then satisfies
$$
0=E\prod_{j\in J}S_j=\alpha a^{|J|}E\left[\prod_{j\in J}R_j\mid\mathrm{active}\right].
$$
The empty and full moments are one and $\operatorname{sgn}\lambda$ respectively. Walsh inversion now forces the uniform parity class. For $t=0$ only the zero vector occurs. Since each auxiliary label gives just one such vector, counting distinct vectors gives the exact minimum positive support among optimizers.

| Parameters | Minimum optimizing support |
|---|---:|
| $t=0$ | $1$ |
| $n\ge3,\ 0<t<z_n$ | $1+2^{n-1}$ |
| Every remaining $t>0$, including $n=2$ | $2^{n-1}$ |

Splitting a label into several identical conditional laws preserves optimality, so the label space itself is nonunique. The count concerns optimizers only. For example, conditioning on the first $n-1$ outputs always yields a feasible representation using $2^{n-1}$ labels, strictly cheaper in support on the intermittent branch.

## Operational corrections and a strict separation

- **Lines 70–72.** The cited Witsenhausen paper explicitly studies Wyner's quantity. Move it to the Wyner sentence and retain Gács–Körner as a distinct notion. [Witsenhausen, abstract](https://epubs.siam.org/doi/10.1137/0131026).
- **Lines 72–74.** Replace the single-letter claim with “For two terminals, minimizing $H(W)$ gives the common entropy. Its regularization over independent blocks gives the exact common information rate.” The authors distinguish these quantities and show the single-letter bound can be strict. [Kumar, Li and El Gamal, Eqs. 1–2 and Sec. III](https://arxiv.org/pdf/1402.0062#page=4).
- **Lines 35–42 and 118–132.** The law is sampled exactly, while the optimized objective measures $I(S;W)$. The applicable multivariate operational interpretation uses an asymptotic common index with vanishing normalized $D(P^{\otimes m}\Vert Q_m)$, where $m$ is block length. [Liu, Xu and Chen, Eqs. 15–17 and Theorem 1](https://arxiv.org/pdf/1010.3613#page=3). Change “exact minimum is 1.045 bits” to “minimum Wyner common information is approximately 1.045 bits.”

For **every** $0<t<1$ the one-shot common entropy strictly exceeds $C_n$. For finite auxiliaries, minimize entropy for any fixed list of product laws over its feasible weight polytope. Concavity gives a minimum at an extreme point with at most $2^n$ positive weights by linear dependence of the probability columns. Compactness over these bounded lists gives global attainment. Countable auxiliaries cannot lower the infimum, since replacing a tail of mass $\epsilon$ by a mixture of at most $2^n$ point masses preserving its output law increases entropy by at most $\epsilon n\log2$. Equality would force a Wyner optimizer with $H(W\mid S)=0$. Every active conditional law of an optimizer has full support because $a<1$, and there are at least two active labels. This contradicts determinism of $W$ given $S$. The argument gives no strict separation for the regularized exact rate.

**Numerical check.** Independent 48-digit decimal arithmetic with 138 bisections on $(\sqrt{1-2/n},1)$ reproduced all rounded entries of Table I for $n=2,\ldots,6$, including $\kappa_4=2.755205495795\ldots$. At $n=3,t=0.4$ the root is $0.9480592069075$, $z_3=0.8521310304236$, activation probability $0.4694113765593$. Information is $1.044826964672$ bits versus $1.195886862777$ for fixed product and $0.504770662577$ for grouping. The displayed source's label entropy is $h(\alpha)/\log2+2\alpha=1.936121311259$ bits. This last value is an upper bound on minimum one-shot entropy.

## Closest prior work and the surviving claim

1. **Exact methodological overlap.** Vollbrecht and Werner give the invariant convex hull identity in full generality. Take the probability simplex as $K$, product laws as $M$, cost $n\log2-H(P)$ on $M$, and even sign flips as the group. Their projection maps each product law to $P_z$. Their restricted minimization is precisely the fixed-product problem and their convex hull is the manuscript's scalar envelope. This is a direct specialization of their theorem. [Sec. IV A, Eqs. 38–39](https://arxiv.org/pdf/quant-ph/0010095#page=10).
2. **Exact scalar overlap.** The zero-field $p$-spin Curie–Weiss variational function is $\beta x^p-f(x)$. Set $p=n$, restrict to $x\ge0$ by symmetry or dominance, and set $\beta=m/n$ for a supporting slope $m\ge0$. Then $\inf_{0\le z\le1}(g_n(z)-mz)=-n\sup_{|x|\le1}(\beta x^n-f(x))$. Consequently their critical $\widetilde\beta_n$ equals $\kappa_n/n$ and the nonzero positive critical maximizer is $a_n$. Their interaction order plays the role of terminal count. This identifies an existing variational transition without identifying the two physical source models. [Mukherjee, Son and Bhattacharya, Eqs. 2.4–2.5](https://arxiv.org/pdf/2005.03631#page=5).
3. **Closest source-specific cases.** Perfect three-terminal XOR is explicit in [Sula and Gastpar, Sec. 7.1, Lemma 4](https://www.mdpi.com/1099-4300/23/2/151). The three-terminal noisy binary example of [Liu, Xu and Chen, Eqs. 19–21](https://arxiv.org/pdf/1010.3613#page=3) has nonzero pair correlation away from its independent case. The two-terminal DSBS is classical. Searches across web and arXiv full-text results for Wyner common information with parity, noisy XOR, modulo addition, multivariate binary sources, conditional independence and symmetry did not yield an earlier evaluation for $n\ge3,0<t<1$. This targeted search leaves priority open.

The strongest defensible contribution is the exact noisy parity evaluation with explicit attainable values, classification of all optimizing conditional laws, and sharp support at the transition. A priority claim for the abstract symmetry method or scalar transition would be vulnerable.

## Formal scope

Static inspection of the shipping [source](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/parity-wyner/ParityWynerTangent.lean) confirms that the internal namespace is `ParityWyner`, including `per_variable_limit` at line 563 and `finite_attainment` at line 712. The [seven comparator targets](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/parity-wyner/comparator.json) are wrappers in `NoisyParity`. They include the slope limit, with the per-variable limit present separately in the source. The paper at lines 512–544 already excludes the cardinality bound and equality classification from its formal claim. This audit did not rerun a build or kernel replay. The sharp support theorem, strict common-entropy gap, and uniform bound above are written arguments.


<div id="Quantum"></div>

# Quantum audit | S10 and S2

20 December 2026. Written mathematical audit, exact finite algebra and targeted primary literature checks. No Lean replay, external submission or priority certification. Sources were read in place. Line references for S10 refer to [the note](../../../Downloads/Obelisk-Von-19Dec/N12-global.md) and [the local kernel](../em-p5-fermionic-mre-bound/ExactFiniteNOptima.lean). S2 references [the December 19 manuscript](../local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/main.tex).

## S10 | Closed for the stated pure, fixed-parity domain

The minimum purity is $23/128$ and maximum magic entropy is $\ln(128/23)$. Modulo scalar phase there is one Spin(12) orbit in each parity, exchanged by a Majorana. A balanced vacuum/full cat represents the even orbit. This says nothing about coherently mixing parities or seven modes.

**Prior result to credit explicitly.** The objective and finite-size question occur in [Hoshino, Matsuda and Ashida, Eq. (5) and surrounding text](https://arxiv.org/pdf/2610.02075#page=2). The decisive normal form already appears up to full particle–hole exchange in [Gigena, Diaz, Petrovich, Rossignoli and Cerezo, Eqs. (64)–(65)](https://arxiv.org/pdf/2612.02613#page=15). They maximize overlap with the filled determinant, remove the four-body amplitudes by stationarity, and use the passive skew decomposition on the two-body term. Full exchange of six modes is an even product of Majoranas. Their proof therefore gives exactly the reduction needed here. The subsequent nonunitary classification of convertibility in that paper would not by itself preserve purity. I found no matching proof of the optimum and its unitary equality orbit in the targeted literature search. The normal form should carry no novelty claim.

### Independent proof with a covariance remainder

The following derivation and [small exact verifier](quantum_identity.py) replace the large Gram certificate for this purpose. For normalized inputs let $\Gamma_{ab}=\tfrac i2\langle[\gamma_a,\gamma_b]\rangle$. A quantitative consequence is

$$
128\nu_2-23\ \ge\ \tfrac32\|\Gamma\|_F^2+\tfrac{29}{48}\|\Gamma\|_F^4.
$$

Both sides vanish on the cat and both equal 105 on the vacuum.

1. **Domain reduction.** The ordinary transpose in kernel lines 351–375 gives the second ket action. Each generator $\gamma_a P\otimes\gamma_a$ squares to $-I$ and commutes with all others. Simultaneous Spin conjugation preserves their sum by orthogonality. Simultaneous reflection by a Majorana reverses the generator sum by flipping parity, equivalent to conjugating the splitter by $P\otimes I$. For a fixed-parity input this changes the output by local unitaries and phase. Covariance undergoes real orthogonal conjugation in either case. Thus consider even input. Even flips cover the even coordinate basis, so a maximal vacuum overlap is positive. Pair creation minus its adjoint and $i$ times their sum are both tangent directions. The two first derivatives of overlap squared kill both parts of every two-body coefficient. Hodge duality and unitary skew decomposition put the four-form on the complements of three pairs, including at deficient rank. Pair phase sums act on these complements by the invertible off-diagonal-ones matrix. After fixing phases the residual six-body phase is allowed to be arbitrary across the family, not independently adjustable for a given generic state.

2. **Logical coordinates.** Encode each pair by $00,11$. The logical input has coefficients $(a,0,0,b,0,c,d,ez)$, real nonnegative amplitudes and $|z|=1$. Put $n=\langle q|q\rangle$, $R_i=\mathrm{Tr}_{\ne i}|q\rangle\langle q|$, $O_i=2R_i-nI$ acting on slot $i$, $t_i=\tfrac12\mathrm{Tr}_{i}(O_i^2)$ using the local two-dimensional matrix, and $D=a^2e^2z^2+4abcd$. The unnormalized identity is

$$
128\nu_2(q)=26n^4+4n^2\sum_i t_i+6\sum_i t_i^2+
8n\|(O_1+O_2+O_3)q\|^2-48|D|^2.
$$

Here purity uses the unnormalized kernel expression. To reproduce the finite identity directly, for each pair of encoded occupations $x,y$ put $L=x\mathbin{\mathrm{xor}}y$ and sum over all submasks $T\subseteq L$. The coefficient going to $(x\mathbin{\mathrm{xor}}T,y\mathbin{\mathrm{xor}}T)$ is
$$
2^{-|L|/2}(-1)^{|T||x|+\binom{|T|}{2}+\sum_{m\in T}|L\cap[0,m)|}.
$$
Indeed the two rotations on a mode cancel on equal occupations. On unequal occupations they combine into identity plus a signed simultaneous flip divided by $\sqrt2$ (kernel 505–512). Every preceding flip changes first-copy parity and leaves the difference mask fixed. This gives the binomial sign. The verifier builds all columns by this closed expression, sums squared column overlaps, and independently expands the displayed moments. The two polynomial dictionaries coincide exactly in all 78 Laurent coefficients. No Gram matrices, numerical fit, imported study code or phase minimization enter this calculation.

3. **Bound.** Write $q=|0\rangle u+|1\rangle v$ across any single-qubit cut, $W=[u,v]$, $J=\sigma_y\otimes\sigma_y$. Directly $\det(W^T J W)=-D$ for each cut. The two-column exterior-product Cauchy inequality applied to $\overline W,JW$ gives $|D|\le\det(W^*W)=\det R_i$. At $n=1$ this equals $(1-t_i)/4$. Therefore $48(1/16-|D|^2)\ge\sum_i(2t_i-t_i^2)$ by averaging over cuts. Also $\langle O_i\rangle=t_i$ so the squared norm term is at least $(\sum_i t_i)^2$. Subtracting 23 yields at least $6\sum_i t_i+5\sum_i t_i^2+8(\sum_i t_i)^2$. Cross-pair Majorana bilinears have zero expectation by pair parity. Among the six within-pair bilinears each logical Pauli occurs twice up to signs (the two mode parities give $Z$, the four intermode products give two each of $X,Y$). Including both triangles of the antisymmetric matrix gives $\|\Gamma\|_F^2=4\sum_i t_i$. Apply $3\sum t_i^2\ge(\sum t_i)^2$.

4. **Equality.** All three reductions must be maximally mixed. Their off-diagonals give $be=ce=de=0$. If $e>0$, normalization and equal diagonals give $a=e=1/\sqrt2$. Otherwise $a=b=c=d=1/2$ by the three diagonal equations. Both have $|D|=1/4$, hence attain the bound. The first phase can be removed by a number rotation. On each pair, quadratic rotations implement logical $iH$ since pair creation plus annihilation gives $X$ and shifted number gives $Z$ up to sign. Three such gates send the cat to the second witness up to phase. This also proves that within this domain zero covariance is equivalent to attaining the optimum.

**Additional check.** The independent Gram route in the note passed with SHA-256 `3d9849a6f6fd320c04d350d9d5648cd279564c71855620303d04d166da15a1f5`, 60 strictly positive rational pivots, 78 terms and both equalities. I inspected the first block and the sign and state definitions. Commands from the workspace root follow.

```sh
python3.12 -I -B frontier-closure-20261220/quantum_identity.py
python3.12 -I -B ~/Downloads/Obelisk-Von-19Dec/check_n12.py em-p5-fermionic-mre-bound/n12_exact_sos_cert.json
```

## S2 | Main claims survive after local repairs

The two-copy result is **every unrestricted optimal joint reference is NPT** on the bit–qutrit example for $0<\alpha<1/2$. This does not assert that the same observable detects every basis choice. The multipartite constant and rigidity concern **separately optimized product references**. For the first problem, imposing separability changes the optimum. For the second, allowing an arbitrary joint reference changes the question.

### Optimizers and entanglement

For the orthogonally labelled source of lines 140–147 one can close the weighted classification omitted by the theorem statement. For $r>1$, write $c_{yi}=t_y p_{yi}^{1/r}$, $h_i=\sum_y c_{yi}$ and $Z=\sum_i h_i^r$. Every optimizer and only an optimizer has
$$
S=\sum_i(h_i^r/Z)|\phi_i\rangle\langle\phi_i|,\qquad
\phi_i=\sum_{y:n_y\ge i}\sqrt{c_{yi}/h_i}\,f_{yi},
$$
where each row $f_{yi}$ is an ordered orthonormal eigenbasis of the row density with eigenvalues $p_{yi}$. Phases and rotations within tied row eigenspaces are allowed.

To prove necessity, compress $X=S^r$ to the source support. Its objective depends only on that compression, and any external positive mass strictly reduces $\mathrm{Tr}X^{1/r}$ after compression by eigenvalue interlacing and strict scalar increase. Rescaling would improve a positive objective. Set $Y_y=X^{1/2}E_yX^{1/2}$, $x_{yi}=\lambda_i(Y_y)$ decreasing and $s_i=\sum_y x_{yi}$. Ky Fan gives $\lambda(X)\prec s$. Strict concavity at exponent $1/r$ and equality in both Hölder steps of lines 181–190 give
$$
\lambda_i(X)=s_i=(h_i^r/Z)^r,\qquad x_{yi}=s_i c_{yi}/h_i.
$$
Each ordered spectral prefix of $X$ must maximize the trace for every $Y_y$, since the deficits are nonnegative and sum to zero. Thus the $Y_y$ are diagonal in that basis even with ties, and projecting those basis vectors onto row $y$ gives mutually orthogonal vectors of squared norms $c_{yi}/h_i$. For alignment inside each row, the positive eigenvalues of $P_y^{1/2}(E_yXE_y)P_y^{1/2}$ with $P_y=\mathrm{diag}(p_{yi})$ are log-majorized by $p_{yi}x_{yi}$ with equal determinant on the row. Equality of the $\alpha$-sums forces equality of the spectra by strict convexity of $\exp(\alpha t)$. In particular the ordinary trace is maximal. Varying the row unitary shows commutation, and exchanging any inverted eigenvalues would improve the trace. Ties in $x_{yi}$ imply ties in $p_{yi}$ by its displayed formula. This proves the claimed alignment. Conversely the construction attains each bound. For uniform input the manuscript at line 194 needs $c_{yi}=1/(m d^{1/r})$ on active entries, and $h_i=M_i/(m d^{1/r})$. Distinguish $Z$ above from $Z_M=\sum M_i^r$. The common scaling cancels.

The same majorization proof gives the pinching ratio of lines 107–115, with $\mathrm{id}_2\otimes\mathcal P$ as the positive amplification at line 137. The multi-copy criterion follows by simultaneous sorting. Nonproportional rows produce a strict order reversal on $(i,j),(j,i)$ for their two opposite tensor orders. Equality of all prefix sums would force one permutation sorting every positive-weight row. Minkowski bounds the norm above by $L^n$, and the largest type contributes at least $L^n/T_n$. Equality at finite $n$ forces normalized tensor rows proportional, hence identical normalized one-row spectra by cancellation of their positive power sums. For the rank $(2,1)$ case the tilted binomial tail at line 264 is a geometric convolution bounded above and below in $\ell_r$ by constant multiples of the mass function. The $\Theta(\sqrt n)$ central window and peak $O(1/\sqrt n)$ give the claimed $(r-1)\ln n/(2r)$ correction.

For ranks $(4,2,2,1)$ put $A=4^{r-1}, B=3^{r-1}$. After multiplying the optimum by $Z_M$, the $UV,VU$ cross block has singular values $A,B$ in any allowed bases. Partial transpose reshapes this block into a column of length $\sqrt{A^2+B^2}$ adjacent to the scalar $A$. The $UU$ corner has Hilbert–Schmidt norm $\sqrt{A^2+B^2+2}$. Positivity would imply
$$
(A^2+B^2)^2\le A^2(A^2+B^2+2)
\quad\Longrightarrow\quad A^2B^2+B^4\le 2A^2.
$$
**Delete the extra 2** multiplying $A^2B^2$ at line 255. The final obstruction is correct since $B^2+B^4/A^2=9^{r-1}+(81/16)^{r-1}>2$. At $r=2$ the vector $(1,-5/4)$ gives the stated strict bound $-16/1107$ after dividing by $27(41/16)$. The exact values $5/12,3/16$ give gain $27/25$ for cubed affinity. Compactness gives a strict PPT gap. Improve line 269 for free by using a product of one-copy optimizers, itself PPT. Thus
$$
25/144\le Q_{\rm PPT,2}^3<3/16,\qquad
0<3/16-Q_{\rm PPT,2}^3\le 1/72 .
$$
The exact PPT-restricted optimum remains undetermined here.

### Additional corrections and verification

* **Lines 45, 73.** Pinching ensures existence of a diagonal optimizer when it preserves the source. At $\alpha=1/2$, take two singleton labels with $p_y=t_y=1/2$. Then $Q=(\sqrt{S_{00}}+\sqrt{S_{11}})/2$ and every reference with those diagonal entries both $1/2$ optimizes, including a pure coherent one. Also $s^r$ is scalar convex for $r>1$. Avoid implying operator convexity throughout that interval.
* **Lines 281–295.** Rank counting forces injections on every slice, but by itself does not give surjectivity. Use $\mathrm{Tr}_{\mathrm{ran}\Pi}(\Pi E_y\Pi)=\sum_{i\le n_y}1/M_i$ or, more directly, the common first eigenvector of all $D_y$ with eigenvalue $1/m$. Any nonzero coordinate of that vector in the slice basis identifies a slice seeing all $m$ labels. Every slice has exactly $2^s$ distinct labels, hence $m=2^s$ and all slices are bijective. Take the union over valid $J$ to describe all attaining products. The Hessian follows by the trace expansion since pinched flips on distinct coordinates are Hilbert–Schmidt orthogonal. The stated strict inequalities do not settle the zero Hessian threshold.
* **Table at lines 403–410.** Keep its heading $Q^{1/\alpha}$. In the first five rows the bases in parentheses are $Q^3$ at $\alpha=2/3$, so replace each outer $3/2$ by $1/2$. In the last row enter $1/16,3/16$ without outer powers. Indeed the two-copy marginal reference on the full $4\times9$ system is uniform, and the source is uniform on nine atoms, giving $Q_m=4^{-2/3}$. The ratio verdicts survive.
* **Lines 435–440.** All four Python modules passed via the no-engine harness. Some controls use floats or Decimal, including logarithmic residuals. These scripts do not verify the typeset table or the full analysis. Do not claim a whole-paper formal proof.

### Product marginal replacement and saturation

Set $p=2\alpha$ and $X=\sqrt\rho$. On the tube of lines 323–344 the function
$$
F(z)=\left(\tau^{r/2}\otimes\bigotimes_i S_i^{(r-z_i)/2} R_i^{z_i/2}\right)X
$$
is entire and bounded on the closed tube because the real powers range over a compact set on the respective positive spectra. The support projections of $R_i$ fix $X$ on the **left** in this expression. At $v_0=r\mathbf1$ the leading contractions bound its $p$-norm by $Q_R^{1/p}$. At $v_j=-e_j$, after removing leading support phases, factor off $T_S^{r/2}$ with $2/r$-norm one. The remaining Hilbert–Schmidt norm squared is $\mathrm{Tr}(S_jP_{R_j})\le1$, since only one slot has been whitened. Singular-value product majorization gives the requisite Hölder inequality for every positive $p$ here.

The strongest convenient interpolation statement is pointwise. At any nonzero $F(z_*)$ use the exterior-power minorant of lines 346–353 with weights proportional to the positive singular values to power $p$. Scalar entropy duality gives tangency. Each nonzero-weight exterior log norm is subharmonic on a complex line, possibly taking value $-\infty$ at rank drops. Apply the bounded-above strip principle successively along line segments joining simplex faces, allowing arbitrary imaginary translation. This bounds $\log\|F(z)\|_p$ by $\lambda_0(\mathrm{Re}\,z)\log Q_R/p$ where $\lambda_0(x)=(1+\sum_i x_i)/(1+kr)$ is the **barycentric coordinate**, clarifying the undefined $z_0$ at line 416. The case $Q_R=0$ gives zero visible mass, hence every affinity is zero. Otherwise evaluation at zero gives $C_k=1+kr$. The flagged two-atom family attains it. The anchor-free near-product family approaches it by a product reference on the heavier atom, since $\ln[(1-\epsilon)^{C_k}+\epsilon^{C_k}]/\ln(1-\epsilon)\to C_k$.

If equality holds with finite positive optimum divergence, the minorant touching at the origin minus this affine majorant is nonpositive, and equals zero at an interior point. The strong maximum principle on each complex line through zero and a vertex gives equality up to each real vertex by continuity of the norm. At $v_0$, equality in the contraction forces
$R_j^{r/2}E_j\subseteq\mathrm{supp}\,S_j$ where $E_j=\mathrm{supp}\,V_j$. Indeed dropping any nonzero squared Gram summand strictly lowers the trace power, and the other slots' positive weights are bounded above and below on their supports. At $v_j$, equality forces $\mathrm{supp}\,S_j\subseteq\mathrm{supp}\,R_j$ and the normalized state filtered by $L_j=S_j^{1/2}R_j^{-1/2}$ equals $T_S$. This uses only the strict scalar tangent of $x^\alpha$ on the reference support as at line 423.

Consequently $N_jR_j^{-1/2}\mathrm{supp}\,S_j=0$, giving $N_jR_j^{(r-1)/2}E_j=0$. Now $R_j^{(r+1)/2}$ preserves $E_j$, so by self-adjointness and injective spectral calculus $E_j$ reduces $R_j$. Thus $N_jE_j=0$ and $\mathrm{supp}\,S_j=E_j$. Inverting the filter on that support gives
$Y=\tau\otimes V_j\otimes\bigotimes_{l\ne j}S_l$ in the corresponding slot order. For $k=1$ this already gives $Y=\tau\otimes V_1$. In all cases, normalizing and tracing gives $Y/u=\tau\otimes\bigotimes_l(V_l/u)$. For $u=1$ the true marginals then give zero divergence, contradicting the hypothesis. Direct substitution for $0<u<1$ gives $Q_S=u^\alpha\prod_l Q_\alpha(V_l/u\|S_l)$, $Q_R=u^{\alpha+k(1-\alpha)}$. Faithfulness gives the unique optimizer at every order, including $k=1$. This last argument avoids relying on a different slot when none exists.

The extra strict-gap remark at line 364 can be justified as follows. For $r<1$ work on $\mathrm{supp}\,R$ by compression and operator concavity. In an eigenbasis of an optimal $S$, set $M=X(\tau^r\otimes S^r)X$. Introducing an empty eigenvalue with mass $s$ and scaling the rest by $1-s$ gives an improvement of order at least $\alpha s^r\lambda_{\min}(K_B)-O(s)$ since trace powers on $[0,1]$ increase at least $\alpha$ times the trace increment. This rules out an empty eigenvalue. At an interior optimum differentiation in eigenvalue $s_i$ gives $(1-\alpha)Q=(1-\alpha)s_i^{r-1}\mathrm{Tr}(M^{\alpha-1}X(\tau^r\otimes |i\rangle\langle i|)X)$ on the fixed support, by homogeneity. Since $M\le I$, the trace is at least $\lambda_{\min}(K_B)$. Hence $s_i\ge\lambda_{\min}(K_B)^{1/(1-r)}$. At the whitened boundary the inverse filter maps $T_S$ to $\tau\otimes R$ and has squared norm at most $1/m_0$ even with the imaginary phases. Thus filtered trace distance is at least $m_0T$. Monotonicity in order from $1/2$ and the upper fidelity bound give $Q_{\rm filtered}\le(1-m_0^2T^2)^{1-\alpha}$. The whitened vertex has weight $1-\alpha$, giving the stated gap.

The proper-marginal example holds because deleting any bit makes the even-parity law uniform on the remaining bits. The grouped bound from equal parity fibers is attained by a single equatorial factor and remaining mixed factors below $1/2$, and all mixed factors reach the classical bound at and above $1/2$. The exact-expectation separation at lines 388–429 holds for the stated **fixed menu**. A traceless Hermitian direction in the kernel of a shorter menu has normalized positive and negative parts forming the orthogonal pair, and their common midpoint gives indistinguishable nonsaturation. The joint effect reads $1/2+\mathrm{Tr}(\theta\xi)/4$. This proves the separation for exact ensemble means on the binary-flag family, without a claim about finite-shot sample complexity, adaptivity, or a single universal two-copy test for every $k$.

### Primary sources and corrections for S2

* The single-slot theorem already covers both order ranges in [Schmitt, Jiang, Li and Renes, Theorems 4.1 and 4.2](https://arxiv.org/pdf/2609.05225#page=10). The first names in the bibliography should be Lukas, Gui-Long, Shi-Bing and Joseph M. [Author record](https://arxiv.org/abs/2609.05225).
* The correct title is [Jan Kochanowski, Multi-Indexed Schatten Quasi- and Anti-Norms and Additivity of Conditional Rényi Entropies](https://arxiv.org/abs/2610.04023). The compatible range in this application starts at $1/2$. The paper explicitly identifies earlier tensor-product state additivity work in its [discussion of Lemma 3.3](https://arxiv.org/pdf/2610.04023#page=9).
* **Laura Burri** already gives both relevant optimized and unoptimized bipartite pure-state values in [Remark 9, Eqs. (3.44) and (3.46)](https://arxiv.org/pdf/2406.01699#page=16). The two-qubit illustration follows from these prior formulas. Correct the author and title per the [article record](https://arxiv.org/abs/2406.01699).
* Pisier–Ricard Lemma 2.5 supports subunit interpolation. The publication is [Journal of the Institute of Mathematics of Jussieu 16, 1103–1123 (2017)](https://doi.org/10.1017/S1474748015000353). Lapidoth–Pfister is [Entropy 21(8), 778 (2019)](https://doi.org/10.3390/e21080778).
* The targeted search covered these sources and searches for prior conditional nonadditivity, entangled optimizers, simultaneous replacement, and fermionic six-mode maximal magic. I did not locate the all-optimizer NPT example or the full $k$-slot rigidity statement there. This is bounded screening evidence. Do not attribute either question as an explicit open problem posed by those authors without a direct passage.

Recheck the no-engine controls from the workspace root.

```sh
TMPDIR="$PWD/frontier-closure-20261220" python3.12 -I -B local-paper-packages-2026-12-19/paper-09-renyi-entangled-reference/scripts/verify_paper09_all.py
```


<div id="B03bc"></div>

# Independent audit of B03b and B03c

**B03b — proved as written for the minimum length.** The mixed-Pauli converse works under the arithmetic hypotheses below. CSS attains both minima. No finite classification of the optimizers is needed for this conclusion.

**B03c — proved as written by a finite reduction and exhaustive computation.** At length 15, encoding three logical qubits and distance at least four, exactly one binary CSS row-space pair up to coordinate permutations and simultaneous X/Z exchange realizes all ordered logical CNOTs by physical permutations. The minimum length was already known. The uniqueness step survived an independent enumeration.

Reviewed 2026-12-20. In this report, relative proof paths use [the phantom-code project](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes) as root. The relevant proofs are siblings of `frontier/`. The separate hypergraph-product theorem in `frontier/POST.md` supplies neither conclusion.

## B03b. Minimum length for a specified weight budget

[Claim and assumptions](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/sharp/POST.md#L3) · [Point construction](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/sharp/POST.md#L145) · [Line construction and converse](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/sharp/POST.md#L157) · [Earlier formulation](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/symplectic/POST.md#L7)

Let \(S\subseteq\mathbb F_2^{2n}\) be isotropic of dimension \(n-k\) with symplectic form \(x\cdot z'+z\cdot x'\). In one logical symplectic frame the image of site permutations preserving \(S\) contains \((g,g^{-T})\) for all \(g\in GL(k,2)\). The distance is the least site weight in \(S^\perp\setminus S\), required to be at least \(d\). There must exist a spanning set of \(S\) of weight at most \(W\). Y occupies one site. The checks need not be invariant or independent. There is no incidence bound.

Take integers \(k\ge7,\ d\ge2,\ W\ge 2d,\ 2^{k-1}\ge d\). Set \(N=2^k-1,\ D=2^{k-1}-1,\ L=ND/3,\ c=\lceil d/2\rceil,\ b=(W-1)^2\) and \(R=\prod_{p>b}p^{v_p(|GL(k,2)|)}\) over primes. Then, under **\(R>M\)**, the minimum length for either CSS or general stabilizers is

\[
 M=\begin{cases}
 cND&2d\le W<3d,\\
 dN&W\ge3d.
 \end{cases}
\]

The proof actually gives \(n\ge\min(R,M)\), so equality \(R=M\) suffices for the length result alone. Strict inequality excludes the large-orbit alternative when studying the structure of minimizers.

### Proof dependencies and adversarial checks

1. **Restriction to cells passed** (sharp lines 175–181). Cut by the fixed sites of each permutation automorphism of prime-power order \(p^a\) with \(p>b\). If the fixed part of a weight-\(\le W\) normalizer paired to one with a light generator, this pairing would persist for every translate of that generator. The moved part must then overlap every translate. Both words already use a fixed site. Each of at most \((W-1)^2\) ordered moved-site pairs hits at most \(p^{a-1}\) shifts, strictly too few. Both restrictions are therefore normalizers. Iteration works even when the defining permutations do not commute because support only decreases and the normalizer property persists. The cells of equal fixed-site signatures are permuted by conjugation. By linearity, the projection \(A_C\) of the whole stabilizer onto each cell extends by zero into \(S^\perp\). Pair that extension with an original stabilizer to obtain local isotropy.

2. **Logical splitting and maximality passed** (181–185). Use the preimage of the specified GL, with no assumption of a group section. The sum of the logical images of the \(A_C\) is invariant and isotropic, hence zero or one logical half by [Mao–Sun–Zhang, Lemma 5.11](https://arxiv.org/html/2609.16542v1#S5.Thmtheorem11). In the zero case the code splits. The logical kernel fixes each nonzero summand as a subspace. GL acts on at most \(k\) summands, trivially by simplicity and order, so there is one active cell carrying all logical operators. This uses the same elementary group step as [Lemma 5.14](https://arxiv.org/html/2609.16542v1#S5.Thmtheorem14), without importing that lemma's distance assumption. In the other case call the half \(V\). Every label of \(V\) can be represented off any one cell, using the other projections of the same stabilizer. A local vector in \(A_C^\perp\) thus extends to a normalizer with label in \(V^\perp=V\). Cancel this label off the cell to realize the vector as a projected stabilizer. Thus \(A_C=A_C^\perp\), and the shortening \(B_C\) is exactly the kernel of its label map.

3. **Prime multiplicities and orbit costs passed** (187–189). At any site in the cell, every \(p\)-element of its stabilizer for \(p>b\) fixes the cell pointwise by definition. The image of a Sylow subgroup is Sylow in the stabilizer's logical image, so this tests full prime powers. With \(s\ge k-2\) independent labels carried there, their pointwise stabilizer has order \(2^{s(k-s)}|GL(k-s,2)|\), with no primes above three. The site orbit index is a multiple of the logical image index and hence of \(R\). The split case uses \(s=k\) from the active logical half, even though the projections of checks themselves have zero label. Otherwise the cell orbit covers the Grassmannian of \(s\)-spaces in equal fibres. Each nonzero cell costs at least \(d\) sites. This gives the point bound since every relevant Grassmannian has at least \(N\) elements.

4. **Why a line is forced passed** (191–197). Below \(3d\), the nonzero projected labels of any light check form an equal pair or are absent. If each cell's set of distinct such labels were independent, choose single-cell representatives from this set for \(a,b,a+b\), available by transitivity. Their sum lies in \(S\). Expanding in light checks and comparing the coefficient of \(a\) cell by cell gives odd versus even total parity. Hence some cell has a dependence and \(s\ge2\). For \(3\le s\le k-3\), the ratio of its minimum orbit size to \(L\) is at least \((2^{k-2}-1)/7>2\). Two or more cells per line already cost \(2dL\ge3cL\), including \(d=3\). At that tie two independent full-weight three-site words with full-weight sum would anticommute. The remaining orbit has one cell per line. Its setwise stabilizer acts as all of \(GL(2,2)\) on the quotient because every line automorphism extends and the fibre is unique.

5. **Mixed-Pauli pivot passed** (199–211). Take the 3-primary part of a lift of the label cycle. Averaging over its cube subgroup is self-adjoint, preserves labels and maps the Lagrangian to a Lagrangian in the fixed sector. Each cycle of size \(3q\) gives a triple repeated \(q\) times, with \(q\) odd. Removing the invariant part of the residual order-three action leaves a moving Lagrangian of dimension \(2m\) for \(m\) triples, still surjecting onto the labels. Each axis is a copy of the irreducible even-triple plane, with nondegenerate dot product. Project jointly and surjectively onto a maximal selection of at most one axis per triple. If the kernel had any nonzero projection at an unused triple, irreducibility would give a further surjective plane while the old data stayed zero. The kernel lives only on the complementary axes of selected triples, where isotropy against arbitrary selected data forces zero. Dimension gives one selected axis at every triple. Lift a basis with only one selected coordinate plane active at a time. Off this pivot every triple uses one axis and pairs to zero with its shift. At the pivot, weight three requires X, Y, Z in some order. Pairing with its shift gives one, unchanged by the odd repetition count, contradicting isotropy. Some basis lift has nonzero label, so \(d\le 2\sum q\) and the cell has at least \(3\sum q\ge3c\) sites. This also handles lifts of order nine or higher.

6. **CSS upper bounds passed** (145–147, 161–173). In both constructions the surviving labels have the point presentation \([a]+[b]=[a+b]\), with \([0]=0\). The inverse to evaluation is additive, giving dimension exactly \(k\). Whole-block permutations and the natural within-block relabellings induce GL and its contragredient. For points, paths of X pairs leave one full Z word per block and the line relations cost \(3d\). The distances are \(d,2^{k-1}\). For lines, the three pair groups of size \(\lfloor d/2\rfloor\) plus three private sites for odd \(d\) cost \(3c\). The three ports have minimum weight \(d\) modulo their sum. The local orthogonal checks cost at most three and links equating occurrences cost \(2d\). A nonzero dual functional hits exactly \(2^{k-2}D\) lines, with one pair site sufficient per affected line, giving distances \(d,2^{k-2}D\). These cover \(d=2\) and both budget endpoints. Mixed logical weight cannot undercut the pure distances in a CSS code because the support contains each pure component's support.

### Arithmetic and remaining scope

For fixed \(W\), [Mao–Sun–Zhang, Lemma 5.6 and proof](https://arxiv.org/html/2609.16542v1#S5.Thmtheorem6) give the required valuation bound. The odd product \(\prod_{i=1}^k(2^i-1)\) has log base two \(k(k+1)/2+O(1)\). For each removed odd prime \(p\), put \(r=\mathrm{ord}_p(2)\) and \(h=\lfloor k/r\rfloor\). Its exponent is \(h v_p(2^r-1)+v_p(h!)=O_p(k)\). Thus \(\log_2 R=k(k+1)/2-O_W(k)\), eventually larger than \(\log_2 M\le 2k+O_W(1)\). This establishes eventual validity for fixed budgets.

**A first passing dimension is unsafe as a permanent cutoff.** For \(d=3,W=10\), the bound removes primes through 81. At \(k=11\), \(R=127\cdot89=11303>6141=M\). At \(k=12\), the new odd factor \(4095=3^2\cdot5\cdot7\cdot13\) leaves \(R\) unchanged, while \(M=12285\). This is a failure of the sufficient test alone. No gap found for the stated length result. The optimizer counts, general LC classification, budgets below \(2d\) and a uniform threshold with growing \(W\) are outside this review.

## B03c. Uniqueness at length 15

[Claim, conventions and reduction](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/POST.md#L3) · [Witness masks and logical bases](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/POST.md#L32) · [Original census](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/reproduce_finding.py#L185)

For an orthogonal binary pair \(X,Z\) the X logical space is \(Z^\perp/X\) and the Z space is its paired dual. Six ordered CNOTs in a common CSS basis generate \(GL(3,2)\). The equivalence here concerns row spaces under physical permutation and global X/Z interchange. Signs, arbitrary local Clifford equivalences, non-CSS codes and hardware realizations lie outside the statement.

**Reduction passed** (root POST lines 13–30). A lifted order-seven logical element has a 7-primary power still acting nontrivially, necessarily of order seven on at most 15 sites. For a single cycle the complement of averaging projects onto its six-dimensional nondegenerate even space. If both projected check spaces are nonzero each has dimension at least three, so they are mutual annihilators in this space. Normalizer differences under the cycle are then checks. If one projection vanishes, all two-site pairs in the opposite sector commute, and distance forces these into the stabilizer. They span the even space. Either way, duality gives trivial action, including for degenerate codes.

Two cycles leave a fixed part of dimension \(n-12\). The two irreducible cubics of \(t^7+1\) give moving parts each isomorphic to a plane over \(\mathbb F_8\). All invariant subspaces split because the three factors are coprime. Each plane has 11 subspaces. All moving simple constituents have binary dimension three. A nontrivial action on the three-dimensional logical quotient therefore uses the whole quotient, forcing moving check dimensions to sum to nine and fixed dimensions to sum to \(n-12\).

**Finite check passed.** I inspected the original program's masks, module generators, dual-space tests and group reduction (lines 185–374). I wrote [an independent checker](B03c_check.py) using polynomial annihilators, explicit subspace sets and the full cycle-normalizer transformations on the printed witnesses. It imports no project code. In each moving plane, the nonzero orbits partition the 63 nonzero vectors into nine lines. The checker pairs the moving choices separately from the fixed choices, tests orthogonality, and tests every support of sizes one through three in both sectors, allowing low-weight stabilizers.

| Length | Invariant subspaces | Fixed pairs × moving pairs | Active ordered pairs | Distances 1 / 2 / 3 / ≥4 |
|---|---:|---:|---:|---:|
|14|605|5 × 396|1,980|260 / 880 / 840 / 0|
|15|1,936|16 × 396|6,336|664 / 2,592 / 2,856 / 224|

The two witness orbits under independent rotations, common nonzero multiplier modulo seven, cycle swap and global X/Z swap have sizes 56 and 168. Their disjoint union equals the survivor set **as row spaces**. For each witness the weight-eight Z words plus zero form a four-space with all 15 distinct nonzero columns. Together with all ones they generate Z. Images of an ordered basis therefore determine every possible site permutation preserving Z. The checker tests all 20,160 invertible basis changes, retains X-preservers and computes their action via the printed dual logical bases.

| Labelled orbit | Physical group | Logical image | Sector distances | Disjoint weight-four pairs in sectors (1,2) / (1,4) |
|---:|---:|---:|---:|---:|
|56|168|168|4 / 4|12 / 12|
|168|7|7|4 / 4|14 / 15|

The differing logical orders prevent any merger by unrestricted permutations or duality. Only the first realizes all \(168=7\cdot6\cdot4\) logical matrices. The checker also scanned all \(2^{15}\) masks per normalizer, verified the paired bases, and confirmed equality of all 64 labelled ordinary Pauli spectra and both complete stabilizer spectra. The differing mixed counts are an independent obstruction for the second witness.

**Remaining gap.** None for the stated finite theorem under ordinary computer-assisted proof standards. The row-space census is outside the scope of the two Lean files as recorded in [root POST line 69](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/POST.md#L69). I did not run Lean. The exact computation can be rerun in this study directory with `python3.12 -B B03c_check.py`. The [contract](B03c_contract.json), [validated manifest](B03c_run/manifest.json) and [output](B03c_run/stdout.txt) record a completed deterministic run under CPython 3.12.16 on macOS arm64, 2.29 s, no truncation or sampling. The original checker was read, the independent checker executed.

## Prior art and scope of the search

- **Known verbatim for the minimum lengths.** Jin Ming Koh et al., *Entangling logical qubits without physical operations*, arXiv:2601.20927v1, [§§III.1–III.2 and Table 2](https://arxiv.org/html/2601.20927v1#S3.T2), give 14 and 15 for three qubits and distances three and four. The catalogue ends at 14 and the larger-code SAT search establishes parameter results. Its length-15 entry supplies no uniqueness count.
- **Partial or adjacent result only for B03b.** Rui Mao, Weixiao Sun and Shengyu Zhang, *Phantom Codes: Hardness, Rate Optimal qLDPC Constructions, and Distance Limits*, arXiv:2609.16542v1, [Definitions 2.1–2.2](https://arxiv.org/html/2609.16542v1#S2.Thmtheorem1), use precisely these logical actions. [Theorem 1.2](https://arxiv.org/html/2609.16542v1#S1.Thmtheorem2) gives fixed-distance qLDPC families with logarithmic logical dimension. Their [Lemma 5.15](https://arxiv.org/html/2609.16542v1#S5.Thmtheorem15) assumes actual distance strictly above the weight budget. It cannot supply the two minima. B03b does not answer the high-distance attainability question in [Problem 6.2](https://arxiv.org/html/2609.16542v1#S6.Thmtheorem2).
- **Partial or adjacent results only for both.** Arthur S. Morris and Daniel Malz, *Constraints on phantom codes from automorphism group bounds*, arXiv:2604.15111v1, [Theorems 2 and 4](https://arxiv.org/html/2604.15111v1#Thmtheorem2), bound length and classify CSS equality at \(2^k-1\), which for \(k=3\) is seven. [Koh et al., *Achieving the limits of automorphism gates*, arXiv:2609.19250v1, Theorem 13](https://arxiv.org/html/2609.19250v1#Thmtheorem13), give the stabilizer permutation bound \(2^k-1\). [He et al., arXiv:2607.12948v1, Theorem 3](https://arxiv.org/html/2607.12948v1#Thmtheorem3), concern hypergraph products.

I found no exact prior statement of the two-regime minimum or the length-15 uniqueness result in this bounded sweep. I searched English web and arXiv full-text results for combinations of “phantom codes”, “logical CNOT”, “15,3,4”, “CSS”, “uniqueness”, “permutation”, “classification”, “minimum length”, “projective lines”, “check weight” and “qLDPC”, including a post-September pass. A second pass screened the titles of [36 OpenAlex citations of Koh](https://api.openalex.org/works?filter=cites:W7126182563&per_page=100) and [one of Mao](https://api.openalex.org/works?filter=cites:W7213412706&per_page=100). The latter [explicitly uses multiple blocks](https://arxiv.org/html/2609.37699v1#S1). Selected other leads included [small-code optimization](https://arxiv.org/abs/2604.01282v1), [SAT design](https://arxiv.org/html/2608.23460v1) and [automorphism algorithms](https://arxiv.org/html/2612.29357v1). This was a title screen with targeted primary-source checks. Index lag, terminology and unread papers limit any priority inference.

### Revision record

Independent subagent review of the live local files, with SHA-256 revisions below. The mathematical reduction is shared with the submitted proof. The independent implementation tests its finite consequences.

| File | SHA-256 |
|---|---|
| sharp/POST.md | `d87dc1fd6a2694cc715bc04280fa61a165911b6f3aec82c8cbeda8e7cff88a4f` |
| symplectic/POST.md | `11525ba254550b065e40c02e79f17a14ef2a86f8e2d6e46642dff151ff6ff1ed` |
| POST.md | `f8a4fe8047c0e894219135c24044645b0560ef68f52e655fd8d1d2491a2f2f78` |
| reproduce_finding.py | `d9b75bd208f7686199d455d5c2cd9d237beda81a3b5a4ef5be654b7d92f95a0c` |


<div id="Integrity"></div>

# Archive and formal verification

## Historical source recovery

Seven new binaries totaling 630,740,080 bytes are in [packets](packets). Each is named by its expected Git object identifier. I recomputed the Git blob digest using its length header and exact bytes, decompressed each archive through the end, and recorded the paths, sizes and SHA-256 hashes. The seven archives contain 11,122 file occurrences but only 1,740 distinct file digests. Their contents have substantial overlap. All seven were negative for the separate October target strings. With the seven first recovered earlier this closes **14 of 14** known Git packet objects, totaling 17,201 member occurrences. [Combined receipt](PacketReceipt.csv) · [Extractor](packcheck.py) · [Range recovery](ranged.py) · [Receipt log](packcheck.log).

I separately streamed the contents of two mounted archives, expanding inner gzip objects and testing their SHA-256 names when applicable. This reads inside the content-addressed files missed by a filename-only pass. The Obelisk_real stream yielded 123,010 gzip payloads. An equal number of AppleDouble metadata sidecars had gzip-like suffixes. All gzip decoder exceptions came from these sidecars. The scan covered 26,584,622,089 bytes of payloads and other regular data. The consolidated export yielded 17,410,422,308 bytes across 473,444 regular entries including metadata. There were 239 and 113 matches respectively for filenames, archive identifiers or textual references. These counts include repeated references. A text or digest search cannot exclude a target inside an unrelated nested compressed or encoded payload. [First matches](October-hits.jsonl) · [Second matches](Consolidated-hits.jsonl) · [Scanner](oct.py) · [Additional 63,041-member Hermes listing count](hermes-tar.txt).

**October handoffs.** The retained inventory in object 7f3309dee5… identifies a 12,479-byte earlier Markdown file with SHA-256 `4c85ae3995c104df3c0d9b796cfb1b5f4fc9b75926986de961b5ae6251bbcfcd`. The inventory marks the item outside its retained set. This was the philosophy archive member. Its size does not even fit the later reported 13,138-character reread if that count was exact. We cannot silently identify it with the final handoff. The known completed ZIP digest 548a4848… surfaced in nine reference-bearing objects. No matching original ZIP was recovered. [Original inventory record](locate.txt) · [Hash scan](sizehunt.py) · [Prior primary-message and fragment evidence](../frontier-second-pass-20261220/work/recovery/october-hermes-object-receipts.tsv) · [Surviving section references](../frontier-second-pass-20261220/work/recovery/october-open-items-anchor-receipts.tsv).

Unrecovered are the October 13 completed packet's OPEN-ITEMS.md and the handoff packet's REMAINING-SCOPE.md and JSON. The 166-turn dialogue and the coverage record identify the project and remaining scope. They do not prove byte recovery. The seven results reviewed here have their own source texts independent of those files.

## Lean 4.36.0

Ran direct Lean processes with the existing imported libraries and a local output tree. No Lake build or change to frozen sources. The [ledger](Proofs.csv) gives process status and noninternal theorem-entry counts including automatically generated declarations. Counts cannot be read as counts of mathematical results.

* **469,333-byte revision.** The [exact changes](ExactChanges.diff) to the joined file are proof-script changes. The [prefix](HelixPrefix.lean) and [tail](FinalTail.lean) split the file at line 2,400. The prefix has 208 checked entries, the tail 186. The repair resolves list folds, a rephrased hypothesis, cost unfolding and the incorrect List.nil_reverse name. The original file still has errors. [Replay driver](replay.py).
* **633,921-byte revision.** Splitting after line 909 passed the [first part](Large0.lean) and exposed substantive errors in the [next part](work/lean/Big/Large1.log). At original lines 1168 and 1194 the masks in dot10_t10z3 and dot10_t10x2 are 368 and 804. The checks actually applied are 337 and 773. For mask 368 take bits 5 and 8, giving 288. For 804 take bits 5 and 9, giving 544. Each gives false dot parity, satisfies the auxiliary equality and violates the conclusion. [Two formally checked counterexamples](Counter.lean) · [Their dependencies](work/lean/Big/Counter.axioms). Changing tactics alone cannot repair a false statement.
* **Historical lookup theorem.** I extracted the [original 20-bit table](OriginalTrie.lean) intact and [compared it](Bridge.lean) to the accepted 16-bit table with sixteen packed sign cases per leaf. The [semantic proof](Equivalence.lean) shows agreement on every token and derives the original table's optimum for every valid two-qubit Clifford, with a word of depth at most 18 and a lower bound against every competing word. [Axioms](work/lean/Bridge/Equivalence.axioms). A [separate parser](tables.py) compared all 11,520 keys, costs and depths with zero discrepancies. This salvages the main theorem without validating the incorrect auxiliary lemmas or every historical declaration.
* **Other diagnostic files.** Keep the earlier 29 direct successes among 35 old nonpasses, two checked scratch repairs and two checked successors separate. The broad file hash scan did not find the old AdjointSewing.lean or MomentumZeroFullTest.lean exact hashes. Their checked successors remain the evidence. Historical inputs and current revisions differ in some cases. [Historical register](../frontier-second-pass-20261220/Historical.csv) · [Earlier proof receipts](../frontier-second-pass-20261220/Proofs.csv).

## Independent evidence and search cutoff

Separate reviewers worked from the underlying sources for S1, noisy parity, S2/S10, B03a, B03b/c, external coding dependencies and the proposed stronger construction. Independence here concerns derivation and source selection. The reviewers can share model errors. The mathematical arguments are written proofs except where a particular kernel or computation is identified. Source status and priority are different questions.

I refreshed the ten-category arXiv submitted-date query for December 18 at 20:09 UTC to December 20 at 20:09 UTC. It returned zero publicly indexed items, versus 352 for the immediately preceding interval. [Query URLs](recent.log) · [Window](now.xml) · [Control](control.xml). The publication window was incomplete. There is no basis for claiming that an unseen Sunday release has been cleared. The earlier Google Scholar verification challenge and MathSciNet login are not evidence of novelty. The linked primary papers and accessible literature searches support scoped comparisons only. The seven dossiers concern ordinary mathematical and quantum information results.

Direct repeat requests to Google Scholar and MathSciNet both returned HTTP 403. The zbMATH response code 404 for phantom codes means the query succeeded with no matching entry. [Access receipts](indexcheck.log).

The direct [zbMATH web searches](zb.log) returned 403. The [open API queries](zb-api.log) succeeded, including seven quantum soft-covering records, five on Wyner common information and one quantum weight reduction result. [Returned titles and record numbers](zb-hits.csv). The absence of the known phantom code paper from this title search shows the limits of this source for 2026 preprints. Separately, the historical digest search covered 150,453 Lean file occurrences and 27 size-matched candidate text records across the listed roots, with no exact match for the two missing Lean sources or the 12,479-byte record. [Scan counts](sizehunt.log). The independent checks of the [finite shell distributions](shellcheck.py) and [spin polynomial](quantum-test.txt) are included.

The [clean replay](replay.log) compiled all five modules from source in a fresh directory. It used the installed Lean 4.36.0 toolchain and existing read-only Obelisk dependency libraries. The [final axiom report](work/lean/Clean/Equivalence.axioms) lists only propext, Classical.choice and Quot.sound for Legacy.historicalOptimal. [Complete validation](Validation.txt) · [File digests](SHA256SUMS).


