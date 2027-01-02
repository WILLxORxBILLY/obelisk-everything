# Twelve calls require a forbidden identity on at least sixteen histories

**Theorem, computer assisted.** In the discrete stationary hidden-qubit model of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md), consider any uniform deterministic twelve-contact controller for exact preparation of the known four-mode cat from paired blanks. Refine all spectator discards by free pair measurements and pad early stops on isolated sharp blanks. Then the following are necessary.

* Some forbidden scalar output coordinate has a nonzero formal identity with **at least 16 distinct fine histories**. This holds for any choice of a complete stabilizer basis containing the target on each refined record.
* More intrinsically, on some refined record **at least eight distinct histories have parallel visible output kets**, and at least sixteen histories survive on that record. This counts coherent alternatives in the calculation, with no bound imposed on controller memory or workspace.
* The result survives replacing a sparse identity by any sum of sparse identities **each respecting the actual dead phases on that record**. Thus a list of locally valid identities cannot solve the problem just by linear combination under those constraints.

The theorem applies to all unrestricted twelve-contact comparators by feeding two paired Bells and using the public corrections. It forces large identities even for controllers that avoid the [1948 input](../recovery-eight/README.md) altogether. Histories here are **fine occupation histories**, not phase words. A certificate in the phase basis can expand into many more fine histories. A simulated record can be impossible on every physical device.

**What happened to the deletion strategy?** A concrete four-history identity is sensitive at every one of the twelve slots. A second construction has eight records and also passes the temporal inner-product cancellation test. The causal search below rules out even that larger class as the full explanation of an exact tree. The [examples and proof](WITNESSES.md) locate the gap between the tests.

![Active deletion positions for the eight formal records and counts in the search](deletions.png)

[Exact run](replay.txt) · [Quantitative statement](MASS.md) · [Handoff](HANDOFF.md) · [Discovery ledger](LEDGER.md)

The unrestricted bounds remain [12](../phase-lift/README.md)–[34](../causal-reuse/README.md). Sixteen-term and larger identities need an additional argument. The theorem gives a lower bound on coherent history count at a fixed deadline, with no conversion of that count to sixteen contacts.

## 1. Which arrays have to vanish

