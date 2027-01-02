# Dossier: the 24-cell contextuality manuscript (Dec 19, 2026)

Independent check, written 2027-01-01. Scope: register entries C001-C003. Everything below was recomputed with new code in this folder. No script or Lean file from the collection was run. Agreement with other sessions is not used as evidence. Only primary papers and the checks here count.

Pin prefix used throughout: `P = d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-01-24cell-contextuality/`. The files at that commit match the working tree byte for byte (main.tex sha256 2a035471..., Lean file 721ae30c...).

Replay: `python3 run_all.py` in this folder reruns every check, rewrites each `.log`, redraws the figure and rewrites `results.json`. Total time is under two minutes on an idle machine.

---

## 1. Exact source statements and reconstructed hypotheses

### 1.1 Where each claim lives

| Item | Pin |
|---|---|
| Setting: three frames A, B, C; noise x -> lambda x; Born rule | `P/main.tex:26-35` |
| Theorem 1 (thresholds 1/2; 19-dim span; S_24 <= 3/4; 8-state model; \|Lambda\| >= 8) | `P/main.tex:40-51` (parts at 44-47, 48, 49) |
| Theorem 2 (measurement NC at lambda = 1; \|Lambda\| >= 8; outcome determinism fails; six equations) | `P/main.tex:53-59` (parts at 56, 57) |
| Theorem 3 (hierarchy {1, 3/4, 2/3, 1/2}; unique lift; magic max(1, 2 lambda); POM) | `P/main.tex:61-64` (statement at 63) |
| Claim that the questions were left open "after Theorem 4" | `P/main.tex:36` |
| Lean claims and Q-scope remark | `P/main.tex:66-79` |
| Model definitions | `P/lean/TwentyFourCellContextuality.lean:391-399` (PrepNoncontextualModel), `:404-411` (PairwisePrepNCModel), `:416-427` (MeasNoncontextualModel), `:431-445` (UniversalNoncontextualModel), `:448-458` (OutcomeDetMeasNoncontextual), `:463-475` (AntipodalPlusMeasNCModel) |
| Main Lean theorems | `:853` pairwise_prep_noncontextual_le_half, `:918` prep_noncontextual_le_half, `:925` strictly_lowers_hexagon_threshold, `:1027` no_outcome_det_meas_noncontextual, `:1055` antipodal_plus_meas_nc_le_half, `:1140` universal_noncontextual_of_le_half, `:1196` prep_noncontextual_iff, `:1204` universal_noncontextual_iff, `:1292` meas_noncontextual_at_one, `:1298-1306` H24 and D5, `:1408` selby_cone_lp_iff, `:1770` universal_at_half_min_states, `:2061` meas_nc_at_one_min_states |
| Bibliography entries | `P/refs.bib:19-26` (schmid2021characterization), `:28-35` (selby2024linear) |
| Register | `2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md:8-13` |
| Source paper | Hance, arXiv:2609.10078v1 (only version, 9 Sep 2026). Source tarball main.tex sha256 c731f614...: Theorem 6 at lines 166-169, Eq. (2) at 176-179, the two open LP questions at 182, the resource question at 284, Eq. (3) and Prop. 7 at 186-196, Theorem 12 at 301-304, the (n,1) random access code remark at 310 |

### 1.2 The setting, rebuilt from the source

