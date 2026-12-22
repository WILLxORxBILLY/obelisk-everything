# Seat 7 report: non-invertible symmetry, duality defects, folding

Continued from the seat-07 checkpoint, which had fetched the five charged papers but recorded no conclusions. It builds on H10 and on seat 6's report (half-integer sector, held plane through A). Marks: **read** (source opened), **computed** (done here with sympy or numpy, one-shot), **recalled** (memory, not opened), **inferred** (my own step).

## 1. Verdict

The Lean-checked "Ising fusion" in `PolarBridge.lean` is true, but it is the algebra of any self-adjoint partial isometry. R is the sign of the bridge generator K. η = 2R² − 1 is +1 on the range of K and −1 on its zero modes. The √2 is a normalization with no content.

None of the program's field-level mirrors is a duality defect in the technical sense:
- the swap exchanges the two sides, so it can be folded but not gauged on one side;
- the fold is the Z₂ condensation defect 1 + η, which is twice a projector, not its square root;
- the one-sided mirror does not exist.

The genuine non-invertible structure is in H10's reflection group:
- The meridian half-plane is the signed plane divided by the half-turn. The half-turn generates a non-normal Z₂ inside B₂.
- On that quotient the cone-wall reflection survives only as a two-branch line of quantum dimension 2. One branch is the partner below A, the other the partner above A. The cut at A is what makes the mirror single-valued.
- Among angular sectors (seat 6's computation), the only Z₂ whose insertion makes the mirror a symmetry of the heat generator is the sign of H1's eigen-frame. Its flux runs along the axis and its sector has half-integer angular order.
- At generator level none of this separates the cone from the sealed cylinder.

## 2. Dictionary

| Object here | Established object | Status | Mark |
|---|---|---|---|
| R = [[0,Q],[Q†,0]] (`PolarBridge.lean`) | sgn(K), the polar (sign) part of K = [[0,B],[B†,0]] | exact (S invertible on the active space, as in the engine) | computed: ‖R − sgn K‖ = 1.8·10⁻¹⁴ on a random rank-3 B; algebra inferred: R = K(K²)^{+½} |
| η = 2Π − I | (−1) on ker K, +1 on ran K | exact; η is a function of the Hamiltonian, not an independent symmetry | computed: dim(η = −1) = dim ker K = 5 |
| N = √2R, N² = 1 + η, Nη = ηN = N, η² = 1 | Representation of the Ising (TY₊) fusion ring | exact but tautological. Any self-adjoint N with spectrum in {0, ±√2} gives one. The three ring characters are (η, N) = (1, √2), (1, −√2), (−1, 0) | inferred, checked numerically |
| Fold (pool partners), F = ½(1 + U) with U the half-density mirror | Condensation defect C = I + η = "twice the projection operator" | exact. (1 + U)/√2 also satisfies the Ising ring with η = U, so the ring alone certifies nothing | read (arXiv:2308.00747 §6.3.1) + computed |
| Mirror on points, Γ its fixed set | Folding trick: an interface becomes a boundary of the doubled system on one chamber | exact given an extra choice (an interface law on Γ) | recalled + inferred |
| Lattice KW, D² = (1 + η)T⁻¹ | R² = Π | false: no translation, no locality, no order/disorder exchange | read (arXiv:2401.12281 eq. 1.4) |
| H10: eight 45° wedges of B₂ = D₈ | Linear signed meridian plane | exact there. In the program, however, the 3D mirror is s₁ on y > 0 and s_y s₁ s_y on y < 0 | computed: s₁s_y has order 4; s₁s_ys₁ = (x ↦ −x) |
| Meridian half-plane = signed plane / ⟨s_y⟩ | Gauging a non-normal Z₂ ⊂ D₈ | exact as geometry (correspondences). It is a symmetry of dynamics only if the generator is B₂-invariant | computed + read (arXiv:1704.02330 §5.3.1) |
| Image of the mirror in that quotient | Double-coset line H s₁ H: size 4, H ∩ s₁Hs₁ = 1, so quantum dimension 2 | exact | computed; dimension formula recalled |
| Declared weight \|y\| | Invariant under the Klein group {1, s_x, s_y, −1}, not only under y ↦ −y | exact on the double cone; on the cone below A only s_y acts | computed |
| Fold kernel | ℝ[x² + y²], strictly smaller than the B₂ invariant ring ℝ[x² + y², x²y²] | exact | computed |
| H1 eigen-frame sign | Z₂ flux along the axis (sign change round a degeneracy). Twisted sector = half-integer m | exact | computed: v(θ) = (cos θ/2, sin θ/2), v(θ + 2π) = −v; theorem recalled |
| Γ as "how the fields touch" | Half-gauging interface with Dirichlet a\|_Γ = 0 | analogy only (no gauge field, no law) | read + inferred |
| 2cos(π/4) = √2 | Ising quantum dimension √2 = √\|Z₂\| | false friend (numerology) | inferred |

## 3. Theorems that transfer

**T1. What `PolarBridge.lean` proves (charge 1).** Read, lines 1–270.

Hypotheses are packaged as `PolarData`: B = QS, Q†Q = Π_cell, QQ† = Π_int, Π_cell idempotent, S Hermitian, Π_cell S = S. The file does not construct S = √G or (G⁺)^{½} by functional calculus, and it does not formalize e^{−isK}.

Proved:
- K W = W S with W = (1/√2)[Q; Π_cell];
- R² = Π and R³ = R;
- `N_sq`: N·N = 1 + η, literally, with η = 2Π − I and Π = Π_int ⊕ Π_cell;
- Nη = ηN = N and η² = 1;
- R commutes with X_u, K_M and K_H;
- the pairing defect;
- gated cells lie in ker R.

η plays the role of the ±1 grading of paired versus unpaired modes. Because R = sgn K (computed), the gated-cell theorem says gated cells are zero modes of K. The founder's question in R-031 ("a function of its Hamiltonian") has an exact answer: R = K(K²)^{+½}. It therefore commutes with every operator that commutes with K, which is why the commutant results hold.

**T2. Half gauging** (Shao, arXiv:2308.00747 §6.1–6.2, eqs. 6.1, 6.5–6.9; read).
- Setup: a QFT T with a non-anomalous Z_N q-form symmetry. Couple it to BF theory on x > 0, with the topological Dirichlet condition a|_{x=0} = 0.
- This gives a topological interface D between T and T/Z_N, with D × D̄ = C = (1/N) Σ η(S) and D × η̂ = D.
- D becomes a defect in one system only if T ≅ T/Z_N with Z_N identified with the dual Ẑ_N. That is possible only if q = (d − 2)/2 (eq. 6.8). The text adds that the isomorphism "does not hold for every QFT" (compact boson versus its orbifold).
- Fit (inferred):
  - A 0-form Z₂ needs d = 2. If the 3D body is Euclidean spacetime, q would be ½, so no Z_N duality defect of this type exists there.
  - With an added time, d = 4, so it needs a 1-form Z₂ (line operators).
  - The only setting where the charge's question ("a Z₂ gauged on one side producing the other side") can be posed as stated is the 2D axially averaged meridian plane.
- What it gives: a precise test. Γ is a duality defect only if the meridian theory obeys T ≅ T/Z₂ with the mirror as the isomorphism.

**T3. Duality-defect criterion** (Fröhlich–Fuchs–Runkel–Schweigert, cond-mat/0404051, PRL 93 (2004) 070601; read).
- Statement: X is a duality defect iff every simple defect in X ⊗ X^∨ is group-like. In Ising, 𝒟 = {1, σ, ε} = 𝒦.
- Hypotheses: a rational CFT with defects commuting with T and T̄.
- Fit: N = √2R passes formally (N² = 1 + η, with η group-like). So the criterion has no force without a category of defects of a local theory. This is the precise sense in which the PolarBridge "KW" is a false friend.

**T4. Gauging a subgroup** (Bhardwaj–Tachikawa, arXiv:1704.02330 §5.3.1–5.3.2; read).
- Statement: the gauged theory's symmetry is the dual category C(G, α, H, ψ). A necessary condition for it to be a group is that H be an Abelian normal subgroup, and for trivial α that suffices.
- §3 (read): Rep(D₈) has fusion m ⊗ m = 1 ⊕ a ⊕ b ⊕ ab.
- Fit (computed):
  - H = ⟨s_y⟩ (the half-turn) is not normal in D₈; its normalizer is the Klein group. Double cosets have sizes 2, 2, 4: four invertible lines and one of dimension 4/2 = 2 (dimension formula recalled, Ostrik).
  - On half-turn-even f, L f = f∘s₁ + f∘(s₁s_y) satisfies L² = 2(1 + T_{s_x}) exactly: m ⊗ m = 1 + a + b + ab on the untwisted sector.
  - The branches at a cell (x, y) are (y, x), the interior partner below A, and (−y, x), the mirror partner **above** A at depth −r. For x > 0 exactly one survives.
- What it gives: the program's point mirror is single-valued because the cone stops at A. On the double cone each cell has two interior partners and the mirror is non-invertible of dimension 2 (TY(Z₂×Z₂)-type, not Ising).

**T5. Hidden derivative as the quartic-invariant derivative.**
- Recalled: B₂ invariants are polynomial in s = x² + y² and p = x²y² (Chevalley). Smooth invariants are smooth functions of these (G. Schwarz 1975).
- Inferred: a smooth, axisymmetric, mirror-symmetric field is even in y (axis regularity), so by the swap it is also even in x. It is therefore B₂-invariant, F = Φ(s, p).
- Computed (sympy, generic Φ): F_y/y − F_x/x = 2(x² − y²)·∂_pΦ. The operator anticommutes with the swap. It maps invariants into the sign-character piece (x² − y²)·ℝ[s, p].
- Consequences:
  - Kernel = ℝ[s] exactly. x²y² is B₂-invariant and leaks 2(x² − y²).
  - The leak vanishes on both nappes. The hidden-energy density xy/(x + y)·D² = 4xy(x + y)(x − y)²Φ_p² vanishes quadratically at Γ.
- This is the v5 `fold_memory/continuum.md` statement 2(G_v − G_u) (read), rewritten in group-invariant form. The content is the reading: fold memory is exactly the derivative along B₂'s second basic invariant, times the wall polynomial.

**T6. Locality theorems that do not yet transfer.**
- Statements (read): a preserved line with non-integral ⟨L⟩ forbids a unique gapped vacuum (arXiv:1802.04445, intro; eq. 7.6, tr Ŵ = dim ℋ_W). On a tensor-product chain, a finite-range 𝖣-symmetric Hamiltonian is gapless or has a multiple of 3 sectors (arXiv:2401.12281 §1.4).
- Hypotheses: locality, and a twisted-sector consistency that fixes normalization. The program has neither. Non-invertible operators "do not have a natural normalization" without further input (arXiv:2307.02534 §6, footnote to eq. 6.13, read). Here Tr N = 0 identically, so nothing fixes √2 until cells form a local chain whose law commutes with the line.

**T7. Interface data (charge 4)** (read + recalled + inferred).
- A half-gauging interface carries the Dirichlet condition on the gauge field, the identification Z₂ ↔ Ẑ₂, and fusion D D̄ = C. In CFT it also has a transmission coefficient (recalled): 1 when topological, 0 when factorized.
- The sealed Γ is factorized (fully reflecting). Zero transmission fits the cylinder tie and "perfect exterior readings leave the interior undetermined" (inferred).
- A **topological** Γ needs the interior law to equal the half-density mirror pullback of the cell law. By T5 and seat 6 this fails for every nonradial field at m = 0. It can hold only at half-integer m (√r-conjugate to the O(2)-invariant flat Laplacian), with a transparent Γ and a held plane through A.
- So choosing a topological interface fixes three things at once: the field sector, the condition on A's plane, and transparency.

## 4. False friends

- **"Full-space non-invertible Kramers–Wannier symmetry"** (`coherent-polar-bridge.md` header). In KW the operator η = ∏X_j is independently given and D maps X_j ↦ Z_{j−1}Z_j, which exchanges order and disorder. Here η is a function of K. The ring identity follows from R³ = R and nothing else.
- **The √2.** Three unrelated √2s appear:
  1. N's normalization (no content, by T6);
  2. sin 45° in H11's cone angle √2·π (real geometry, absent on a cylinder);
  3. 2cos(π/4) for the chamber angle of I₂(4) = B₂.

  The third matches √|Z₂| only by coincidence: √n = 2cos(π/m) also holds at (1, 3) and (3, 6).
- **The fold as KW.** The fold is C = 1 + η, the square of a duality defect, not the defect.
- **B₂ as a symmetry of the object.** Linear B₂ contains x ↦ −x (reflection through A's plane), which is not a symmetry of the cone below A. The object's symmetry is Z₂ × Z₂, mirror × half-turn (`FourChannels.lean`, read). The two commute only because the 3D mirror is the piecewise map, which is singular on the axis.
- **H10's "lowest invariant = fold kernel".** It is true for the degree-2 invariant, but the fold kernel is not "the invariants". The quartic invariant leaks (T5).
- **Gauging the half-turn as KW.** The half-turn acts freely on cells (r ≥ D > 0) but fixes the axis in the interior. Gauging it only reshuffles angular parity. That is T/Z₂ ≇ T in any sense the geometry supplies.

## 5. Strongest rival reading

The best finding is that the mirror is non-invertible (dimension 2) on the half-turn quotient and is made invertible by the cut at A. The best rival says it is pure group theory of the pair coordinates (x, y), not of the cone:
- Any host that uses the same pair addresses, the sealed cylinder included, has the same D₈, the same double coset and the same quartic-invariant leak.
- v5 `continuum.md` already shows the matched cylinder has the same continuum kernel.
- Seat 6 shows the half-integer cure is the Bessel J_{±½} / half-flux Aharonov–Bohm fact.

I accept this rival at the level of the generator. What survives is narrow (inferred): at slope 1, s₁ is a Euclidean isometry whose fixed line is the physical surface, and the axis mirrors to the plane through A. A cylinder has no 45° wall through A; D₈ acts on it only through the imposed pair-address map.

## 6. Three next steps

1. **Lean, no Mathlib.** On polynomials in the divided-power basis already used by `SmoothFold.lean`, prove D_h Φ(x² + y², x²y²) = 2(x² − y²)·∂_pΦ. On the eight signed permutation matrices, prove |H s₁ H| = 4 and that for x > 0, y ≠ 0 exactly one branch has positive first coordinate. Success: zero `sorry`, both statements closed by `decide` or ring normalization.
2. **Experiment.** On a meridian mesh of the **double** cone (continued above A), build L = T_{s₁} + T_{s₁s_y} on half-turn-even fields. Measure ‖[L, generator]‖ at m = 0 and at m = ½ (√r-weighted, transparent Γ, held A-plane). Repeat on the sealed cylinder host with identical pair addressing.
   - It counts as cone-specific only if the commutator scales like h² on the cone at m = ½ and stays order one on the cylinder.
   - My forecast (inferred) is that both scale alike. That would settle the rival in its favour.
3. **Founder choice.** Does the cone continue above A? If yes, every cell has two interior partners and the mirror is a dimension-2 line. If no, the cut at A is what makes partnering unique. Either answer fixes whether a Z₂ (the eigen-frame sign, flux on the axis) may be inserted, together with a held plane through A.

## 7. Sources

**Opened:** arXiv:2308.00747 (§3, §5.3, §6.1–6.2, §6.3.1); arXiv:2307.02534 (§5, §6 eq. 6.13 and footnote); arXiv:2401.12281 (eqs. 1.4–1.5, §1.4, eq. 4.6, §5); arXiv:1802.04445 (intro, eq. 7.6); arXiv:cond-mat/0404051; arXiv:1704.02330 (§1, §3, §5.3.1–5.3.2). Repository: `PolarBridge.lean` 1–270, `coherent-polar-bridge.md` header, `FourChannels.lean` header, `obelisk-v5/arena/fold_memory/continuum.md`, `research/seat-06-report.md`, `canon/rulings.jsonl` R-031.

**Recalled:** Chevalley–Shephard–Todd (B₂ degrees 2, 4); G. Schwarz, Topology 14 (1975); Ostrik (2003) group-theoretical categories; Herzberg–Longuet-Higgins (1963); Quella–Runkel–Watts (2006); Dynkin's criterion.
