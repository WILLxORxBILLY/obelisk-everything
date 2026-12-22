# Web of Science (`WOS-5736`) Full Semantic Stack: DPL `(D, P)` + Gaussian ZX + COW Snapshots

Sealed out-of-sample benchmark (`seal_sha256: a7a90b19...`) testing the three mechanisms built above `quantum_ontology.py` on the identical `WOS-5736` split (`SEED = 20261123`, `3,441` train / `1,147` val / `1,148` held-out test):

1. **Projective Dictionary Pair Learning (`engine/learned_map/dpl_encoder.py`):** Jointly learned synthesis atoms `D_k` and null-space-regularized projective analysis operators `P_k` (`dpl_atoms = 8`, `dpl_lam = 0.01`, selected on `val`).
2. **Continuous-Variable Gaussian ZX Diagram Compiler (`engine/coherent_bridge/gaussian_zx.py`):** Typed monoidal diagrams (`>>`, `@`), local spider/semigroup/tap fusion, and Heisenberg `O_A` dead-write pruning.
3. **Copy-on-Write Value Snapshots (`engine/coherent_bridge/value_semantics.py`):** `coerce_field`, `TokenBitset`, frozen `OntologySnapshot` (`blake2b` interned), `step_snapshot`, and `OntologyAtom`.

## Reproduce

```bash
.venv/bin/python lab/wos_quantum_ontology/prepare.py /tmp/obelisk_wos_work
.venv/bin/python lab/wos_dpl_zx_stack/run.py --phase dev
.venv/bin/python lab/wos_dpl_zx_stack/run.py --phase test
```

Interactive 3D cone & summary replay (`[R-028]`): [`replay.html`](replay.html).

## Sealed Held-Out Test Results (`n = 1,148` papers)

- **DPL `(D_k, P_k)` vs Plain `Ridge` (identical `ObeliskSystem`, `14` learned cone cells, `‖m_0‖ = 2.4`, `3` homodyne reads at `ζ = 0.55`):**
  - Out-of-class projection leakage ratio on held-out test: **`0.0637`** (`93.6%` out-of-class suppression).
  - 3-read 11-way leaf accuracy: **`56.5%`** vs **`51.8%`** (`+4.7` percentage points).
  - 3-read 3-way parent accuracy: **`84.1%`** vs **`82.1%`** (`+2.1` percentage points).
  - Cross-domain seam leaf accuracy: **`48.5%`** of `377` papers (DPL) vs **`45.0%`** of `380` papers (Ridge). The two figures use different subsets: each arm's seam set is the papers whose *own* round-1 parent margin falls below `0.25` (`run.py:293–295`; `results.json` `test_comparison/*/n_seam`). The `+3.5`-point gap is therefore not a paired comparison on one set of hard cases. The 11-way leaf, parent and NLL comparisons above use the same 1,148 papers for both arms.
  - Mean leaf NLL: **`1.457`** vs **`1.552`** (`-0.095` nats).
  - `routed_order` leaf hit@3 at about `84` headline tokens/query: **`67.4%`** vs **`62.3%`** (`+5.1` percentage points, same 1,148 papers). The ontology tokens (mean `TokenBitset` popcount `2.93`) exclude `72.1%` of training documents at routing, but only after `run.py` has scored every training document by full-corpus lexical overlap (`run.py:314–323`); `routed_order` multiplies those scores into its ranking. So `72.1%` measures exclusion at the routing step. It does not measure lexical candidates avoided or end-to-end compute saved.
- **Gaussian ZX Diagram Compiler (`40` held-out document diagrams):**
  - Diagram boxes reduced **`8 -> 4` (`50%`)**; `ObeliskSystem.evolve` calls reduced **`2 -> 1` (`50%`)**.
  - Preparation energy saved by pruning `O_A^⊥` dead displacement components: **`8.66%`** (`5.760 -> 5.261`).
  - Maximum terminal homodyne discrepancy vs unreduced `ObeliskSystem`: **`3.11 x 10^{-15}`** (mean), **`0.0`** (variance).
- **Copy-on-Write Structural Sharing:** In **`3,444 / 3,444`** observation steps (1,148 papers × 3 reads), the first and last mixture components of the *successor* snapshot share one frozen zero (vacuum) covariance array (`run.py:290–291`). That counter measures sharing among the components of one successor snapshot. It does not measure sharing across transitions: `step_snapshot` allocates a fresh zero matrix at every step (`engine/coherent_bridge/value_semantics.py:391`), and the Nov 24 follow-up found `numpy.shares_memory` false across consecutive snapshots.
