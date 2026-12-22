# quantum-obelisk

One workspace that brings together formal mathematics (Lean 4, Rocq/HoTT), quantum-computing
tooling, and physics/ML research code. External projects are git submodules under `external/`.
Each shared component is set up once, with a single owner listed below.

```bash
git submodule update --init --depth 1   # fetch external/ (TFPT alone is ~2 GB)
```

## What is here and how it is wired

| Source | Role here | How it is used |
|---|---|---|
| [lean-lsp-mcp](https://github.com/project-numina/lean-lsp-mcp) | Lean MCP server (goals, diagnostics, search) | `.mcp.json` → `uvx lean-lsp-mcp`, not vendored |
| [lean4-skills](https://github.com/cameronfreer/lean4-skills) | `/lean4:*` proving workflows | `.claude/settings.json` plugin, not vendored |
| [differential-geometry](https://github.com/qinz1yang/differential-geometry) | Ricci flow / geometric analysis library | **Lake dependency of this project** (`path = external/differential-geometry`), brings Mathlib `v4.35.0-rc3` |
| [lie-algebras](https://github.com/TimmPeterson/lie-algebras) | Lie rings, PBW | standalone Lake workspace in `external/` (pinned to Lean/Mathlib `v4.29.0`) |
| [topological-fixed-point-theory](https://github.com/sthamann/topological-fixed-point-theory) | TFPT papers, Python verification suite, Lean carrier proofs | Python suite runs in the shared `.venv`; Lean proofs are a standalone workspace (`v4.29.1`) |
| [Coq-HoTT](https://github.com/HoTT/Coq-HoTT) | Homotopy Type Theory library | Rocq ≥ 9.2 via opam switch `hott`, `dune build` |
| [OpenQuantum](https://github.com/xi-zhao/OpenQuantum) | ~190 quantum SDK / algorithm skills | `.claude/skills/openquantum` router skill (loads skills on demand) |
| [LLM-ACES](https://github.com/scientific-discovery/LLM-ACES) | LLM-guided ODE discovery (PySR) | shared `.venv`; `tools/claude_completions_server.py` backs its local-LLM mode with Claude |
| [Holographic Generative Flows](https://github.com/LVCIFERI/Holographic-Generative-Flows-with-AdS-CFT---Planar) | AdS/CFT flow matching | installed editable into `.venv` as `ads_cft` |
| [MatAgent](https://github.com/adibgpt/MatAgent) | archive of multi-agent materials-science runs (data + generated scripts + reports) | `tools/matagent_rerun.py` re-runs an experiment on a copy |
| [hypertiling](https://pypi.org/project/hypertiling/) | hyperbolic tilings | PyPI dependency in `.venv` |
| [taylor-tan-visualization](https://github.com/worthant/taylor-tan-visualization) | interactive p5.js visual of tan(x) via its sine/cosine Maclaurin series | standalone Node app in `external/` (`npm ci && npm run dev`) |

### Why some things are kept separate

- **Lean:** Lake allows one Mathlib per workspace. differential-geometry (`v4.35.0-rc3`),
  lie-algebras (`v4.29.0`) and TFPT (`v4.29.1`) pin different Mathlibs, so only
  differential-geometry is a dependency of the root project. The other two build in place with
  their own toolchains (elan switches automatically per directory).
- **Python:** one root `.venv` (`uv sync`) holds the shared stack (numpy/scipy/torch-CPU/sympy/…)
  for LLM-ACES, the holographic flows, MatAgent, TFPT and hypertiling. OpenQuantum's SDKs need
  conflicting pinned versions, so they keep their own per-skill environments.
- **Not routed through OpenQuantum:** `lean-physics` (the Lean stack above covers it) and
  `platform-diagnostics` (it diagnoses OpenQuantum's own harness).

## Common commands

```bash
# Lean (root project, depends on DifferentialGeometry)
lake exe cache get && lake build

# Other Lean workspaces
(cd external/lie-algebras && lake exe cache get && lake build)
(cd external/topological-fixed-point-theory/experiments/lean4-carrier-rigidity && lake exe cache get && bash scripts/audit.sh --core)

# Rocq / HoTT
eval $(opam env --switch=hott) && (cd external/Coq-HoTT && dune build)
rocq c -noinit -indices-matter -Q external/Coq-HoTT/_build/default/theories HoTT MyFile.v

# Python
uv sync
uv run python external/topological-fixed-point-theory/verification/v3_em_alpha.py
uv run python -m ads_cft.train --dataset checkerboard --epochs 100 --device cpu
uv run python tools/matagent_rerun.py 1 model_training_and_evaluation.py

# 1+1D phi^4 light-cone box scheme (physics/)
(cd physics && uv run python lightcone_phi4.py && uv run pytest -q)

# Taylor tan(x) visualization (Node)
(cd external/taylor-tan-visualization && npm ci && npm test && npm run dev)

# LLM-ACES with Claude: start the adapter, then run LLM-ACES in local (non-API) mode
uv run python tools/claude_completions_server.py   # needs Anthropic credentials
```

## Caveats

- **differential-geometry** is very large (~28.8k files, ~7.4M lines). The headline theorems
  (Poincaré, geometrization) import 14k–22k modules, which takes days to build on a small
  machine. A static scan of their import closures found no `sorry`, `axiom`, `admit`,
  `native_decide` or kernel bypasses. That is not a substitute for a full kernel check or for
  expert review of whether the definitions are faithful. The root project builds the smaller
  Bonnet–Myers closure (383 modules) and prints its axioms (`QuantumObelisk/Basic.lean`).
- **TFPT** verification scripts check that the code reproduces its stated equations; they do
  not establish the physical identifications the theory proposes. Its Lean audit
  (`scripts/audit.sh --core`) passes every static and `#print axioms` check here, but the
  `TfptCarrier.QuarticHalf` module needs more than ~8 GB of RAM to build (upstream budgets
  12 GB per process). Note that TFPT declares 39 documented axioms standing in for cited
  theorems in its seam-residual modules.
- **LLM-ACES** natively supports only OpenAI/Azure APIs or a local server. The Claude adapter
  implements the local-server protocol. It ignores `temperature` (current Claude models reject
  sampling parameters) and needs network access to the Anthropic API.
- **PySR** downloads Julia and its packages on first use.

Note: lean4-skills recommends *user*-scoped MCP registration so its subagents reliably see the
Lean tools. If they don't, also run
`claude mcp add --transport stdio --scope user lean-lsp -- uvx lean-lsp-mcp`.
