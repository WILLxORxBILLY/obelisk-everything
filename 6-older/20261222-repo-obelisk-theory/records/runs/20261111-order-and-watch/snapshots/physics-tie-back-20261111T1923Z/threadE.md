# Thread E: self-referential boundary (loop through the surface as the source of the law)

Notation used for the cone model below (agent-written):
- L = fixed lattice of cells c outside the cone; e_c = expression state at c.
- S = cone surface; sigma(c) = strip of S hit by c's 90-degree emission; W(p) = 90-degree wedge of cells that hit surface point p.
- K: cells -> surface field, phi(p) = sum_{c in W(p)} k(c,p) e_c.  K' : surface -> cell (reflected projection over sigma(c)).
- M = K'K, M_{cc'} = weighted overlap of sigma(c) and sigma(c') (symmetric if k' = k). This is the "shared space" operator.
- I = interior content (defined by A); R = interior radiation onto S; Phi_A = interior response to what arrives at S (door open), Phi_A = const (door shut).

## Papers read (depth, result, mapping, use)

### 1. Friston 2019, "A free energy principle for a particular physics", arXiv:1906.10184
Depth: PART (pp. 1, 4, 16-19, 42-43, 84, 91, 95, 102, 113, 126, 129 via PDF page retrieval).
Result: partition x = (eta external, s sensory, a active, mu internal); blanket = conditional independence of mu and eta given b=(s,a). Marginal flow lemma: flow of a subset averaged over others = (Q - Gamma) grad of log marginal density. Autonomous (a, mu) flows are gradient flows on surprisal of particular states. For each blanket state there is a most likely internal state mu(b) and a conditional density over eta; "conditional synchronisation manifold" maps the most-likely internal to the most-likely external state; internal states then read as minimising variational free energy F = E_q[-ln p] - H[q]. Recursion: things are built from blankets of smaller things.
Cone mapping: eta = cells, b = surface field (sensory: what cells deposit on S; active: interior radiation R onto S), mu = interior. A fixes the generative density p. 
Use: gives the exact form of a "boundary law": autonomous flow = gradient flow of a functional of surface-conditioned densities.

### 2. Biehl, Pollock, Kanai 2021, "A technical critique of some parts of the free energy principle", Entropy 23:293, arXiv:2001.06408
Depth: PART-substantial (pp. 1, 3-4, 6, 8-11, 14, 16-17).
Result: two blanket definitions (sparse vector field vs conditional independence of the stationary density) are logically independent. The original free energy lemma is false at face value (explicit OU counterexamples). Even when it holds, KL(q || p*) can be arbitrarily large (counterexample, eq. 105: K(s) = (mu - s/2)^2 / 2). Newer versions parameterise beliefs by mu-bar(s,a) = argmax p(mu|s,a), a function of blanket states only; by data processing the blanket carries at least as much information as the internal states.
Use: any cone law must state which blanket notion it uses (dynamic sparsity vs stationary independence) and must not assume inference follows.

### 3. Aguilera, Millidge, Tschantz, Buckley 2022, "How particular is the physics of the free energy principle?", Phys Life Rev, arXiv:2105.11203
Depth: PART-substantial (pp. 1-2, 6-8, 11-12, 15-16, 21, 23, 25-27, 32, 40-41, 46).
Result: in weakly coupled linear OU systems J = -I + C, Gamma = s^2 I: the Markov blanket (H_yx = 0) holds at first order in C but at second order H_yx = -(s^-2/4)(C_ys C_xs^T + C_ya C_xa^T) + O(C^3), so exact blankets need fine-tuned or symmetric couplings; absence of solenoidal coupling across blocks needs fully symmetric agent-environment interaction. Mapping between most-likely internal and external states exists whenever covariance blocks are invertible, independently of any blanket. "Rate of change of the average" is not "average of the rate of change": the FEP step fails in general because of history dependence.
Cone mapping and constructive lead: the cone's reflected projection returns over EXACTLY the strip each cell emits onto, i.e. perception and action share one support. That is the symmetric case Aguilera et al. single out as the one where the blanket and solenoidal conditions can hold. Testable.

### 4. Da Costa, Friston, Heins, Pavliotis 2021, "Bayesian mechanics for stationary processes", Proc R Soc A 477:20210518, arXiv:2106.13830
Depth: FULL main text (pp. 1-11, 17-18 incl. appendix A proof).
Result (Gaussian case): blanket iff Pi_{eta mu} = 0 (precision matrix). Expected states eta(b) = Sigma_{eta b} Sigma_b^-1 b, mu(b) likewise. Lemma 2.1: a synchronisation map sigma with sigma(mu(b)) = eta(b) exists iff ker Sigma_{mu b} subset of ker Sigma_{eta b} (equivalently ker Pi_{mu b} subset of ker Pi_{eta b}): internal states must have enough capacity to separate every blanket difference that matters outside. Then mu(b) = argmin_mu (sigma(mu) - eta)^T Pi_eta (sigma(mu) - eta) = argmin F. Remark 3.1: a blanket in the stationary density does not preclude reciprocal dynamical influence between internal and external states.
Cone mapping: Lemma 2.1 is a precise "what the outside can know about the interior and vice versa" criterion. Prior project result (one-way field -> outside knows only a coarse summary) is the case ker condition fails one way.