- A hyperbit state is (1, x) with x in R^4 and |x| <= 1. A sharp question along a unit vector n has outcomes with probability (1 +- n.x)/2.
- The 24 states are the vertices of the 24-cell: frame A = {+-e_i}, frame B = {s/2 : s in {+-1}^4, product +1}, frame C = the same with product -1 (`P/main.tex:27-31`; Lean `:112-131`).
- The 12 questions are one per antipodal pair, in the Lean order `axis12 0..11` (0-3 frame A, 4-7 frame B, 8-11 frame C).
- Noise acts on states only: x -> lambda x, lambda in [0,1]. The questions stay sharp. The table to reproduce is p(+ | j, a) = (1 + lambda n_j.v_a)/2, 288 numbers (`P/main.tex:32-35`).
- Operational equivalence of preparations means equal GPT vectors. The 24 states span R^5, so the relations form the 19-dimensional kernel of the 5 x 24 matrix Omega. The Lean file states the relations with unscaled vertices (`:396-398`). That equals the operational notion for every lambda > 0.
- Operational equivalence of effects means equal weight and equal Bloch sum of conic combinations (`:421-426`). This also equals the operational notion for lambda > 0. At lambda = 0 it does not: then every question outcome is equivalent to every other.
- Preparation-noncontextual model (Spekkens 2005): a finite set of K ontic states, a probability vector mu_a for each state, a response xi_j in [0,1] for each question, with mu respecting the preparation relations and the table reproduced. No constraint on responses.
- Universal noncontextuality adds measurement noncontextuality for the same model. This is simplex embeddability (Schmid, Selby, Wolfe, Kunjwal, Spekkens, PRX Quantum 2, 010331 (2021)). The Lean LP form is H24^T sigma H24 = diag(1, lambda, lambda, lambda, lambda), sigma >= 0 (`:1298-1306`, `:1408`), the linear program of Selby, Wolfe, Schmid, Sainz, Rossi, PRL 132, 050202 (2024).
- In Lean all models are over the rationals with finite K (`P/main.tex:75-77`).
- The outcome-determinism structure (`:448-458`) has no reproduction condition. Its theorem is a statement about response assignments alone.

### 1.3 What main.tex contains

main.tex has statements and Lean names only. It has no written proofs. The proofs live in the Lean file, the two scripts, and an earlier prose draft (`d92abba:4-outside-problems/20261222-repo-obelisk-research-20261220/sources/supplement/open-probs/24-cell-contextuality-threshold-and-measurement-contextuality/POST.md`).

---

## 2. Independent derivation and results

### 2.1 Method, and how it differs from the manuscript's

The manuscript checks hand-picked Farkas certificates and runs an exact simplex on the same 577-column LP. Here:

1. Written proofs by affine reduction, support functions of the polar body, and facet incidence counting.
2. Group averaging over the symmetry group W(F4) (order 1152, generated by closure and checked). Orbit sums are computed exactly. The reduced LPs have one variable per orbit, so the primal optimum and an optimal model come out directly. No certificate is guessed.
3. The full unreduced LPs solved in floating point with HiGHS, as a separate algorithm.
4. Exhaustive enumeration of all orbit types of small supports, for the cardinality bounds.
5. Continuous random-restart searches for 7-state models, with 8-state positive controls.
6. The 60 stabilizer states generated from scratch, with exact LPs whose dual certificates are checked.

The polar body P° = {z : |z.v| <= 1 for all 24 states} was computed by exact vertex enumeration (all 10,626 four-subsets of facets). It has exactly 24 vertices, the permutations of (+-1, +-1, 0, 0) (`c1_geometry_equivalences.log`).

### 2.2 Preparation threshold is 1/2 (Theorem 1(a), 1(b))

- Because the preparation relations fill ker Omega, each mu is affine in the state. Write mu_a(w) = p_w (1 + lambda z_w.v_a). Positivity on antipodal pairs gives z_w in (1/lambda) P°.
- The 282 equal-weight two-state relations span all 19 dimensions, so pairwise relations alone already force this (`c1`). Antipodal relations alone span only 11.
- Reproducing question j forces sum_w p_w xi_j(w) = 1/2 and sum_w p_w xi_j(w) z_w = n_j/2. So n_j = sum p_w (2 xi_j - 1) z_w, and 1 <= sum p_w |n_j.z_w|.
- Sum over the 12 axes: 12 <= (1/lambda) max over P° of sum_j |n_j.z|. That function is convex, so the maximum is at a vertex. Every vertex gives exactly 6 (`c1`). Hence lambda <= 1/2. In words: the 12-axis discrimination score S_24 = (1 + lambda)/2 cannot exceed 3/4.
- Attainment: the universal model of 2.3.
- Group-averaged LP (`c2`): the 98,304 columns (deterministic response string, polar vertex) fall into 120 orbits. On each orbit the moment sums are forced into the pattern (|O|, 0, 0, |O| value n_j), checked exactly. The optimum is the largest orbit value, exactly 1/2. HiGHS on the unreduced LP gives 0.49999999999999 in floating point.