For a fixed refined record write the raw reports in chronological order as r. A raw visit on occupations $h_j,h_j\oplus r_j$ preserves them, reports the XOR and applies the unknown unitary $M_{r_j,h_j}$ on one shared hidden qubit. There is no private fine record. The free tools are paired preparations, signed exchanges, even endpoint products, sharp pair measurements, discards and feedback. Fix the coins. For each forbidden output bra the result has to vanish as a matrix polynomial
$$P_b=\sum_{h\in\{0,1\}^{12}} b_h M_{r_{12},h_{12}}\cdots M_{r_1,h_1}.$$
Indeed the physical error is a sum of nonnegative probabilities. Vanishing on all unitaries gives polynomial identity by varying all diagonal phases in arbitrary singular vector frames. The alphabet is stationary, so terms at different slots can cancel. The [stabilizer proof](../phase-deadline/README.md#1-interface-and-exactness) coherently records h in a calculation on a fixed transcript. Nonzero b has affine binary support and, after division by one entry, coefficients among $1,-1,i,-i$. This argument uses only the supplied discrete operations. The controller has no access to the coherent record.

Let $L_t(b)=\sum_h(-1)^{t\cdot h}b_h$. Two elementary tests will be used repeatedly. Each multidegree piece of an identity vanishes separately, by separately scaling the four matrices. Real and imaginary parts of normalized coefficients vanish separately as formal identities because the monomial matrices have integer coefficients. Within any one of the resulting real pieces with weights $s_h=\pm1$,
$$\sum_h s_h=0,\qquad \sum_h s_h h_j=0\quad(1\le j\le12).$$
For the first equality put every matrix equal to I. For the second put both sector matrices for bit h equal to the lower triangular matrix with diagonal $1,z$ and lower entry h. The lower entry of the product is $\sum_j h_j z^{12-j}$. Compare coefficients. This also proves the absence of two-term identities on distinct histories.

## 2. Complete small-support classification for the search

A nonempty real piece has at least four terms. At support at most eight there are only the following possibilities. The supplied arithmetic checks can retain false candidates, which is safe for an exclusion.

**Four terms.** The sum of the two positive binary words, coordinatewise over the integers, equals the sum of the two negative words. So they have the form
$$x,\ x\oplus u\oplus v\quad(+),\qquad x\oplus u,\ x\oplus v\quad(-)$$
with u and v nonzero disjoint masks. Each changing coordinate is switched in exactly one of u,v. The Walsh support consists of the solutions of $u\cdot t=v\cdot t=1$.

**Two four-term pieces.** Their two disjoint affine planes in the same affine three-space are parallel. In their direction space the two disjoint nonzero generators are unique as an unordered pair, since the third nonzero vector is their union. The signs therefore agree up to a common Gaussian unit after translation. The Fourier support retains the two preceding equations. Relative phase $\pm i$ imposes nothing further. Relative phase $\pm1$ adds one equation with linear part the difference of the origins and either right side. Both planes must be valid in the same report.

**One real eight-term piece.** Each coordinate of the affine cube has zero, four or eight ones. The four positive words have half that number in each position. Their bitwise XOR is zero. Four distinct binary words with zero XOR form a plane, and the opposite four form a parallel plane. Write their common direction as $\langle p,q\rangle$ and respective origins x,y. The support of the transform is given by
$$p\cdot t=q\cdot t=0,\qquad(x\oplus y)\cdot t=1.$$
All eight have equal multidegrees in this case. [Lean](Sparse.lean) verifies the parity and size steps. These cases also cover an identity with only one nonzero real piece after normalization. Six as a total size is impossible by affine support.

### Enumeration

Use chronological 12-bit integers with the first bit highest. Exchange sectors to normalize the first report to zero. An identity must survive identifying the two sectors and must still hold after separating them. Test the upper-left entry on integer matrices in the order 00,01,10,11
$$
\begin{pmatrix}21&7\\13&8\end{pmatrix},\quad
\begin{pmatrix}11&2\\53&29\end{pmatrix},\quad
\begin{pmatrix}5&16\\9&7\end{pmatrix},\quad
\begin{pmatrix}3&9\\12&41\end{pmatrix}.
$$
Unsigned arithmetic is in the ring modulo $2^{64}$. A nonzero difference is decisive. A zero difference is retained, without inferring formal equality. This use of a single substitution only needs sound rejection.

1. [four.cpp](four.cpp) groups unordered equal-weight pairs by XOR d and evaluated sum after merging sectors. Compare every equal-sum pair of pairs, retaining switches inside d. This leaves 3,326 candidates.
2. [eight.cpp](eight.cpp) uses each Hamming layer and groups pairs by the first direction p. Let x,y be the smaller words of two pairs. Set $q=x\oplus y$ and require $p<q<p\oplus q$. Every plane is generated by taking its smallest nonzero direction as p. The smaller endpoints then differ by the smaller remaining direction. Layers zero, one, eleven and twelve cannot contain four distinct points with XOR zero. Group the 33,750,651 planes by direction and evaluated sum and take all collisions. Distinct cosets of one plane are disjoint. There are 36,378 candidates.
3. [sectors.cpp](sectors.cpp) checks all 2,048 normalized reports, imposing equality of the number of ones in sector one and testing the four matrices separately. It retains 60,094 four-term and 507,516 homogeneous eight-term candidates, counting reports. [lists.cpp](lists.cpp) combines parallel pairs, constructs all equations above and deduplicates the reduced systems. There are **127,381** report and support combinations. The retained counts are upper bounds on the needed list. No claim that each is realizable enters the proof.

## 3. Causality with all earlier splits retained

Use the [paired phase simulation](../phase-deadline/README.md#3-a-paired-simulation-with-a-uniform-affine-posterior). At a raw report project on XOR and insert the Pauli sign $(-1)^{t_j h_j}$, omitting the memory action. The final forbidden amplitude is exactly $L_t(b)$. A fixed transcript has one unsigned tableau with affine signs on the enlarged live domain that admits all phase bits. Each measurement is fair pointwise or has an affine deterministic outcome. This follows by the Pauli tableau update. The sampled mixture remains paired because an open report averaged over the fresh phase is the sum of the two sharp occupation reads, while a forced report requires no new randomness.

At depth n let O contain the slots sampled with a free phase bit. Let E be the independent affine equations imposed by earlier nonconstant splits, padded by future zeros. Then
$$A=\{t:\operatorname{supp}(t)\subseteq O,\ E(t)\},\qquad |A|=2^{|O|-\operatorname{rank}(E)}.$$
Each new equation halves A. It also holds on **all** enlarged live phases, since being deterministic pointwise is a property of the common unsigned tableau. This is why a single linear part must explain both children. Other restrictions may be forgotten.

For each state form R by taking the union of the projections onto the first n bits of every listed terminal support that extends the reports and implies E. All true forbidden coordinates with at most eight histories have transforms supported there. The same is true of any sum of such identity arrays provided every summand vanishes on the actual dead phases. For any point of A outside R, every simulated extension therefore has zero amplitude on all such coordinates. The total probability of a forbidden result from the paired mixture is at least half. A sharp matching edge incident to a cat endpoint takes the target subspace to an orthogonal subspace and the two have equal weight on a paired component. Consequently an exact controller accounted for entirely by these coordinates needs
$$2|R\cap A|\ge |A|.$$

The controller search requires this test and at least one of the following moves, with every listed child feasible.

* Force one report and leave O unchanged.
* Open with pointwise fair outcomes, add the new position to O and require both reports.
* Split by one affine functional nonconstant on A. Require both children with opposite answers. A free split adds no slot. A raw split appends the new free phase and assigns one report to each child, in either order.

Nonsplitting free operations preserve the obligations on a positive child. Finite-tree induction covers any number of such operations. At twelve test only density, with all remaining free processing already in the scalar bras. A missing node has empty R. Raw moves shorten the suffix and free splits reduce the sampled size.

### Two implementations

[graph.cpp](graph.cpp) starts from each terminal equation system. Its at most three independent rows have at most sixteen subspaces altogether. Insert all subspaces omitting the final slot, then project and propagate toward the root for as long as the equations use only past bits. Each node contains a terminal-support union and references to both raw children. The opposite halves of a split have equal reduced linear parts. The difference of the right sides is a nonzero binary vector. Remove its last nonzero pivot and add that row to every earlier row with a changed right side to obtain the common parent. Every such difference is tried. The memo key uses the node and O. The full graph has 988,453 nonempty nodes including terminals. Both possible openings fail.

[direct.cpp](direct.cpp) constructs linear combinations and pairs of independent equations directly, identifies a rank-two space by its two least nonzero rows, and builds complementary edges from those combinations. It only follows the first two splits. It grants immediate success after a second split if both halves have enough projected coverage, ignoring even the next report and phase for a raw split. This is a relaxation because each side needs half coverage after its honest continuation and projection can only increase the covered fraction. **Both openings still fail.** The main implementation also checks a version that stops after testing density at rank two.

## 4. An intrinsic consequence for the visible states

Refine every spectator at the end by free sharp reads, leaving just the four output modes. For a fixed fine history and record the contact is two sharp reads. Starting on paired blanks, all nonzero final visible kets are paired on the same unsigned matching. Measuring a pair either tests an existing edge or splices two edges, independently of the signs. The matching eigenbasis therefore assigns each fine history to a single ray. Let its multiplicity be the number of histories giving that ray.

Expand the target in this basis. Nonzero entries have equal magnitude and relative Gaussian-unit phases by the stabilizer rule. A complete test for proportionality consists of the individual outside-support bras and a difference for each pair of target-support positions, using their required relative phase. These are stabilizer bras up to normalization. Indeed the basis is a signed permutation of the occupation frame and a phased pair of binary strings is a stabilizer superposition. Each test uses at most two ray fibres. If each fibre had at most four histories, every test would be covered by the certified list. Although these tests need not be orthogonal, vanishing of all of them is exactly success, so the same density proof applies. More generally every forbidden bra lies in their span.

Thus at least one of these tests escapes the list, with support at least sixteen. One of its at most two fibres has size at least eight. The [mass bound](MASS.md) makes this a constraint on a positive fraction of fully dephased histories. The argument permits arbitrary interleaving and has no sign contract. It does not show the impossibility of the larger fibres.
