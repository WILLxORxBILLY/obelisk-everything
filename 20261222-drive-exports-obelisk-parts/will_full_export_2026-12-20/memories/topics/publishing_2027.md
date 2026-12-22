# topics/publishing_2027

- **Updated**: `2026-12-18T18:38:59Z`
- **Sources**: `conversation:c_ceb2ee15c97f2b67`, `conversation:c_33b05f2a2e3ec70d`, `conversation_history:c_88cf19a6d0427b89`, `conversation_history:c_6f29ab8f515e7c0b`, `conversation_history:c_ae69b62d50ff4b46`

- Preparing to publish Wave 8 research from Obelisk from shipping workspace `/Users/will/ArkenOS/obelisk-v7-ship` (2026-12).
- Upcoming deadlines tracked in `2027 Independent Publishing and Funding` doc: O'Shaughnessy Fellowship reopens `2027-01-01` (rolling review); ISIT 2027 paper submissions close `2027-01-10` 23:59 AoE (`2027-01-11` 5:59 AM CST).
- Flagged `arXiv:2610.25180v2` (Gan Yao, updated `2026-12-15`, *Sharp quantum logarithmic Sobolev inequalities via group gradings*) as potentially relevant to the Flagship 2 comparison.
- Completed AST-locked prose renders (`mask_tex.py` + `lint_manuscript.py` + `verify_bib.py`, pure 7-bit ASCII `.tex` + `anc/`, `0` lint/bib errors, `0` undefined refs or overfull boxes) for 7 of 9 original preprints (now 8 standalone papers / 9 layouts):
  - `parity-wyner.tex` & `parity-wyner-isit.tex` (`parity-wyner-hexagon.zip`: `f48c482885e152e11503ec823557c36077143d847c7971a80c3d699fc6a159f5`; `parity-wyner-arxiv.tar.gz`: `051279df8d51cfc4191d21575b64c8dde93c38630c48877f43f08220947d00dd`).
  - `binary-lcs-dimension-gap` (`44` pp.; `binary-lcs-dimension-gap-hexagon.zip`: `8ba09d2df9d1449d34ba04f7e889e2f93acbe7e255723164c6a3e0303cb83e9e`; `binary-lcs-dimension-gap-arxiv.tar.gz`: `a950a03974a2bc54118e536f0d9d6bbcbd2d07218f4971dca331b6ec4977c9ef`).
  - `hc4-walsh-complexity` (`33` pp.; `hc4-walsh-complexity-hexagon.zip`: `34c76906ceb02cb7c516a7fd62c72ecd9cf191b9bf7511f24f58c72f9a1fcc57`; `hc4-walsh-complexity-arxiv.tar.gz`: `8578ab4c92bffc8a37b147d11b46b112e77dbb70308aa20d9739d4d3a1999170`).
  - `c76-borromean-gauging` (`8` pp.; `c76-borromean-gauging-hexagon.zip`: `e951160ab152bed28881923c92022d5c51c9fb779a1d599891660a2f32228ceb`; `c76-borromean-gauging-arxiv.tar.gz`: `a0b21dba91e9137096fb81fe0e23d31a09a7162ef7e53c74249f0982447a8237`).
  - `even-clifford-harper` (`15` pp., all 8-, 7-, and 5-mode rational certificates bundled in `anc/`; `even-clifford-harper-hexagon.zip`: `f7bfc129ae0230eff47c2b1b97c91a29cc32139b8b4b09445b647737a8b9650a`; `even-clifford-harper-arxiv.tar.gz`: `1aa868f739290d43a5f3bff434fd0dab9bba676c19c39f134cc682335f016e1d`).
  - `hyperbolic-quadric-supersaturation` (`13` pp., `55/55` locked AST blocks byte-identical, 4-move abstract, Section 8 tightened, `\bibitem{lgg}` `arXiv:2610.26465` corrected to *The four-qubit hyperbolic quadric has contextuality degree 315*; `hyperbolic-quadric-hexagon.zip`: `2b472a0662358609d1e811a84c428da68bbe2d034b87ea510168db62792e1b92`; `hyperbolic-quadric-arxiv.tar.gz`: `feeb16c3abc7599f10a02631cc8b942e24e18f173419e64ec618dedb12f03f3e`).
  - `monitored-quantum-memory` unbundled into two standalone letters:
    1. `monitored-quantum-memory` (*Carrier-Algebra Memory Undercut and Tambara--Yamagami Index Locking in Monitored Stochastic Schedules*, `7` pp., `16/18` retained blocks byte-identical, purged all hostile-audit disclaimers; `monitored-quantum-memory-hexagon.zip`: `932197c27f62969320280cb8e85cdcb263c3576b1563038fdc93fd9836b539fb`; `monitored-quantum-memory-arxiv.tar.gz`: `3c3b2fdad16ddb18f85ebd5113b608cd826f0b174e0f2f116852a3bfb57bdd43`).
    2. `hexagon-confinement-horizon` (*Sharp $2d+1$ Escape-Horizon Cutoff for Alternating Quantum Walks on the Hexagon*, `6` pp., `18/18` retained blocks byte-identical; `hexagon-confinement-horizon-hexagon.zip`: `decb7c8108ca29cc402ada02ea7ba5466314f30ac8a1c5546ec5b6a1cf5fed49`; `hexagon-confinement-horizon-arxiv.tar.gz`: `958ead27d2f71856d3b580c9c6502e7f88bf23b3228ec7d25402aace0ac8a4a4`).
- Remaining 2 manuscripts in `obelisk-v7-ship/papers/`:
  - `stabilizer-pair-shell-ceiling`: split Sections 2–3 from Sections 4–5 into 2 focused papers and eliminate colliding symbol `C`.
  - `holonomy-cut`: quarantine front-matter Lean axiom footprints and either frame explicitly for ITP/CPP/JAR or split Sections 2–3 from Sections 4–6, replacing `b2z`/`z2b` coercions with standard $\mathbb{F}_2$ notation.