### 2.3 Universal threshold is 1/2, and the 8-state model (Theorem 1(a), 1(c))

- With measurement noncontextuality the responses are affine: xi_j(w) = (1 + n_j.b_w)/2 with b_w in P°. Reproduction becomes three moment conditions: sum p z = 0, sum p b = 0, sum p z b^T = I.
- Group-averaged LP (`c2`): the 576 vertex pairs fall into 5 orbits, labelled by the inner product t in {2, 1, 0, -1, -2}. Each orbit sum is diag(|O|, |O| t/4 I), checked exactly. So the best lambda is max t/4 = 1/2, reached only on the diagonal pairs (w, w). HiGHS agrees.
- The 8-state model: b = w, z = 2w, p = 1/8 on Lambda_8 = {(+-1, +-1, 0, 0), (0, 0, +-1, +-1)}. It reproduces all 288 numbers and respects every preparation and effect relation for 0 <= lambda <= 1/2 (`c2`).
- The October 24-state model (uniform on all 24 polar vertices) is also universal. This was checked exactly. Its responses are linear in the question, as the earlier audit said.
- Zero visibility: at lambda = 0 every outcome of every question is operationally equivalent. The 8-state model then gives different responses to equivalent effects, for example xi_0^+ and xi_4^+ differ at (1, -1, 0, 0). So under the operational reading it is measurement contextual at lambda = 0. A one-state model with responses 1/2 is universal there (`c2`). The Lean theorem is still true, because it reads the equivalences from the hyperbit geometry.

### 2.4 At lambda = 1/2 every universal model needs at least 8 ontic states (Theorem 1(c))

Proof.
- The trace of sum p z b^T is 4. For z in 2P° and b in P°, z.b <= 4, because P° lies in the ball of radius sqrt 2. Equality needs z = 2b with b of norm sqrt 2, that is, b a vertex of P°.
- So every visited ontic state is (2w, w) for a vertex w. The model is a probability p on the 24 vertices with mean 0 and second moment I/2.
- An off-diagonal entry (i, k) sees only vertices in the coordinate plane {i, k}. It forces equal weight on the e_i + e_k type and the e_i - e_k type. So every used plane carries at least two points.
- The diagonal forces weight 1/2 through each coordinate. The used planes therefore form a fractional perfect matching of the complete graph on 4 coordinates. Three planes cannot do this: a star overloads its centre, a path forces one weight to zero, and a triangle misses a coordinate. So either two complementary planes, or four or more planes.
- Four or more planes give at least 8 points. With two complementary planes the mean condition splits by plane, so all four vertices of each plane carry weight 1/8. Again 8 points.

Exhaustive check (`c3`): the 24 polar vertices have 882 orbit types of 8-subsets, 450 of 7-subsets, and so on. The orbit accounting reproduces C(24, k) for every k <= 8. No support of size <= 7 admits a model. Exactly two orbit types of size 8 do: the three dual 16-cells (centrally symmetric) and a 24-member class spread over four planes that is not centrally symmetric. In total 27 supports, each with weights forced to 1/8. So the minimum model is not unique. An explicit member of the second class is {(1,1,0,0), (1,-1,0,0), (-1,0,1,0), (-1,0,-1,0), (0,1,0,1), (0,-1,0,1), (0,0,1,-1), (0,0,-1,-1)}, checked on all 288 numbers.

### 2.5 Measurement noncontextuality at lambda = 1 (Theorem 2(a))

