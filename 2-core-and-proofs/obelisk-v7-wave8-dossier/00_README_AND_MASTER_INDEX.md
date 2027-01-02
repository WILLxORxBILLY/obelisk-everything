# Obelisk Wave 8 Session Dossier — Complete Mathematical, Editorial & Provenance Archive

**Session ID**: `c_ceb2ee15c97f2b67` | **Archive Scope**: All 9 Wave 8 `obelisk-v7-ship` Preprints (`10` `.tex` layouts -> `11` unbundled/focused papers), `369` Formal Mathematical Environments, `8` High-Resolution Mechanism Visualizations (`16` panels in `.png` + `.svg`), `60` Indexed Lean 4.36.0 Declarations, Rational Certificates, Line-by-Line Unified Diffs, Compiled Vector PDFs, and Machine-Legible Knowledge Graphs.

---

## 1. Dual Human + AI Navigation Map

| Directory / Entrypoint | Primary Audience | Contents & Purpose |
| :--- | :--- | :--- |
| `00_README_AND_MASTER_INDEX.md` | Human + AI | Master index, Vigilant Disposition ledger, local macOS disk URI map, and SHA-256 bundle manifest. |
| `01_MONOGRAPH/OBELISK_WAVE8_DOSSIER_MONOGRAPH.pdf` (`.tex`) | Human Mathematician / Editor | Self-contained multi-chapter typeset monograph synthesizing the forensic reasoning arc, cross-paper mathematical bridges, every theorem/proof mechanism/conjecture/counterexample, and all 8 figures. |
| `02_VISUALIZATIONS/*.png`, `*.svg` + `FIGURES_GUIDE.md` | Human + AI Vision | 8 exact 300-DPI PNG + vector SVG figures computed directly from the parity envelope equations, 4096-point `HC_4` Walsh spectrum, `Q_8 x C_2` subgroup lattice, 7-mode dual caps, `m=2` 3,003-set quadric census, and `2d+1` hexagon walk tour `PR`. |
| `03_INTERACTIVE_EXPLORER/DOSSIER_EXPLORER.html` | Human Interactive | Zero-dependency offline single-file HTML explorer: search/filter all 369 formal environments, compare Before vs. After abstracts, browse all 8 embedded SVGs, and query Lean 4 declarations & local disk URIs. |
| `04_DEEP_DIVE_DOSSIERS/00..09_*.md` | Human + LLM Context | 11 granular Markdown chapters: `00` covers the full arc of reasoning & formulation; `01`–`09` give every paper's theorems, proof mechanisms, conjectures, counterexamples, Lean table, and **100% verbatim extracted LaTeX formal environments**. |
| `05_MACHINE_LEGIBLE_INDEX/*.json`, `*.jsonl`, `*.csv` | AI Agents / RAG / Scripts | `knowledge_graph.json` (18 concept hubs, 10 paper records, typed relational edges), `formal_environments_369.jsonl`, `lean4_declarations_registry.json`/`.csv`, `conjectures_and_counterexamples.json`, `ast_lock_conservation_audit.json`, `vigilant_disposition_ledger.csv`, and `sha256_manifest.json`. |
| `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/` | Direct Drop-In & Submission | `pdfs/` (7 compiled Type-1 vector PDFs), `rendered_sources/` (pure 7-bit ASCII `.tex` + `anc/` including the 8/7/5-mode rational certificates), `staged_originals/` (`stabilizer-pair-shell-ceiling`, `holonomy-cut`), `bundles/{hexagon,arxiv}/`, and `diffs/*.diff` (14 line-by-line unified diffs). |

---

## 2. Local macOS Disk Topology & Authoritative Provenance (`file:///Users/will/...`)

