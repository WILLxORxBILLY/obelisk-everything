# Obelisk v3

Will Miller's model, rebuilt with strict physical separation between four layers and mechanical checks replacing prose rules.

Agents start with [AGENTS.md](AGENTS.md).

For the November 24 reconciliation of adopted results, session handoffs and open claims, see the [research status index](reports/20261124-research-status.md).

## The Four Layers

| Layer | Folder | Standing |
|---|---|---|
| **1. Foundation** | [`canon/`](canon/geometry.md) | Approved foundational geometry, two fields, timeless state, measurement roles, and verbatim founder rulings ([`rulings.jsonl`](canon/rulings.jsonl)). SHA-256 locked (`LOCK.sha256`). |
| **2. Theory Pinnacle** | [`theory/`](theory/INDEX.md) | Curated, contradiction-free mathematics verified above canon — lenses, dynamics, acquisition, and [`DEAD_ENDS.md`](theory/DEAD_ENDS.md) (mandatory pre-flight). |
| **3. Proofs & Engine** | [`lean/`](lean/Canon/), [`engine/`](engine/AGENTS.md) | Machine-checked Lean 4 proofs and reusable, tested Python/JS primitives (geometry, constraint field, ML placement, acquisition, quantum bridge, unified 3D Hilbert viewer). |
| **4. Experiments** | [`lab/`](lab/INDEX.md) | Empirical runs under a deliberately lightweight gate (lightened on 22 Nov in `59c5da4`, after Will asked not to create "paralysis by rules"). `tools/check.py` gate 4 checks that a `manifest.json`, where present, parses and carries `id`, `title`, `status` and `verdict`; that each line of a `sealed` run's `seal.sha256` matches the file it names; that a `completed` run has a 3D Hilbert replay file (`[R-028]`); that Obelisk arms in `lab/` are built through `ObeliskSystem`; and that `INVALID` runs sit quarantined in `lab/_invalid/`. It does not check rival geometries, forecasts, declared ceilings or the verdict vocabulary, nor that a seal was written before scoring, and it stops checking a seal once the run is `completed`. Those properties are reported in each run's README and manifest, and judged on review. |

## Verification

```sh
python3 tools/check.py --strict
```

## Cold Archives

Earlier repositories and raw archives (`/Users/will/Developer/obelisk`, `/Users/will/Developer/obelisk-v2`, `OBELISK_SYNTHESIS`, `OBELISK_CREATIVE_BRIEF`, `OBELISK_INVENTOR_BRIEF`, `turn-master-1`) remain untouched read-only cold archives outside `obelisk-v3`. Historical run verdicts are summarized in [`lab/PRIOR_RUNS_LEDGER.md`](lab/PRIOR_RUNS_LEDGER.md).