- Existence is automatic in any prepare-measure fragment: take the states themselves as ontic states and the true probabilities as responses. This is the Beltrametti-Bugajski construction, shown measurement noncontextual in Spekkens, PRA 71, 052108 (2005), Sec. VIII.B. So "measurement contextuality" read as measurement NC alone has a trivial answer. The nontrivial content is the count.
- Count. Responses are (1 +- n.b)/2 with b in P°. At lambda = 1 each state v must be an average of ontic points. Since v.b <= 1 on P° with equality only on the facet F_v, all those points lie on F_v. Each state lies on exactly one facet. Each point of P° lies on at most 6 facets: the facets through a point are those through its smallest face, hence a subset of those through any vertex of that face, and every vertex lies on exactly 6 (`c1`). A facet is served either by its own centre v (which lies on no other facet) or by at least two points. If c facets are served by their centres, K >= c + 2(24 - c)/6 = 8 + 2c/3 >= 8.
- Equality needs c = 0, only vertices, and exactly two points per facet, forming an antipodal pair of its octahedron. Exhaustive scan (`c3`): no 7 vertices cover; exactly 3 covering 8-sets exist, the three dual 16-cells, one orbit. The weights mu are then forced to be midpoints.

### 2.6 Outcome determinism (Theorem 2(b))

- Linear and {0,1}-valued responses need a vector b with n_j.b = +-1 for all 12 axes. Frame A forces b in {+-1}^4. Then the B or C axis +-b/2 gives |n.b| = 2. So no such b exists (`c4`).
- The manuscript's six two-effect equivalences do obstruct determinism. Only four of them are used in the contradiction 2(x_8 + x_3 - x_11) = 1 (1-based labels). The minimum is three two-effect equivalences, found by MILP and certified exactly by exhausting all pairs (`c4`):
  - E[+n3] + E[-n2] = E[+n7] + E[-n6]
  - E[+n11] + E[-n10] = E[-n2] + E[-n3]
  - E[+n6] + E[-n10] = E[+n11] + E[-n7]  (0-based axis labels)

### 2.7 Frame hierarchy {1, 3/4, 2/3, 1/2} (Theorem 3, first part)

- Any two frames: an 8-state universal model at lambda = 1 with 0/1 responses, on twice the third frame. Checked for all three pairs (`c5`). This is the frame Wigner function of Hance Theorem 12.
- Frame-A states against frame-B and frame-C questions: the polar of the A states is the cube [-1,1]^4. The cube support of the 8 questions is 6, so 8 <= 6/lambda and lambda <= 3/4. A 16-state majority-vote model attains 3/4 (`c5`).
- New here, not in main.tex: the same fragment has universal threshold 1/2 (trace bound with the polar of B and C, which is twice the cross-polytope, plus an explicit 64-state model). So on this fragment measurement noncontextuality lowers the threshold from 3/4 to 1/2. On the full 24-cell it changes nothing.
- The hexagon of Hance Eq. (1): its in-plane polar is a hexagon with vertices (+-1, +-1/3), (0, +-2/3) in rational plane coordinates. Its support is 2, so 3 <= 2/lambda and lambda <= 2/3. A 3-state model attains it (`c5`).

### 2.8 Two-qubit realization (Theorem 3, second part)

