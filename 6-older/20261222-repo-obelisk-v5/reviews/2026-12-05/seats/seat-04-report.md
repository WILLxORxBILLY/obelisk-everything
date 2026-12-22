# Seat 4 report — integral geometry, incidence algebra, persistence

## 1. Verdict (three sentences)

The program's cell measure, its band-recovery, the persistence-diagram multiplicity, and the holographic Crofton form are **one and the same operation** — the 2×2 mixed second difference, i.e. Möbius inversion over the interval poset — so H5 is exact at the level of algebra and the kinematic-space toolbox (Crofton length reconstruction, de Sitter causal structure, containment = timelike) transfers verbatim once an interval function is chosen. But this layer is **cone-blind**: the 45° angle, the apex A, the rim, and the ring weight never enter the inversion, so it does not by itself answer the founder's standing question about a reading that depends on the conical geometry. The one place geometry re-enters — the measure — is a genuine fork the founder must settle: the declared volume `y dx dy` is the flat Weyl eigenvalue measure (H8), **not** the scale-invariant kinematic measure `du dv/(v−u)²`, and the two are mutually exclusive as the fundamental measure because they correspond to different interval functions.

## 2. Dictionary

| Object here | Established object | Status | Mark |
|---|---|---|---|
| Cell `(x,y)`, `0<x≤y≤1` | Point of interval/kinematic space; half-open interval `[x,y)` | exact | read |
| `κ(i,j)=s(i,j−1)+s(i+1,j)−s(i+1,j−1)−s(i,j)` | Mixed 2nd difference = Möbius inversion on interval poset = Crofton form `ω=∂²S/∂u∂v du∧dv` (Czech eq.16) | exact | read/computed |
| `κ` with `s=H` (entropy) | Conditional mutual information `I(A;C\|B)` (Czech eq.26); `κ≥0` ⇔ strong subadditivity (eq.21,23) | exact | read |
| `interval_read.recover` (band mixed difference) | Persistence diagram as Möbius inversion of rank fn (Patel Thm 4.1) = persistence measure `r_b^c−r_a^c−r_b^d+r_a^d` (Chazal Prop 2.3) | exact | read |
| Endpoint totals lose pairing; kernel = `(+,−,−,+)` squares | Two marginals of a 2D table; kernel spanned by elementary interchanges (Ryser 1957) | exact | read/recalled |
| Declared volume `y dx dy` | Flat Weyl eigenvalue measure (H8); `= ∂²(xy²/2)/∂x∂y` as a Crofton density | exact | computed |
| Declared volume as **kinematic** measure `du dv/(v−u)²` | de Sitter / SL(2,ℝ)-invariant measure, `S=−log(v−u)` | **false** (it is `y`, not `1/d²`) | computed |
| Γ (zero departure, `x=y`) | Diagonal Δ of a persistence diagram | analogy only; weight is convention | read |

## 3. Theorems that transfer

**(a) Crofton form = conditional mutual information (the central match).**
Statement: on interval space, `ω(u,v)=∂²S(u,v)/∂u∂v\,du∧dv` (Czech, Lamprou, McCandlish, Sully, "Integral Geometry and Holography", arXiv:1505.05515, eq. 16); for neighbouring intervals the SSA combination `S(AB)+S(BC)−S(B)−S(ABC)≈ω` (eq. 23), and `I(A,C\|B)` equals that combination (eq. 26), with positivity of `ω` being strong subadditivity (§2.3, Fig. 6). The program's `κ(i,j)=I(U_i;U_j\|U_{i+1..j−1})` (ShannonCells.lean; complement-and-seams §2; shannon-seams §1) is **exactly** this with `S=H`: I verified `κ(i,j)=S(i,j−1)+S(i+1,j)−S(i+1,j−1)−S(i,j)` is the four-point CMI `I([i,i+1]:[j−1,j]\|middle)` (computed). Hypotheses met: an interval function with SSA (entropy qualifies; `κ≥0` is proved in the repo). What it gives: the program's "cell measure" is literally the discrete Crofton density of integral geometry — a theorem, not an analogy.

