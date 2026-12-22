# Sweep 5: multi-way and topological structure (B2, B3, E1, and E6 for these methods)

tracker: pending. Agent-written 2026-11-11 by Skyfire (the sources owner), a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. Nothing here is adopted. It recommends no method and no law. Nothing was run and no data was fetched.

**Commit read.** I read the records C-040 to C-047 with `git show "claude/session-e13cf057-20261111:theory/conjectures/<name>.md"` at `13bbce4b79d07f8d6c68b7dc786b1f45d339f445` (from `git rev-parse claude/session-e13cf057-20261111`). I also read `records/runs/20261111-surface-questions/FINDINGS.md` (sections 1, 2 and 5, from line 135 on), parts of `interactions.md` found by search, `records/runs/20261111-placement-methods/FINDINGS.md` (found by search), the Kolmogorov entry in the prior-art file on that branch, and the Lean statement `strict_fails_across` in `SurfaceLoop.lean` on that branch.

**How the sources are marked.** ABSTRACT means the abstract returned by the API. ABSTRACT PAGE means the arXiv listing page. PART means the sections named, read through the fetch tool's summary of the page (a summary, not raw text). No source was read FULL. Where the fetch tool added its own assessment, I say so. Classic results that are not on arXiv are cited only as restated in a source I opened. Anything I give from memory is marked "recalled".

**Marking.** *Says* is what the source states. *Maps* is how it bears on Obelisk. *Judgment (mine)* is my own reading. Every derivation not in a source is marked as mine.

---

## B2. Tensor networks and multi-way structure

### 1. What the method is (sources read)

**S1. arXiv 2611.02866, "TensorLOB: Structure-Preserving Tensor Learning for Limit Order Book Forecasting" (the paper the paste cites).** Read: ABSTRACT PAGE, then PART of the HTML (sections 3.2.2, 3.2.3 and 4, Table 1, Observation 1, Remarks 1 and 2, the conclusion).
*Says.* Each input is a four-way array: time × side × level × attribute, 100 × 2 × 10 × 2. The feature layers are Tucker-type mode-wise products, with one time factor shared across heads and a factor per head for each other mode (eq. 4). The classifier is a rank-16 CP decomposition of each class's weight tensor (eqs. 8 to 10), with 2,115 parameters against 14,403 for a dense classifier (Remark 2). The only formal statement, Observation 1, is that a sequence of mode-wise contractions equals one Kronecker-factorized linear map after vectorization. It is stated without proof. Evaluation uses one public benchmark (FI-2010), four horizons and three seeds. No significance test is reported, and there is no limitations section. The authors call the work "a proof of concept". At one horizon the reported accuracy ties the best baseline to one decimal place. The fetch tool also flagged a mismatch between the dimensions given in the text of Sec. 3.2.2 and those used in Sec. 3.2.3 (the tool's check, not mine).
*What it does not do.* The page names neither a matrix product state, nor a tensor train, nor a tensor network in the physicists' sense. Here "tensor" means multilinear layers with low-rank (Tucker and CP) structure.

**S2. arXiv 1306.2164, Orús, "A Practical Introduction to Tensor Networks: MPS and PEPS".** Read: ABSTRACT PAGE, then PART of the HTML (sections 3.4, 4.2, 5.1, 5.1.1, 5.2, 5.2.1), up to character 100,000 of about 153,000.
*Says.* An MPS stores a state of N sites with one tensor per site. Each tensor has a physical index of dimension p and bond indices of dimension D, so the parameter count is O(NpD²) instead of p^N (4.2). An MPS satisfies a one-dimensional area law: cutting one bond contributes at most log D, so a block's entropy is bounded independently of the block's size (5.1.1). Correlations in an MPS always decay exponentially, with a length set by the ratio of the transfer matrix's two largest values (5.1.1, item 4). So critical, scale-free states need D to grow with system size, and volume-law states are out of reach (3.4, 5.1.1). PEPS are the two-dimensional analogue (area law O(L log D)). Exact contraction of a PEPS is exponentially hard (5.2.1). The author's caveat is that locality of interactions is taken for granted.

**S3. arXiv 0705.2024, "An Area Law for One Dimensional Quantum Systems".** ABSTRACT. *Says.* Gapped one-dimensional systems obey an area law. The bound grows quickly with the correlation length, and it implies that the ground state can be approximated by an MPS.

**S4. arXiv 0705.0292, "Entropy scaling and simulability by Matrix Product States".** ABSTRACT. *Says.* Even a strict area law for the von Neumann entropy does not by itself guarantee that a state can be approximated by an MPS. The conditions that do guarantee it are on Rényi entropies.

**S5. arXiv 0704.3906, "Area laws in quantum systems: mutual information and correlations".** ABSTRACT. *Says.* In a system in thermal equilibrium, the information shared between a part and the rest obeys an area law. That holds classically too; the classical maximum per unit area depends only on the number of microscopic degrees of freedom. The paper relates area laws and correlations rigorously.

**S6. arXiv 2103.06872, "Tensor networks and efficient descriptions of classical data".** ABSTRACT. *Says.* The mutual information between a subregion and its complement scales close to a volume law for text, so one-dimensional tensor networks cannot describe text efficiently. For images it is close to an area law, which points to two-dimensional networks.

