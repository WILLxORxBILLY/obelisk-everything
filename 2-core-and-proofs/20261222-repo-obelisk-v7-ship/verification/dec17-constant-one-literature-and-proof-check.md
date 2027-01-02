# The constant-1 entropy inequality on even fermionic elements: literature check and proof check

Written 01:45, Dec 17. Three readers searched the literature. The referee session checked the two six-mode write-ups directly.

## The statement

Twelve (in general 2n) Hermitian Clifford generators, normalized trace τ, N the number operator counting generators in a word. Carlen and Lieb (1993) prove Ent_τ(X²) ≤ 2 τ(X N X) for all Hermitian X, sharp. The claim is that for X in the even subalgebra the constant is 1, also sharp. Equivalent state form: for a pure state of definite total parity on n + n modes with hopping H, n ln 2 − S(ρ_B) ≤ n − ⟨H⟩.

## Literature verdict: not found in print

All three readers returned "not found", none found a contradiction, and none found a short derivation from a printed result.

- **Carlen and Lieb 1993** (arXiv hep-th/9209053), read in full: no remark on even elements, parity or a better constant on a subalgebra.
- **Works citing it**: all 103 titles screened; the closest nine opened (Temme–Pastawski–Kastoryano 1403.5224; Carlen–Maas 1203.5377 and 1609.01254; Arhancet 2402.15440; Wu 2610.33686; Hastings–O'Donnell 2110.10701; Cai–Zhan–Zlokapa 2610.05953; and others). Several restrict to even observables for physical reasons; none claims a better constant there.
- **Closest general theorem**: G. Yao, "Sharp quantum logarithmic Sobolev inequalities via group gradings" (arXiv 2610.25180v2, 15 Dec 2026). It does not treat the Clifford even subalgebra, and its hypothesis cannot hold here (reader's inference, see next section).
- **Closest analogue**: Junge, Palazuelos, Parcet, Perrin and Ricard, "Hypercontractivity for free products" (arXiv 1211.4759), where the matching factor-of-two question for paired generators was open in the free-group setting.
- **State form**: Holevo and Shirokov (arXiv 2609.12667) prove a different entropy bound with no hopping and no parity. Not comparable.

One reader's estimate that the result is unpublished: about 85%.

## Not opened by anyone

- Gross, J. Funct. Anal. 10 (1972), "Existence and uniqueness of physical ground states".
- Gross, Duke Math. J. 42 (1975), "Hypercontractivity and logarithmic Sobolev inequalities for the Clifford-Dirichlet form".
- Lindsay (1990); Lindsay and Meyer (1992); Biane, "Free hypercontractivity" (1997).
- Gross's 2006 survey.

These are known only second-hand, through Hu's 1993 seminar summary and later papers. Gross worked with even elements for physical reasons, so a referee would check these first.

## Why it is not a corollary

- **The commuting version is false.** Even functions on the three-bit cube form a four-point space; f = (3, 1, 1, 1) gives Ent(f²) = 1.6479 against 1.5. Two readers found this independently. Any proof must use anticommutation.
- **It is strictly stronger than Carlen–Lieb.** The even subalgebra of Cl_{2n} is the full Cl_{2n−1}, and under that identification the claim reads Ent(X²) ≤ 2 τ(X ⌈N/2⌉ X).
- **No transference** from the cube, the full Clifford algebra, mixed spin systems or product qubit channels for n ≥ 3 (reader's argument).
- **Local expansion at the identity** shows no violating direction: orders two and three are neutral on degree-two elements, and order four leaves a positive deficit (2/3)Σλ_j⁴.

## Numerical evidence for general n (one reader, n = 3, 4, 5)

- Optimisation of (Ent − τ(XNX))/τ(X²) over all even Hermitian X at fixed τ(X)²/τ(X²): always negative, and equal to eight digits to the optimum over diagonal elements alone.
- Hypercontractive form at seven (p, q) pairs for n = 3, 4: holds at the critical time, fails at 0.9 of it.
- The margin shrinks roughly like 1/n. Nothing contradicts the claim.

Scripts: `/private/tmp/claude-501/s/599562760948/scratchpad/litcheck/` (scratch; not durable).

## Proof check of the two six-mode write-ups

**`research/v7/six-mode-proof/` (manuscript, uncommitted at 01:11).** Every step re-derived by hand; no error found. The exact checker passes. Independent numerical tests of the four parts that do not need a maximizer:

| Part | Test | Result |
|---|---|---|
| Hopping estimate (Lemma 1) | Random inputs, then optimisation against it | Reaches the bound, never exceeds it |
| Skew-part bound (Lemma 3) | 4,000 complex blocks | Reaches the bound, never exceeds it |
| Upper estimate (Section 4) | 120 cases | Holds |
| Logarithm compression (Section 5) | 60 positive inputs | Holds |

The two-plane bound (Lemma 2) uses the maximizer and was checked by hand and against the checker. Final margin: 0.9894 against a required 0.99.

**`research/v7/six-overlap/` (commit `78f7c1b0`).** Main result re-derived by hand; no error found. It proves E − D ≥ E²/36 up to E = 0.054 and 0.003E − 0.000081 above, and the exact entropy profile at low energy. Its checker passes. Independent tests: eigenvalue pairing of the symmetrised commutator holds to 14 decimals; the surplus bound was never violated on 240 near-extremal inputs. The last section, on the odd-block overlap, was not checked.

Gemini saved an independent check of the manuscript that agrees.

## Limits

- Six modes only. The method uses an antiunitary whose square is −1 at n = 6 and n = 7 and +1 at n = 5 and n = 8, and numerical margins specific to n = 6.
- One careful read plus numerics by the referee, and one by Gemini. Not a journal referee report and not Lean.
- The Majorana interval 1.078066 < C_Q < 1.91227 is unchanged. The bound C_Q ≤ 1/ln 2 needs the inequality for every n.

## Added 02:20: the chat-only seven-mode lemma (thread 01a26b9b)

Source: lines 909 to 1011 of the owner's note `knowledge/notes/inbox/side sessions.md`. The argument was given in chat and never saved to a file by the session.

**Claim.** On thirteen generators, split a Hermitian odd element B by degree into U (degrees 1, 5, 9, 13) and V (degrees 3, 7, 11). Then D(U) ≤ E(U) − ‖U‖², and for all of B the only term with the wrong sign is the cubic one, with coefficient ln 32. Consequence: every even seven-mode input with no degree-four part satisfies the constant-1 inequality, given the six-mode theorem.

**Check by the referee: re-derived by hand, no error found.**

- The antiunitary commutes with all thirteen generators on dimension 64 and squares to −1, so U has doubled eigenvalues: 32 equally weighted points.
- The complete-graph log-Sobolev constant for 32 points is (16/15) ln 31 = 3.6629, below the 4 that degree five supplies.
- ‖U₁‖ ≤ τ|U| holds because a unit combination of generators is an involution.
- V has eigenvalues in opposite pairs, so D(V) ≤ ln 32 · ‖V‖².
- D(U+V) ≤ D(U) + D(V) + 2‖V‖² follows from Ball–Carlen–Lieb, since U − V has the same spectrum as U + V.
- The reduction from seven modes uses the faithful representation; odd words stay orthonormal in the 64-dimensional one, so the degree bookkeeping carries over.

Numerical test (referee's script): 300 random inputs. Eigenvalue pairing holds to 14 decimals. Largest (D(U) − E(U) + ‖U‖²)/‖U‖² is −0.00004; largest for odd elements with no cubic part is −0.0014. Never positive.

**Limits.** The 32-point constant is specific to this size: at fifteen generators the doubled spectrum has 64 points and the constant is 4.28, above 4. The averaged "necessary condition" on violations (line 1007) was not checked.

## Added 02:55: check of commit `2f61cbf1` (`research/v7/thirteen-odd/`)

Claims: at seven modes the constant-1 inequality holds for even inputs with degrees in {0,4,6,10,14} or in {0,4,8,10,12,14}; a unit cubic on thirteen generators has operator norm at most √7 and a unit quintic at most √21; inequality (2), D(V) ≤ ln 7·‖V‖² + 4‖V − V₃‖² for odd V; a heat-flow reduction for signed inputs.

Referee's check:
- Spinor caps: confirmed numerically and tight. Optimisation over unit vectors reaches 7.0000 and 21.0000 and no more. The identities v₅ = 21 − 6v₁ and v₀+v₁+v₄+v₅ = 32 hold to 14 decimals on 200 random vectors; v₁+v₃ never exceeds 7.
- Inequality (2): re-derived by hand from the scalar comparison, no error found. Its tightest scalar point has margin 0.02. No violation on 300 random odd inputs.
- The two odd families (degrees 3,5,9,13 and 3,7,9,11,13): odd excess never positive in 420 random and optimised trials.
- The session's exact checker reproduces its saved output.

Not checked: Section 1 (the signed heat estimate) and Section 4 (the cubic–quintic crossing). Both are long written arguments. The seven-mode conclusions depend on them, so those conclusions rest on Codex's written proof alone.

The file states its own limits: a union of allowed degree sets does not give the result on their sum; the unrestricted seven-mode case and all n remain open; the interval for C_Q is unchanged.

## Added 03:20: the two remaining sections of `thirteen-odd/README.md` (commit `2f61cbf1`)

Both re-derived by hand, line by line. No error found.

**Section 1, the signed heat estimate.** Q(X) ≥ Σ_j (w_j g(w_j) − d(B_j)) ≥ 2E²/(3m) − Σ_j d(B_j).
- The per-letter split, the vanishing initial pairing, and τY² = 1 − w + wt² check.
- The derivative bound follows from: divided differences of x ln x² as averages of 2 + ln x²; (ua + (1−u)b)² ≤ ua² + (1−u)b² for the commuting left and right multiplications; monotonicity of log; compression to the diagonal in the eigenbasis of O; and Gibbs' inequality. Each step checks.
- The identity E − D = 2∫Q along the heat flow checks, including the changing mass, and it does not need X ≥ 0. That matters because taking absolute values would destroy the degree support.
- Numerical test: 205 signed inputs at two to five modes. Smallest (left − right) is −1.4×10⁻¹⁴, which is rounding at the equality cases.

**Section 4, the cubic–quintic crossing.** If r ≤ 7 then d(V + bP) ≤ 0.
- The two first-order traces vanish by the antiunitary symmetry.
- The second-order bound, increment/y ≤ 2 + E ln(r + yT²L) − E ln(1 + yS), was re-derived from the Taylor remainder, Jensen on the spectral measure, and the exact mass term. It checks.
- L ≤ 21 + 2√(231q) follows from the spinor identities.
- The comparison between 3T² and a uniform variable checks (single crossing at 3/4, equal means), and so does the improved version with saving (2/15)(y/(1+3y))².
- The three ranges of y close: for y ≤ 3 the cost 0.0471 is below 2 − ln 7 = 0.0541; for 3 ≤ y ≤ 4 the net 0.0462 is below 0.0541; for y ≥ 4 uniform convexity gives ln 7 − y(4 − ln 32) < 0.
- Numerical tests: the second-order bound held in 900 random cases (smallest margin 0.013) and in 3,200 cases from a commuting family built to push r up (largest r reached 2.46 of the allowed 7; smallest margin 0.12). The odd excess was never positive.

**The seven-mode statements themselves.** 80 direct tests at seven modes on both degree families: (D − E)/mass at most −0.003.

**Standing.** With the earlier checks, every section of this commit has now been re-derived by the referee. Margins are thin in two places: 0.0462 against 0.0541 here, and 0.02 in inequality (2). My numerical tests did not reach the extreme end of the allowed range (r near 7), so that end rests on the written argument.

## Added 04:40: independent check of `research/v7/c76-fusion-2cat/` (commit `d288dd84`)

Checked against the local copy of Lin, Wang and Zheng, "Fusion rules for group-theoretical fusion 2-categories" (arXiv:2611.40806), as downloaded to disk, and against the repository's own definition of the class.

**1. Is the tested 4-cocycle the class C76? Yes.**
- The study uses x(g)x(h)y(k)a(l)/2 on elements coded 8a + 4s + u. That is the cochain `om` of `research/abelian-blind-twist/q8xz2.py`, whose comment reads "class = om/2".
- Referee's own code confirms it is a 4-cocycle on all 16⁵ inputs and that it trivialises on every one of the seven order-eight subgroups, hence on every proper subgroup.
- It is nonzero in cohomology: a coboundary would leave the gauged 2-category unchanged, and the object count changes.

**2. Does it implement the paper faithfully? For the parts re-implemented, yes.**
The referee wrote a separate implementation from the paper's equations: the stabilizer cocycle, the comparison cochains θ and α, the ambient factor β, and the transport to a chosen representative, with a separate exact solver over Z/4096. It shares no code with the study. Internal identities the paper states held on every input: dθ_g = ξ_g · ℓ_g*α, dΦ = ξ_u, and the factor set of invertible objects is a cocycle.

**3. Do the three separations hold? Yes, all three.**

| Claim | Study | Referee's own computation |
|---|---|---|
| Four quaternion subgroups: simple objects | 12 → 11 | 12 → 11 for all four |
| Four quaternion subgroups: invertible objects | C₂ → 1 | 2 → 1 for all four |
| Three abelian order-eight subgroups: simple objects | 20 → 20 | 20 → 20 for all three |
| Three abelian order-eight subgroups: invertible objects | C₂×C₂ → C₄ | square of a lift trivial → nontrivial, for all three |
| Three quaternion boundaries: closed-loop defect | 0 → 2 in Z/4 (hence 32 → 0) | 0 → 2 for all four triples |

The quaternion result also follows from theory alone: for the coset of the central element t, the block class is the slant of the twist, x∪x∪y/2 on Q₈, which is the element 4 of H³(Q₈; Q/Z) = Z/8. It restricts to zero on every proper subgroup and not on Q₈, so exactly one object is lost.

**Not checked:** composition of 1-morphisms (the dihedral-to-quaternion change inside End), the eleven other proper subgroups, the 57-pair mixed-boundary census, and dependence on all ψ choices (the referee used one trivialisation per subgroup; for the quaternion and triple results the answer is independent of that choice by a short argument).

**Two limits.**
- The mixed-boundary formula is the study's own extension. The paper treats one algebra. The three-boundary result is stated in that extension; the plain difference of trivialisations gives the same defect.
- The paper copy is the file on disk; nobody has compared it with the published arXiv version.

## Added 05:35: is `Obelisk.recovery_iff_constant_on_fibres` safe to lean on?

Yes. Read-only check, no Lean run by the referee.

- Statement and proof read in full (`core/Obelisk/Recovery.lean`, 19 lines). Both directions are correct. One axiom, `Classical.choice`, used to pick a preimage.
- Registered in `WALL.md` (line 1405) and locked by `core/Guardrails/Obelisk/Recovery.lean`, which fixes both the statement and the axiom list. The full check passed at 02:25:48 on `d19f1129` with this file in it.
- 228 copies of the file exist across `obelisk-v7`, `obelisk-v6-wt` and `obelisk-v7-wt`. All 228 have the identical statement and proof. No copy contains `sorry`.
- `obelisk-v6-wt/origin-survival/synthesis/Bridge.lean` imports the compiled v7 theorem and uses it in five theorems; its log shows only `propext` and `Classical.choice`.

Scope of the theorem, which every use inherits:
- The decoder is any function at all. "Recoverable" means exactly and deterministically, with no limit on cost. A "no" is therefore strong; a "yes" is existence only.
- It says nothing about probabilistic, approximate or quantum recovery.
- The state space, the record and the target are chosen by whoever applies it. The theorem cannot check that choice.

In `Bridge.lean`, `relative_read` assumes the hypothesis `disjoint`, which is the property that carries the content. That property is confirmed for the two geometries by `bridge.py` (46,080 and 261,120 cases, all correct), not by Lean.
