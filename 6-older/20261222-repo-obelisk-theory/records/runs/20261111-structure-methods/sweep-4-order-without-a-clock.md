# Sweep 4: order without a clock (path signatures; B1, E4, E6)

Agent-written 2026-11-12 (UTC) by the `skyfire` agent, as a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. **Tracker: pending.** No issue exists yet; the lead is asked to file it. Nothing here is adopted. No method or law is recommended, and no choice is made for Will. No other system is said to be Obelisk, and nothing about another system is evidence about the theory. "Activation" does not occur in the sources used here in Will's sense, and nothing below is a reading or a measure of it. This is research on mathematics for the theory. It is not advice on trading or investment, and it makes no claim about any market.

**Commits read.** I read the records C-040 to C-047 at `13bbce4b79d07f8d6c68b7dc786b1f45d339f445` (`git rev-parse claude/session-e13cf057-20261111` at the start of this run). During the run the branch moved to `214cf9d7e13e0171944109834b0e83a40624fd62`. Among those records only C-045 changed, by one line, and I did not reread it. The branch also gained C-049 (memory from the loop), which I read at `214cf9d7` because it bears on E4. This worktree's HEAD is `200810e2`. Other inputs: `brief.md` and `QUEUE.md` in this folder; `records/runs/20261111-surface-questions/FINDINGS.md`, `interactions.md` (§5, §6), `sweep-prior-art.md` §14 and `sweep-medium.md` §A5; `records/runs/20261111-placement-methods/FINDINGS.md`; `theory/CURRENT-POSITION.md` (the S46 paragraph, the state paragraph, and the section 8 sentences); and the ledger row `dec-20261111-cylinder-talk-typed-messages-backfill`.

**How the sources were read.** All sources are on arXiv and were found through the Emergent Mind API. The fetch tool returns a summary of a page, not its raw text, so every locator and short quotation below comes through that summary and has not been checked against the raw text. Depths: **ABSTRACT** means the API result only. **PART** means the HTML rendering, read through the summary, with the sections named. Author names appear only where the opened page gave them. No locator is given from memory; where I rely on something I remember, it is marked "recalled".

---

## 0. Sources

| # | arXiv | Title | Depth | Locator read |
|---|---|---|---|---|
| S1 | 1603.03788 | A Primer on the Signature Method in Machine Learning | PART | ar5iv HTML, both halves (characters 0 to 179,372) as summarised: §1.2 (Def. 1, eqs (1)–(3), (11), (12), Ex. 1, Ex. 5), §1.3 (reparametrisation; Def. 2, Thm 1.1, eq. (13); Thm 1.2, eq. (19), Thm 1.3, Cor. 1; Def. 6, eq. (25), Thm 1.5), §1.4 (Props 1–2, Cor. 3, Remark 2), §1.5 (path uniqueness), §2.1 (time augmentation, lead-lag, signed area), §2.2 (digits; the summary stops before the results) |
| S2 | 1406.7871 | The Signature of a Rough Path: Uniqueness | ABSTRACT | |
| S3 | 1405.4537 | Rough paths, Signatures and the modelling of functions on streams | ABSTRACT | |
| S4 | 1810.10971 | Signature moments to characterize laws of stochastic processes | ABSTRACT | |
| S5 | 1601.08169 | Kernels for sequentially ordered data | ABSTRACT | |
| S6 | 2205.11236 | 2-d signature of images and texture classification (Zhang, Lin, Tindel; authors from the abstract page) | PART | abstract page; HTML v1, §1.2(i) eqs (8), (9), (11), (12); §2.1 eqs (13)–(18), Remarks 2.1, 2.2, 2.4; §3.5; §4 |
| S7 | 1909.10505 | Nonequilibrium oscillations, probability angular momentum, and the climate system | PART | ar5iv HTML: §1; §2 eqs (5)–(11); §3 eqs (14)–(21); §4 incl. eq. (23) |
| S8 | 2006.00873 | A Generalised Signature Method for Multivariate Time Series Feature Extraction | PART | ar5iv HTML: §2.1, §3.1–3.4, §4.2 (Tables 5, 7), §5.1 (eq. (7), Fig. 5), §5.2 (Fig. 6, Table 13), App. C.2, C.3, D.1 |
| S9 | 2205.14092 | Capturing Graphs with Hypo-Elliptic Diffusions | ABSTRACT | |
| S10 | 2205.06929 | ImageSig: A signature transform for ultra-lightweight image recognition | ABSTRACT | |
| S11 | 1906.05823 | Time-warping invariants of multidimensional time series | ABSTRACT | |
| S12 | 2311.14549 | FRUITS: Feature Extraction Using Iterated Sums for Time Series Classification | ABSTRACT | |
| S13 | 2009.08443 | Tropical time series, iterated-sums signatures and quasisymmetric functions | ABSTRACT | |
| S14 | 1911.13211 | Embedding and learning with signatures | ABSTRACT | |
| S15 | 2005.12359 | Path Imputation Strategies for Signature Models of Irregular Time Series | ABSTRACT | |
| S16 | 1606.02074 | Application of the Signature Method to Pattern Recognition in the CEQUEL Clinical Trial | ABSTRACT | |
| S17 | 1304.0755 | Uniqueness of signature for simple curves | ABSTRACT | |
| S18 | 2412.02675 | Perspective: Time irreversibility in systems observed at coarse resolution | ABSTRACT | |
| S19 | 1809.02084 | Inferring broken detailed balance in the absence of observable currents | ABSTRACT | |
| S20 | 2206.14674 | Signature Methods in Machine Learning | ABSTRACT | |
| S21 | 1801.06104 | Invariants of multidimensional time series based on their iterated-integral signature | ABSTRACT | |
| S22 | 2006.14794 | The Signature Kernel is the solution of a Goursat PDE | ABSTRACT | |
| S23 | 1507.00286 | Hyperbolic development and inversion of signature | ABSTRACT | |
| S24 | 1806.00381 | Persistence paths and signature features in topological data analysis | ABSTRACT | |
| S25 | 2007.13156 | Benchmarking Multivariate Time Series Classification Algorithms | ABSTRACT | |
| S26 | 1905.12118 | Cyclicality, Periodicity and the Topology of Time Series | ABSTRACT | |