### 5. Friston, Da Costa, Sajid, Heins, Ueltzhoffer, Pavliotis, Parr 2023, "The free energy principle made simpler but not too simple", Phys Rep, arXiv:2201.06387
Depth: PART-substantial (pp. 1, 3, 8, 10-16, 22-23, 27, 29-30, 45).
Result: Helmholtz decomposition f = (Q - Gamma) grad I(x) - Lambda; sparse coupling J_uv = 0 implies conditional independence H_uv = 0 (eqs. 9-11); conditional independence of PATHS follows directly from sparse coupling (eq. 14-15) without NESS. Autonomous paths of least action = gradient flow on variational free energy (eq. 23). Because the blanket is symmetric, one can swap labels and say external states track internal states: generalised synchrony. Particles at one scale exist only if there is a NESS at a higher scale (blankets of blankets, renormalisation).
Cone mapping: the symmetric "each side tracks the other" statement is the formal kernel of the owner's paradox: at the synchronised fixed point the interior's content is the outside's projection and the outside's is the interior's.

### 6. Levin 2022, "Technological Approach to Mind Everywhere (TAME)", Front Syst Neurosci 16:768201, arXiv:2201.10346
Depth: PART (pp. 1, 12, 19-20, 22, 29, 31, 39, 42-43, 48).
Result: homeostatic test-operate-exit loop is the minimal goal-directed unit; the cognitive light cone is the spatiotemporal scale of the goals a system can represent and work toward (not sensing range). Gap junctions merge cells by wiping ownership of signals (a calcium spike arriving through a junction carries no origin tag), creating a larger self with larger setpoints; closing junctions (oncogenes, GJ blockers) shrinks selves; bioelectric attractors act as pattern memories (Hopfield-like), with "stress" as the quantity minimised.
Cone mapping: agent = attractor of cell expression; its light cone = the set of cells (and time horizon) over which disturbances are jointly corrected. Merging = adding shared support (strip overlap / junctions) so cells' contributions become indistinguishable at the surface.

### 7. Levin 2019, "The computational boundary of a 'self'", Front Psychol 10:2688
Depth: PART (first ~100k of 316k characters, via a summarising fetch; treat as secondary).
Result (as read): boundary = region of events the system can measure, model and try to affect, in space and time; it expands when cells share bioelectric state through gap junctions and contracts reversibly when they are cut off (cancer); the scale of goals pursued determines the agent's boundary. Proposed tests: disrupting or restoring communication triggers or suppresses tumours.

### 8. Deacon 2021, "How molecules became signs", Biosemiotics 14:537-559, doi:10.1007/s12304-021-09453-9
Depth: FULL main text.
Result: autogen = reciprocal catalysis + self-assembly, each producing the other's boundary conditions; damage releases catalysts, which rebuild the capsid; what persists across total substrate replacement is the constraint ("substrate transferability" of constraint), which serves as record and instruction. Five properties: individuation, autonomy, recursive self-maintenance, normativity (can fail), interpretive competence (re-presents its own conditions of existence). Zeroth-level interpretation is iconic: every disruption is treated alike. Templates take over ("offload") constraint and thereby enable recursion; a part re-presents the constraints of the whole.
Cone mapping: interior and exterior each supply the other's boundary condition through the surface; the law is a constraint (the fixed-point map), not a substance. A is the preserved constraint; the interior's contents are replaceable.

### 9. Harlow 2018, "TASI lectures on the emergence of bulk physics in AdS/CFT", PoS TASI2017:002, arXiv:1802.01040
Depth: PART (sections 1, 3.1-3.3, 4.1 opening, 5.1-5.3).
Result: HKLL: phi(x) = integral over boundary points spacelike to x of K(x;X) O(X), plus a perturbative series with a spacelike Green function for interactions. AdS-Rindler: a boundary subregion R reconstructs its causal wedge; the full answer is the entanglement wedge W[R], generally larger; theorem (Harlow 2016): subregion reconstruction <=> quantum RT formula S(rho_R) = Tr(rho L_R) + S_bulk <=> JLMS relative-entropy equality, within a code subspace. Union of two disconnected boundary regions can reconstruct bulk regions neither reconstructs alone.
Cone mapping: boundary = surface/strips; bulk = interior. Strip sigma(c) is a boundary region; its "wedge" is the part of the interior it can recover. Superadditivity is a candidate geometric meaning for "shared contribution".

