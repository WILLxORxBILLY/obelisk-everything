# Seat 6 report: hidden state and dilation (lumpability, realization, dilation, indivisibility)

Continued from the seat-06 checkpoint, which had read the files but recorded no conclusions. Marks: **read** (source opened), **computed** (done here, sympy or numpy, one-shot), **recalled** (memory, not opened), **inferred** (my step).

## 1. Verdict

The program's fold results are exact instances of classical lumpability and realization theory. The first-derivative ranks 9, 35, 135, 527 measure how far the fold is from Kemeny–Snell strong lumpability. The Ho–Kalman minimal hidden dimension is one larger: 10, 36, 136, 528, which equals n(n+1)/2. So the sealed two-sheet host is itself a minimal realization of its folded table. The pooled-contact counts 19, 71, 271 are scalar McMillan degrees. The "ten-vertex graph beats eight reads" result is Gauss quadrature, which is the lower principal representation in Chebyshev-system moment theory, followed by a Cauer ladder.

The new result (computed) is the Rogers–Pitman answer to H9. Weak lumpability asks whether the fold becomes Markov for a well-chosen preparation, not for every preparation. On the declared 3D body (ring weight r) the axisymmetric heat law fails this test for every preparation kernel. Once the best kernel is chosen, the whole obstruction is one inverse-square potential difference, (1/y² − 1/x²)/8.

That potential cancels in exactly two cases: weight r² (Hermitian matrices, β = 2), and the half-integer angular sector |m| = ½ on the declared body. Under H1 that sector is supplied naturally by the eigen-axis of M, whose sign flips once around the axis.

## 2. Dictionary