- e = (XX, YX, ZX, IY) are anticommuting Hermitian involutions with e1 e2 e3 e4 = -IZ. Their 16 products span all two-qubit operators, so only scalars commute with all four (`c6`).
- Uniqueness of the lift holds at lambda = 1. Proof: an equivalence-preserving lift is affine, rho_v = I/4 + H0 + (v.e)/4 + H(v), with H0 and H(v) traceless and orthogonal to the e_i. The compression of H0 + H(v) to the kernel of (I + v.e)/4 has trace zero and must be positive, so it vanishes, and then the off-diagonal block vanishes too. Doing this for v and -v makes H0 commute with every v.e, hence with every e_i, so H0 = 0. Then H(v) = 0. No rank-two premise is needed. A separate exact rank computation of the 55 unknowns agrees (`c6`).
- Uniqueness fails at every fixed lambda < 1. Countermodel: rho_v(lambda) + eps ZI with eps <= (1 - lambda)/4. It is positive, affine, and gives the same 288 numbers. Checked exactly at lambda = 1/4, 1/2, 9/10 (`c6`).
- The 60 pure stabilizer states project onto {0, +-e_i}. So the stabilizer polytope projects onto conv(A) (`c6`).
- Robustness of magic: 66 exact LPs over the 60 states, with dual certificates checked, give 1 on frame A and max(1, 2 lambda) on B and C. Lower-bound witness: Y = s.e for v = s/2 has |Tr(sigma Y)| <= 1 on every stabilizer state and Tr(rho_v Y) = 2 lambda (`c6`).
- (4,1) parity-oblivious multiplexing with the 16 tesseract states and the four Paulis: success (2 + lambda)/4, exactly parity oblivious for every parity of weight >= 2, not oblivious to single bits. The classical ceiling 5/8 was recomputed by an exact LP over parity-oblivious ontic encodings (`c6`).

### 2.9 Results

| Claim | Verdict | Key numbers | Check |
|---|---|---|---|
| T1(a) prep and universal thresholds 1/2 | holds | 120 and 5 orbits; optimum 1/2 both ways | c2 |
| T1(b) 19-dim span; S_24 <= 3/4 | holds | 282 relations, rank 19 | c1, c2 |
| T1(c) 8-state model for 0 <= lambda <= 1/2 | holds for 0 < lambda <= 1/2; at 0 only in the geometric reading | | c2 |
| T1(c) \|Lambda\| >= 8 at 1/2 | holds; minimum not unique | 2 classes, 27 supports | c3 |
| T2(a) measurement NC at 1 | holds, but automatic | | c1, c2 |
| T2(a) \|Lambda\| >= 8 at 1 | holds; minimum unique up to symmetry | 3 supports | c3 |
| T2(b) determinism fails | holds; 3 relations suffice | | c4 |
| T3 hierarchy | holds | 1, 3/4, 2/3, 1/2 | c5 |
| T3 unique lift | false for lambda < 1; true at 1 | | c6 |
| T3 magic max(1, 2 lambda) | holds | 66 LPs | c6 |
| T3 POM iff lambda > 1/2 | holds | 5/8 by LP | c6 |

Figure: `fig_24cell_thresholds.svg`, drawn by `draw_figure.py`. Left: the 24 states in the B4 Coxeter plane, with each state joined to the two Lambda_8 points it is the midpoint of. Right: the threshold ladder of 2.7, with every threshold recomputed from exact bounds inside the drawing script.

---

## 3. Countermodels and adversarial controls

Countermodels found:
- Lift uniqueness at fixed lambda < 1: rho_v(lambda) + eps ZI (exact, three values of lambda).
- Zero visibility: the 8-state model is measurement contextual under operational equivalences at lambda = 0.
- The earlier draft's "strictly irreducible six equations, removal restores 40 each" (POST.md:23-24 and 110-117): the true removal counts are [0, 40, 0, 40, 40, 40].
- Uniqueness of minimal universal models: a second, non-centrally-symmetric class exists (2.4).

Adversarial controls (each must fail, and each did fail):
- The 8-state formula at lambda = 51/100.
- The 8-state model with state scaling 1 instead of 2.
- Seven of the eight points with uniform weight.
- The majority-vote construction at lambda = 19/25.
- The ZI shift at lambda = 1 (positivity breaks).
- Obliviousness to a single bit in the POM encoding.
- The draft's irreducibility claim.
- Antipodal relations alone spanning ker Omega.

Attack on the cardinality bounds without the reductions: 16 random restarts per problem with 7 free ontic states. Best residual 0.042 for universal at 1/2 and 1.65 for measurement NC at 1. The same search with 8 states reaches about 1e-15 in both problems, so the search can find models when they exist.

Positive side result: an outcome-deterministic preparation-noncontextual model exists at lambda = 1/2, with 384 ontic states forming one W(F4) orbit (`c2`). Determinism is compatible with preparation noncontextuality here. It fails only together with measurement noncontextuality.

