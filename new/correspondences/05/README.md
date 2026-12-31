# Correspondences 05 · Acquiring a frame through noisy scalar comparisons

[Interactive atlas](atlas.html) · [Audit](Audit.md) · [Decoder proof](Theorem.md) · [Persistent corruption](Static.md) · [Binding](Binding.md) · [Learned module](Module.md) · [Ledger](Ledger.md) · [Replay](Replay.md)

**Papers.** The pinned quadratic-acquisition proof is sound in its stated model. The original [Node checker](quadratic-check.mjs) reproduced its [output](quadratic-checks.json) byte for byte. It reconstructs a promised frame in expected quadratic scalar cost. Full certification against arbitrary unit-calibrated tensors is a separate cubic task.

## What changes under noise

We can ask for many local products at once without receiving more than one bit per query. Combine the j-th public basis vector of every surviving cell into a single profile. An argument confined to one cell sees only the corresponding term. This packs all local projection matrices into one rectangular array. Linearly encode **the question profiles** along each axis. Trilinearity makes the physical scalar replies an error-correcting product code. Decoding the array before splitting prevents a single damaged projection from silently propagating down a correctable branch.

| Error model | Polynomial-time guarantee on the promised class |
|---|---|
| Bounded fraction per batch, below the explicit code threshold | Zero error with restart on oversized cells, expected quadratic calls |
| T arbitrarily placed time-domain flips | Zero error with expected $O(r^2+(1+\log^* r)T)$ calls |
| Conditional flip probability bounded below one half | Quadratic cap, failure probability $\exp(-\Omega(\sqrt r))$ for a fixed gap |
| One fixed corrupted reply table | Same high-confidence scaling for density below **21/128**, sharp threshold, large constants |

The accelerated schedule uses $O(1+\log^* r)$ adaptive batches. Constant-fraction corruption in time with no local budget remains open here. The polynomial guarantees do not imply low constants.

![Acquisition cost at rank 32](batches.svg)

## What the native and neural runs establish

The paired discrepancy map is bilinear even on wrong fixed return profiles. Its full matrix can be protected by the same question code. In the fixed continuing circuit of Integration 18, a successful protected pilot forces profile reuse. A six-lane native interpreter run executed 1,776 raw echoes with seven injected adjusted-bit errors across three batches and recovered the correct frame. A cyclically misrouted installation failed its pilot. Aliases and transient rewiring still require independent physical evidence.

![Wiring discrepancy](binding.svg)

An exact binary separable compiler needs at least r gates, and equality forces the atom frame up to permutation. The learned realization uses one shared 18-parameter CAN interaction at each recovered atom. It preserves both operands after either output is lost, with additive disturbance strictly below 1/4 on the surviving channel. All 4,096 ambient pairs passed the specified controlled test. Substituting the identity chart changed 2,688 meets. Chart conversion, source calibration and guard evaluation are charged separately.

![Trained shared site](tile.svg)

These results are conditional on actual delivery and the stated fault model. They do not certify hardware, source-token identity or universal neural advantage. Everything in this checkpoint is isolated from prior research and foundational files.