**S7. arXiv 1907.03741, "Expressive power of tensor-network factorizations for probabilistic modeling…".** ABSTRACT. *Says.* Non-negative tensor trains (MPS) correspond to hidden Markov models. Different factorizations can need resources that differ without bound for the same distribution, and complex tensors can need arbitrarily fewer parameters than real ones.

**S8. arXiv 1605.05775, "Supervised Learning with Quantum-Inspired Tensor Networks".** ABSTRACT. *Says.* An MPS (tensor train) classifier gets under 1% test error on MNIST, and the tensor-network form gives the learned model extra structure.

**S9. arXiv 1607.01668, Sidiropoulos, De Lathauwer, Fu and Huang, "Tensor Decomposition for Signal Processing and Machine Learning".** Read: PART (sections I to IV), up to character 100,000 of about 198,000. The Tucker section and anything on tensor trains were not reached.
*Says.* Rank is the least number of rank-one terms that sum to the tensor (the CP form) (III). A low-rank factorization of a matrix is not unique, because any invertible M can be slipped in between the factors (II-B). The CP decomposition of a tensor is essentially unique, up to a common permutation and scaling, when Kruskal's condition holds: the three factors' Kruskal ranks sum to at least 2F + 2 (Thm 10, IV). The paper says this bound is sharp. Failure modes: deciding the rank is NP-hard (III-B); the best low-rank approximation may not exist, because the set of tensors of a given rank is not closed (border rank) (I, III-C); over the reals, more than one typical rank can occur. The multilinear rank (R₁, R₂, R₃) bounds the CP rank: max Rᵢ ≤ F ≤ min RᵢRⱼ (III-B). The algorithms themselves work through matricizations, that is, through flattenings (eqs. 1 to 3, alternating least squares).

**S10. arXiv 1304.8087 (Bhaskara, Charikar, Vijayaraghavan), 1301.4603 (Domanov and De Lathauwer), 1410.8129 (Qi, Comon and Lim).** ABSTRACT, all three. *Say.* 1304.8087: a robust form of Kruskal's theorem recovers the decomposition approximately from noisy data, which gives identifiability from polynomially many samples for hidden Markov, topic and mixture models. 1301.4603: CP uniqueness can hold even when no factor matrix has full column rank. 1410.8129: for a non-negative tensor, the best non-negative rank-r approximation is almost always unique. That paper also proves a singular-vector version of the Perron–Frobenius theorem for positive tensors.

**Main guarantees, collected (my summary of S2 to S10).** "Not flattening" buys three things that are theorems, not slogans:
- **(a) Uniqueness.** A CP decomposition can identify the latent components up to permutation and scale. A matrix factorization cannot (S9 Thm 10 against II-B).
- **(b) Compression with a known cost.** An MPS is efficient exactly when correlation across every cut of a chosen ordering stays bounded, as under area laws (S2 to S5). It fails for critical or volume-law structure (S2, S6).
- **(c) Fewer parameters under an assumed Kronecker or low-rank structure** (S1 Observation 1, Remark 2). That is a restriction placed on the model, not information that flattening loses.

Flattening loses nothing about the numbers: the arrays carry the same entries. It loses the constraint.

**Known failure modes.** The rank is NP-hard to determine. A best approximation may not exist. An MPS needs an ordering of the sites, and its efficiency depends on that ordering. Volume-law data is out of reach. Exact contraction in two dimensions is hard (S2, S9).

### 2. What it would need from an application, and whether the theory supplies it

- **Input.** An array of amounts indexed by place and moment, ideally with the place index itself multi-way.
- **What the theory supplies.** It provides a natural chart. Direction round the axis is a product index. Within a direction, height h and departure d fix the place, since r = d + 1 − h (the bridge, C-041 item 6). So places in a direction are indexed by (h, d), and an array u[direction, h, d, moment] is well defined.
- **Judgment (mine).** The array is not rectangular. Where both arms land (r ≤ 1, 0 ≤ h ≤ 1; C-041 item 1), r ≤ 1 gives d ≤ h. In (h, d) the places form a triangle 0 ≤ d ≤ h ≤ 1, so each direction-slice is a ragged (triangular) array. That calls for methods built for arrays with missing entries (one title seen, 1709.02641, not read). The uniqueness theorems in S9 are stated for full arrays.
- **Moments.** Moments need only be an index. An MPS or tensor train, though, needs a chain order of its modes. His statement that moments need not be ordered by time is no obstacle to Tucker or CP, which ignore order. For an MPS, an order has to be chosen.

### 3. Where it meets the records

