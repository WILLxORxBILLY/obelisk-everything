# Cost, replay and handoff

[Code checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/db8d9b8755a7de6b701f77f29b4092a1ce4e3f81/new/discovery-turns) · [Individual measurements](ledger/) · [Summed ledger](bill.json) · [Harness](../discovery-free/charge.py)

## Computational cost

The initial campaign recorded 17 jobs, 48.332 wall seconds and 48.628 CPU seconds, with peak child RSS of 427,160 KiB. This includes the early trials and repetitions. No theorem is inferred from a wall time.

| Operation | Wall seconds | Peak child KiB |
|---|---:|---:|
| Orbit closure and histogram, including build | 8.854 | 337,316 |
| First census including projection and verification, using the available orbit log | 19.102 | 208,560 |
| Direct sign-difference extension repeat, including build, reusing internal choices | 2.933 | 203,168 |
| Seed-free component synthesis including histograms | 0.612 | 13,184 |
| Kernel elaboration and Lean checks | 2.421 | 427,160 |
| Native controls including both panel runs | 9.198 | 292,368 |

[Local replay](ledger/local.json) of the proof and controls before adding the plate took 49.372 s. [Detached GitHub replay](ledger/remote.json) took 49.162 s including the plate, verified all 71 manifest entries, and exited zero with no tracked changes. This uses a separate sparse checkout on the same host. The engine was already built, SHA-256 7718fc9b834887f5e7f4af51fbc7f74be44d0f1d3332718e3372a8d576dd87e5. Subsequent packaging adds the detached receipt and this file and updates accounting. [bill.py](bill.py) sums each logged job once. RSS reports the largest child peak, not aggregate simultaneous memory. Design, model computation, incidental shell exploration, network transfers and publication fall outside the measured subtotal. Prior work including the [engine build](../discovery-cost/cold.json) and [minimum-size proof](../discovery-37/REPEAT.md) is separate.

The two synthesis timings measure distinct implementations. The orbit path includes compilation and requires an existing panel. The factored path uses the structural theorem and ordered cases. It computes 135 × (672 + 64) component prices instead of 135 × 672 × 64 whole-panel prices. Their histogram counts agree for both access limits. The search is specific to this finite geometry. Testing all compatible local assignments can grow exponentially. Counting steps alone says nothing about an arbitrary input's complexity.

## Acquisition and use

Both old and new fixed panels pay for 38 exact scalar reads. They use 74 and 55 turns respectively under separate resets. This is 19 fewer turns per use, a 25.68% reduction in the turn term. For t per turn, r per read and identical other charges, the saving is 19t on the old 74t + 38r variable subtotal. For preparation premium C ≥ 0 and per-case additional overhead h, the use count to recover C is ceil(C/(19t−h)) when 19t exceeds h. Physical values of t, r, h and state production have not been measured. The new panel can be distributed once. One-byte grade and reader fields, one byte for route length and one for the sign, plus one byte per actor give 207 bytes per plan before framing, checksums and decoder. The actual JSON includes explicit route arrays.

## Handoff

* **Core concordance** can consume [six plans](data/minima.json) with the original ordered signed reference. Retain the distinction between cost to pull a single scalar back from a local reader and the cost to move an atlas once and reuse it. The latter objective has no 55 lower bound here.
* **Acquisition** can use [the classification](FACTORS.md) to reprice every panel under different additive grade weights. Regenerate identities of components with [factors.py](factors.py) for a new weight table. If resource use is shared across locations, the separable minimization needs a new argument.
* **Lean and integration** can use [Cost.lean](Cost.lean) as the terminal price check. The open formalization boundary includes incidence transport, completeness of finite projection and extension searches, and linking the generated table to all mathematical panels. Keep the [previous exclusion](../discovery-37/EXCLUSION.md) for the minimum number of fixed readings.
