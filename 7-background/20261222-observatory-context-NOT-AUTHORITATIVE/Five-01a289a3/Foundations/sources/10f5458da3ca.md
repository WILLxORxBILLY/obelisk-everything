# Where Obelisk's novelty lies — ledger (10 Dec 2026)

Source: deep prior-art pass over all 31 NEW/JOIN corollaries of DRAFT.md (seven independent
searchers; reports and synthesis in side-session-notes/.../deep-prior-art/). Each line: the claim,
the exact part that is new, the nearest published work. "Not found" means not found by those
searches (OpenAlex, Consensus, alphaXiv, Firecrawl, arXiv full texts; Lune was out of quota and a
rerun is due).

## Tier 1 — new results (no prior art found for the result itself)
| | New | Nearest prior work |
|---|---|---|
| C76 | Explicit nonzero class in H⁴(Q₈ × ℤ/2; ℚ/ℤ) missed by every abelian subgroup (Ш⁴ = ℤ/2); a 3+1D twist torus data cannot see | Moravec arXiv:2512.17068 (Ш^n defined; only degree-3 example, order 64) |
| C63b | Twisted abelian-blind class on ℤ/4 ⋊ ℤ/4 | Yu PRD 2022 (untwisted Q₈ only) |
| C65 | Two damped reflections admit a common 3-state stochastic model only if 1/A + 1/B ≥ 4 (bound from the pair) | Karpelevič region (one matrix only); Selby et al. PRL 2024 (LP method) |
| C66 | Optimal two-gate 3-state design ε* ≈ 0.0048588 at λ = ½, ab = 1/√3 | noncontextuality LPs (methods only) |
| C64 | Diamond fits a triangle in the square exactly up to λ = 2/3 | classical-trit dimension witnesses (different question) |
| C55 (iii–iv) | Population game on a graph of agents is a coboundary iff the graph has no triangle | Candogan et al. 2011 (3-strategy cyclic part) |
| C68 (n ≥ 3) | Closed form of Wyner common information of noisy n-bit parity; linear regime κ_n|λ|, κ_n/n → log 2 | Wyner 1975 (n = 2) |
| C47 (general) | Cross-ratio criterion for divisibility of the shadow of any real SL(2) flow, exact collapse q² = 1/(2F(e₀)F(e₁)) | Benatti–Chruściński–Nichele PRA 2024 (unitary, orthonormal slice) |
| C72 | One-sided premises + one seed force the Clifford relations; count n(n−1)/2 + 1 | Wong 1960, Wolf 1963 (isoclinic ↔ Clifford) |
| C67 | Square-of-cells trace −(x + 1/x); harmonic square flat; contrast with C55 | Steinberg relation, friezes (triangle part) |
| C75 | Memory invariant tr([A,B]²)/(2 det(B−A)) as a transition probability; I(A,B)+I(A,−B) = 4 | Agrachev math/0506197 §9 (cross-ratio = tr PQ) |
| C48 | Sign-of-c split: elliptic/parabolic/hyperbolic shadows = indivisible/divisible/divisible | Pimenta arXiv:2505.08785 (rotation case) |
| C22 | Four-reader list; directed 35-of-36 count | Pauli dynamical Lie algebra classifications |
| C52 | Squared-modulus shadow of the lattice Kramers–Wannier defect is indivisible (signs, not fusion, cause it) | Seiberg–Seifnashri–Shao 2024 (fusion rule) |

## Tier 2 — new joins (every ingredient published; the combined statement not found)
C14 (null cone = boundary of the remainder), C27 (spin boundary = element with no real port),
C28 (degree-5 class carried only by the pair), C38 (one bit on both sectors ⇔ anticommutation),
C44 (β = Hilbert distance from ω, modular Hamiltonian = boost generator), C50 (memory cost joined
with indivisibility), C53, C54, C58, C61 (magic-square corner = the non-local-tomographic direction).

## Already published — draft tags to change
C49 part 1 (Benatti–Chruściński–Nichele 2024, Ex. 2); C63 Q₈ part (Yu 2022); C19 (Saniga–Planat
2007; Liang–Yang–Iosue–Chen 2024); C30 (AST 2013; GKSW 2014); C16 stabiliser (Dray–Kulkarni–Samuel
1989; Harnett 1991); C74 and C14 largely (Sánchez-Soto et al. 2012; Obukhov–Hehl).

