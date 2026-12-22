# What survives when the observer is inside the boundary?

18 December 2026 · [Operator and finite checks](check.py) · [Lean lemmas](Star.lean) · [Native Obelisk replay](native.py) · [Reproduction and scope](Evidence.md)

**One nonzero answer forces a star** if every pair of three-qubit sites can be asked the original sharp question and every answer must remain simultaneously correct on the same sites. Any site may be the center. The leaves already have room for the observer’s memory. One can store, compare and reverse the readings in a closed finite system, including in a single state invariant under the allowed moves.

This is a result about a particular observable and a particular requirement on the records. Change either and the geometry changes. A circle in the [previous network study](/Users/will/Developer/obelisk-v7/research/v7/maudlin/Network.md) came from optimizing mean signals on separate copies. Here an exact joint record on one copy has a different shape.

The connection to Maudlin is operational. The perfect GHZ correlations he discusses supply a score that the same registers can be asked to deliver. His argument concerns locality under independent settings. The overlap operators, joint record condition and internal gates below are additional choices in this study. [Maudlin, *The Great Rift in Physics*, pp. 23–27](https://arxiv.org/pdf/2503.20067#page=23)

**A stronger conclusion with fewer demands.** If only some pairs have certain nonzero answers, those pairs already form disjoint complete bipartite components. Three successive certain + readings force a fourth + closing the square. See the [path theorem and its error bound](Closure.md).

## 1. The question on one system

Use n ≥ 3 unordered sites. A pair ij and a pair jk literally use the same register j. The indices label sites and the order of the two factors fixes the sign convention. No location, metric, clock, order of visits or optimization is supplied. Each site has three qubits with

    M = (ZZZ − ZXX − XZX − XXZ)/4
    D = (ZZX + ZXZ + XZZ − XXX)/4
    B = IZI
    W_ij = D_i B_j − B_i D_j = −W_ji
    win = 1/2 + Σ_i ⟨M_i⟩/(2n).

A sharp answer is an eigenvalue of W, including zero. A full persistent record means that conditional on a memory value, a fresh test of each named W on the returned registers would give the stored answer with certainty. This property is required simultaneously, including when the register belongs to several pairs. Every outcome counts. With a coherent memory, use its orthogonal record subspaces in place of conditioning by an external reader. The same condition holds for a mixed branch by support.

Consequently each completed branch is supported in a common eigenspace. Conversely the span of all common eigenvectors is a reducing subspace on which the tests are commuting and can control reversible writes. Call this span Hc. It is the largest subspace of this kind by simultaneous diagonalization. This does not promise a calibrated readout of arbitrary inputs outside Hc. A device that first discards the input and sets a star by fiat has not measured that input.

A stronger demand is to implement every sharp marginal on **all** inputs with compatible records. Then the original projections must commute. Indeed joint effects G_ab satisfy 0 ≤ G_ab ≤ P_a,Q_b, so P_a Q_b = G_ab = Q_b P_a by summing over the orthogonal marginals. The converse uses products of the projections. This is the standard sharp-observable criterion. [Heinosaari and Wolf, §2.5](https://arxiv.org/pdf/1005.5659#page=5)

There is also a weaker demand, to maintain some capacity to tell states apart, regardless of which questions survive. Sections 6–8 give different answers for these different demands.

## 2. Why the original sign forces a center

Let g=(|000⟩−|011⟩−|101⟩−|110⟩)/2, h=Dg, e=Bg, f=Bh. Use the same letter for a subspace and its orthogonal projector when acting on vectors.

    P = span{g,h} = D²,     F = B P B = span{e,f}
    K = P + F,              R = I − K,      C = B R.

The four displayed vectors are orthonormal. On K, D exchanges g,h and kills e,f. B exchanges g,e and h,f. M is diagonal (1,−1,0,0). On R, D=M=0 and B has two copies of each sign. These identities follow by multiplying the three-qubit matrices. In particular K and R are preserved by every W. The pair spectrum is 0 with multiplicity 40, ±1 with eight each and ±√2 with four each. The [earlier spectrum correction](../Review.md) is decisive here. It is exactly the ±1 sector that carries the active stars.

For distinct i,j,l the overlap calculation is

    [W_ij,W_jl] = [B_j,D_j] W_il
    [B,D]†[B,D] = K
    [W_ij,W_jl]†[W_ij,W_jl] = K_j W_il².              (1)

Expand the two products. Terms involving only B_j or only D_j cancel. On K the commutator [B,D] squares to −I, and on R it vanishes.

**Theorem.** Every nonzero complete joint record is a signed spanning star. Every center and every assignment of its n−1 signs occurs. There are 1+n·2^(n−1) distinct records counting the all-zero record.

**Proof.** Decompose by the subset of sites in K, with k its size. Each nonzero component of a joint eigenvector has the same answers. In one such sector commutators kill the vector. Equation (1) therefore kills every answer with a third K site outside its endpoints.

* k=0 gives only zero. For k≥3 every pair has a third K site.
* k=2 leaves just the pair of K sites as a candidate. There is at least one R site. Every mixed edge has zero answer by (1), but for i in K and j in R, W_ij²=P_i. Hence both K sites lie in F. The candidate pair vanishes too.
* k=1 leaves a single center c. On its P component all W_cj=D_c B_j have unit square and commute. On its F component all vanish. P and F cannot both contribute to a nonzero joint eigenvector.

To realize a record take a D sign d=±1 at the center and B signs c_j=±1 in R at the leaves. The answers from the center outward are d c_j. This also shows that the individual factor signs are ambiguous up to a common flip. The signed answers give no causal direction. ∎

No center has to be selected in the law. The coherent equal sum over choices of the center, with g there and the same R state elsewhere, is permutation invariant. The orthogonal role sectors make the center conditional on the record. The theorem determines a shape, with no rule choosing one realized alternative from a superposition.

**Remove the complete menu.** In an arbitrary menu an active ±√2 edge must be an isolated component of that menu. In fact at either endpoint of such an edge the P probability is 3/4, as seen from the four extremal vectors in §7. A neighboring test, even one answering zero, would by (1) require W on the opposite pair to vanish, since the shared site is K. If the other neighbor is R this forces P probability zero at the opposite endpoint. If it is K, a vector in the kernel of W on K⊗K has no P⊗P part and equal norms in P⊗F and F⊗P, hence P probability at most 1/2. To see the latter, W is injective on P⊗P with image in the two cross spaces, and the cross spaces map by separate isometries to P⊗P that must cancel. Both cases contradict 3/4.

All other active edges connect K to R. Thus in any connected menu on at least three sites the nonzero support is bipartite. Conversely every bipartite graph occurs as a fully active menu by putting D eigenstates on one side and R sign states on the other. A four-cycle with both diagonals unavailable is an explicit counterexample to an unconditional star. The full-menu star is a restriction imposed by potential comparisons, including ones that will answer zero.

## 3. Stability and the exact size of the compatible space

Define two positive operators. Use unordered endpoint pairs and count each possible middle site once.

    E = Σ_{i<l} W_il²
    A = Σ_{i<l} Σ_{j≠i,l} [W_ij,W_jl]†[W_ij,W_jl].
    Π* = Σ_i P_i ∏_{j≠i} R_j,    Πc = projector onto Hc.

Then in positive operator order

    (n−2)(I−Πc) ≤ A,
    0 ≤ E − (n−1)Π* ≤ n A/(n−2).                       (2)

Both upper controls have optimal constants. They hold for every density matrix after taking expectations. In particular, the common kernel of the commutators here equals Hc. For general families of observables that last inference requires a proof.

In a sector with k sites in K and r=n−k in R, write X=r Σ_{i in K} P_i for the mixed contribution and Y for the sum on K pairs. Directly from (1),

    E = X+Y,                 A = (k−1)X + (k−2)Y.

When k=0,1, A vanishes and E=(n−1)Π*. For k=2, the two-site inequality W_il² ≤ 2(P_i+P_l) gives Y ≤ 2X/r. This inequality follows by splitting into P⊗P, the cross spaces and F⊗F. The squared operator there is respectively 2I, twice a projection and zero. Thus E ≤ n A/(n−2). For k≥3, E ≤ A. With k=2 take (h⊗e−e⊗h)/√2 and R leaves. X=n−2 and Y=2 attain the ratio. This vector also attains the first gap in (2).

For the gap, if k≥2 and r≥1, A≥(k−1)r Σ P_i. Its kernel consists exactly of all F on the K sites. Since (k−1)r ≥ n−2, the gap follows in these sectors.

It remains to analyze all K. Diagonalize J=D+BDB at each site, with signs σ_i. The two basis vectors per sign are (g+σ_i h)/√2 and (e+σ_i f)/√2, called flags 0 and 1. Here D=σ_i N with N=diag(1,0) and B=X_pauli. Conjugating flag 1 by the sign σ_i makes each W_il equal up to sign to w=N⊗X_pauli−X_pauli⊗N. On 00 its square is 2, on 11 zero, and on 01,10 it is identity minus swap.

With q zeros, E is q(q−1)I plus the positive graph Laplacian exchanging a zero with a one. For q=0 the one state is dark. For q=1 the Laplacian is nI minus the all-ones matrix, with just the uniform vector dark. For q≥2 the first term is at least 2. Hence the all-K kernel of A=(n−2)E consists exactly of joint-zero vectors, and the remaining spectrum is at least 2(n−2). This completes (2).

Counting the orthogonal sectors now gives

    dim Hc = (1+n)4^n + Σ_{k=2}^{n−1} binom(n,k) 2^k 4^(n−k) + 2^(n+1)
    dim im Π* = 2n·4^(n−1).

At three sites, exact rank elimination from the full 512-dimensional matrices gives 320 compatible dimensions, split into 96 active and 224 joint-zero dimensions.

**A directly interpretable error guarantee.** Given memory branches with real labels a_e in [−√2,√2], set δ equal to the sum over edges of the mean squared deviations ⟨(W_e−a_e)²⟩, averaged over branches. For one branch replace each commutator by [W_e−a_e,W_f−a_f]. Its squared norm on a unit vector is at most 16 times the sum of the two squared deviations by the triangle inequality and the norm bound 2√2. Each edge occurs 2(n−2) times. Therefore

    1−tr(ρ Πc) ≤ ⟨A⟩/(n−2) ≤ 32 δ.

Here ρ averages the returned branches. The last factor is a sufficient estimate. No claim of optimality is made for 32. Small total error controls weight outside the compatible space. A separate lower bound on E is needed to infer a nonzero star weight from (2).

## 4. The sharp cost in GHZ correlations

On Hc the number operator ΣP_i is at most one. This follows sector by sector from §3, including q≤1 in the all-K kernel. Since M_i ≤ P_i,

    win ≤ 1/2 + 1/(2n).

Equality is possible even for the all-zero record. Take the normalized uniform sum of strings with one g and all other sites f. On any pair the two terms with g there give opposite h⊗h images under W, and all other terms vanish. The sum of the M scores is one.

For a **nonzero completed signed record** the win is exactly 1/2. All leaves have M=0. The center M anticommutes with W on every incident edge, so its expectation in a definite nonzero eigenspace vanishes. This works for arbitrary entanglement with internal memories. In a coherent superposition of different records it applies after restricting to each orthogonal memory value and averaging, provided that scoring the sites does not coherently erase the record. The explicit tags of §5 have this property.

Thus with probability p of a nonzero completed record,

    win ≤ 1/2 + (1−p)/(2n).                               (3)

Mix the joint-zero extremizer and any definite signed star in the given weights to attain (3). This is a bound on states with reliable records, not a claim that every source can be converted into the attaining ensemble. If the probability of incorrect answers is small, §3 also gives the unconditional bound win ≤ 1/2 + [1+(n−1)tr(ρ(I−Πc))]/(2n), since ΣP_i preserves Hc and is at most n elsewhere.

This settles an important distinction. Perfect original GHZ performance and sustained exact overlap signs cannot be simultaneous properties of these registers. A reversible use of memory can restore coherence by relinquishing the record. Keeping the full record has a cost.

## 5. Put the observer inside the triples

Here is a construction with no ancillary Hilbert space beyond the n triples. Work in the active star subspace. In R each eigenvalue of B has multiplicity two. One may use this degeneracy as a tag qubit. In each row use the two vectors in order as tag 0 and tag 1, with normalization 1/√2.

| Leaf B sign | tag 0 | tag 1 |
|---|---|---|
| + | 000 + 101 | 001 − 100 |
| − | 010 + 111 | 011 − 110 |

In this table the bit strings denote computational basis kets. Both vectors in each row are killed by D and M. Flipping the tag leaves the leaf sign intact. At the center use (g+d h)/√2 with d=±1. Define the sign bit s_j=(1−d c_j)/2. The pair gate writes

    tag_j ↦ tag_j XOR s_j.

It is controlled on P at one end and R at the other, with the P end taken first. Extend by identity outside those two role arrangements. On the star subspace the controls are unchanged in every branch. All such writes commute, and each is its own inverse. They preserve the full set of sharp W answers there. The gates also act linearly on superpositions and entangled inputs. The observer is the set of tag degrees of freedom and their controlled interactions. The roles, tag basis and gates are supplied physical capabilities.

With the tags initially zero, all n−1 signs can be held simultaneously. The center is readable by the K/R projectors. Given the center, each of the 2^(n−1) sign strings can occur. Thus any **separate, perfectly readable sign memory** for that center needs at least 2^(n−1) dimensions. The n−1 leaf tags attain exactly this cost. A self-contained pointer encoding the center as well would have to distinguish n·2^(n−1) active alternatives. Merely keeping the signs in the original eigenstates is a different resource convention.

For a center initially in g with two positive leaves and ready tags, coherent reading changes the state in the three relevant binary coordinates from

    (|+;00⟩ + |−;00⟩)/√2   to   (|+;00⟩ + |−;11⟩)/√2.

Here ± is the D basis. The signs now have two agreeing records. The center's probability of g drops from 1 to 1/2. Reading in the opposite order gives the identical joint state. Unwriting both restores g and both zero tags exactly. The [native receipt](response.json) checks the reduced density matrices, including their off-diagonal entries. This is coherent reversal. Any record leaked outside the reversed system would have to be included in the reversal.

### A use of the answer with no distinguished first event

For a static example take six sites with one center and five leaves. Assign the five available tags to two availability bits a,b, two pointers x,y, and a work bit z. The two queried signs s,t belong to two distinct leaves sharing the same center. Each can vary independently. The choice of which tags do this work is extra wiring.

For fixed signs use the normalized, positive-amplitude state

    |Φ_st⟩ = (1/2) Σ_{a,b∈{0,1}} |a,b, a s, b t, (a s) XOR (b t)⟩.

Keep the center and all leaf data in their own registers. The formula extends coherently over those data. Define a reversible gate V which adds x XOR y to z modulo two. One allowed move is V, flip a and add s to x, V. The other is V, flip b and add t to y, V. These are two involutions conjugated by the same V. They commute and independently permute the four terms of Φ. Equivalently the state satisfies both fixed point equations, without any clock variable or preferred order of moves.

Conditioned on a=1, x answers the first question. Conditioned on b=1, y answers the second. When both are available z gives their disagreement. The gate computing z uses the pointers alone. In particular the response is sensitive to a change of one sign even with the other held fixed. The whole orbit allows arbitrary repetitions and undoing without fresh states. The static correlation and the algebra of possible reversible moves are separate statements. An actual succession of events, an autonomous choice to act, or a single experienced outcome does not follow from the fixed point equations.

### Where the resource enters

The ready-tag version needs an initial low-entropy resource once. The static version needs appropriate correlations instead. With a maximally mixed, uncorrelated tag, either controlled permutation leaves its conditional state maximally mixed, so the tag tells the two signs apart with probability at most 1/2 for equal priors. More generally the globally maximally mixed state is invariant under every closed unitary. Thus the gates do not generate usable records from arbitrary states.

An exact new history of m independent binary answers needs at least 2^m orthogonal states if all previous answers must stay recoverable. In dimension d one can keep at most floor(log₂ d) such bits. Reuse works here because the gates can recompute answers and undo storage. This counting argument does not rule out an indefinite stream of outcomes when old answers may be forgotten. Nor does the construction repeatedly distinguish arbitrary nonorthogonal states. Their inner product would have to equal zero if a unitary wrote perfectly distinguishable pointer states for them.

## 5a. A comparison using only the original W interactions

The preceding tag gates require control over a degeneracy. The algebra generated by B,D,M and W is scalar on each two-dimensional R sign space at that site. It cannot flip those tags. There is a more economical operation available **without any such control**.

Use one P center c and two R leaves a,b. Let s,t be the two B eigenvalues on the leaves. Keep the leaf multiplicities arbitrary. On this sector

    W_ca = s D_c,       W_cb = t D_c,       W_ca W_cb = s t I.

Thus the relative sign of two overlapping boundaries is an observable of the leaves alone. The unknown center sign cancels. Allow the reversible couplings U_j(θ)=exp(−i θ W_cj). These gates are an operational choice, not a Hamiltonian inferred from Obelisk. Each preserves every W on this sector. The angle is a gate parameter. There is no elapsed-time variable in this specification.

At θ=π/4 the two gates in either order give

    U = (I−i W_ca)(I−i W_cb)/2
      = I            if s and t disagree
      = −i s D_c     if s and t agree.

Only the restriction to the star is used in the product formula. With g at the center, disagreement leaves g there. Agreement produces h up to phase. Equivalently

    U† M_c U = − W_ca W_cb M_c.

The sign of the center’s GHZ score itself records the relation. The leaf data can be in superposition. The center then coherently records the two alternatives and the phase in the formula matters. U† restores the entire initial state, even when entangled with other untouched systems, provided there is no residual copy of the answer outside the reversal. A single site's two orthogonal alternatives suffice for one comparison. One dimension would not suffice. All 32 basis vectors in the three-site P⊗R⊗R sector were checked in 512 computational coordinates in [parity.py](parity.py).

The center g is a ready state. It is a superposition of D signs. This reads the *product* of two W signs even when neither sign individually has a definite value. It is the first way here to carry out a nontrivial inquiry without access to the otherwise unused leaf memory. The result compares conditional configurations. It cannot assign chronological priority to one coupling.

### Exactly what can this center learn?

Fix m≥2 R leaves with signs c_j, and allow any word of these single-edge gates with arbitrary angles. The terminal test is M on the center, starting in g. The commuting gates add their angles for each leaf. In a branch of definite leaf signs the g probability is

    cos²(Σ_j θ_j c_j).

For a deterministic answer for every input string, every signed sum must belong to (π/2)ℤ. Taking differences at one leaf and then the all-plus sum shows that θ_j=k_j π/4 for integers k_j with even total sum. Those conditions are also sufficient.

Write c_j=(−1)^b_j and use 1 for the h outcome. The bit is

    (Σ_j k_j)/2 + Σ_j (k_j mod 2) b_j    modulo 2.

Thus all and only parities of **even** subsets, with either constant offset, are attainable. For sufficiency take the indicator vector of the subset and add 2 at one position if needed to flip the offset. This class has 2^m distinct functions. The [enumeration](runs/parity/stdout.txt) confirms the counts through five leaves. The argument works for all m.

In particular, these deterministic queries distinguish leaf strings exactly up to simultaneous reversal. A spanning tree of m−1 pair parities recovers the entire split into agreement classes up to exchanging the classes. Fewer binary answers cannot separate 2^(m−1) classes. This is the minimum **number of binary questions** for definite strings. Reusing one center does not store their entire transcript. Storing it requires m−1 bits. Controlled access to a leaf's own B sign would supply the missing absolute sign with one more bit.

This classification assumes an M readout, a g start and the indicated commuting gates. For example, observing a phase-sensitive center observable changes the question. There is no inference here that every physically available instrument must identify a string with its negative.

## 6. Keep every input, change the question

Now insist on the same sharp spectral question f(W_ij) at every pair for **arbitrary** initial states. Pick labels that distinguish precisely the desired outcomes. There is an exact classification.

    All pair records coexist  ⇔  f(0) = f(√2) = f(−√2).

The labels on ±1 are free. To prove necessity, restrict three sites to J=+1 inside K. On the two flags of §3, W becomes w. Any real-valued spectral label here has the form aI+bw+cw². In the commutator on 12 and 23, the entry with row 001 and column 010 is −b²−c². Hence b=c=0. Apply to individual event indicators if the labels are abstract. For sufficiency the finest surviving observable is

    T_ij = 2W_ij − W_ij³ = D_i C_j − C_i D_j,
    T_ij² = P_i R_j + R_i P_j.

Indeed this polynomial keeps ±1 and sends the other three eigenvalues to zero. The local D,C commute and annihilate one another. Every T is therefore obtained from one simultaneous local spectral decomposition. Copying compatible labels to internal ready registers is possible with enough memory. The R tags of §5 alone are not asserted to suffice in every sector.

The joint label at a site is (d_i,c_i) in {(±1,0),(0,±1),(0,0)} corresponding to P,R,F. The actual pair reading is the determinant

    t_ij = d_i c_j − c_i d_j.

Therefore its support is a complete bipartite graph between the P and R sites, with F sites isolated whenever a hit occurs. All signs on edges from P to R are a product of endpoint signs. Each rectangle has positive sign product. Conversely, on a complete bipartite support the positive-rectangle condition suffices. Fix one vertex sign, recover the opposite side, then the remaining vertices. A rectangle verifies every unused edge. Every such assignment is physically realizable by local eigenvectors.

For m nonisolated sites there are 2^(m−1)−1 unordered nontrivial splits and 2^(m−1) independent choices of the resulting sign pattern for each split. The latter count is the number of patterns, corresponding to m−1 independent bits. Swapping the split can be offset by flipping one part's signs. Hence the total number of records is

    1 + Σ_{m=2}^n binom(n,m)(2^(m−1)−1)2^(m−1).

| Sites | Nonzero original W records | All T records including zero |
|---:|---:|---:|
| 3 | 12 | 19 |
| 4 | 32 | 117 |
| 5 | 80 | 661 |
| 6 | 192 | 3,543 |

For a known nonempty support, a spanning tree is a minimum choice of sign probes. Fewer than m−1 leave some component's vertex signs free to flip, changing an unqueried edge. If a fixed list of probes must work over all supports, every edge is indispensable because a single edge can be the whole support. For unknown raw star centers every edge is likewise indispensable in a fixed list, since its leaf sign can be changed independently when its endpoint is the center. With a known center one needs just n−1. These are different probe conventions. At n=4 both native engines find six required fixed probes in each unrestricted family, and exactly four minimum three-probe choices on a fixed 2-by-2 support.

On the original all-K preparation sector T is identically zero. This explains why switching to T alone cannot answer the original orientation question on the old states.

### Two sharp cost laws

Let ℓ be a budget on the mean GHZ failure probability on the returned sites after a complete persistent read. Let b be the minimum, over unordered pairs, of the probability that this pair reports active. These are branch probabilities from one global state. No frequency estimation from repeated copies is implied. Allow internal orthogonal records and optimize over states.

For **signed T** the maximum b is

    min(1,2ℓ) floor(n²/4) / binom(n,2).

On an incident site M anticommutes with T, so the conditional score vanishes on a nonzero edge. Isolated sites then belong to F, where M vanishes too. Thus every nonempty record costs 1/2 loss. It contains at most floor(n²/4) active pairs. Averaging bounds the worst pair. Attain this by using the all-g state for the empty alternative and uniformly permuted balanced bipartitions with probability min(1,2ℓ). One may superpose orthogonal record alternatives. The averaged cost is the same.

For **activity alone**, read T². This commutes with every M. Put x=min(2nℓ,floor(n/2)) and let h interpolate the integer values h(k)=k(n−k) linearly. The optimum b becomes

    h(x) / binom(n,2).

Indeed refine by P,F,R, which does not change these statistics. With r sites in R the loss is at least r/(2n), and the active count is at most r(n−r). Concavity of the interpolation and its maximum at the balanced split give the bound. Attain it by using the adjacent integer values of r with mean x, randomizing which sites are R, and placing g on all others. A separate pointer can record the support while respecting the GHZ test. A record of *which sites meet* and a record of *which sign they see* have different physical costs.

## 7. Why a weak report does not automatically avoid disturbance

One could ask for just the old mean on a neighboring pair to survive, without insisting on compatible sharp records. There is a separate obstruction here.

**Claim.** For a report whose effects are spectral functions f(W_12) on the full input space, exact preservation of the mean of W_23 on every input forces every effect to be scalar. Allow arbitrary joint instruments, private randomness, feedback and discarded auxiliaries. The output must include the registers on which W_23 is tested. No postselection.

For every Kraus component of the full process, the extreme eigenspaces of W_23 must each map into themselves, since an average cannot equal the spectral maximum or minimum otherwise. Thus the cross block between the two input extremes of every report effect must vanish.

For a,b in {g,h}, let U_± have columns (|ab⟩ ± W|ab⟩/√2)/√2. They span the extremes. Direct application of D,B gives

    U_+† U_− = 0,
    U_+† (P⊗I) U_− = I₄/4,
    U_+† (D⊗I) U_− = (X_pauli⊗I₂)/4.

The diagonal blocks of either local P are 3I₄/4. These are exact identities on the full pair space. Denote f(0) by a₀ and compress site 1 of the effect in three ways.

1. A positive B eigenstate in R gives f(−D_2)=a₀I+uP_2+vD_2. Linear independence of the two nonzero cross blocks forces u=v=0. This sets f(±1)=a₀.
2. On K⊗K the effect is a₀I+bW+cW² by interpolation. Site 1 in e gives a₀I+cP_2, forcing c=0. The first step already handles site 2 in R.
3. Site 1 in (g+e)/√2 gives a₀I−bD_2, forcing b=0.

This proves the claim. For a problem restricted throughout to all K, steps 2 and 3 alone apply. The argument does not require any particular measurement implementation.

For the earlier binary effect (I+W_12/2)/2 the conclusion is quantitative. Set site 1 to (g+e)/√2. On sites 2,3 use u=U₊(g,g) and v=U₋(h,g). The absolute cross entry of the reported ±1 mean W_12/2 is 1/8. On the outputs make the binary test (I+W_23/√2)/2. Let ε be the larger of the two errors in recognizing the extreme inputs. Group the joint effects of both reports by the second bit. Positivity and Cauchy–Schwarz bound the cross entry by the overlap of the square roots of the two second-bit distributions. For ε≤1/2 that overlap is at most 2√(ε(1−ε)), by maximizing over both error probabilities between zero and ε. Hence

    ε ≥ (1−√(63/64))/2.

The bound is automatic for ε>1/2. Some input therefore has absolute W_23 mean disturbance at least √2(1−√(63/64)). This lower bound is not asserted to be tight. The earlier six-qubit example asks for retention on the same pair and for just two prepared states. There is no conflict with its positive result.

## 8. A distinction that can survive even in the original K sector

The answer depends on **what** the boundary may ask. The local J=D+BDB from §3 commutes with B and D everywhere. In particular J_i and J_i J_j commute with the full family of W observables, even in the original all-K sector, where J is a binary sign. Their spectral projections can be coherently copied to ready memory. After ignoring the pointers, the resulting projective channel preserves the expectation of every polynomial in the W family. This is unconditional preservation. Conditioning on an outcome can change an observer's predictions.

For instance in K the signs of J at all sites can give every pair a readable product, producing a complete graph of signs with positive triangle products. J_i alone needs no choice of pair geometry. This observation assumes access to those local spectral controls. Section 7 rules out reading the original pair sign this way. In the earlier states (8gg ± W gg)/√66, the means of J₁, J₂ and J₁J₂ all vanish for both preparations. The two states therefore give the identical joint J distribution while their W means are ±16/33. This is an explicit collision for that attempted decoder.

The cost recurs in another form. J anticommutes with M, so a definite incident J parity in K makes the local M mean vanish. If the desired distinction is just which sectors are present, the local K projector commutes with M as well as all W. It retains role information on the full space, and is constant on all K.

## 9. What follows for geometry and time

* The input already names subsystems and which pairs can be compared. Overlap has operational content here. With those data fixed, exact original simultaneous signs force the active star, and the finest uniformly compatible spectral labels force the bipartite support. These are incidence statements. The graph can be used to define a path count if desired. No scale or ambient metric was needed.
* Reusability alone also admits a trivial graph, the two-class parity record, or an arbitrary bipartite menu. A metric of constant distance 1 on distinct sites and the star path metric with leaf distance 2 are both invariant under every leaf permutation and leave all the displayed gates and records unchanged. No specific metric, cone, dimension or circular order follows from the record law alone.
* The two reversible moves of §5 admit the four configurations in either order, including exact returns. Their common stationary state is equally consistent with every reversed path. To infer an actual succession requires further dynamics or a rule selecting histories. To infer an arrow requires an asymmetry. The nDot comparisons make related choices explicit in their own framework, using conditional clocks and a separate rule for neighborhoods. [Time, 11 October 2026 update](https://physics.ndot.io/04-ilang-time/closing-report) · [Space, 9 October 2026](https://physics.ndot.io/03-ilang-space/closing-report)
* A physical origin of the **allowed comparisons** remains a sharper question than selecting the best-looking arrangement of these records. For a concrete obstruction, take all P eigenstates of D on one side and positive R signs on the other. Every subset of the cross edges is compatible on this state, including a path and a square. The state and the available answers on shared edges alone cannot tell which couplings are physically possible. A proposed selection law must distinguish those cases or explain their equivalence.

This is a written finite-dimensional research result. The stated sublemmas and finite tests have the separate checks listed in [Evidence.md](Evidence.md). No assertion of priority or registration in the live proof registry is intended.
