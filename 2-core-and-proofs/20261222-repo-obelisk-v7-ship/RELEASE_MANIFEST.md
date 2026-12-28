# Obelisk v7 Release Manifest (2026-12-17)

## 1. Frozen Source Anchor

- **Monorepo:** `/Users/will/Developer/obelisk-v7` (read-only freeze)
- **Commit / Tag:** `a876894371a9f56a1a0670d20734fbb2b49933cf` (`v7.0-wave8-freeze`)
- **Guarded Spine:** `923` modules, `16,068` guarded declarations (`0` `sorry`, `0` custom axioms, `0` impossible Bridge SAT hypotheses)
- **Offline Git Bundle:** `/Volumes/Mini-Dump/OBELISK-V7-BUNDLES/obelisk-v7-a8768943.bundle`

---

## 2. Standalone Palomar Registry Repository (`19` Statements across `4` Packages)

- **Repository:** `/Users/will/ArkenOS/obelisk-v7-ship/palomar`
- **Branch / Commit:** `main` @ `2849d2675768ccc44c5bd22066389afc931badc8`
- **Departures Ledger:** `/Users/will/ArkenOS/obelisk-v7-ship/palomar/DEPARTURES.md`
- **Verification Status:** `ruby scripts/check.rb`, `lake build`, `lake comparator` (`"Your solution is okay!"`), and `leanchecker --fresh` passed across all 4 packages:
  1. `parity-wyner/comparator.json` (`7` statements, Lean `v4.36.0` + Mathlib `v4.36.0`)
  2. `hc4-nine/comparator.json` (`4` statements, Lean `v4.36.0` + Mathlib `v4.36.0`)
  3. `rectangular-harper/comparator.json` (`4` statements, Lean `v4.36.0` + Mathlib `v4.36.0`)
  4. `two-port-visibility/comparator.json` (`4` statements, Lean `v4.36.0` + Mathlib `v4.36.0`)

### Public GitHub Remote & Palomar Submission Fields
- **Live Public Remote:** `https://github.com/WILLxORxBILLY/obelisk-palomar` (`main` pushed at `2849d2675768ccc44c5bd22066389afc931badc8`)

At `https://submit.palomar-registry.org`, submit `https://github.com/WILLxORxBILLY/obelisk-palomar` at commit `2849d2675768ccc44c5bd22066389afc931badc8` once for each `comparator.json` path above. **Save each private status URL immediately when returned** (the registry shows it only once).

---

## 3. Nine Referee-Cleared Preprints (`10` PDFs, `18` Clean Pure-ASCII Archives + `isit2027/`)

All 18 archives in `bundles/hexagon/` (pure-ASCII `.tex`-only `.zip`) and `bundles/arxiv/` (pure-ASCII `.tex` + `anc/` `.tar.gz`) have `0` non-ASCII bytes, `0` overfull/underfull box warnings, `0` undefined references, and `0` scratch/work/log leaks. All manuscripts currently carry `\author{Anonymous preprint}` (ready as-is for double-blind submission; replace the author/affiliation block before non-blind arXiv or ECCC upload).