## The structural novelty (what no single result shows)
One input — a binary quadratic form over a field, read by plus, minus and squares — produces all
of the above: light cone, dualities, one-bit Clifford law, memory thresholds, anomalies, games,
transport. Gödel lane (10 Dec): order itself is derived from squares (SquareOrder); the Lawvere
obstruction is a missing square root (Incompleteness); over ℚ, Robinson's quadratic form turns
square classes into ℤ and Gödel enters (GodelBridge, FieldLanguage). CORRECTED: the number of square
classes is not the dividing line (Ziegler 1982: Euclidean fields undecidable; Mazur–Rubin–Shlapentokh
2024: constructible reals undecidable); Tarski decidability of ℝ comes from real closure.
Gödel-lane prior art (10 Dec): the mathematics of Diagonal, DiagonalPairs/Boundary/Depth,
SquareClass, SquareOrder, Incompleteness is textbook (Lawvere 1969; involutions/apolarity; Lucas
sequences and the crystallographic restriction; Euclidean fields, Artin–Schreier); new only as the
diagonal-argument reading and the core-Lean proofs. Kauffman (1980, 1987; x = −1/x has imaginary
solutions) anticipates the J-over-ℚ(i) reading and should be cited with Spencer-Brown.

## Generalisations under attack (10 Dec)
1. Memory law for n anticommuting dualities (unifies C50, C64, C65, C66, C72).
2. Abelian-blind tower Q₈ × (ℤ/2)^k (generalises C63, C76).
3. Game + holonomy on any graph of agents (composes C55, C67).

## Generalisations obtained (10 Dec, late)
- **Any-cycle holonomy (extends C67, joins C55)**, kernel-checked (Bridges.CycleHolonomy, TriangleSense):
  odd cycles of cells give a quarter turn whatever the ports; even cycles a boost by the alternating
  bracket product μ, flat iff μ = ±1 (frieze closure); on a triangle the game's rock–paper–scissors
  turns the way the holonomy turns (ω·[a,Ha] = −8([a,b][c,a])²). Not found in prior art (narrow search).
- **Abelian-blind tower (generalises C63, C76)**, exact computation, not yet in Lean:
  Ш^n_τ(K × (ℤ/2)^k) ≅ Ш^n_τ(K) ⊕ ⨁_d Ш₂^{n+1−d}(K)^{c_d}, c_d = rank H^d((ℤ/2)^k; ℤ).
  For Q₈ × (ℤ/2)^k, k ≥ 1: Ш^n ≠ 0 for every n ≥ 3; Ш^{3+k} = (ℤ/2)^{1,1,7,23} for k = 0..3;
  Ш³(Q₈ × ℤ/2) = (ℤ/2)³ (two new degree-3 classes [x a a]/2, [y a a]/2). Twisted ℤ/4 ⋊ ℤ/4: Ш^n_α
  = (ℤ/2)^{(n−1)/2} for odd n, 0 for even; Ш²_β(ℤ/4 ⋊ ℤ/4) = ℤ/2 (a degree-2 antiunitary class).
  Corrections: [α∪ν∪a…]/2 is NOT blind for k ≥ 1; Moravec's object is Sha^n (not Br^n).
  No prior statement of the product formula found (Moravec 2512.17068; Kang; Adem–Karagueuzian).
- **Memory law for n dualities (generalises C64, C50; joins C72)**, proofs (A)(B) on paper, values by
  exact/high-precision computation, small cases in Lean (scratchpad/memlaw/lean/CrossInSimplex.lean):
  k ≤ n states hold the cross-polytope of n anticommuting readings at no contrast; n+2 states hold it
  at full contrast for every n (construction, exact for n ≤ 47, unconditional below 668);
  **n+1 states hold it at full contrast iff a Hadamard matrix of order n+1 exists** (the minimal
  memory is n+1 at Hadamard orders, n+2 otherwise). Simplex thresholds λ*(n, n+1): 2/3 (n=2),
  1 (n=3), 0.67153… algebraic (n=4), 3 − 4/√3 (n=5), 2 + 4∛2 − 4∛4 (n=6), 1 (n=7); global
  optimality proved only for n = 2. Nearest: Nevskii–Ukhalov ξ_n (simplices in the cube and
  Hadamard), Hudelson–Klee–Larman 1996, Grigor'ev 1980; the cross-polytope version not found.
- **Kummer carry = the abelian-blind anomaly (item 115 join, Sandwich lane, landing)**: Bridges.KummerAnomaly
  proves the Gödel lane's E is the Sandwich E (Galois.toE_mul, toE_onto), the Kummer carry is W
  (carry_matches), and (α ∪ W)/2 = (α ∪ ν)/2: the nonzero, abelian-blind twisted class is the carry of
  the fourth-root extension. Bridges.QuaternionShaThree: Ш³(Q₈ × ℤ/2) ⊇ (ℤ/2)³ kernel-checked
  ([xxy], [xaa], [yaa]); the upper bound is the exact Smith-form computation (not in Lean).