**(b) Persistence/Möbius inversion = band recovery.**
Patel ("Generalized Persistence Diagrams", arXiv:1601.03107, Thm 4.1): for a rank function `X` on the interval poset, the diagram is its Möbius inversion `Y([s_i,s_j))=X([s_i,s_j))−X([s_i,s_{j+1}))+X([s_{i−1},s_{j+1}))−X([s_{i−1},s_j))`, and "the persistence diagram of Cohen–Steiner–Edelsbrunner–Harer is the Möbius inversion of the rank function." Chazal–de Silva–Glisse–Oudot (arXiv:1207.3674, Prop 2.3): the persistence measure of `R=[a,b]×[c,d]` is `μ_V(R)=r_b^c−r_a^c−r_b^d+r_a^d`, additive under tiling (Prop 2.4), integer-valued and non-negative. The program's `recover(bands,x,y)=bands[x,y]−bands[x+1,y]−bands[x,y−1]+bands[x+1,y−1]` (interval_read.py, BandIdentity.lean) is this **identical operator** — the program sums over sub-intervals (down-set), Patel over super-intervals (up-set), so the two are dual Möbius inversions on the same poset. Hypotheses met: finite table, finite rank. What it gives: the repo's exhaustive `n≤8` band-recovery check is a special case of a general, stable, named theorem; stability of the inversion (bottleneck/interleaving) comes free.

**(c) Reconstruction from interval data (Crofton formula).**
Czech eq. 15: `length(γ)/4G = (1/4)∫_K ω\,n_γ`. A bulk length is recovered from how many intervals' geodesics cross it — reconstruction of a hidden quantity from interval-incidence counts. This is the continuous parent of the program's proved statement "endpoint totals lose the pairing; internal bands recover the table." The free gift: the interval space carries a **Lorentzian causal order** (de Sitter in the vacuum) in which one interval precedes another iff it is contained; the program's containment poset (its `bands`, Patel's ⊇) *is* that causal order, so "containment = timelike / causal" transfers as a structure the program already uses without naming.

**(d) Classical tomography of the endpoint totals.**
The two endpoint profiles are the two coordinate marginals (discrete X-ray/Radon projections) of the mass table on `(x,y)`. Ryser ("Combinatorial properties of matrices of zeros and ones", Canad. J. Math. 9 (1957)): matrices with equal row and column sums are joined by interchanges, the `[[1,0],[0,1]]↔[[0,1],[1,0]]` switch — exactly the program's `(+,−,−,+)` unit square. For a real `n×n` table the kernel of the two-marginal map has dimension `(n−1)²` and the interior unit switches are a basis (recalled, standard contingency-table fact). This matches "the kernel is the span of unit `(+,−,+,−)` squares" exactly. "Which bands suffice" then has a sharp linear-algebra answer: the two marginals fix the boundary data; each of the `(n−1)²` **interior** band values pins one switch degree of freedom, so all interior bands suffice and dropping any one leaves a 1-dimensional switch ambiguity (inferred from the dimension count; the repo proves the discrete instance directly).

## 4. False friends