- **C-041 item 5 and C-044 item 8: a block (direct-sum) statement that can be tested.**
  - *Maps (mine, from the Lean).* `SurfaceLoop.lean` writes the round trip as M_ρ = K diag(wρ) Kᵀ, where K links places to the patches they light. By C-041 item 5, K is zero between different directions for cells. So M_ρ = ⊕_θ M_θ is block-diagonal by direction, and `strict_fails_across` is the smallest instance.
  - In tensor terms, write the response as an array G[θ, x; θ′, x′]. Every slice with θ ≠ θ′ vanishes through the surface.
  - If the law is also the same in every direction (rotation-equivariant, which no record asserts), the blocks are equal and G = I_Θ ⊗ G₀. The rearranged operator then has Kronecker (operator-Schmidt) rank 1 across the cut between direction and position.
  - What is new relative to the records (mine): C-044 says that cross-direction coupling is evidence about the inside. The tensor view adds a count. If the inside joins directions through k independent channels (for example k shared stores or modes), the cross-direction blocks have rank at most k. So the rank of the cross-direction block of a measured response is a lower bound on the number of inside channels that join directions. This is RELATED to C-044 item 8 and sharpens it. Not proved; it needs the response to be linear near the state measured.
- **C-043 item 1: SAME in form as a known rank statement.**
  - *Maps (mine).* φ(i, j) = F(i) + G(j) on the grid holds exactly when the matrix [φ(i, j)] is a sum of a column profile and a row profile. So its rank is at most 2, and once rows and columns are centred it is zero: a two-way additive table with no interaction term. The lattice rule (zero mixed second difference) is the statement that the interaction term vanishes.
  - Item 2 (two lines fix everything) is the fact that such a table is fixed by one row and one column.
  - Combined with C-046 item 4 (settled u ∝ e^{βΦ}): if the field Φ obeys the lattice rule and the law is the collecting one, the settled amounts in a direction-slice form a **rank-one** matrix u(i, j) = a(i)·b(j). This is a sharp, testable rank statement (mine; it follows directly from the two records).
- **C-042 item 3: RELATED in form.** The log of what arrives is −γd plus the log of the smearing law. That is additive separability of two effects, the same form as the two-way table above.
- **C-044 item 5 (Perron–Frobenius): RELATED.** S10 (1410.8129, ABSTRACT) has a Perron–Frobenius analogue for positive tensors. If a round trip were ever multilinear (arrivals that do not add, which `FINDINGS.md` section 5 notes is outside the encoding), that would be the place to look. Not developed here.
- **C-047: RELATED.** C-047 leaves open when the inside's weights can be recovered (only counting is proved).
  - *Judgment (mine).* If readings were three-way (place × moment × a third resolved index, such as heading or direction), and each inside point contributed a rank-one term, then Kruskal-type uniqueness (S9 Thm 10; S10 1304.8087 for the noisy case) gives a route to identifiability that a single snapshot, a vector, cannot.
  - Caveats. C-047's kernel is fixed by geometry, so with readings over moments alone the problem is linear and the counting limit of item 2 governs. The tensor route helps only when the inside's terms are rank one in at least three resolved indices. Item 4 (one slice cannot see its mirror) is the same point in tensor terms: one direction-slice does not determine the arrangement, and a second direction (a second mode) is needed.
- **C-040, C-045: NOT.** Nothing in the tensor methods bears on the ledger or the store laws beyond bookkeeping.

### 4. What it cannot give

- No law of change and no dynamics (Tucker and CP are static factorizations).
- No unique rank without noise assumptions. Rank is NP-hard to determine, and the best approximation may not exist (S9).
- An MPS gives no guarantee if the data's correlations across a cut grow with size (S2, S6).
- The choices it leaves free or sets by convention: the chain order of an MPS, the ranks, the treatment of the triangular support, and the scaling within CP terms (unique only up to scale).

### 5. Predictions that could fail (to be run by an application; nothing run here)

