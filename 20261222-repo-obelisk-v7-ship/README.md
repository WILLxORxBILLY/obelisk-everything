# Obelisk v7 Shipping Repository (`obelisk-v7-ship`)

Self-contained release repository for the **Obelisk v7** (`v7.0-wave8-freeze`, commit `a876894371a9f56a1a0670d20734fbb2b49933cf`) formalization and manuscript suite:

- **`papers/`** — Full TeX sources, certificates, and verification scripts (`checks.py` / `checks.out`) for all **9** referee-cleared preprints.
- **`pdfs/`** — All **10** final compiled PDFs (`9` preprints + `parity-wyner-isit.pdf` 5-page IEEE ISIT 2027 submission).
- **`bundles/`** — All **18** pure-ASCII upload archives (`bundles/hexagon/*.zip` and `bundles/arxiv/*.tar.gz`), `bundles/isit2027/`, and `bundles/SHA256SUMS.txt`.
- **`palomar/`** — Four standalone Lean `v4.36.0` + Mathlib `v4.36.0` `lake comparator` formalization packages (`19` statements total, also published separately at `https://github.com/WILLxORxBILLY/obelisk-palomar` @ `2849d2675768ccc44c5bd22066389afc931badc8`), plus `palomar/DEPARTURES.md`.
- **`vacuity-suite/`** — `lean-vacuity-guard` (`Apache-2.0`, zero-dependency Python 3 + Lean 4 `.olean` declaration exporter and `lake comparator` harness generator, `32/32` unit tests) and `GRANT_BRIEF_DEC31.md`.
- **`verification/`** — Independent cross-model mathematical referee reports (`dec17-*.md`).
- **`RELEASE_MANIFEST.md`** — Full submission matrix, venue targets, and checksums.

---

## Manuscript & Bundle Index

| # | Directory (`papers/<slug>/`) | PDF (`pdfs/`) | Pages | Categories & Target Venue | Hexagon `.zip` | arXiv `.tar.gz` |
|---:|---|---|---:|---|---|---|
| 1 | `papers/parity-wyner/` | `pdfs/parity-wyner.pdf` + `pdfs/parity-wyner-isit.pdf` | `6` / `5` | `cs.IT`, `math.IT` -> **IEEE ISIT 2027** (Jan 10, 2027 AoE) / *IEEE Trans. Inf. Theory* | `bundles/hexagon/parity-wyner-hexagon.zip` | `bundles/arxiv/parity-wyner-arxiv.tar.gz` |
| 2 | `papers/hyperbolic-quadric-supersaturation/` | `pdfs/hyperbolic-quadric-supersaturation.pdf` | `13` | `math.CO`, `cs.IT` -> *Designs, Codes and Cryptography* / *EJC* | `bundles/hexagon/hyperbolic-quadric-hexagon.zip` | `bundles/arxiv/hyperbolic-quadric-arxiv.tar.gz` |
| 3 | `papers/binary-lcs-dimension-gap/` | `pdfs/binary-lcs-dimension-gap.pdf` | `43` | `quant-ph`, `cs.CC`, `math.OA` -> **QIP / TQC / CCC** -> *Quantum* / *CMP* | `bundles/hexagon/binary-lcs-dimension-gap-hexagon.zip` | `bundles/arxiv/binary-lcs-dimension-gap-arxiv.tar.gz` |
| 4 | `papers/even-clifford-harper/` | `pdfs/even-clifford-harper.pdf` | `15` | `math.FA`, `quant-ph`, `math-ph` -> *J. Functional Analysis* / *Ann. Henri Poincare* | `bundles/hexagon/even-clifford-harper-hexagon.zip` | `bundles/arxiv/even-clifford-harper-arxiv.tar.gz` |
| 5 | `papers/hc4-walsh-complexity/` | `pdfs/hc4-walsh-complexity.pdf` | `33` | `cs.CC`, `math.CO` -> **ECCC** + **CCC / RANDOM** -> *Computational Complexity* | `bundles/hexagon/hc4-walsh-complexity-hexagon.zip` | `bundles/arxiv/hc4-walsh-complexity-arxiv.tar.gz` |
| 6 | `papers/monitored-quantum-memory/` | `pdfs/monitored-quantum-memory.pdf` | `11` | `quant-ph`, `math.OA` -> *PRX Quantum* / *Quantum* / *New J. Phys.* | `bundles/hexagon/monitored-quantum-memory-hexagon.zip` | `bundles/arxiv/monitored-quantum-memory-arxiv.tar.gz` |
| 7 | `papers/stabilizer-pair-shell-ceiling/` | `pdfs/stabilizer-pair-shell-ceiling.pdf` | `33` | `quant-ph`, `cs.IT` -> **TQC / ISIT** -> *IEEE Trans. Inf. Theory* / *Quantum* | `bundles/hexagon/stabilizer-pair-shell-ceiling-hexagon.zip` | `bundles/arxiv/stabilizer-pair-shell-ceiling-arxiv.tar.gz` |
| 8 | `papers/c76-borromean-gauging/` | `pdfs/c76-borromean-gauging.pdf` | `8` | `quant-ph`, `cond-mat.str-el`, `math.QA` -> *Phys. Rev. B* / *SciPost Physics* | `bundles/hexagon/c76-borromean-gauging-hexagon.zip` | `bundles/arxiv/c76-borromean-gauging-arxiv.tar.gz` |
| 9 | `papers/holonomy-cut/` | `pdfs/holonomy-cut.pdf` | `22` | `cs.CC`, `cs.LO` -> **ECCC** + **LICS / MFCS / CSL** -> *LMCS* | `bundles/hexagon/holonomy-cut-hexagon.zip` | `bundles/arxiv/holonomy-cut-arxiv.tar.gz` |