---

## B1. Rough paths and path signatures

### B1.1 What the method is

**The object** (S1 §1.2, Def. 1). Take a path X from an interval into d channels (d real numbers at each point of the path), of bounded variation. Its signature is the whole sequence of its iterated integrals. At level k, for each word i1…ik of channel labels, the term is the integral of dX^{i1}…dX^{ik} over all ordered times t1 < … < tk. S1 states that level 1 has d terms and level 2 has d² terms; that level k has d^k is my count from the index set. S8 (§2.1) gives the size of the signature truncated at level N as (d^(N+1) − 1)/(d − 1), counting the constant 1.

**What it determines.**

- **Up to tree-like equivalence, and no further.** Two paths of bounded variation have the same signature if and only if they are tree-like equivalent (S1 §1.5, attributing this to Hambly–Lyons and to Boedihardjo–Geng–Lyons–Yang). The kernel of the signature map is exactly the tree-like paths (S1 §1.4). S2 (abstract) extends the result to weakly geometric rough paths. S3 (abstract) adds that among paths with a given signature there is a unique shortest representative. In plain words: any excursion that goes out and comes back the same way leaves no trace, and neither does a path that is run forward and then back. Explicit reconstruction is possible for piecewise-linear paths (S23, abstract) and in general (S2's companion paper, 1508.06890, seen as an API result only).
- **Unchanged by how fast the path is run.** S1 §1.3: the signature "is invariant under time reparametrizations of X". The proof uses non-decreasing reparametrisations onto the interval. The signature is also unchanged by translation; S1 §1.4 lists both invariances as things it cannot separate.
- **Order is kept.** By Chen's identity (S1 Thm 1.2, eq. (19); Thm 1.3), the signature of two paths joined end to end is the tensor product of their signatures, taken in order. The tensor product does not commute. Running a path backwards gives the inverse of its signature: a forward run followed by its reversal has trivial signature (S1 §1.5, as summarised).
- **The shuffle product** (S1 Def. 2, Thm 1.1, eq. (13), attributed to Ree). The product of two signature terms is a sum of terms over the shuffles of their two words, for example S¹·S² = S¹² + S²¹ (S1 Ex. 11). So every polynomial in the signature terms is a linear combination of signature terms.
- **Universality** (S1 §1.4, Prop. 2). On a compact set of paths whose first channel is time, any continuous function is approximated to any accuracy by a finite linear combination of signature terms. It holds on compact sets only. With time as a channel the signature separates paths (Prop. 1). S1 says the time channel is not essential; some channel that makes the path tree-reduced is.
- **Laws of random paths.** Probability measures on a compact set of such paths with the same expected signature are equal (S1 Cor. 3). S1 Remark 2 notes the usual caveat that moments do not always determine a law. S4 (abstract) builds "robust signature moments" that characterise laws of stochastic processes in general and give a two-sample test.
- **Controlled differential equations.** The solution of dy = f(y) dX is determined by the signature of X. The terms decay factorially, bounded by C^k/k! (S1 §1.2, Ex. 1, eq. (11)). This is why signatures are the natural features for responses that depend on history.
- **The log-signature** (S1 Def. 6, eq. (25), Thm 1.5). It is the formal logarithm of the signature, a series of Lie polynomials. Its level-2 part is the **Lévy area** of each pair of channels, A^{ij} = ½(S^{ij} − S^{ji}) (S1 eq. (12)): the signed area between the path in the (i, j) plane and the chord joining its ends. S8 §2.1: the log-signature is smaller but loses universality under linear functionals. S8 §4.2: in that benchmark the signature did significantly better than the log-signature.

**Which channel led.** This is my working, checked by hand and in a short inline Python check (made-up numbers; no file kept). By the shuffle identity, S^{ij} + S^{ji} = ΔX^i ΔX^j, the product of the net changes. So the symmetric half of level 2 carries no order at all, and all the order information at level 2 is in the Lévy area. For two channels that each rise once, "i then j" gives area +½ΔiΔj and "j then i" gives −½ΔiΔj. S1 §2.1 has a passage on "the relative movement as a signed area". The tool's summary of it said the sign shows whether the two channels move in the same or opposite directions. That is not a correct general reading: two channels that both rise can give either sign, depending on which rose first. I treat the summary as unreliable on this point; the passage would have to be reread.

**Truncation and size.** These are my computations, using Witt's formula for the log-signature (formula recalled). For level 2 the primer's d = 2 example gives a total of seven terms counting the constant; my count is 6 without it. For d = 2 at level 4 the log-signature has 8 terms, which matches S1 §2.1's "eight coefficients".

| channels d | signature, level 2 / 3 / 4 | log-signature, level 2 / 3 / 4 |
|---|---|---|
| 2 | 6 / 14 / 30 | 3 / 5 / 8 |
| 10 | 110 / 1,110 / 11,110 | 55 / 385 / 2,860 |
| 100 | 10,100 / 1,010,100 / 101,010,100 | 5,050 / 338,350 / 25,335,850 |

Cutting at level N drops every order effect among more than N increments. The factorial bound means the dropped terms are small only when the path is short compared with N; S6 Remark 2.4 notes that this decay does not carry over to its two-dimensional case. S8 (App. C.2) left out datasets with more than 60 channels, and any combination that produced more than 10^5 features.

**Known failure modes** (from sources).

- How discrete records are joined into a path changes the result "drastically" for shallow signature models (S15, abstract).
- Adding a time channel, which removes the very invariance under reparametrisation, usually improves classification (S8 Table 7: average ranks 2.5 for time with basepoint, 4.69 for no augmentation). For EEG data, leaving time out was better (S8 Table 5).
- Defining the iterated integrals for very rough paths is not unique (S1 §1.5). That is what rough path theory is for. Piecewise-linear data do not need it (my judgment).
- Itô-type integration of paths with jumps breaks the shuffle identity (S1, second half, as summarised).
- The signature depends on how the channels are labelled. S21 (abstract) builds invariants under permutation of channels, rotations and the general linear group.

### B1.2 What it would need from an application

- **A record of amounts at fixed places at moments in order.** Each place, store or flow is a channel. This is a path in the space of amounts, not a movement of anything: the places stay fixed (W-090), and only what they hold changes. No restatement is needed.
- **Choices the theory does not supply:** which places are channels; how the moments are joined into a path (S15); whether to add a time channel (S8); the basepoint; scaling (S8 §3.4); the depth N and the windows (S8 §3.2); and, for E4, labelled past outcomes.
- **For a field at one moment:** a choice of spatial order (S6, S10). For many places: a cut in the number of channels, or a kernel (§B1.6).
- **What the theory's objects can supply.** C-040 gives the bookkeeping channels: places, stores, supply, losses. C-042 gives the two heading totals. C-041 and C-043 give two orderings of a half-plane's places that are fixed by the geometry, straight down and straight across. Nothing in the theory chooses the channels, the interpolation or the depth.

### B1.3 Where it meets the records

| Record | Verdict | Relabelling and what differs |
|---|---|---|
| C-040 the surface ledger | RELATED | Channels: total held, cumulative supply, cumulative losses. Item 1 makes the level-1 term of the total equal to cumulative supply minus cumulative losses, which is bookkeeping and gives nothing new. What the signature adds is order: the area between cumulative supply and the total held says whether rises in holdings came after supply or before it. This bears on E6's fourth question (§E6). No record has this. |
| C-041 the cast | RELATED | Items 1 and 4 give each half-plane two orderings of places fixed by the geometry, straight down and straight across, which are what a two-parameter signature needs (§B1.6). Item 5 (directions do not mix) and C-044 item 8 predict no coupling across directions through the surface; a cross-direction area test is in §B1.5 (P5). |
| C-042 the medium | SPECIAL CASE (an exact consequence of item 4) | Channels: the down total and the across total. Item 4 conserves their sum, so the path lies on a straight line, and any path on a line has zero Lévy area (my working: on y = c − x, the integrand x dy − y dx = −c dx integrates to a term linear in Δx, and the area against the chord is zero; checked numerically to about 5 × 10⁻¹⁴). Every higher term is fixed by the net increment. So the two headings carry no order information beyond their decay; the information is in when the decay happens, which needs a clock. Related point: the temporal moments of an arrival curve used in tracer hydrology (`sweep-medium.md` §A5, m_n = ∫ t^n c(t) dt) are signature terms of the path (time, cumulative arrivals): S^{(1…1,2)} with n ones equals m_n / n! (my derivation). Those moments are not clock-free. |
| C-043 waves on the lattice | RELATED, with an exact link | S6 builds its two-dimensional features from the mixed differential ∂²x/∂s∂t and from rectangular increments x(s̄,t̄) − x(s,t̄) − x(s̄,t) + x(s,t) (S6 eqs (8), (9)). Take s and t as the two arms. The rectangular increment is exactly the quantity that C-043 item 1's lattice rule sets to zero. So a field obeys the lattice rule (is a down profile plus an across profile) if and only if every first-level ∂²x/∂s∂t feature of S6 vanishes on every rectangle (my combination of C-043 items 1 and 3 with S6 eqs (8)–(9)). S6's other first-level differential, (∂x/∂s)(∂x/∂t), equals F′G′ for such a field, so over a rectangle it is ΔF·ΔG (my derivation). This gives a direct test of item 2's "two lines fix everything" (P6). |
| C-044 the loop | RELATED (item 8 only) | Nothing on the threshold. Item 8 says patterns in different directions are independent through the surface. A lasting non-zero area between deviations at places in different directions is then evidence of coupling through the inside (P5). |
| C-045 the interior's store | SPECIAL CASE of a controlled differential equation | Item 1's law, dρ = κ(1 − ρ) dJ − λρ dt with J the cumulative light, is driven by the two-channel path (t, J). With no loss (λ = 0), 1 − ρ is multiplied by (1 − κ dJ) at each step, a product that does not depend on the order (exact in the stepped form). The final store then depends only on the total received, not on the order or the timing. With loss, the order of arrivals matters (in my script, the same arrivals reversed gave 0.60 against 0.67). By S1 §1.2 the end store is then a function of the signature of (t, J); to first order in λ, through the area between t and J, which measures how early the light came. **So in this law the clock enters only through loss.** No record states this. |
| C-046 expression on fixed places | RELATED; the objects differ (see §B1.7) | Under a balanced law, a lasting loop current makes no change in the amounts at the steady state, so the signature of the amounts is blind to it. The traces it can leave are damped rotation while relaxing, and an area rate in fluctuations, which needs a noise model. |
| C-047 the outside's knowledge of the inside | RELATED, a limit carried over | The signature of the course of the readings is a function of the readings. An inside change that leaves every reading unchanged at every moment (item 2) leaves that signature unchanged too, and the same holds for item 4's mirror. Signatures cannot beat C-047. |
| C-049 (outside the brief's list; read at `214cf9d7`) | RELATED to E4 | In the proved two-variable example, whether the system goes to silent or lit is decided by the present state (which side of the divide it is on). See §E4. |

**Against the approved text.**

- (a) "The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step" (S46). A signature without a time channel uses exactly the order of the moments and not their spacing, once the application has chosen how to join them. For step-by-step records the counterparts are the iterated sums, and the features unchanged by time-warping are the quasisymmetric functions of the increments (S11, S13, abstracts). The fit is close (my judgment).
- (b) "A state at a moment is what the next moment depends on: given the state, the earlier history adds nothing." If the full state is observed, no feature of the past course, signatures included, adds anything to predicting what comes next. Signatures of the past can add something only when part of the state is unobserved, for example the trace. This sets the standing of E4 (§E4).
- (c) "Reliable extraction alone does not establish coordinates" (section 8). A signature is a transform of records. It gives no coordinate on the cone and no location of A. Nothing here is built on a pairing or an angle taken from A: the Lévy area is antisymmetric in the increments of two channels and refers to no point.

### B1.4 What it cannot give, and what it leaves free

**What it cannot give:**

- anything inside a tree-like excursion;
- the speed at which the course was run, without a time channel;
- order for a single channel without time: a one-channel path is tree-like equivalent to its chord, so all that remains is the net change;
- causation: an area says what moved first, not what moved what;
- coordinates, or a law of change.

**What it leaves free or sets by convention:**

- the channel labels (terms change under relabelling; S21);
- the basepoint;
- interpolation;
- time augmentation;
- scaling;
- the depth and the windows;
- sign conventions.

### B1.5 Predictions that could fail

None of these was run, and no data was fetched.

- **P1 (a conserved pair has no area).** For two channels whose sum is conserved over a window (C-042's two headings; a place and a store exchanging only with each other), the Lévy area over that window is zero within measurement error. *Fails if* it is clearly non-zero; then the pair was not closed in that window (supply or loss reached it). This is a check on the bookkeeping, of C-040's kind.
- **P2 (a hardening store without loss ignores order).** Where C-045's hardening law applies and loss is negligible, the end hardness is predicted by total arrivals alone, and shuffling the order of arrivals in a model fitted to the record leaves it unchanged. Where loss is material, the area between time and cumulative arrivals (how early they came) adds predictive power beyond the total. *Fails if* order matters with negligible loss, or timing does not matter with material loss. Either way the store is not of this form.
- **P3 (a balanced law does not rotate while relaxing).** Under a finite balanced linear law (C-046) in continuous time, each place's deviation from its settled level is a sum of real exponentials. It changes sign at most m − 1 times, where m is the number of relaxation rates present (a recalled fact about sums of exponentials; my application, not in Lean). So the area between any two places' deviations cannot keep piling up with one sign. *Fails if* the deviations rotate again and again, with sign changes beyond that bound; the record then rejects the balanced linear family. This matches the placement FINDINGS judgment 4 ("damped rotation"). The test is one-sided: no rotation does not show balance, because a driven law need not rotate (recalled; not in a source read).
- **P4 (area rate in fluctuations).** Where a record fluctuates about a steady state and is modelled as linear with additive noise (S7's setting), the mean rate of signed area between two places, which is S7's probability angular momentum, is zero if that model is in equilibrium (S7 §3, Λ = 0). *Fails if* the mean is clearly non-zero, judged against the spread, since S7 eq. (23) notes the variance is non-zero even in equilibrium. Whether C-046's balanced law, with a given noise, gives a model in S7's equilibrium depends on the noise; that is not derived (the placement FINDINGS name the same gap).
- **P5 (no area across directions).** By C-041 item 5 and C-044 item 8, places in different directions are uncoupled through the surface. So the mean area rate between their deviations from their own mean courses is zero unless the inside couples them. *Fails if* a lasting non-zero cross-direction area appears with no shared outside drive; that is evidence about the inside, in C-044 item 8's own terms.
- **P6 (the lattice rule as a two-dimensional signature).** Over a half-plane's places, ordered by the two arms, the rectangular increments (S6 eq. (9)) vanish on every rectangle where C-043's lattice rule holds. Their size measures departure from "down profile plus across profile". *Fails if* they are clearly non-zero; the region does not then follow the rule, and item 2's two-line prediction should fail there too.
- **P7 (clock or no clock).** If an application's outcomes depend only on the order of moments, as S46 permits, a signature without a time channel predicts them as well as one with it. *Fails if* time augmentation helps on held-out records; the clock then matters in that application, for example through loss, as P2 shows. S8's benchmark found that time usually helped, on its own datasets.

### B1.6 A field over fixed places, not one path

The theory's record is amounts at many fixed places.

1. **Every place as a channel.** d is the number of places, and sizes grow as d^N (§B1.1 table). At 100 places, level 3 already has about 10⁶ terms. The ways out: (i) cut the number of channels first, using a few chosen places, sums by direction, or the slow patterns from the spectral sweep; (ii) the log-signature, smaller but not universal under linear functionals (S8 §2.1); (iii) signature kernels, which never build the features and are computed by a Goursat PDE in the increments, at a cost in the length of the record rather than d^N (S5, S22, abstracts). Relabelling places changes the terms, so invariants under permutation (S21) may be needed if place labels carry no meaning.
2. **A field over space as a two-parameter object.** S6 builds second-order features of an image from rectangular increments. Its central admission: "the very definition of S(x) for paths indexed by (s,t) is still open" (S6 §1.2(i)). Invariance under reparametrisation survives only for changes of each coordinate separately (S6 eq. (12)). Factorial decay fails (Remark 2.4). Uniqueness holds only "in a topological weak sense", per a 2022 paper cited there and not opened. S6's evidence is a single texture experiment (42 classes, random forest, close to 100% with 15 features), with no comparison to standard image features, and the feature count is stated inconsistently (12, 15, 18) in the summarised text. S10 (abstract) instead treats an image as streams along spatial directions. For the cone, the two arms are the natural directions (C-041, C-043).
3. **On a graph of places.** S9 (abstract) replaces the graph Laplacian with a tensor-valued "hypo-elliptic" one built from signatures of random walks, for long-range structure. Its walks are walks of the analysis over the graph, not motions of cells.
4. **Closed loops and spatial distributions.** S17 (abstract): for a closed curve in two channels, a family of signature terms are moments of its winding number, a function over the plane. That is the one exact link I found between signatures and the moments of a distribution over space (see §B1.8).

### B1.7 Is the signed area between two channels the same kind of object as a net current round a loop?

**No, not as stated.** This is my judgment, from the sources named.

- **C-046's lasting loop current** is a flow along the links round a loop of places at a steady state. The amounts there are constant. The balanced condition is Kolmogorov's loop criterion (`sweep-prior-art.md` §14), and under it all steady currents vanish.
- **The Lévy area between places i and j** is a circulation of the vector of amounts in the (u_i, u_j) plane, in the space of amounts. At a steady state with a loop current that path is a single point, so its signature is trivial. **A record of amounts alone cannot see a steady loop current at all.** It shows only through recorded link flows, through rotation while relaxing (P3), or through fluctuations (P4).
- **Where they meet** is the fluctuation picture of S7. In a stationary linear model with noise, probability currents "must form closed loops, which are odd under time reversal" (S7 abstract). The probability angular momentum is the t′-derivative, at t′ = t, of the antisymmetric lagged cross-correlation C_αβ(t,t′) − C_βα(t,t′) (S7 eq. (19)). S7 eq. (17) relates the cross product to a parallelogram area and mentions Lévy's stochastic area. So "mean area rate between two observables" and "probability current loop in the space of those observables" are one object there, and it vanishes in equilibrium.
- **What carries over to C-046:** a loop in the space of the observed amounts, not a loop of places. Whether the first follows from the second for amounts at fixed places needs a noise model, which is not derived.

**What is established about detecting irreversibility and lead-lag.**

- **Irreversibility.** S7 establishes it for linear Gaussian models. Its observed cases (two climate indices each) "agree surprisingly well" with the fitted model, by visual comparison and without significance tests. The "driver-follower" reading of the sign is offered as a proposal (S7 §4 and caveats, as summarised). S19 (abstract) detects irreversibility from time series even without observable currents. S18 (abstract) warns that coarse observation, lumping and reaction coordinates can mask or distort broken time-reversal symmetry. In this run I found no theorem that the signature as such is a test of irreversibility; the link runs through the level-2 area, and through S7 for linear models.
- **Lead-lag.** The sign of the area for two monotone channels is a direct consequence of the definitions (§B1.1). The lead-lag transform is something else: it pairs a series with a shifted copy of itself, and its area gives the quadratic variation (S1 §2.1, as summarised). That is not about which of two channels leads. S14 (abstract) reports the lead-lag embedding was the strongest across three datasets; S8 §4.2 found it not significantly better than no augmentation. I searched for the cyclicity analysis that orders many channels by their pairwise areas, and the index did not return it: not found, which does not mean it does not exist.

### B1.8 Order without a clock, against Will's own statements

His words, verbatim, from ledger row `dec-20261111-cylinder-talk-typed-messages-backfill` (typed messages of 2026-11-10; statements, not rulings):

- 20:43:26Z: "why does "that reading need one direction to play the part of time"? who is to say moments of charge aren't agnostic towards timely order? who is to say that Levin's bubble sort "delayed gratification" isn't literally the counterexample to time being important to moment-determination?"
- 20:53:10Z: "i wouldn't even say it's a matter of "moments in order". it is i think literally the classical meaning of moments of distribution that is distribution of charge throughout space. diffusion being the countervailing force i guess?"

The mathematics below sits beside these words. It assigns them no meaning and chooses no reading.

- **If "moments" are instants in a course.** The signature is the standard object that ignores how fast the moments come and keeps their order completely. Its order-free part is fixed by the shuffle identity: the symmetrised terms are the products of the net changes. Order-free information about a course is therefore exactly its net change; everything else in the signature is order.
- **If "moments" are the classical moments of a distribution over space.** These carry no order. On the signature side: S5 calls signature features "an ordered variant of sample (cross-)moments"; S4's signature moments do for laws of paths what moments do for laws of vectors; and S17 shows that for a closed curve in two channels some signature terms are exactly the moments of a distribution over the plane, its winding number. A field at one moment can be given order-sensitive features only through an ordering of space (S6, S10). The cone's two arms supply one (§B1.6).
- **Not covered:** the "bubble sort" work he names was not searched, and nothing is said about it.

### B1.9 Where the mapping breaks, and what the paste gets loose

- **"Unchanged by how fast time runs."** True of the bare signature. In practice adding time usually helps (S8), and doing so gives up that invariance.
- **"Captures the order of events."** Only up to tree-like equivalence, only with at least two channels or a time channel, only net of cancellations, only to the depth kept, and only after an interpolation choice that matters (S15).
- **"Rough paths."** The theory of rough paths is needed for paths too rough for ordinary iterated integrals (S1 §1.5). Recorded amounts joined piecewise-linearly need only signatures (my judgment).
- **Scale.** For a field over many places the method does not scale without first cutting the channels (S8 App. C.2; S20 abstract on exponential growth).
- **Motion.** None is needed. The path is in the space of amounts.

---

## E4. The second paste: order in a course, and a classifier of lasting against short-lived

### E4.1 What is claimed, against the sources

- **(a) "Iterated integrals capture what came before what."** True in the sense of §B1.1, with the conditions of §B1.9. At level 2 what records "which first" is a net signed area: it cancels across repeated alternations and vanishes on retraced courses. The paste's example of one channel before another is the two-monotone-channel case, where the sign does say which came first. The domain words in the paste are not needed: any two measured channels at fixed places will do (W-083).
- **(b) "A classifier on such fingerprints of past courses can tell lasting ones from short-lived ones."** **Hypothesis only.** In the sources read, no study tests signatures on whether courses last. My one query aimed at that (signature features for forecasting outcomes from streams of social records) returned no signature paper. Not found, which does not mean it does not exist.
- **What is established is generic.** Signature features are competitive, not best, for labelled sequence classification. S8 §5.2, Table 13: average rank 4.3, in the top group that cannot be told apart, behind MUSE (3.2) and HIVE-COTE (4.0), over 26 datasets. S12 (abstract): competitive on the UCR archive. S14: competitive on three datasets with a good embedding. S16: a clinical record. S25 (abstract, not about signatures) finds a dimension-independent ensemble most accurate in general. Classifying labelled past sequences is not forecasting a future endpoint; the approved text says "a forecast is not an observed endpoint".

### E4.2 What it would need

- Many past courses of the same declared system, with an endpoint stated before looking ("lasting" by a stated horizon), and the channels at fixed places fixed in advance.
- Held-out courses, and a baseline that uses the present configuration only.
- The theory supplies none of the labels.

### E4.3 Where it meets the records

- **By the approved text's state paragraph**, if the full state is observed, the past adds nothing. A gain from signatures of the past therefore means part of the state is unobserved: the trace, or the inside.
- **In C-049's example**, whether the run ends silent or lit is decided by which side of the divide the present state is on. If both hardness and output are observed, the endpoint needs no history. If only the place's output is observed, the course of that output carries information about the unobserved hardness. This is my reading of the proved example; nothing about it is proved.
- **C-047** limits what any feature of outside readings can recover about the inside.

### E4.4 What it cannot give

No law, no mechanism, and nothing causal. A classifier that works is evidence that the endpoint is predictable from the course in that system, not about why. Universality (S1 Prop. 2) is approximation on a compact set of paths. It does not say a future outcome is a function of the past path.

### E4.5 Predictions that could fail

- **P8 (history beyond state).** In a system with a declared full state, adding the signature of the past course to the present configuration gives no held-out gain in predicting the endpoint. *Fails if* there is a gain; the declared state is then not sufficient (some trace is missing). In a system where part of the state is known to be hidden (C-049's patch hardness, unobserved), the signature of the observed place's past improves prediction of silent against lit over its present value alone. *Fails if* it does not.
- **P9 (the paste's claim as stated).** On courses labelled lasting or short-lived by a horizon fixed in advance, signature features at level 2 or 3 classify better than a baseline of net changes only, which is the order-free part. *Fails if* they do not; order would then add nothing in that system.

### E4.6 Where it breaks

- **"Fingerprints"** suggests uniqueness. Signatures are unique only up to tree-like equivalence, and after truncation not at all.
- **Selection.** Courses that did not last are often recorded less, which biases any training set (my judgment).
- **Standing.** The paste's forecasting claim has no support in the sources read and stays a hypothesis that could fail.

---

## E6. The closing thread, for this method

- **"Disregard the content of what is said; measure only the geometry."** A signature uses only the numeric channels and their order, so it ignores content by construction. But it is a geometry of the course in the space of amounts, not of a network. For the geometry of the network itself, the graph forms of §B1.6 (S9) apply.
- **The four questions.** Hollow or cross-linked, frustration, and phase-locking belong to other sweeps; signatures add nothing particular there. The fourth, whether a shape needs constant outside input, meets C-040: the area between cumulative supply and holdings says whether holdings rise after supply. Under C-040 item 3 a closed system never gains, so rises without prior supply would contradict the ledger's hypotheses. This is my mapping, not a source's.
- **Against the approved text.** "Geometric meaning comes before domain-specific language", and an application declares its mapping. The signature has a geometric meaning (signed areas and iterated integrals of the course of the amounts) before any domain is attached.

---

## Queries run (24 of the cap of 25), allowance, coverage, conduct

**Queries**, in order:

1. primer on the signature method in machine learning
2. uniqueness of the signature of a path tree-like equivalence
3. universal approximation linear functionals of the path signature
4. log-signature Levy area lead-lag relationship between time series
5. truncated signature dimension growth number of channels log-signature kernel
6. signature kernel for sequential data
7. signature of a two-parameter surface image signature
8. path signatures on graphs spatio-temporal signature features
9. signature Levy area detects irreversibility time reversal non-equilibrium
10. stochastic area nonequilibrium steady state probability current
11. cyclic ordering of time series Baryshnikov cyclicity analysis
12. expected signature as moments of a stochastic process characterises the law
13. area enclosing rate of stochastic trajectories detects broken detailed balance
14. generalised signature method multivariate time series classification benchmark
15. signatures of surfaces two-parameter rough sheets Chen identity
16. hypo-elliptic diffusion graph neural network tensor-valued features random walks signature
17. signature features clinical prediction from irregular time series
18. an introduction to rough paths and Chen's identity shuffle product
19. probability angular momentum area enclosed by trajectories cycling in phase space nonequilibrium
20. two-parameter iterated sums signature for images
21. path signature features forecasting outcomes from social media text streams
22. time warping invariance signature failure modes time parametrisation augmentation
23. cyclicity in multivariate time series lead matrix reparametrization invariant chain of offsets
24. signed area between two signals test of time-reversal asymmetry stationary process

**Allowance** printed after the last call: 7,936 of 10,000 remaining. Raw results are saved in the scratch folder `em-raw-s4`, outside the repository.

**Not covered.**

- The original Hambly–Lyons and Chen papers (not in the index; cited through S1 and S2).
- The cyclicity analysis that orders channels by their pairwise areas (not returned by the index).
- The area-enclosing-rate literature for broken detailed balance (not returned).
- The 2022 paper on signatures of surfaces cited by S6 (not opened).
- Levin's sorting work, which Will names (not searched).
- The full results sections of S1 §2.2 and S6 Fig. 5.
- Whether C-046 with a declared noise gives an equilibrium linear model.
- Every claim marked "recalled": Witt's formula; the bound on sign changes of sums of exponentials; that a driven law need not rotate.

**Requests to arXiv hosts:** 8, each made after a grant from the shared gate, one request per grant, never in parallel. They were the robots files of arxiv.org (crawl delay 15 s; /abs/ and /html/ allowed) and of ar5iv.labs.arxiv.org (no crawl delay; only /log/ disallowed), each read through the gate before that host's first page; S1 twice (two halves); S6 abstract page and HTML; S7; S8. The fetch tool's own user agent was used. No other user agent was presented.

**Refusals:** none. **PDFs:** none. **Downloads, installs, sign-ins, spending:** none. **Lapses:** none noticed. One grant was spent on S6's abstract page before its HTML; that was not a lapse, but it used gate time. Nothing was run on data. My two inline Python checks used made-up numbers; no script file was kept.

**Not committed.** This file is the only file written into the run folder.