- **P-B2-1 (rank one of settled amounts).** Take a record in which a region has settled and the field obeys the lattice rule. Arrange the settled amounts in one direction-slice as a matrix over the down-arm index and the across-arm index. The share of its squared norm in the leading singular value should be near 1, beyond what noise allows. A clear second component rejects the pair "lattice-rule field plus collecting law" for that region. It does not say which of the two fails.
- **P-B2-2 (cross-direction blocks).** The lagged response or covariance between amounts at places in different directions should vanish when the inside is inert. When it does not vanish, its rank should not exceed the number of inside channels the application declares. A cross-direction block of high rank with an inert inside contradicts C-041 item 5 together with C-044 item 8. That would mean links between directions, or the inside field acting through space (C-047's alternative), not the surface.
- **P-B2-3 (separability).** If the application declares the same law in every direction and drives that are independent per direction, the covariance across places is Kronecker-separable, I ⊗ C₀. Tests of separable covariance exist (recalled, not opened).
- **P-B2-4 (bond dimension 1).** A non-negative tensor-train model of the joint record, ordered direction by direction, should need bond dimension 1 at every cut between directions (zero mutual information across those cuts). Under C-047's through-space alternative it should not.

### 6. Where the mapping breaks, and what the paste gets wrong

- **The cited example is not what the paste says it is.** 2611.02866 contains no matrix product state and no tensor network in the physicists' sense. It uses Tucker-type mode products and a CP-rank classifier (S1).
  - Its evidence: one benchmark, three seeds, no significance test, a tie at one horizon, and a dimension inconsistency flagged by the fetch tool.
  - Its only formal statement (Observation 1) says that mode-wise structure is a Kronecker-factorized linear map, a constraint on the model.
  - So it supports "multilinear models with fewer parameters were competitive on one benchmark". It does not support claims about tensor networks.
- **"Keeping multi-way structure instead of flattening" is loose.** Every algorithm in S9 works through flattenings. What the theorems give is uniqueness (CP) and compression under bounded correlation (MPS), not the avoidance of flattening.
- **Fit to Obelisk (mine).**
  - The direction index fits naturally, and the proved block structure is a real tensor statement.
  - The (h, d) index set is triangular, not a product.
  - MPS methods come from quantum states, and their area-law guarantees are for ground and thermal states of local interactions (S2 to S5). Whether a driven record of amounts obeys any area law is not established in anything read (S6 shows that some classical data does not).
  - "Entanglement" here is only correlation or mutual information across a cut. No quantum meaning carries over.

---

## B3. Topological data analysis: persistent homology

### 1. What the method is (sources read)

**S11. arXiv 1303.7117, Fasy, Lecci, Rinaldo and Wasserman, "Confidence sets for persistence diagrams".** Read: PART (sections 1 to 5), up to character 100,000 of about 128,000.
*Says.*
- Persistent homology tracks the scale at which each feature (component, loop, void) is born in a nested family of sets and the scale at which it dies. It is defined here for sublevel (lower level) sets of a function; for a point cloud, the function is the distance to the sample (Čech or Rips filtrations) (2, 2.1).
- **Stability theorem** (Thm 2, eq. 4, attributed to Cohen-Steiner, Edelsbrunner and Harer 2007 and to Chazal et al. 2012): the bottleneck distance between the diagrams of two functions is at most their sup-norm distance. For point sets, it is at most the Hausdorff distance (eq. 5).
- Confidence sets are balls of radius c_n in bottleneck distance. c_n is obtained by subsampling, by concentration, by the method of shells, or by a density-estimation band, with a version for grids (Lemma 11) (4).
- Features whose box of half-side c_n touches the diagonal are read as consistent with noise.
- Assumptions: a compact manifold with positive reach and i.i.d. sampling (A1, A2). The authors call the noiseless case unrealistic. The methods based on the distance function are fragile to outliers.
- The guarantee covers the whole diagram at once. There is no separate test for each feature.

**S12. arXiv 1310.7467, "Hypothesis Testing for Topological Data Analysis".** ABSTRACT. *Says.* Randomization (permutation) tests on pairwise distances between diagrams can test whether two samples of diagrams come from the same process.

**S13. arXiv 1207.3885, "Persistence stability for geometric complexes".** ABSTRACT. *Says.* The persistent homology of Rips, Čech and witness complexes is stable with respect to the Gromov–Hausdorff distance.

**S14. arXiv 2202.00577, "Generic families of finite metric spaces with identical or trivial 1-dimensional persistence".** ABSTRACT. *Says.* The stability theorem gives an upper bound and no lower bound. There are generic families of non-isometric point sets with identical, or even trivial, one-dimensional persistence. **Blind spot:** persistence does not tell shapes apart in general.

**S15. arXiv 2206.10551, "On the effectiveness of persistent homology".** ABSTRACT. *Says.* Persistent homology does well at detecting the number of holes, curvature and convexity in point clouds, including under noise and with little data, and it carries a guarantee for convexity.

**S16. arXiv 2005.12692, "Cubical Ripser".** ABSTRACT. *Says.* Software for the persistent homology of image and volume data, that is, weighted cubical complexes. **S17. arXiv 1102.3389, "Homology and Robustness of Level and Interlevel Sets".** ABSTRACT. *Says.* For a function on a space, the ranks of the homology of preimages of intervals can be read from the extended persistence diagram, and their robustness under perturbation is quantified. **S18. arXiv 1812.07310, "Topology and Geometry of Gaussian random fields I".** ABSTRACT. *Says.* For three-dimensional Gaussian random fields, Betti numbers of the excursion sets follow a characteristic sequence by threshold: isolated cavities at low levels, sponge-like in between, isolated objects at high levels.

**What it is invariant to and blind to (my summary).**
- Diagrams are unchanged by homeomorphism of the space.
- Sublevel persistence of f and of m∘f, with m strictly increasing, pair the same features. Only birth and death values are relabelled through m. This is standard, recalled, and follows from the sets being the same nested family.
- Persistence is blind to metric detail beyond what changes topology (S14). It is blind to which features are which, since diagrams are unlabelled. It carries no direction of flow, since homology is unoriented as a summary.

### 2. What it would need from an application, and whether the theory supplies it

- **Field persistence.** A field over fixed places at one moment, or one per moment. A cell is a fixed place "the same as a pixel or voxel" (W-093, as quoted in C-046). Sublevel persistence of a function on a cubical complex (S16) is therefore the native form, with no point cloud and no choice of distance. The theory supplies it.
- **Point-cloud persistence.** This needs points in a metric space. The paste's "shape" readings (for example sliding windows of several series, as in S19 below) build point clouds from records. That is an extraction, and in the approved text's words "Reliable extraction alone does not establish coordinates."
- **Hodge decomposition (below).** This needs flows on links, not amounts (see section 3).

### 3. Where it meets the records

**The cone's own topology (my derivation; standard topology, recalled).**
- **All of space outside the solid cone** is simply connected, and it encloses one void: the cone itself (b₂ = 1). A loop round the axis there can slide over the top or under the base.
- **The slab of cells** (0 ≤ h < 1, r ≥ 1 − h; cells sit below the height of A, C-041 item 5) retracts onto a circle, so b₁ = 1. A loop round the axis cannot be contracted.
- **The slab including h = 1.** If A itself counts as a place, the slice at h = 1 is a whole plane and the loop contracts through it, so b₁ = 0. If A is excluded, b₁ = 1.
- **The lateral surface.** Without A it is an annulus (b₁ = 1); with A it is a disc.
- **Consequence.** Whether a lasting current round the axis can be topological (see Hodge below) depends on whether places link across directions and whether A is a place. No record fixes either. C-046 item 2's grid lies in one half-plane.

**The theory's own incidence (my derivation).**
- Take the cover of the surface by the strips of cells (C-041 item 4). Each strip is a segment within one direction.
- Within a direction, strips overlap, so places there are cross-linked through the surface. Across directions they are disjoint (C-041 item 5).
- So the union of strips has one component per direction, and by the nerve theorem (recalled, not opened) the overlap complex has b₀ = the number of directions.
- If places at the height of A were admitted (they are not cells), they would share only A, and the union would be a star whose centre is A. This is a statement about which strips share a point. It uses no pairing or angle between points taken from A.

**Hodge decomposition of flows (sources).**

**S20. arXiv 0811.1067, Jiang, Lim, Yao and Ye, "Statistical ranking and combinatorial Hodge theory".** Read: PART (sections 1, 2, 2.3, 4.1, 4.3, 5.1; Lemma 4.6, Thm 4.8), up to character 100,000 of about 180,000.
*Says.*
- Every edge flow on a graph splits orthogonally into a gradient part (from a potential), a curl part (circulation round filled triangles) and a harmonic part. The harmonic part is "locally acyclic but globally cyclic" (Thm 4.8).
- The harmonic space has dimension equal to the Betti number of the complex (Lemma 4.6).
- Curl is defined only on triangles that are filled (the clique complex). Being curl-free on every triangle does not make a flow a gradient when longer cycles remain (Def. 2.2, 2.3).
- A large cyclic part means no meaningful global potential, though it need not be noise (1, 5.1).
- The split depends on the edge weights chosen (5.1).

**S21. arXiv 1507.05379 (Lim, "Hodge Laplacians on graphs"), 1907.11577 (topological signal processing), 1807.05044 (random walks and the Hodge 1-Laplacian).** ABSTRACT. *Say.* The same algebra holds for any pair of matrices with AB = 0. Edge signals are analysed through this decomposition, and edge random walks are tied to the complex's topology.

**S22. arXiv 1105.2178, 1708.01453, 1809.02084, 2107.14119.** ABSTRACT. *Say.*
- Steady states that are not in equilibrium carry cyclic fluxes, which cycle decompositions describe (1105.2178).
- The forces in an irreversible Markov chain split into two orthogonal parts (1708.01453).
- Broken detailed balance can be detected from time series even when no current is observed (1809.02084).
- The forward and backward counts of a cycle follow universal formulae that depend on the cycle's affinity (2107.14119).

*Maps to C-046 (mine).*
- For a first-order law with current J on each link, the change in amounts is minus the divergence of J. At the settled state the divergence is zero, so the settled current has **no gradient part**: it lies in curl ⊕ harmonic.
- "Balanced" means J* = 0. Kolmogorov's loop test (the product of rates round every loop equals the product in reverse; confirmed in the original in the prior-art file) says exactly that the log-ratio of the rates on each link, log(k_ij/k_ji), is a gradient: its curl and harmonic parts vanish.
- In C-046 item 4 that log-ratio is β times the field difference, a gradient by construction.
- So the Hodge decomposition is the loop test written as an orthogonal split. It is a SPECIAL CASE match: the same condition, with more structure.
- What it adds that the records lack:
  - **(i)** A driven law's lasting current separates into a **curl** part (circulation round small filled cells of the lattice: a local drive) and a **harmonic** part (circulation round a hole: a global drive). In the slab of cells, the only hole is the cone, so a harmonic current is one round the axis. That requires links across directions, and A excluded or not a place.
  - **(ii) Amounts alone cannot show the cyclic part.** Since du/dt = −div J, a record of amounts at fixed places determines only the divergence of the current. A lasting current round a loop at a settled state leaves every amount constant. C-046's sentence "a lasting net current round a loop of places … rejects this whole family" can therefore be tested only with flows recorded on links, or through the time-irreversibility of fluctuations (1809.02084, ABSTRACT), not from settled amounts. Persistent *cycles in the amounts* are the other half of that sentence, and they are visible in amounts.

**Sublevel persistence of the settled pattern (mine, from C-046 items 4 and 5 and S11).**
- Under the collecting law, u* = c·e^{βΦ} with β > 0 (C-046 item 4). So u* and Φ have the same sublevel family of sets, and their diagrams pair the same features (invariance above).
- Under a law that only eases passage (item 5), u* is constant. Then every place enters at one level, and the diagram carries only the topology of the place complex itself: one component per connected part, and b₁ = 1 if the lattice rings the axis with A excluded.
- So the topology of the settled amounts reproduces the field's topology under one family and is blank under the other. That is a topological form of the records' opposite predictions, and it is robust to noise by the stability theorem (S11 Thm 2).
- C-046 item 6 (every run converges) and stability together give a further consequence. The bottleneck distance between the diagram at a moment and the settled diagram is at most the sup-norm distance of the amounts, so it goes to zero. Topological features that keep changing indefinitely therefore reject every balanced law, and every first-order linear law (as `placement-methods/FINDINGS.md` item 3 already notes for cycles).

**Other records.**
- **C-040: RELATED.** The book balance is a statement about divergence summed over all nodes. It says nothing about the cyclic part of flows.
- **C-041: RELATED** (the incidence topology above).
- **C-043: NOT directly.** A fixed sum F(i) + G(j) has no special topology in general.
- **C-044: RELATED.** Item 8's independence across directions is b₀ of the strip cover.
- **C-045: NOT** (a single patch; no topology).
- **C-047: RELATED.** The reading field (item 1, positive everywhere) is a field on outside places whose sublevel persistence can be computed. What it can reveal is limited by C-047 items 2 to 4 and by S14 (diagrams are not injective).

### 4. What it cannot give

- No dynamics, no direction of flow, and no labels on which feature is which.
- No lower bound: two different fields can share a diagram (S14).
- Significance only under sampling assumptions that a field on a lattice may not meet. S11 assumes i.i.d. samples from a manifold, though its grid density band (Lemma 11) is closer to the lattice case, and it gives a guarantee for the whole diagram only.
- **Set by convention:** the filtration (sublevel against superlevel; for networks, which weights), the coefficients, and, for the Hodge decomposition, which 2-cells are filled and the edge weights. The curl/harmonic split depends on both (S20 2.3, 5.1). The split between gradient and cyclic does not depend on the filled 2-cells, but it does depend on the edge weights.

### 5. Predictions that could fail

- **P-B3-1.** In a settled region, the sublevel persistence diagram of the amounts matches the diagram of the declared field after a monotone relabelling (collecting law), or is blank (easing law). A diagram that matches neither, beyond a stability-based tolerance, rejects both families for that region.
- **P-B3-2.** Under any balanced law, the bottleneck distance from the diagram at moment t to the final diagram falls to zero and stays below the sup-norm change in amounts. A record where it stays bounded away from zero rejects balanced and first-order linear laws.
- **P-B3-3.** Where flows on links are recorded: at long times the Hodge decomposition of the measured current should have no cyclic part (balanced), a curl part only (local drive), or a harmonic part round the axis. The last is possible only if places link across directions. A harmonic part found on a lattice without cross-direction links is impossible, so it would expose an error in the declared links.
- **P-B3-4 (null for a noisy field).** Betti numbers of the excursion sets of amounts at fixed places should follow the Gaussian-field sequence by threshold (S18) when nothing but noise is present. A departure from that sequence is evidence of structure, not of any particular law.

### 6. Where the mapping breaks, and what the paste gets wrong

- **"A change of shape before a change of level"** is not a theorem. Stability runs the other way: the diagram cannot move further than the sup-norm change in the amounts (S11 Thm 2).
  - *Judgment (mine).* The claim can hold only for a coarser "level", such as a total or a mean. Under conserving flows (C-046 item 3) the total never changes while the shape does, so the statement is then trivially true and empty.
- **The empirical source most often given for topological early warning** is S19 below. It is retrospective and covers two events.

---

## E1. The second paste's claims about the topology of a network

**What the paste claims.** Count the separate clusters and the loops or voids (Betti numbers) in a network. A star, or a hollow ring round one hub, is fragile; a densely cross-linked fabric is durable; and the change of shape shows before conventional measures. Treated here as hypotheses about networks in any system, not about people.

### 1. What the methods are (sources read)

**S23. arXiv 2509.19867, Artime, Grassia, De Domenico and Gleeson, "Robustness and resilience of complex networks".** Read: PART (robustness of heterogeneous networks, design for robustness, early warning, caveats), up to character 100,000 of about 159,000.
*Says.*
- Heterogeneous (scale-free) networks are "robust-yet-fragile". They hold together under random failures and break apart quickly when hubs are targeted. The review attributes this to "pioneering studies" (its ref. [28]; I recall this as Albert, Jeong and Barabási 2000, not opened). Generating functions later formalized it.
- Homogeneous networks always have a finite dismantling point.
- Assortativity makes hubs a redundant core, which adds robustness.
- In a design study (its ref. [203]), robustness against both random and targeted removal was best with near-equal degrees plus one very large hub.
- The review uses no homology-based robustness measure. Its connection to cycles goes through decycling: optimal percolation is linked to breaking cycles (a minimum feedback vertex set).
- On early warning, it says abrupt collapses are "very difficult to anticipate".
- Caveats: the predictions hold for ensembles, not for a specific network; optimal dismantling is NP-hard.

**S24. arXiv 1102.5085, "Robustness and modular structure in networks".** ABSTRACT. *Says.* Overlapping modules can become uncoupled well before the network as a whole disintegrates.

**S25. arXiv 1301.6498, "Topological strata of weighted complex networks"** and **arXiv 1907.08708, "Persistence Homology of Networks: Methods and Applications".** ABSTRACT. *Say.* Persistent homology of weight filtrations finds "weighted holes" that local measures do not see. Weighted networks split into a class with small, nested holes and a class with larger, longer-lived ones. The second paper reviews filtrations for networks.

**S26. arXiv 1203.6119, "Robustness of Complex Networks with Implications for Consensus and Contagion"; 1107.3231, "Triangles to Capture Social Cohesion"; 0811.3272, "Characterizing the Robustness of Complex Networks".** ABSTRACT. *Say.*
- A graph property (r-robustness) is stronger than connectivity and minimum degree. On common random graph models it coincides with connectivity. Deciding it is coNP-complete.
- A measure of cohesion based on triangles tracks perceived community-ness.
- Regular and semi-regular topologies can be more robust than heterogeneous ones of the same density.

**S19. arXiv 1703.04385, Gidea and Katz, "Topological Data Analysis of Financial Time Series: Landscapes of Crashes".** Read: PART (pipeline, synthetic tests, comparisons, validation, limitations). Read only for its method and its evidential status; nothing here concerns any market.
*Says.*
- Sliding windows of four series form point clouds in R⁴. The method computes Rips H₁ persistence landscapes and their L¹ and L² norms.
- In the synthetic tests, the norms rise near the onset of chaos in a drifting Hénon map. For white noise, they grow with the variance. The authors' own scaling argument has the landscape area scale with the square of the standard deviation.
- Two retrospective events. No out-of-sample test, no null or false-alarm analysis. Trend statistics only.
- The authors present the method as suggestive, not established.
- The fetch tool added an assessment that the norms largely track volatility and that the paper does not rule this out. I agree with that assessment as a judgment; it is not the authors' claim.

**S27. arXiv 1204.6231, Boettiger and Hastings, "Quantifying Limits to Detection of Early Warning for Critical Transitions"; 1601.03641, "Persistent Homology analysis of Phase Transitions".** ABSTRACT. *Say.* Error rates of common early-warning indicators can be severe even under favourable assumptions. Persistent homology recovers known topological changes of configuration-space submanifolds at phase transitions in two models where those changes are known in advance.

### 2. What it would need from an application

- **Input.** A network: nodes, links, optionally weights. In Obelisk the candidates are the links between fixed places (C-046) and the incidence of places to patches (C-041). Both come from the theory, not from content.
- **A record of failure or persistence.** Testing "durable" needs a record of which networks lasted, and that is an outcome extracted from the application.

### 3. Where it meets the records

- **C-041 and C-044 item 8: RELATED.** The theory's own incidence is cross-linked within a direction and hollow across directions (B3 section 3).
  - In the paste's words, the surface joins nothing between directions. Whatever joins them is the inside (C-044), links between places (C-046), or the inside field through space (C-047).
  - *Judgment (mine).* Under the paste's diagnostic, the cast's incidence alone is maximally fragile across directions. That is a statement about the encoding's coupling structure, not about any outcome.
- **C-046: RELATED.** The cycles of the link graph are where lasting currents could live (Hodge, above).

### 4. What it cannot give, and the core problem

**Betti numbers do not measure fragility (my derivation; elementary topology).**
- A star graph is a tree. It has b₀ = 1 and b₁ = 0 and is contractible.
- The clique complex of a densely cross-linked network (in the limit, a complete graph) is a simplex, so it too is contractible: b₀ = 1, b₁ = 0, b₂ = 0.
- A wheel (a ring with a hub joined to every node) is contractible in its clique complex. Only the hollow ring without its hub has b₁ = 1.
- **So the paste's fragile star and its durable fabric have identical Betti numbers.**
- For the bare graph, b₁ = E − V + b₀ exactly. So "the number of loops" of the graph itself is edge density and nothing more.
- What separates star from fabric is how b₀ changes when a node is removed (the star falls into as many pieces as it has leaves; the fabric stays whole), that is, vertex connectivity and robustness under removal (S23, S26). That is a different invariant.

### 5. Predictions that could fail (hypotheses from the paste, made testable)

- **P-E1-1.** Holding edge density fixed, the Betti numbers of the bare graph carry no information about durability, by the identity above. Clique-complex or weighted persistent b₁ (S25) may carry some. The claim "loops predict durability" is testable only in that form, against connectivity and robustness measures as rivals.
- **P-E1-2.** b₀ after removing the highest-degree node, or the network's vertex connectivity, predicts durability under targeted removal better than raw Betti numbers do (S23's robust-yet-fragile result). This could fail where hubs are redundant (assortative cores; S23 [203]).
- **P-E1-3 (shape before level).** Before a breakdown of the largest connected component, overlapping modules uncouple first (S24). A record can test whether a topological summary changes before the level measure *and* adds anything over variance or rising autocorrelation. Use a variance-matched null, as S19's own scaling result demands, and report false-alarm rates (S27). A topological signal that disappears under the variance-matched null rejects "shape shows early" as distinct from variance.