---

## 4. External priority, per claim

Primary sources read for this section: Hance v1 (full text and TeX source), the October Lean file and its problem note (fetched from raw.githubusercontent.com; file sha256 b3d65bf1...), Spekkens 2005 (Sec. VIII), and bibliographic records from Crossref and OpenAlex. Literature search used generic terms only (alphaXiv, OpenAlex, Crossref checker). It found no paper resolving the threshold. The only earlier resolution found is the October record, a public GitHub Lean file. Coverage is not exhaustive.

The October record. the-omega-institute/trureturing, `D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean`, commit 8fb81fccf2887daa3f5aea28369130002676660e. Theorem `result` (file lines 70-71): for real lambda in [0,1], a preparation-noncontextual model on an arbitrary measurable ontic space exists if and only if lambda <= 1/2. It uses every mixture equivalence and all 12 questions. Its upper bound uses five-state mixtures of frame-A states and one tesseract state, integrated against products of the four frame-A responses. Its model has 24 ontic states. Git author date: Sat 10 Oct 2026 15:28:53 +0800 (07:28:53 UTC). Preregistration issue #14971, opened Oct 10, 2026, credits the upper bound to the parity-oblivious bound of Spekkens et al. (via Chailloux et al.) and leaves measurement contextuality open. Caveat: git author dates are self-reported. The issue date is a server date. A GitHub push record could not be fetched (API blocked for this repository).

| Claim | Status | Citation |
|---|---|---|
| Prep threshold 1/2 | superseded | October record above. Upper bound alone: known kind since 2009, Spekkens, Buzacott, Keehn, Toner, Pryde, PRL 102, 010401 (2009), ceiling (1 + 1/n)/2 applied to Hance's own (4,1) encoding (Hance v1 source line 310) |
| Universal threshold 1/2 | known kind | one-line corollary of the October model (responses linear; checked in c2); not stated there. LP framework: Selby et al., PRL 132, 050202 (2024); Schmid et al., PRX Quantum 2, 010331 (2021) |
| 19-dim pairwise span | new as far as checked | elementary |
| S_24 <= 3/4 | known kind; instance new as far as checked | same form as Hance Eq. (2) (source lines 176-179) and Mazurek et al., Nat. Commun. 7, 11780 (2016) |
| 8-state model | new as far as checked | strict compression of the October 24-state model; both are nonnegative frame quasi-probability representations (Spekkens, PRL 101, 020401 (2008); Hance App. A) |
| \|Lambda\| >= 8 at 1/2, and its classification | new as far as checked | none found |
| Measurement NC at 1 | known | Spekkens, PRA 71, 052108 (2005), Sec. VIII.B |
| \|Lambda\| >= 8 at 1, and uniqueness | new as far as checked | none found |
| Determinism obstruction | known kind | elementary; Spekkens 2005 framework. The specific 3-relation minimum is new as far as checked, and minor |
| Two frames classical | known kind | Hance Theorem 12 (source lines 301-304) with Spekkens 2008 |
| 3/4 one-frame threshold | new as far as checked | small |
| Hexagon 2/3 | known | Hance v1, Eq. (2) and line 180; Mazurek et al. 2016 |
| Unique lift | false as stated; repaired form new as far as checked | embedding is Hance Prop. 7 (source lines 192-196) |
| Stabilizer projection conv(A) | known kind | elementary |
| Magic max(1, 2 lambda) | new as far as checked | Howard, Campbell, PRL 118, 090501 (2017) supplies the measure |
| POM (2 + lambda)/4 vs 5/8 | known kind | Spekkens et al. 2009; Chailloux, Kerenidis, Kundu, Sikora, NJP 18, 045003 (2016) (optimum 3/4 at n = 4 equals the lambda = 1 value) |
| Peres 24 rays | not classified | Peres, J. Phys. A 24, L175 (1991); Waegell, Aravind, Found. Phys. 41, 1786 (2011). Their rays are the 24-cell and its dual in a quantum C^4 Kochen-Specker setting. This manuscript is a real 4-ball with binary questions. Only titles and abstracts were compared; no overlap with any claim here was found |