| # | Slug & Title | Pages & Compiled PDF | Categories & Target Venue | Hexagon `.zip` (`bundles/hexagon/`) | arXiv `.tar.gz` (`bundles/arxiv/`) |
|---:|---|---|---|---|---|
| 1 | **parity-wyner** (*Wyner Common Information of Noisy Parity*) | `6` pp. (`/Users/will/Developer/obelisk-week-rundown-2026-12-16/preprints/parity-wyner/parity-wyner.pdf`) + `5` pp. ISIT (`bundles/isit2027/parity-wyner-isit.pdf`) | `cs.IT`, `math.IT` -> **IEEE ISIT 2027** (EDAS deadline Jan 10, 2027 AoE) / *IEEE Trans. Inf. Theory* | `parity-wyner-hexagon.zip` | `parity-wyner-arxiv.tar.gz` |
| 2 | **hyperbolic-quadric-supersaturation** (*Odd-Radius Edit Supersaturation and Unique Decoding of Hyperbolic Quadrics over $\mathbb{F}_2^{2m}$*) | `13` pp. (`/Users/will/Developer/obelisk-week-rundown-2026-12-16/preprints/hyperbolic-quadric-supersaturation/hyperbolic-quadric-supersaturation.pdf`) | `math.CO`, `cs.IT` -> *Designs, Codes and Cryptography* (`$0` hybrid) or *Electronic J. Combinatorics* (`$0` diamond OA) | `hyperbolic-quadric-hexagon.zip` | `hyperbolic-quadric-arxiv.tar.gz` |
| 3 | **binary-lcs-dimension-gap** (*Operator versus Pauli Dimension in Binary Linear Constraint Systems: Small Tables, an Exponential Gap, and a Seven-Equation Ceiling*) | `43` pp. (`/Users/will/Developer/obelisk-week-rundown-2026-12-16/preprints/binary-lcs-dimension-gap/binary-lcs-dimension-gap.pdf`) | `quant-ph`, `cs.CC`, `math.OA` -> **QIP / TQC / CCC** -> *Quantum* or *CMP* | `binary-lcs-dimension-gap-hexagon.zip` | `binary-lcs-dimension-gap-arxiv.tar.gz` |
| 4 | **even-clifford-harper** (*Sharp Complex Schatten Contractions and Quantum Harper Inequalities on Even Clifford Algebras*) | `15` pp. (`/Users/will/ArkenOS/obelisk-v7-ship/papers/even-clifford-harper/even-clifford-harper.pdf`) | `math.FA`, `quant-ph`, `math-ph` -> *J. Functional Analysis* / *Ann. Henri Poincare* (`$0` subscription) | `even-clifford-harper-hexagon.zip` | `even-clifford-harper-arxiv.tar.gz` |
| 5 | **hc4-walsh-complexity** (*2-adic Walsh divisibility and the multiplicative complexity of small cycle polynomials*) | `33` pp. (`/Users/will/Developer/obelisk-week-rundown-2026-12-16/preprints/hc4-walsh-complexity/hc4-walsh-complexity.pdf`) | `cs.CC`, `math.CO` -> **ECCC** (`eccc.weizmann.ac.il`) + **CCC / RANDOM** -> *Computational Complexity* | `hc4-walsh-complexity-hexagon.zip` | `hc4-walsh-complexity-arxiv.tar.gz` |
| 6 | **monitored-quantum-memory** (*Carrier-Algebra Memory Undercut, Fusion-Index Locking, and $2d+1$ Confinement Horizons in Monitored Quantum Processes*) | `11` pp. (`/Users/will/ArkenOS/obelisk-v7-ship/papers/monitored-quantum-memory/monitored-quantum-memory.pdf`) | `quant-ph`, `math.OA` -> *PRX Quantum* / *Quantum* / *New J. Phys.* | `monitored-quantum-memory-hexagon.zip` | `monitored-quantum-memory-arxiv.tar.gz` |
| 7 | **stabilizer-pair-shell-ceiling** (*A stabilizer ceiling for publicly recorded qubits, and collapse versus separation on Walsh shells*) | `33` pp. (`/Users/will/Developer/obelisk-week-rundown-2026-12-16/preprints/stabilizer-pair-shell-ceiling/stabilizer-pair-shell-ceiling.pdf`) | `quant-ph`, `cs.IT` -> **TQC / ISIT** -> *IEEE Trans. Inf. Theory* or *Quantum* | `stabilizer-pair-shell-ceiling-hexagon.zip` | `stabilizer-pair-shell-ceiling-arxiv.tar.gz` |
| 8 | **c76-borromean-gauging** (*Abelian-Invisible 4-Cocycles and Borromean Three-Loop Sign Inversion in $(3+1)$D $Q_8 \times C_2$ Gauge Theory*) | `8` pp. (`/Users/will/ArkenOS/obelisk-v7-ship/papers/c76-borromean-gauging/c76-borromean-gauging.pdf`) | `quant-ph`, `cond-mat.str-el`, `math.QA` -> *Phys. Rev. B* (`$0` subscription) or *SciPost Physics* (`$0` diamond OA) | `c76-borromean-gauging-hexagon.zip` | `c76-borromean-gauging-arxiv.tar.gz` |
| 9 | **holonomy-cut** (*Exponential Cut-Rank Versus Small Boolean DAGs, Closed-Surface $Q_8$ Feasibility, and $(2N+3)$-Local Relaxation Blindness on $A_5$ Holonomy Systems*) | `22` pp. (`/Users/will/ArkenOS/obelisk-v7-ship/papers/holonomy-cut/holonomy-cut.pdf`) | `cs.CC`, `cs.LO` -> **ECCC** + **LICS / MFCS / CSL** -> *Logical Methods in Computer Science* (`$0` diamond OA) | `holonomy-cut-hexagon.zip` | `holonomy-cut-arxiv.tar.gz` |

---

## 4. Open-Source Anti-Vacuity Tool & Grant Brief

- **Package Directory:** `/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite`
- **Tool:** `lean-vacuity-guard` (`Apache-2.0`, zero-dependency Python 3 CLI + Lean 4 `.olean` declaration exporter + `lake comparator` harness generator; `32/32` unit tests passing via `python3 -m unittest discover -s tests`)
- **Grant Brief:** `/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite/GRANT_BRIEF_DEC31.md` (check active cohort / rolling portal dates directly on Renaissance Philanthropy, Simons Foundation, O'Shaughnessy Fellowships, Convergent Research FRO, and NLnet before submitting)