### 6. Where the mapping breaks, and what the paste gets wrong

- **"Count clusters and loops; star or hollow ring is fragile; fabric durable."** The counts do not separate the cases the paste contrasts (section 4). Only the hollow ring without its hub differs, by b₁ = 1, and it is not more fragile than a star in any source read.
- **"One hub is fragile"** is too simple. A design with near-equal degrees plus one large hub was optimal in the study S23 reports. Assortative hubs add redundancy.
- **"The change of shape shows before conventional measures."** In the sources read this is supported only in retrospect: S19 has two events and a signal that scales with variance, and S24's percolation result concerns modules uncoupling under removal, not forecasting. S23 says abrupt collapse is "very difficult to anticipate". It stays a hypothesis.

---

## E6 for these methods (the closing thread)

- **The paste's idea.** Disregard what is said and measure only the network's geometry. This is close to the approved text's order (geometric meaning before domain language; an application declares its mapping).
- *Judgment (mine).* Two cautions.
  - A network or a point cloud built from records is an extraction. Its Betti numbers or tensor ranks are not Obelisk coordinates ("Reliable extraction alone does not establish coordinates").
  - The theory already supplies its own networks: links between fixed places, and the incidence of places to patches through their strips. Its own multi-way index is direction × (height, departure) × moment. The diagnostics that the theory's records make testable are therefore these: the cross-direction rank (P-B2-2), the rank-one test of the settled pattern (P-B2-1), topological agreement of field and settled amounts (P-B3-1), and the Hodge split of recorded currents (P-B3-3).