Earlier verdicts tested, not trusted:
- `Portfolio.md:138` and `:343` ("The full preparation threshold had already been publicly proved in October. The smaller hidden-state realization remains potentially valuable."): confirmed from the primary file itself.
- `frontier-audit-20261220/field/Bell.md:24-26` and `Audit.md:1641-1643`: confirmed on the universal corollary, the zero-visibility caveat, lift non-uniqueness, and the PRL page. Added here: the schmid2021 entry is also wrong, uniqueness does hold at lambda = 1, minimal models are not unique, and three relations suffice.
- `3-studies/outside-problems/em-audit-2026-12-18/audit_em_p1.md:23,43`: an earlier version had a timeout and a sorry. A later run of the packaged file reports only standard axioms (section 6).

Citation errors in the manuscript:
- `P/refs.bib:19-26` cites Physical Review X 11, 011009 (2021). That article is Barbier et al., on ecology (OpenAlex W3118764526). The intended work is Schmid, Selby, Wolfe, Kunjwal, Spekkens, PRX Quantum 2, 010331 (2021), or the structure theorem of Schmid, Selby, Pusey, Spekkens, Quantum 8, 1283 (2024).
- `P/refs.bib:28-35`: correct is PRL 132, 050202 (2024), "Linear Program for Testing Nonclassicality and an Open-Source Implementation", by Selby, Wolfe, Schmid, Sainz and Rossi.
- `P/main.tex:36` says "after Theorem 4". In v1 the questions follow Theorem 6 and Eq. (2).

---

## 5. Unresolved obligations

1. Restate the lift claim: unique at lambda = 1, or define the lambda family as the noiseless lift followed by the depolarizing channel.
2. Restate Theorem 1(c) for 0 < lambda <= 1/2, or name the geometric reading of the equivalences at lambda = 0.
3. Cite the October record and Spekkens et al. 2009 for the threshold. Present the contribution as compression, minimality, classification, the one-frame separation, and the lambda = 1 lift.
4. Fix the two bibliography entries and the "Theorem 4" pointer.
5. Fix the register pin: it cites Hance v1 "lines 123 and 190"; in the v1 source the questions are at lines 182 and 284.
6. The cardinality theorems are proved here over the reals for finitely many ontic states. For measurable ontic spaces "number of ontic states" must be defined (for example, support size) before the statement extends.
7. An independent timestamp for the October commit (push record or archive snapshot) was not obtained.
8. Journals, non-English sources and citation-forward coverage were not searched.
9. The Lean file was not rebuilt here. Its status is reported from logs only.
10. Not checked: the rest of the earlier draft (the N-hyperbit family, anisotropic noise, self-testing). Those are outside main.tex.

---

## 6. Evidence roles per claim

"Written proof" means a prose proof and whose it is. main.tex has none. "Lean" is reported from the collection's logs and was not rebuilt: the packaged file (sha256 721ae30c...) is reported compiled with only [propext, Classical.choice, Quot.sound] for all 14 named theorems (`d92abba:4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/work/lean/M10b/TwentyFourCellContextuality.log:1-22`); the default-memory run failed (`.../M10/TwentyFourCellContextuality.log:1`). There is no native .obl for any claim.