- **`y dx dy` is not the kinematic measure.** Integral geometry's natural scale-invariant volume is `du dv/(v−u)²` = `1/d²` (flat/short-interval limit of Czech eq. 52, exact vacuum `1/(12\sin²((v−u)/2))`; I reproduced both as `∂²(−log(y−x))/∂x∂y` and `∂²((1/3)\log\sin((y−x)/2))/∂x∂y`, computed). The program's weight is `y` (I verified `∂²(xy²/2)/∂x∂y=y`, computed). These are opposite in character: `1/d²` is SL(2,ℝ)-invariant and **singular on the diagonal**; `y` is flat, finite everywhere, and treats the apex `y=0` and rim `y=1` as special. So the interval reading and the matrix/eigenvalue reading (H8's Weyl `r dr`) want **different measures**; you cannot have the de Sitter structure and the declared volume as the same object. `y` is still a *legitimate* Crofton density (it is ≥0, so its interval function `xy²/2` obeys SSA — verified on random nested intervals, computed), just not the conformal one.
- **x/y uniform is the matrix law, not a kinematic fact.** Under `y dx dy` the ratio `x/y` is uniform (I verified the `t=x/y` marginal is constant, computed), matching the brief. This is Archimedes' hat-box / the Weyl law, independent of any entropy or Crofton choice; it is not evidence for the kinematic reading.
- **The diagonal "half weight" has no measure behind it.** The number `d/2` that tempts a half-weight is the L∞ (bottleneck) deletion cost `dist_∞((b,a),Δ)=d/2` (persistence-bridge §1), a *matching-metric* artifact, not a density. See §6.
- **Persistence stability does not transfer unconditionally.** Cohen–Steiner–Edelsbrunner–Harer bounds need a filtration/tame function; a coordinate identification supplies none (persistence-bridge §5, correct). And the persistence observer provably loses a distinguishable quantum phase pair (|ψ±⟩, trace distance 4/5, identical H0 barcode; persistence-bridge §6) — the interval/persistence layer can be *lossy about exactly the field-state distinction the founder cares about*.

## 5. Strongest rival reading of the best finding

Best finding: the program's cell measure **is** the discrete Crofton/kinematic form (κ = CMI = mixed difference = Möbius inversion). Rival: this is *merely* the chain rule for conditional mutual information and the definition of a 2×2 difference — it holds for any ordered list of variables, with no cone, no 45°, no apex, no A. The repo's own ledger already marks these rows "cone-free" (6-v3-acquisition.md, rows 13–15). The de Sitter metric only appears if `S` is a scale-invariant entropy, which contradicts the declared `y dx dy`. So the match is real but says nothing about what makes the object a **cone**; it certifies that interval space has the standard integral-geometry structure, not that the Obelisk geometry does work. I accept this substantially: H5 is exact-as-algebra, and the conical content must be injected through the measure (where the program chose the non-kinematic `y`) or through the azimuth/holonomy (H11), which this layer, being axially averaged, cannot see. This is why every axisymmetric finite host ties the cylinder.

## 6. The diagonal / zero-departure choice (founder item, charge §3)

Theory gives **three** principled answers, one per functor, and does not pick:
- **Combinatorial (bare table / Möbius):** a coincident pair `x=y` is a real atom of mass, fully recovered by `recover` (prepII carries coincident mass ½, recovered exactly). Weight = **full**.
- **Persistence diagram (topological features):** zero-lifetime bars are discarded; the diagonal is excluded by `q<r` (Patel Def 4.1) / the undecorated diagram `dgm=Dgm∖Δ` (Chazal §1.6). Weight = **zero**, and Δ is given *infinite* multiplicity only as a matching sink.
- **Geometric Crofton:** the scale-invariant density `1/d²` **blows up** on the diagonal (a pole); under the program's own `y dx dy`, the diagonal `{x=y}` is a Lebesgue-null line, so it carries **zero** unless an atom is added by hand.

Verdict: full and zero both have backing (atom vs feature); **"half" has none** — it is only the L∞ distance to Δ. So the real decision is binary: does Γ carry an atom? Nothing in the mathematics forces it; it is a modeling choice about whether the cone surface is a boundary that stores mass.

## 7. Persistence-bridge (v2) — what stands

Read in full (obelisk-v2/2031/persistence-bridge.md). Solid and correctly hedged: the coordinate bridge (`(b,a)=(1−r,h)`, departure = lifetime, Γ = diagonal), the reference-measure identities (`dV=(1−b)db\,da\,dθ`, triangle `1/3`, volume `2π/3`, lifetime density `(3/2)(1−t²)`, `E[d]=3/8` — consistent with the brief's unnormalized `π(1−d²)`), and exact metric contraction `d_B(T_cB,T_cB')=c\,d_B` all stand. Its three transfer caveats (CSEH needs a filtration; persistence images need a vanishing diagonal weight, which `1−b` is not; PHT needs a fixed shape and S² directions, not an θ-index) are correct and still binding for v5. Its negative result — the phase-pair collision — stands and reinforces §5: this layer is a structural diagnostic, not an information-preservation certificate.

## 8. Three next steps

1. **Lean, no Mathlib.** Prove that the map `(both endpoint marginals + all interior band sums) → table` is a bijection for every `n`, and becomes non-injective (one residual switch DOF) if any single interior band is dropped — i.e. the interior 2×2 differences are a basis of the `(n−1)²`-dimensional complement of the Ryser switch-kernel. Counts if it discharges the repo's `n≤8` check to all `n` and the "omit one band" clause as a dimension drop of exactly 1.
2. **Finite-host experiment (rival host: the sealed cylinder).** On the same finite host, compute the cell measure induced by the kinematic density `S=−log(y−x)` and compare it to the program's `y`-weighted κ; then rerun on the sealed cylinder. Counts if the cylinder reproduces both measures entry-for-entry — which would show the measure, not the dynamics, is doing the separating, confirming the `y` vs `1/d²` fork is a founder choice and not a physical signal (consistent with every axisymmetric tie to date).
3. **Founder choice.** Pick the interval-space measure: the SL(2,ℝ)-invariant kinematic `du dv/(v−u)²` (buys Crofton length reconstruction, de Sitter causal structure, containment = timelike) **or** the declared flat Weyl `y dx dy` (buys the matrix/eigenvalue picture H1/H8). They cannot both be fundamental. In the same ruling, say whether Γ carries an atom (full / zero; "half" is ruled out). Counts when the ruling is recorded and one interval function `S` is named as primary.

## 9. Sources

**Opened (read at source this seat):**
- arXiv:1505.05515 Czech–Lamprou–McCandlish–Sully, "Integral Geometry and Holography" — abstract, §1.1–1.2, §2.1 (eq. 16), §2.3 (eq. 21,23,26, Fig. 6); vacuum/de Sitter eq. 51–52 via summary, flat form verified by my own computation.
- arXiv:1601.03107 Patel, "Generalized Persistence Diagrams" — §4, Def 4.1, Thm 4.1 (Möbius inversion), Def 4.4.
- arXiv:1207.3674 Chazal–de Silva–Glisse–Oudot, "The structure and stability of persistence modules" — §1.6–1.7, §2.1–2.2, Prop 2.3, Prop 2.4, Cor 2.2.
- Repo: ShannonCells.lean; complement-and-seams.md; shannon-seams-and-maxent-hierarchy.md; interval_read.py; BandIdentity.lean; Pairs.lean; first-open-question.md; obelisk-v2/2031/persistence-bridge.md; 6-v3-acquisition.md (ledger rows 13–15).
- Computations (this seat, sympy/numpy): `∂²(xy²/2)=y`; `∂²(−log(y−x))=−1/d²`; `∂²((1/3)log sin((y−x)/2))=1/(12 sin²(d/2))`; `x/y` uniform under `y dx dy`; SSA ≥0 for `S=xy²/2`.

**Recalled (not opened this seat):** Ryser 1957 switching theorem and the `(n−1)²` kernel dimension of the two-marginal map (standard discrete-tomography / contingency-table result); Cohen–Steiner–Edelsbrunner–Harer bottleneck stability (seen via persistence-bridge's own reading, not re-opened); de Boer–Haehl–Heller–Myers arXiv:1606.03307 (CMI-as-measure; charge-listed, not opened this seat — its content is covered by Czech §2.3).