- **The paste's four diagnostic questions.** Only "hollow or cross-linked" belongs to this sweep. As section E1.4 shows, it needs a robustness invariant, not a Betti number.

---

## Queries run (21 of my cap of 25)

1. matrix product states area law efficient approximation of ground states
2. tensor train decomposition of high-dimensional arrays
3. uniqueness of canonical polyadic tensor decomposition Kruskal condition
4. tensor networks for supervised learning and probabilistic modeling of data
5. persistent homology stability theorem bottleneck distance
6. sublevel set persistent homology of functions on cubical complexes
7. confidence sets for persistence diagrams statistical inference
8. Hodge decomposition of edge flows on graphs gradient curl harmonic
9. persistent homology early warning of critical transitions in time series
10. attack and error tolerance of complex networks hub removal
11. Betti numbers of clique complexes of networks higher-order structure
12. cycle decomposition of nonequilibrium steady state currents Markov chains
13. persistent homology of weighted networks filtration by edge weights
14. tensor decompositions survey multiway data analysis
15. block term decomposition of tensors separable structure
16. limitations of persistent homology invariants that fail to distinguish shapes
17. structural cohesion of social networks node connectivity robustness of groups
18. topological signal processing flows on simplicial complexes
19. Hodge decomposition of probability currents in Markov chains detailed balance cycle affinities
20. mutual information area law in classical data sets and tensor network learnability
21. persistence landscapes norms rise near critical transitions relation to variance

