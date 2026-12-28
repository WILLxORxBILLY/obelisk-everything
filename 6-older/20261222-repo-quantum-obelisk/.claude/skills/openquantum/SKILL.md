---
name: openquantum
description: Router to OpenQuantum's ~190 quantum-computing skills (Qiskit, PennyLane, Cirq-style simulators, QEC decoders, Rydberg/photonic/superconducting hardware SDKs, VQE/QAOA/QPE/HHL/QSVT algorithms, quantum chemistry, tensor networks, Hamiltonian simulation). Use when a task needs a specific quantum SDK, algorithm recipe, or error-correction workflow.
---

# OpenQuantum skill router

The OpenQuantum repository is vendored at `external/OpenQuantum` (git submodule).
Its skills live in `external/OpenQuantum/.agents/skills/<name>/SKILL.md` and are
written mostly in Chinese; read and apply them as normal instructions.

## How to use

1. Find the right skill. The index table (skill → purpose → execution module) is
   `external/OpenQuantum/.agents/skills/README.md`. Or search by keyword:
   `grep -il "<keyword>" external/OpenQuantum/.agents/skills/*/SKILL.md`.
   Category indexes (`quantum-guide-*`, `quantum-sdk-advisor`) help pick a stack.
2. Read that skill's `SKILL.md` in full, plus any `references/` it links.
3. Commands in the skills (`node scripts/sdk-access.mjs ...`,
   `node scripts/setup-sdk.mjs <skill>`, `node scripts/setup-paper-tools.mjs <skill>`)
   are relative to the OpenQuantum root: run them with
   `cd external/OpenQuantum` first. They need Node.js >= 24 and `npm ci` once.
   Each SDK gets its own pinned environment; ask the user before large installs.
4. Skill-local `mcp/` servers are designed for OpenQuantum's own harness and are
   not registered in this project's `.mcp.json`; prefer the "native SDK path"
   each skill describes (write and run Python/Julia directly).

## Deliberately not routed (covered elsewhere in this repo)

- `lean-physics`: Lean work uses this repo's Lean project, the `lean-lsp` MCP
  server and the `lean4` plugin. Physlib can be added as a Lake dependency if needed.
- `platform-diagnostics`: diagnoses OpenQuantum's own desktop/harness, not
  relevant here.

The shared Python stack (numpy, scipy, torch CPU, sympy, ...) for the other
vendored projects is the root `.venv` (`uv sync`); OpenQuantum SDKs keep their
own environments and should not be installed into it.
