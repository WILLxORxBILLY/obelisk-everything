# Local Paper Packages (`local-paper-packages-2026-12-19`)

Eight standalone local LaTeX manuscript and reproducibility-bundle packages for the cold-audited `LOCAL-VERIFIED` results. Each bundle contains `main.tex`, `refs.bib`, `lean/`, `scripts/`, `VERIFY.sh`, `SHA256SUMS` (verified `OK`), and `<paper-slug>.tar.gz`.

| # | Package | Source ID | Lean 4.36.0 Formalization | Python Verification | Status |
|---|---|---|---|---|---|
| 1 | `paper-01-24cell-contextuality/` | `em-p1` (`arXiv:2609.10078v1`) | `lean/TwentyFourCellContextuality.lean` | `scripts/reproduce_finding.py`, `scripts/verify_24cell_exact.py` | `SHA256SUMS` OK; LaTeX syntax OK; `FAST=1 ./VERIFY.sh` PASS (full `verify_24cell_exact.py` audited PASS) |
| 2 | `paper-02-c4-helix-paulis/` | `em-p2` (`arXiv:2609.03194`) | `lean/Probe.lean` | `scripts/reproduce_c4_helix_paulis.py` | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 3 | `paper-03-fermionic-multi-entropy/` | `em-p3` (`arXiv:2609.30754`) | `lean/Probe.lean` | `scripts/reproduce_finding.py`, `scripts/verify_all_claims.py` (+ `explore_fermionic_me.py`, `verify_pfaffian_formula.py`) | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 4 | `paper-04-twisted-gauging-identity/` | `em-p6` (`arXiv:2501.12514`) | `lean/TwistedGaugingIdentity.lean` | `scripts/reproduce_finding.py`, `scripts/verify_lattice_gauging.py` | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 5 | `paper-05-sibson-chain-rule/` | `em-p7` (`arXiv:2405.08352`) | `lean/SibsonChainRule.lean` | `scripts/reproduce_finding.py`, `scripts/verify_all_exact.py` (+ `deep_analysis.py`, `search_variants.py`) | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 6 | `paper-06-zested-gcrossed/` | `em-p8` (`arXiv:2410.09025`) | `lean/ZestedGCrossed.lean` (standalone) | `scripts/independent_verify.py` (+ `exact_solver.py`, `verify_all_groups.py`, `test_explicit_construction.py`) | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 7 | `paper-07-quadratic-bell-rigidity/` | `P9` (`arXiv:2609.27565`) | `lean/P9_QuadraticBellRigidity.lean` (standalone) | `scripts/verify_p9_two_way.py` | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |
| 8 | `paper-08-udp-uda-obstruction/` | `P10` (`arXiv:2610.12320`) | `lean/P10_UdpUdaObstruction.lean` (standalone) | `scripts/verify_p10_two_way.py` | `SHA256SUMS` OK; LaTeX syntax OK; `./VERIFY.sh` PASS |

## Verification Notes
- `pdflatex` is not installed on this host; all 8 `main.tex` + `refs.bib` files were verified via Python for balanced `{}` braces, balanced `\begin{...}`/`\end{...}` environments, valid `\cite{...}` and `\ref{...}`/`\eqref{...}` keys, and zero `TODO`/`FIXME`/`XXX`/`TBD`/`PLACEHOLDER`/`???` markers.
- Each `VERIFY.sh` checks `shasum -a 256 -c SHA256SUMS`, runs the LaTeX syntax & integrity check, and executes the Python verification suite. Set `RUN_LEAN=1` when running `VERIFY.sh` to also cold-compile the Lean 4.36.0 module (`lean -DwarningAsError=true`).