**Allowance printed after my last call:** 7911 remaining of 10000. The account is shared; other sweeps drew on it at the same time.

## Web requests

There were 11 requests, all to arXiv hosts and all through the fetch tool:
- arxiv.org/robots.txt (crawl-delay 15; /abs and /html allowed)
- abs/2611.02866, html/2611.02866v1
- abs/1306.2164, html/1306.2164v3
- ar5iv.labs.arxiv.org/robots.txt (no crawl-delay; only /log/ disallowed)
- ar5iv html/1607.01668, html/1303.7117, html/0811.1067, html/1703.04385
- arxiv.org/html/2509.19867

There were no refusals and no PDFs. The fetch tool sets its own user-agent; I sent none of my own.

## Lapses in conduct

- **One lapse.** My first request to arxiv.org (its robots file, about 01:54Z) went out *before* the shared gate granted. I had started the gate, it was moved to the background when it exceeded the command timeout, and I issued the fetch in the same step instead of waiting. The gate granted at 01:54:02Z, after the fetch. From then on, every arXiv-host request waited for a fresh grant and went out right after it.
- I did not use grants that had gone stale. Once, a grant arrived while I was not ready (02:03:54Z), and I requested a new one before fetching.

## What was not covered

- **Not opened.** The classic originals not on arXiv: Cohen-Steiner, Edelsbrunner and Harer (stability); Kruskal 1977; Albert, Jeong and Barabási 2000; Schnakenberg 1976; Molloy and Reed. Also the Tucker and tensor-train sections of S9, and the second halves of S2, S11, S20 and S23.
- **Not searched.** Multiparameter persistence beyond titles; tensor completion on non-rectangular supports; tests of separable covariance; Euler-characteristic curves of fields; zigzag persistence for changing networks; k-core and rich-club robustness; persistent homology of directed graphs (one title seen, 1407.2523).
- **Proved here: none of the derivations marked "mine".** They are elementary or standard but unreviewed: the cone's Betti numbers, the strip cover's b₀, the rank-one settled pattern, the cross-direction rank bound, Hodge applied to C-046, and Betti numbers versus fragility.