| Claim | Written proof | Our exact check | Lean (by source) | Native .obl |
|---|---|---|---|---|
| T1(a) prep threshold | ours (2.2); October file's Lean proof | c2 | prep_noncontextual_iff :1196 | none |
| T1(a) universal threshold | ours (2.3) | c2 | universal_noncontextual_iff :1204, selby_cone_lp_iff :1408 | none |
| T1(b) span, S_24 | ours | c1, c2 | pairwise_prep_noncontextual_le_half :853 | none |
| T1(c) 8-state model | ours | c2 | universal_noncontextual_of_le_half :1140 | none |
| T1(c) \|Lambda\| >= 8 | ours (2.4); draft POST.md prose | c3 | universal_at_half_min_states :1770 | none |
| T2(a) meas NC at 1 | Spekkens 2005; ours | c1, c2 | meas_noncontextual_at_one :1292 | none |
| T2(a) \|Lambda\| >= 8 | ours (2.5); draft prose | c3 | meas_nc_at_one_min_states :2061 | none |
| T2(b) determinism | ours (2.6); draft prose | c4 | no_outcome_det_meas_noncontextual :1027 | none |
| T3 hierarchy | ours (2.7) | c5 | only the 2/3 comparison, :925 | none |
| T3 lift | ours (2.8) | c6 | none | none |
| T3 magic | ours (2.8) | c6 | none | none |
| T3 POM | direct computation; Spekkens 2009 bound | c6 | none | none |

---

## 7. A section-4.1 reading (my reading, in adjacent language)

Source: `origin/claude/obelisk-algorithm-walkthrough:algorithm-20261223/ALGORITHM.md:1283-1336`. Only `case`, `read`, `covers`, `force`, `derive`, `prove`, `refute`, `reuse` and `compile` from the register are used. Everything else here is adjacent language.

- Formulation (F12). X: the 24 preparations and 24 effects of the fragment, with all their mixtures, in the fixed `axis12` order. S: what an ontic state is allowed to `read`: the GPT vector of a preparation (5 numbers) and, under measurement NC, of an effect. T: the 288 table entries at a fixed lambda. A: finite ontic sets, convex mixtures, responses in [0,1] (or {0,1} under determinism). C: the number of ontic states, with the exact LP sizes as the work bound.
- Step 2, strip. Supplied premises: the hyperbit GPT itself; noise on states only; the equivalence set (all 19 preparation relations, or pairwise ones, which span the same space; all 19 effect relations for universal NC); the zero-visibility convention; finite rational ontic spaces in Lean. Stripping tests: dropping the inter-frame equivalences raises the threshold to the hexagon's 2/3 (cases lambda in (1/2, 2/3] break the conclusion). Dropping measurement NC leaves 1/2 on the full 24-cell but moves the one-frame fragment from 1/2 to 3/4. Dropping preparation NC removes every threshold.
- Step 2b, layer: existence (is there a model) and memory (how many ontic states it needs).
- Step 3, `covers`. For lambda <= 1/2: Determined, with certificate the 8-state model. For lambda > 1/2: Collision. One witness pair: the even-parity and odd-parity mixtures of the 16 tesseract states share one record (the same GPT state), so a noncontextual model must give them one ontic mixture. That caps bit recovery at 5/8, while the table gives (2 + lambda)/4.
- Step 4, `force`. Outcome determinism with measurement NC: Neither (no assignment), least witness three two-effect relations (2.6). The same question without measurement NC: Is, at lambda = 1/2 (the 384-state model).
- Step 6, minimum repair. For determinism, the response alphabet must grow from {0, 1} to {0, 1/2, 1}. Two values are impossible (2.6). Three values suffice (the Lambda_8 responses). For compression, the minimum is 8 ontic states: lower bound in 2.4 and 2.5, construction Lambda_8.
- Step 7, composition. The lift passes the uniqueness test at lambda = 1 and fails after composing with the depolarizing step. This is the register's warning that a pass before composition says nothing after it (`reuse`, `compile`).
- Step 9, outcome: Prove (compression and minimality), Reduce (pairwise relations suffice; three relations suffice), and one refutation with witness (unique lift for lambda < 1).

---

Files in this folder: `c24_common.py` (exact arithmetic, own simplex), `c1_geometry_equivalences.py`, `c2_thresholds.py`, `c3_min_cardinality.py`, `c4_outcome_determinism.py`, `c5_frame_hierarchy.py`, `c6_two_qubit.py` with matching `.log` files; `draw_figure.py` and `fig_24cell_thresholds.svg`; `make_results.py` and `results.json`; `run_all.py`.