| Object here | Established object | Status | Mark |
|---|---|---|---|
| Fold rank (I−P)LJ, values 9/35/135/527 and n(n−1)/2 | Defect from Kemeny–Snell strong lumpability (Dynkin's criterion) | exact | inferred from repo definitions |
| Exact minimal hidden dimension with every pair address as a port | Ho–Kalman / Kalman minimal realization order = block-Hankel rank | exact. Cone3D and Cone3DExactArea: McMillan degree 20, 72, 272, 1056 at n = 4, 8, 16, 32 (every site), so hidden_min = n(n+1)/2. MatchedCylinder: hidden_min = n(n−1)/2, equal to the repo's rank. FlatMeridian: 0 | computed |
| Pooled single-contact order 19/71/271 | SISO McMillan degree = number of distinct eigenvalues with nonzero residue | exact (repo's own Vandermonde argument is this theorem) | read (branch README) + recalled |
| Ten-state passive fit to eight reads | Gauss quadrature = lower principal representation of a T-system moment point (Karlin–Studden), then Stieltjes continued fraction = Cauer RC ladder (Jacobi path) | exact | read (repo) + recalled (names) |
| R1: rank(I−Q²) ≤ dim H for an involutive dilation | Halmos one-step dilation. For Q = Qᵀ with ‖Q‖ ≤ 1, Halmos's unitary [[Q, √(I−Q²)], [√(I−Q²), −Q]] is already an orthogonal involution, so R1-attainment = Halmos restricted to the defect space | exact for symmetric contractions. For general Q (the non-unitary case) R1 is the algebraic block identity Q² + UV = I | read (Halmos statement, arXiv:2104.07544 §1, Thm 1.1) + computed (check of U²) |
| Same-operation return contract (C3) | Not the Sz.-Nagy power dilation: R² = I compresses to I, not to Q² | false friend | inferred |
| Folded heat table K(t) = P e^{tL} J | An indivisible stochastic process (Barandes §2.1) | exact. At n = 4, K(s) is invertible and the unique divider K(s+t)K(s)⁻¹ has negative entries (−0.024 at s = t = 1/32; −1.58 at s = t = 1/8) | computed + read |
| Canon 4.4 complete state; 4.3 trace | Prescient (sufficient) state; the causal state is the minimal one (Shalizi–Crutchfield) | exact given an extra choice: minimality. With linear prescience and all pair ports, the minimal complete state is the whole two-sheet host. The trace is then exactly the partner-difference space, of dimension n(n+1)/2 | computed + read (abstract) + recalled (theorems) |
| H8: flat measure on Sym₂(ℝ) is r dr dθ dD | Weyl integration formula, β = 1, Vandermonde factor | exact but tautological: Sym₂(ℝ) with the Frobenius norm is ℝ³, and (D, r, θ) are its cylindrical coordinates | inferred |
| H9: drift mismatch = F_y/y − F_x/x | Failure of Dynkin's criterion (strong lumpability) for M ↦ \|M\| | exact. But H9's appeal to Rogers–Pitman resolves *negatively* for β = 1 (§3) | computed |
| H10: mirror = a reflection in B₂ | The mirror is s_{e₂} (λ₂ ↦ −λ₂). Dyson β = 1 has drift only for the root e₁−e₂ (y = r). The fold creates the e₁+e₂ term (x = D). The Markov completion is the B₂ radial Dunkl generator with equal long-root multiplicities, weight xy | exact at generator level | computed + recalled (Dunkl) |
| H11: holonomy and angular order | The bulk half-integer sector \|m\| = ½ is the unique sector on the declared body whose fold is locally Markov (§3) | exact at generator level. Not cone-versus-cylinder specific | computed |

## 3. Theorems that transfer

**T1. Rogers–Pitman criterion** (Rogers & Pitman, "Markov functions," Ann. Probab. 9 (1981) 573–582).
- Statement: suppose Λ is a Markov kernel from S′ to S with ΛΦ = I, and ΛP_t = Q_tΛ. If X₀ ~ Λ(y, ·), then φ(X) is Markov with semigroup Q_t. Dynkin's criterion is the special case where the image is Markov for all initial laws. **Read**: the statement as reproduced in secondary sources (math.utah.edu notes; arXiv:1610.01524 Thm 3.11 cited). The original was not opened.
- The fibre condition ΛΦ = I forces Λ(p, ·) = w δ_p + (1−w) δ_{σp}.
- A necessary condition at the generator level is that L must preserve ker Λ. I applied it to L = ½Δ + (k/2y)∂_y − μ/(2y²) on the meridian (x, y) = (D, r), with σ(x, y) = (y, x) (**computed**, sympy):
  - Second-order terms cancel.
  - First-order terms force w/(1−w) = c·(y/x)^{k/2}. The ring-weight ratio y/x itself fails for k = 1.
  - What remains is the zeroth-order residual c·(x² − y²)(k² − 2k + 4μ)/(8x²y²) × (a positive factor). It vanishes identically iff **k² − 2k + 4μ = 0**.
- Equivalently (**computed**): √y·L_m·(1/√y) = ½Δ + (¼ − m²)/(2y²) for k = 1. The m = 0 residual is u/(8y²), m = ½ gives 0, and m = 3/2 gives −u/y².
- Consequences:
  - (a) Declared body, axisymmetric fields (k = 1, μ = 0). No nondegenerate preparation makes the fold Markov. The repo's "hidden state is needed" therefore holds for every preparation family, not just for symmetric lifts.
  - (b) Degenerate kernels w ≡ 0 or 1 (read one sheet only) always work when Γ is sealed. This is the repo's "exterior-only contact admits an exact one-sheet realization".
  - (c) k = 2 (Hermitian 2×2, H8's β = 2): locally Markov, with odds y/x.
  - (d) k = 1 with |m| = ½: the half-integer sector is √y-conjugate to the flat Laplacian, which commutes with the reflection. Locally Markov, with odds √(y/x).
- Boundaries (**inferred**). Exactness of (d) also needs σ-matched boundary laws. In u = √y·g variables:
  - The axis is Dirichlet. Its mirror image is the plane D = 0 through A, so that plane must also be held at zero.
  - A Neumann seal on Γ becomes Robin with opposite signs on the two sides, so Γ must be transparent or held.
  - The base and the outer wall must be Robin-matched.
- So even in the half-integer sector, the program's sealed host keeps memory, but only through its boundary laws.

**T2. Burke–Rosenblatt** (1958, Thm 1, as Theorem 2.23 of arXiv:2412.19742 §2.5; **read**).
- Statement: let P be stochastic and α a stationary law with α > 0. If the chain is reversible and lumps weakly under f, then f is a strong lumping.
- Fit: the sealed heat skeleton e^{τL} is reversible for the volume measure. The repo has proved that it is not strongly lumpable at the generator level.
- Gives (**inferred**): the fold of the *equilibrium* heat chain is not Markov, apart from possibly isolated τ. The memory is therefore visible in passive multi-time equilibrium fluctuations of the folded readings. No preparation is needed.

**T3. Kemeny–Snell lumpability; Rubino–Sericola; Gurvits–Ledoux** (**recalled**: Finite Markov Chains 1960 §6.3; J. Appl. Prob. 1989; Linear Algebra Appl. 2005).
- Strong lumpability holds iff block transition rates are constant within each block. This is exactly (I − JP)LJ = 0.
- The set of initial laws that make a function of a chain Markov is computable as an invariant subspace.
- Finite check (**computed**). A nondegenerate Λ requires equal escape rates at partners, because partners are not linked. On Cone3D at n = 4 that holds at only 1 of 10 fibres; for example fibre (0,1) has rates 4 against 3. At n = 8 it holds at 15 of 36.
- Then (**inferred**): odds propagate along links, so only one-sheet kernels survive. This is the finite shadow of T1's boundary mismatch.

**T4. Ho–Kalman and the state-space isomorphism theorem** (**recalled**: Ho & Kalman 1966).
- Statement: the minimal order equals the rank of the Hankel matrix, and any two minimal realizations are similar.
- Gives: hidden_min = n(n+1)/2 on the cone (**computed**). That is one more than the first-derivative rank. The second-moment identity PL²P − (PLP)² = B*B only bounds the order from below. A rival that reproduces every pair-port response with the same dimension must be *linearly similar* to the host. The cut cylinder tie is that similarity, realized as identity.
- I did not identify the extra direction. The rank-2 long-time map, rank K(∞) = 2 (**computed**, from the two sealed sheet heats), is a candidate.

**T5. Halmos dilation and the Sz.-Nagy–Foias defect theory** (**read**: statements of Halmos and Sz.-Nagy, arXiv:2104.07544 §1 Thms 1.1–1.2; **recalled**: SzNF ch. I, defect operators D_T = (I−T*T)^{1/2} and the characteristic function Θ_T).
- R1 is the involutive one-step case. Minimality corresponds to dim D_T = rank(I − T*T); for symmetric Q this is rank(I − Q²).
- There is no power dilation under the involution contract.
- The characteristic function is the transfer function of the memory channel. Its continuous-time analogue is the repo's kernel M(t) = B e^{−Ht} Bᵀ.
- Related recent work: a 2026 note "Dilating contractions into involutions" (Linear Algebra Appl.), cited in the comments on arXiv:2602.19599 (**read**: existence only, not its content).

**T6. Barandes divisibility** (arXiv:2302.10778 §2.1 and §3.1–3.7, **read**).
- Divisible means Γ(t←t₀) = Γ̃(t←t′)Γ(t′←t₀) with Γ̃ stochastic; indivisible means no such Γ̃ exists.
- A representation Γ_ij = |Θ_ij|² on ℂᴺ always exists but is not unique. Making it unitary needs a dilation to at most N³ configurations.
- The program's rank-1 → rank-2 example (coherent-polar-bridge §5) is an exact instance.
- New here (**computed**): the classical folded heat table is already indivisible (T-row above). Indivisibility therefore needs no quantum dynamics.

**T7. One-port passive realization and moments** (Foster, Cauer; Stieltjes; Karlin–Studden, Tchebycheff Systems 1966 ch. II; **recalled**).
- Every completely monotone finite-sum return is realized by an RC ladder whose order equals the number of modes.
- Exponentials e^{−λt_i} form a T-system. An interior moment point has principal representations of index m/2, so 9 numbers (h₀ … h₈) need only about 4–5 transient atoms. The repo's five Gauss nodes are this.
- Exact separation of orders N₁ and N₂ needs N₁ + N₂ equispaced noiseless samples (difference of two linear recurrences). That is consistent with the repo's 2m-tick test.
- With noise, the resolvable number of rates grows only logarithmically in the signal-to-noise ratio (Bertero–Boccacci–Pike, Proc. R. Soc. A 383 (1982) 15; bibliographic record **read**, content **recalled**).

## 4. False friends

- **Sz.-Nagy power dilation for R1.** The involution kills powers.
- **"Two-port data breaks the tie."** For a simple eigenvalue each residue matrix has rank 1, so a second port adds only per-mode signs. Every symmetric positive-real matrix response has a reciprocal passive realization if transformers are allowed (Bott–Duffin/Belevitch, **recalled**).
  - What is genuinely extra is *positivity*: a heat graph must be a symmetric Metzler realization. Minimal positive-realization dimension can exceed the McMillan degree (Benvenuti–Farina, IEEE TAC 2004, **recalled**).
  - The repo's switched cross-return test, which defeats the disconnected fit, is a positivity argument of this kind.
- **Non-reciprocity.** It would be a different law, not a measurement. A half-flux (Möbius) sector is time-reversal invariant, so it stays reciprocal.
- **H9's Rogers–Pitman hope** for β = 1. It fails (T1a).
- **H8 as content.** It is a coordinate identity.
- **"Cylinder cannot copy."** Cone3D is the solid cylinder r ≤ 1, 0 ≤ D ≤ 1 with an insulating membrane on Γ. A cylinder "with the same seal" is the same operator, so no port theorem can separate them.

## 5. Strongest rival reading of the best finding

T1(d) is classical: √r conjugation removes the radial inverse-square term exactly at angular order ½. That is the elementary Bessel functions J_{±1/2}, and the half-flux Aharonov–Bohm problem.

On this reading nothing in it is conical:
- Any reflection line through A works in the conjugated flat picture.
- A cylinder carrying the same membrane and the same sector folds identically.

What is specific to slope 1 is only this: the mirror image of the axis is the flat plane through A (**inferred**). The finding is therefore a statement about revolution (k = 1) and about which field sector the cell reads, not evidence for the cone over the cylinder.

## 6. Three next steps

1. **Lean (no Mathlib).** Prove, for every n ≥ 2 on the equal-half host, that fibre (0,1) has partner escape rates 4 and 3 (exact rationals), and that equal escape rates are necessary for a fibre-supported intertwining kernel with 0 < w < 1. Result: the fold is not weakly lumpable for any nondegenerate preparation, at all sizes.
2. **Experiment.** On the axisymmetric mesh, add the angular term m²/r_i² (times site volume) and compute the Λ-weighted fold residual at m = 0, ½ and 3/2, using a transparent Γ and a held plane through A. Rival: the same mesh at m = 0. Success means the residual scales like h² at m = ½ and stays order one at m = 0 and m = 3/2. Also run the equilibrium multi-time test predicted by T2.
3. **Founder choice.** May a field on the body carry half-integer angular order? Under H1 this is a sign-flip "polarity" given by M's eigen-axis (Berry phase π about the axis). And is the plane through A held? Those two choices select the only sector whose fold needs no hidden state.

## 7. Sources

**Opened**
- arXiv:2302.10778 abstract and HTML v3 §2.1, §3.1–3.7.
- arXiv:2309.03085 abstract.
- arXiv:math-ph/0611057 abstract.
- arXiv:2012.01894 abstract.
- arXiv:cond-mat/9907176 abstract.
- arXiv:2412.19742 HTML §2.5 (Thm 2.23, Burke–Rosenblatt).
- arXiv:2104.07544 §1 (Halmos and Sz.-Nagy statements).
- arXiv:2602.19599 abstract and comments.
- math.utah.edu/~alberts/notes/sle-markov-functions/continuous-pitman-rogers.
- Bertero–Boccacci–Pike bibliographic record (scilit).

**Repo**
- obelisk-v5 arena/fold_memory/README.md, ranks.py, hosts.py.
- Branch two-setpoint-order: setpoint_order/README.md and forecast.md.
- v3 mediated-relations note §1.7 and §2.4–2.6.
- v3 coherent-polar-bridge §5.

**Recalled**
- Rogers–Pitman 1981 original; Kemeny–Snell 1960; Burke–Rosenblatt 1958 original; Rubino–Sericola 1989; Gurvits–Ledoux 2005; Ho–Kalman 1966.
- Sz.-Nagy–Foias ch. I; Karlin–Studden 1966; Foster, Cauer, Bott–Duffin, Belevitch; Benvenuti–Farina 2004.
- Dunkl radial processes; Longuet-Higgins and Berry sign change; Shalizi–Crutchfield theorems.
