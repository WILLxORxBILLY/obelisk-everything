# Core concordance III — state geometry, local entropy and native future closure

**Scope.** Exact theorem on the historical eight-generator rank-eight bank, derived from the ten even-cancellation cases of Core Concordance I, and its actual native turn law. Uses the explicitly declared signed word lift and real scalar completion; does not postulate a Euclidean metric or a Hilbert-state postulate, and does not establish physical preparation, Born frequencies or the full continuum cone from bare otherness alone. Distinguish the algebraic trace weight below from the counted case weights of December 21.

Sources: [case-derived B and q](https://github.com/WILLxORxBILLY/obelisk-everything/blob/efc318ad6d3f026e9d13702740ee4f0e7700eb07/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md), [moving atlas](https://github.com/WILLxORxBILLY/obelisk-everything/blob/587b1d3060d05b21c7df01cc04e33b0003f304f8/new/joint-acquisition-frontier/core-concordance-v1/MOVING-ATLAS-THEOREM.md).

## 1. The local five-dimensional ball is algebraically forced

Use the two odd five-position blocks of the cancellation-derived evaluation code. In each block the five weight-four codewords are exactly the five nonzero q=0 grades. Denote their signed words by G_i, i=1,...,5. Within a block, G_i²=I and G_i G_j=-G_j G_i for i≠j. Between blocks all words commute. Product of all five is ±I with the sign fixed by the ordered word convention. Each local real algebra is M_2(H), with six-dimensional selfadjoint space span(I,G_1,...,G_5), whereas the joint algebra is M_16(R).

Let D=I+Σ_i x_i G_i, real scalars. Direct expansion, not metric stipulation, gives (D-I)²=(Σ_i x_i²)I. Since each nonidentity word has trace zero, its two spectral values are 1±sqrt(Σ_i x_i²), with equal trace multiplicities. Thus the entire positive normalized local state space is precisely the **five-ball** Σ_i x_i²≤1. The normalized trace weights of its two quaternionic eigenvalues are (1±||x||)/2. If spectral entropy is defined using these weights, H=h₂((1+||x||)/2), uniquely maximal at x=0 and zero precisely on ||x||=1. The norm is not a prior geometry; anticommuting involutions force the sum of five squares. No physical probability is inferred merely by choosing the trace functional.

A charged product G_iG_j generates the exact signed quarter-turn via R=(I+G_iG_j)/sqrt(2), fixing the other three axes and preserving the norm. General rotations cI+sG_iG_j require the admitted real scalar choices c²+s²=1; arbitrary continuous control is not supplied by the finite turn word. This is an exact local spin geometry, not identification of the historical five velocities with these five axes.

## 2. The same source generates all 4,320 real stabilizer rays

In the two five-blocks, take any bijection between the five singular grades. The five diagonal sums have q=0, are mutually B-orthogonal, and their only relation is the sum of all five equals zero. Four independent diagonal grades span a maximal totally singular subspace L of dimension four. Conversely, any maximal totally singular L transverse to both blocks is the graph of an isometry of the two minus-type rank-four quadratic spaces. Their five nonzero singular vectors span and are a simplex with all pairings one; every permutation is such an isometry. Exactly 5!=120 matchings per chart.

Choose four joint eigenvalues (sign bits), and define
P=2^{-4}∏_{i=1}^4 (I+(-1)^{s_i}J_{v_i}).
Four commuting involutions imply P²=P=P*, and its ordinary matrix trace is one because all 15 nonidentity word products are traceless. Thus P is a rank-one projector. The fifth eigenvalue is forced by the multiplication cocycle. Four bits are necessary/sufficient within one known matching: deleting any one sign read gives a two-state collision.

All maximal singular subspaces of the plus eight-space form a single O^+ orbit. The count is 2∏_{j=1}^3(2^j+1)=270 (alternatively the exact incidence count below). Original eight signed quarter-turns generate the full grade orbit, and squares yield conjugation by J_a which changes signs by B(a,·). Nondegenerate B and the original spanning actors provide every sign character. Starting from one case-derived matching, the eight signed actors generate all 270×16=4320 projectors, in a directed BFS without supplied state table; root eccentricity nine, layer counts 1,8,45,197,629,1266,1388,686,97,3. All 4320 idempotents checked by 1,105,920 exact signed coefficient products.

Using the previous moving atlas of 12,096 minimal witnesses, the 120 matchings of every chart lie in this same orbit. Every polarization appears in exactly 5,376 charts (double-count 12096×120/270). Thus the local geometry, joint rank-one geometry, and moving reference chart are generated from the same cancellation-derived word space. No externally chosen independent Pauli table.

## 3. Exact native signed metric = overlap and one obstruction

Let L,K be the two polarizations and k=dim(L∩K). Their signed product characters either agree on the intersection or disagree. Word orthogonality gives
Tr(PQ) = 2^{k-4} if they agree, 0 otherwise:
expand the two signed word sums, use Tr(J_v J_w)=0 unless v=w, and sum the relative character over L∩K. This is an algebraic transition weight; no empirical Born rule assumed.

Allow both orientations of every charged quarter-turn, with unit edge cost for each. Then the exact minimum turn distance is
d(P,Q)=4-k+2·1_{characters disagree}.
Proof: q(a)=1 implies a∉L=L^perp, and the reflector T_a changes exactly one dimension of L, preserving the hyperplane H={v∈L:B(a,v)=0}. Relative to K, dim(K∩L) changes by exactly ±1: K∩H^perp has dimension 1+dim(K∩H), hence projects to exactly one singular line in the hyperbolic plane H^perp/H. Exactly one of the two extensions L,L' contains it. Every geodesic of length 4-k must increase intersection dimension at every step, retaining the initial shared intersection. On that intersection the charged generator commutes with the words and preserves the signs. Hence incompatible signs require at least two extra edges (parity).
For compatible signs and L≠K choose w∈K\L and v∈L with B(v,w)=1. The charged a=v+w sends v to w while fixing the common intersection; either orientation lets the new w eigenvalue be chosen, leaving H signs unchanged. Repeat to attain 4-k. For incompatible signs, extend the difference on L∩K to a nonzero character of L; choose a charged representative of this character under B (each nonzero coset has eight charged members). Two identical signed quarter-turns conjugate by J_a and implement precisely that flip, then use the compatible path. Thus sharp all-pair distance.

Each state has exactly 30 neighbors: 15 hyperplanes of L, each has a unique other singular extension and two signed choices agreeing on H. Both orientations of 120 actors realize each neighbor eight times; a single fixed orientation need not be uniform (root multiplicities 2,4,6). The reversible all-actor graph has diameter 5 and root layers 1,30,295,1170,1864,960. Distance and weight are therefore equivalent on the nonorthogonal portion: Tr(PQ)=2^{-d}. Orthogonality is not merely a large distance: it is the exact incompatible-sign obstruction.

Intersection census for k=4,3,2,1,0 respectively: 1,15,70,120,64 polarizations. This follows by choosing the k-subspace of L, then writing a complementary singular space in the quotient as graph of an alternating (4-k)×(4-k) matrix, giving Gaussian binomial(4,k)·2^{(4-k)(3-k)/2}. Among its 16 characters, exactly 2^{4-k} agree. Resulting overlap census from any P: weight 1:1, 1/2:30, 1/4:280, 1/8:960, 1/16:1024, 0:2025. First four uniform algebraic moments 1/16,1/96,1/384,1/1024. The first three match the real spherical squared-overlap moments, whereas fourth does not. This confirms a finite design connection, not equality with continuous real states. Classical geometry/overlap numbers are not claimed as new in stabilizer theory: see Magni et al., [Phys. Rev. A 113, 062446 (2026)](https://arxiv.org/abs/2512.15880), and Nebe, Rains, Sloane [The invariants of the Clifford groups](https://arxiv.org/abs/math/0001038). The new project-specific theorem is the explicit common cancellation-derived atlas, local state and signed native continuation metric, including the following repair and horizon.

## 4. Local maximum entropy, global determinism, and exact repair

Let D_joint=16P have normalized trace one; the trace-preserving conditional expectation onto each quaternionic factor retains exactly its five singular coefficients and identity. This gives the local Bloch vector defined in §1. A maximal L intersects either minus four-space in dimension at most one (Witt index one); the intersection dimensions in both factors coincide, by nondegeneracy and L=L^perp: projection to A has dimension 4-d_B, equals (L∩A)^perp_A, hence d_A=d_B.

* Transverse (120 polarizations, 1920 states): both local D=I. Two maximally mixed quaternionic states, yet exact joint rank-one P. This is a huge collision, not a conjecture about physical entropy.
* Nontransverse (150 polarizations, 2400 states): each local coefficient is a single signed axis, so both local states are pure. For each pair of local singular lines there are six polarizations: remove the two hyperbolic planes and match the remaining anisotropic binary two-spaces by one of six isometries. For any fixed pair of local signs, four joint characters remain. Thus 100 pure marginal pairs each have 24 distinct joint rank-one projectors. The product of the two commuting local rank-one quaternionic projectors has ordinary real rank four in the joint algebra (trace factor 1/4); there is residual relative state even when both marginals are pure. It is not the usual product of complex local vector spaces. This rank-four real corner has the two-logical-bit plus-type signed algebra, hence the familiar 24 real two-qubit stabilizer rays (4 axes, 12 equal-magnitude signed two-coordinate rays, 8 signed four-coordinate rays, the 24 F4 root lines in the standard real realization). This identification uses a basis choice, not an additional geometric primitive.

Run the actual finite collision algorithm on the generated state bank, with local read as ten coefficients, joint target as state identity. There are exactly 101 local record classes. The largest fibre 1920 requires **11 additional fixed-width binary bits**; the pure pairs require five conditional bits. Ranking within each actual fibre gives a matching unrestricted 11-bit repair; deleting any bit fails. This is semantic state identification, not a lower bound on physical readout, affine synthesis, or instrument resources. No Shannon distribution assumed; if uniform weight is later admitted, conditional entropy per fibre is log₂(1920) or log₂(24), not 0 or 1 from local spectral entropy.

## 5. Native continuation repairs the local blindness

Take the identical ten local signed coefficients as the only permitted read panel. Compile all future questions by pulling them back under each of the original eight legal grade turns, one layer at a time; signed quarter-turn phases are known deterministic read-sign corrections and do not change equality of records. No list of future questions supplied:

| max native turns | distinct signed coefficient locations | record classes /4320 | largest collision |
|---:|---:|---:|---:|
|0|10|101|1920|
|1|34|2545|272|
|2|85|4296|2|
|3|129|4320|1|
|4|135|4320|1|

Three layers are necessary and sufficient on this finite designated state family. Four layers are necessary and sufficient for all real normalized density operators under exact coefficient access: the 135 distinct singular nonidentity words are an orthogonal basis of traceless real symmetric matrices; omitting any one makes I/16±εJ_v indistinguishable (small ε>0). This is an exact starting/ending observation contract, not 3/4 actual sequential blind measurements of one destructive specimen. Separate copies or nondestructive exact coefficient access must be paid for in a physical implementation. Complex imaginary directions are not inferred.

Expanded .obl generated source uses the case-derived signed word products, force/covers/derive and actual grade pullback; 2353+73=2426 judgments pass against the archived independent evaluator, no skips. The tensor/projector proof and exact BFS are separate Python verification; the Rust interpreter and Lean have not been run in this environment. Native .obl checks do not themselves establish continuous positivity or physical realization.

## 6. Why this matters to Obelisk

Otherness/charge → even cancellation → B,q → two five-position blocks → literal signed word algebra → forced local five-ball metric and rank-one joint states → native distance / transition weight / collision → minimum repair and continuation closure. Maximal local spectral entropy can coexist with global purity; local entropy is not sufficient memory. The dynamic atlas is now an actual state-generating mechanism, rather than a static diagram. This is a mathematically precise route toward a quantum causal deterministic computational substrate. The next step is not to assume probability or Hilbert space as foundations: replay native signed controller in Rust, then determine what actual execution, restricted readout, and scalar extension suffice to turn this algebraic geometry into the existing broader Obelisk continuum geometry and computation. Do not conflate local radius with the historical cone's counted r²=1/2 vs 16/21 locus.