### 10. Georges 2004, "Strongly correlated electron materials: DMFT and electronic structure", AIP Conf Proc 715, arXiv:cond-mat/0403123 (stand-in for Georges-Kotliar-Krauth-Rozenberg 1996 RMP, of which only the abstract/contents were retrievable)
Depth: PART (sections 2-3 in full: pp. 12-18, 20-21, 31-35).
Result: Weiss mean field: m = tanh(beta h + z beta J m), h_eff = sum_j J_ij m_j + h; replacing the lattice by one site in an effective field is exact for the local observable; the approximation lies in the self-consistency relation; exact as connectivity z -> infinity with J ~ 1/z. DMFT: the Weiss field becomes a function of time (hybridisation Delta), fixed by sum_k [Delta + G^-1 - eps_k]^-1 = G; solved by iteration; usually unique fixed point, multiple stable solutions near the Mott transition. Exact functional Gamma[G] whose stationarity delta Gamma / delta G = 0 is the self-consistency (eq. 89).
Cone mapping: each cell = "impurity"; the reflected projection = its Weiss field, produced by all cells sharing its strip. Large 90-degree wedges = high connectivity, the regime where the mean-field law becomes exact.

### 11. Hoffman, Prakash, Prentner 2023, "Fusions of consciousness", Entropy 25:129
Depth: PART-substantial (sections 4-8 read; equations not rendered in the HTML copy).
Result: agent = (X, G, W; P, D, A) Markov kernels; combinations allowed with arbitrary cross terms; the 2-state kernel space is the unit square ("Markov polytope"); the flow Q -> Q^2 has stationary (idempotent, Q^2 = Q) kernels on a line where rank drops 2 -> 1, read as fusion; n agents' total fusions form an (n-1)-simplex. Proposed map: Markov kernel -> decorated permutation via communicating classes; conjecture that particles are projections of communicating classes of agents. Projection by conditioning induces an entropic arrow of time. Authors state much is conjecture.
Cone mapping: world-model as a projection of the agents' own dynamics; stationary kernels = what persists; communicating classes = agents.

### 12. Kauffman 2005, "EigenForm", Kybernetes 34(1/2):129-150
Depth: PART (sections 1-4 via PDF text extraction).
Result: object = token for eigenbehaviour; for recursion X(t+1) = F(X(t)), J = F(F(F(...))) satisfies F(J) = J, so every recursion has a (possibly ideal) eigenform; fixed points can be built without infinity via Church-Curry combinators; links to Lawvere's fixed-point theorem.

## Three laws (agent-written proposals)

Law 1 (self-consistent strip field). e_c = g(h_c), h_c = sum_{c'} M_{cc'} e_{c'} + (K' R I)_c. If M symmetric, fixed points are stationary points of E[e] = -1/2 e^T M e - e^T K'R I + sum_c G(e_c), G the Legendre dual of g^-1 integral. Door shut: I fixed -> external field; unique fixed point if beta * lambda_max(M) < 1 (contraction), otherwise several: domains aligned with leading eigenvectors of M, which depend only on the fixed geometry (same for every A). Door open: I = Phi_A(phi|S): joint fixed point (e*, I*); interior gain adds to effective coupling, lowering the threshold. Check: compute M for a discretised 45-degree cone with 90-degree emission; predict critical coupling 1/lambda_max and the first persuasion pattern.

Law 2 (surface synchronisation). eta = cells, b = surface field, mu = interior. Condition: Pi_{mu eta} = 0 and ker Sigma_{mu b} subset ker Sigma_{eta b} (Da Costa Lemma 2.1), interior state = argmin (sigma(mu) - eta(b))^T Pi_eta (...). Door shut: interior has no output path through S -> outside's conditional estimate of interior is constant in b beyond the summary; synchronisation map from outside to inside fails (matches the earlier proof). Door open: both maps exist, sigma and its inverse; each side is the other's projection (generalised synchrony). Check: linear OU made-up world; compute H_{mu eta} with reciprocal strip (cell emits and receives on same strip) vs non-reciprocal; prediction from Aguilera eq. 29: reciprocal case cancels the second-order term more often.

Law 3 (loop eigenform / fusion). T = loop kernel cells -> S -> (interior) -> S -> cells. Door shut T0 = normalised M; door open T1 = T0 + (rank-limited interior term). Law: persisting patterns = idempotent limit P = lim T^n, P^2 = P (eigenform / stationary kernel); agents = closed communicating classes of T. Theorem (graph): adding positive entries never splits strongly connected components, so #closed classes(T1) <= #closed classes(T0): opening the door can only fuse agents (Levin merging; Hoffman fusion). Proof sketch (agent-written, unreviewed): take T1 = (1-eps) T0 + eps T_int, so supp T1 contains supp T0. A closed class S' of T1 is a union of classes of T0 with no exits in T1, hence none in T0, so S' contains at least one closed class of T0; distinct closed classes of T1 are disjoint, so the map is injective. Hence #closed(T1) <= #closed(T0). Equality iff T_int adds no exit from any closed class of T0.