- **Shipping Workspace (Mutable Target)**: [`/Users/will/ArkenOS/obelisk-v7-ship`](file:///Users/will/ArkenOS/obelisk-v7-ship)
  - Manuscripts: [`/Users/will/ArkenOS/obelisk-v7-ship/papers/`](file:///Users/will/ArkenOS/obelisk-v7-ship/papers)
  - Compiled PDFs: [`/Users/will/ArkenOS/obelisk-v7-ship/pdfs/`](file:///Users/will/ArkenOS/obelisk-v7-ship/pdfs)
  - Pure-ASCII Hexagon `.zip` & arXiv `.tar.gz` Bundles: [`/Users/will/ArkenOS/obelisk-v7-ship/bundles/`](file:///Users/will/ArkenOS/obelisk-v7-ship/bundles)
  - Release Checksums & Manifest: [`/Users/will/ArkenOS/obelisk-v7-ship/RELEASE_MANIFEST.md`](file:///Users/will/ArkenOS/obelisk-v7-ship/RELEASE_MANIFEST.md), [`/Users/will/ArkenOS/obelisk-v7-ship/bundles/SHA256SUMS.txt`](file:///Users/will/ArkenOS/obelisk-v7-ship/bundles/SHA256SUMS.txt)
- **Standalone Lean 4.36.0 Comparator Packages (`lake comparator`)**: [`/Users/will/ArkenOS/obelisk-v7-ship/palomar`](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar) (commit `2849d2675768ccc44c5bd22066389afc931badc8`, mirrored at [`/Users/will/ArkenOS/obelisk-palomar`](file:///Users/will/ArkenOS/obelisk-palomar)):
  - [`parity-wyner`](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/parity-wyner) (`NoisyParity`)
  - [`hc4-nine`](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/hc4-nine) (`Nine.Target.*`)
  - [`rectangular-harper`](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/rectangular-harper) (`Clifford.*`)
  - [`two-port-visibility`](file:///Users/will/ArkenOS/obelisk-v7-ship/palomar/two-port-visibility) (`TwoPort.*`)
- **Rational Bernstein / SOS / Schur Certificate Worktree**: [`/Users/will/ArkenOS/obelisk-v7-ship/v7-worktree/research/v7`](file:///Users/will/ArkenOS/obelisk-v7-ship/v7-worktree/research/v7)
  - Eight-Mode LSI Proof (`standalone.py`, `cover.json`, `verify.py`, `audit.py`): [`eight-mode-proof/`](file:///Users/will/ArkenOS/obelisk-v7-ship/v7-worktree/research/v7/eight-mode-proof)
  - Five-Mode Rotating-Triple SOS Hull & Seven-Mode Dual Caps: [`fourth-moment-all-n/`](file:///Users/will/ArkenOS/obelisk-v7-ship/v7-worktree/research/v7/fourth-moment-all-n)
- **Frozen Lean 4.36.0 Monorepos (Strictly Read-Only)**:
  - [`/Users/will/Developer/obelisk-v7`](file:///Users/will/Developer/obelisk-v7) (`v7.0-wave8-freeze` @ `a876894371a9f56a1a0670d20734fbb2b49933cf`)
  - [`/Users/will/Developer/obelisk-v6`](file:///Users/will/Developer/obelisk-v6) (`ObeliskV6.Bridges.QuaternionFourClass`, `ObeliskV6.Analysis.Information.*`)
  - Toolchain: [`/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0`](file:///Users/will/.elan/toolchains/leanprover--lean4---v4.36.0)

---

## 3. Vigilant Disposition Conservation Ledger

| ID | Item / Mathematical or Editorial Ruling | Disposition | Authoritative Target in Archive | Primary Provenance |
| :--- | :--- | :--- | :--- | :--- |
| `D-01` | parity-wyner & parity-wyner-isit prose, page-breaks & [conference] \IEEEPARstart fix | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/bundles/arxiv/parity-wyner-arxiv.tar.gz` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/parity-wyner` |
| `D-02` | binary-lcs-dimension-gap 44-page render + Theorem 2.27 -> Conjecture 2.27 demotion | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/binary-lcs-dimension-gap.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/binary-lcs-dimension-gap` |
| `D-03` | binary-lcs Ref [5] (arXiv:2601.11367) author-swap hypothesis | **Rejected (Killed — Live arXiv confirmed Frembs-Okay-Chung verbatim)** | `part-free.tex / bib.tex (\bibitem{foc} preserved)` | `https://arxiv.org/abs/2601.11367` |
| `D-04` | hc4-walsh-complexity 33-page render + B_f -> \pol(f) unification + duplicate Lemma 5.6 removal | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/hc4-walsh-complexity.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/hc4-walsh-complexity` |
| `D-05` | c76-borromean-gauging 8-page render + 18 bit-masks -> group generators + 160 centralizer proof | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/c76-borromean-gauging.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/c76-borromean-gauging` |
| `D-06` | c76-borromean-gauging Section 7 (Signs.Action.* abelian transcript appendix) | **Superseded (Amputated from gauge-theory letter)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/diffs/c76-borromean-gauging.diff` | `/Users/will/Developer/obelisk-v7` |
| `D-07` | even-clifford-harper 15-page render + Prop 7.3 -> Remark 7.4 + arXiv:2609.21900v2 pin | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/even-clifford-harper.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/even-clifford-harper` |
| `D-08` | even-clifford-harper previously omitted 8-mode, 7-mode & 5-mode rational certificates | **Promoted (Bundled & Executed in anc/)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/bundles/arxiv/even-clifford-harper-arxiv.tar.gz` | `/Users/will/ArkenOS/obelisk-v7-ship/v7-worktree/research/v7/eight-mode-proof` |
| `D-09` | hyperbolic-quadric-supersaturation 13-page render (55/55 AST locks) + arXiv:2610.26465 title fix | **Promoted (Authoritative)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/hyperbolic-quadric-supersaturation.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/hyperbolic-quadric-supersaturation` |
| `D-10` | monitored-quantum-memory Letter 1 (Sections 2-5: Carrier undercut & TY index lock, 7 pp.) | **Promoted (Unbundled Letter 1)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/monitored-quantum-memory.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/monitored-quantum-memory` |
| `D-11` | hexagon-confinement-horizon Letter 2 (Section 6: Sharp 2d+1 escape horizon, 6 pp.) | **Promoted (Unbundled Letter 2)** | `06_RENDERED_MANUSCRIPTS_AND_BUNDLES/pdfs/hexagon-confinement-horizon.pdf` | `/Users/will/ArkenOS/obelisk-v7-ship/palomar/two-port-visibility` |
| `D-12` | stabilizer-pair-shell-ceiling 2-paper split & 3-way symbol C disambiguation | **Deferred (Open — Full Split Blueprint & Staged Source Included)** | `04_DEEP_DIVE_DOSSIERS/08_stabilizer-pair-shell-ceiling_DOSSIER.md` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/stabilizer-pair-shell-ceiling` |
| `D-13` | holonomy-cut 67 Lean coercion translations (b2z/z2b/SpanDegLE) & Option A/B split | **Deferred (Open — Translation Dictionary & Split Spec Included)** | `04_DEEP_DIVE_DOSSIERS/09_holonomy-cut_DOSSIER.md` | `/Users/will/ArkenOS/obelisk-v7-ship/papers/holonomy-cut` |

---

## 4. Rebuilt Submission Bundle SHA-256 Digests (`06_RENDERED_MANUSCRIPTS_AND_BUNDLES/bundles/`)

```text
f48c482885e152e11503ec823557c36077143d847c7971a80c3d699fc6a159f5  hexagon/parity-wyner-hexagon.zip
8ba09d2df9d1449d34ba04f7e889e2f93acbe7e255723164c6a3e0303cb83e9e  hexagon/binary-lcs-dimension-gap-hexagon.zip
34c76906ceb02cb7c516a7fd62c72ecd9cf191b9bf7511f24f58c72f9a1fcc57  hexagon/hc4-walsh-complexity-hexagon.zip
e951160ab152bed28881923c92022d5c51c9fb779a1d599891660a2f32228ceb  hexagon/c76-borromean-gauging-hexagon.zip
f7bfc129ae0230eff47c2b1b97c91a29cc32139b8b4b09445b647737a8b9650a  hexagon/even-clifford-harper-hexagon.zip
2b472a0662358609d1e811a84c428da68bbe2d034b87ea510168db62792e1b92  hexagon/hyperbolic-quadric-hexagon.zip
932197c27f62969320280cb8e85cdcb263c3576b1563038fdc93fd9836b539fb  hexagon/monitored-quantum-memory-hexagon.zip
decb7c8108ca29cc402ada02ea7ba5466314f30ac8a1c5546ec5b6a1cf5fed49  hexagon/hexagon-confinement-horizon-hexagon.zip
051279df8d51cfc4191d21575b64c8dde93c38630c48877f43f08220947d00dd  arxiv/parity-wyner-arxiv.tar.gz
a950a03974a2bc54118e536f0d9d6bbcbd2d07218f4971dca331b6ec4977c9ef  arxiv/binary-lcs-dimension-gap-arxiv.tar.gz
8578ab4c92bffc8a37b147d11b46b112e77dbb70308aa20d9739d4d3a1999170  arxiv/hc4-walsh-complexity-arxiv.tar.gz
a0b21dba91e9137096fb81fe0e23d31a09a7162ef7e53c74249f0982447a8237  arxiv/c76-borromean-gauging-arxiv.tar.gz
1aa868f739290d43a5f3bff434fd0dab9bba676c19c39f134cc682335f016e1d  arxiv/even-clifford-harper-arxiv.tar.gz
feeb16c3abc7599f10a02631cc8b942e24e18f173419e64ec618dedb12f03f3e  arxiv/hyperbolic-quadric-arxiv.tar.gz
3c3b2fdad16ddb18f85ebd5113b608cd826f0b174e0f2f116852a3bfb57bdd43  arxiv/monitored-quantum-memory-arxiv.tar.gz
958ead27d2f71856d3b580c9c6502e7f88bf23b3228ec7d25402aace0ac8a4a4  arxiv/hexagon-confinement-horizon-arxiv.tar.gz
```
