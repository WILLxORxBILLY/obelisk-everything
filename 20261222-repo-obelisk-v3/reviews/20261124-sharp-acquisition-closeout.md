# Sharp acquisition review closeout

Sharp reviewed these results in Cursor session `73f21c8a-ae5b-4511-b505-aa2f1c87dd2c` on November 23–24, 2026. Transcript references are one-based line numbers in `~/.cursor/projects/Users-will-Developer-obelisk-v3/agent-transcripts/73f21c8a-ae5b-4511-b505-aa2f1c87dd2c/73f21c8a-ae5b-4511-b505-aa2f1c87dd2c.jsonl`. The last substantive review ends at record 556. The named archives are in `~/Downloads`.

## Completed reviews

### Unrestricted threshold · PASS

At the calibrated point, for arbitrary complex orthonormal ports and all finite dimensions, the Riccati construction gives the two spectral floors and the sharp bound `1 + η²` for both overheads through `η = 2√2`. Sharp checked PSD Riccati existence by the flow from zero and its PSD velocity, repeated generator spectra, arbitrary nullity of the Riccati solution, and the non-strict comparisons at the endpoint. The verdict covers the constructed dual probe. The prescribed `Xξ` direction and the exact finite-gap supremum above threshold remain open under this certificate.

- Source: [unrestricted threshold, §§1–3](../theory/acquisition/unrestricted-threshold.md). Intake archive `obelisk-threshold-proof-and-tests.zip` (SHA-256 `76d2029a7abf4bcd9cc5cea7f01ea42aefd6abce9e8b7707b4dd231048de89f5`). Sharp's working-copy proof has Git blob `d81e89fef2313f3d6c24760663ff405eac8055c7`; the later onset snapshot has threshold blob `9d5eac7bd722420f90f5943c430e78cc31074862`. The versions differ in the paragraph on the two-solution identity. The threshold acceptance rests on the velocity argument.
- Checkers: [Riccati threshold tests](../engine/coherent_bridge/test_unrestricted_threshold.py) and [quadratic threshold onset tests](../engine/coherent_bridge/test_quadratic_threshold_onset.py). Sharp invoked both in transcript record 434 and recorded the verdict in 463.

### Sharp unrestricted quadratic onset · PASS

For `δ = η² − 8 ↓ 0`, the unrestricted excess over `1 + η²` has leading terms `δ²/384` for contrast and `δ²/784` for the full pair. Sharp checked dimension-uniform localization, trace-norm control of the actual weak response eigenvalues, and the common-power trace in the unrotated coordinates. Matching three-mode rays attain the leading coefficients. The scope is asymptotic at the threshold.

- Source: commit `1e34122f46f81e037c9af4350407cc931107725f`, [onset proof, §§1–3](../theory/acquisition/sharp-unrestricted-onset.md), Git blob `9d80c2953092bd5014f20ae411bf39a66320b08b`. The commit also preserves `reviews/20261123-sharp-onset-audit.md`, the independent audit of the four proof blobs, and `reviews/20261123-onset-integration-failures.md`, the contemporaneous checkout incident record.
- Checker: [sharp onset scalar tests](../engine/coherent_bridge/test_sharp_unrestricted_onset.py). Sharp ran its two tests and issued the verdict in transcript records 494 and 512. The pinned commit separately records nine targeted tests in `reviews/20261123-sharp-onset-tests.txt`.

### Three-mode full-pair benchmark at diameter three · PASS

\(10.001174053854020 < F_3(3) < 10.001174053854021\) for all admissible complex three-mode symbols, including phases, boundaries and degeneracies. The exact checker gives the rational witness Rayleigh value beginning `10.001174053854020231201` and four positive Bernstein covers with `12, 12, 12, 92` leaves at depths `11, 11, 11, 50`.

- The [earlier benchmark handoff](20261123-eta3-three-mode-benchmark.md) records the preliminary **REVISE** verdict on the checker in isolation (transcript records 502 and 512). The [completed certificate review](20261124-eta3-three-mode-certificate.md) accepts the three-mode **full-pair** benchmark after checking the reduction from arbitrary complex ports to the certified domain. Its scope excludes a separate fixed-gap contrast optimum and equality with the four-mode or unrestricted full-pair optimum. The floating four-mode excess of about `2×10⁻¹⁴` remains uncertified. (Note: exact four-mode equality $F_4(3) = F_3(3) = Q^*$ was subsequently proved in [`eta3-four-mode-equality.md`](../theory/acquisition/eta3-four-mode-equality.md) under `[R-048]`.)
- Source: commit `319e7ab49542f17b4540e6eb3f22543cba021c80`, [three-mode proof](../theory/acquisition/eta3-three-mode-certificate.md), Git blob `2903a31cb86960c7261c464f3d0a3f0df96f7c04`. Checker: [verify_eta3_three_mode.py](../engine/coherent_bridge/verify_eta3_three_mode.py), blob `7d3dc2a6928f4ff787653cbfe798e77bc55b860a`. The commit preserves `reviews/20261124-eta3-three-mode-certificate.sha256` and `reviews/20261124-eta3-three-mode-certificate.stdout`. The proof and checker also match the intake archive `obelisk-eta3-three-mode-certificate-and-four-mode-challenge.zip` (SHA-256 `823462d39e86a8b5620a3a0e52b37767ce41308d6ba6e4b56c0af524b09a766e`). Sharp's rerun and verdict are in transcript records 526 and 532.

### Four-mode insertion neighborhood and auxiliary Riccati cost · PASS

The [completed four-mode review](20261124-four-mode-insertion-and-cost.md) covers two claims at diameter three.

- **Insertion neighborhood.** Every removable four-mode symbol has an open neighborhood with full-pair score at most `F3(3)`. Sharp checked both complex insertion directions off the occupied energies; collisions at the lower endpoint, its reflection, and the middle energy; unequal rates of vanishing port amplitude and energy split; exact unitary symmetry directions; and coverage of every three-mode maximizer. The result is qualitative, with no explicit radius or region for global exclusion.
- **Auxiliary cost.** For arbitrary complex phases under the diameter constraint, the Riccati tail merge gives equality of the four- and three-mode cost suprema, both strictly below `3163881/1000000`. The comparison `R ≤ C²` yields `F4(3) < 10.010142982161`. Sharp also reviewed the necessary conditions for a winner. The remaining feasible region and the full-pair equality `F4(3) = F3(3)` stay open.

Exact source references below use Von's `eta3-finite-challenge` worktree and the corresponding SHA-256-pinned archives. Those worktree sources are outside the tree committed at `319e7ab`.

| Claim | Proof and checker files | Source archive and SHA-256 |
| --- | --- | --- |
| Insertion neighborhood | All insertions (`all-insertions.md` in the fingerprinted archive), duplicate endpoint (`eta3-duplicate-endpoint.md` in the fingerprinted archive), [stationary proof](../engine/coherent_bridge/certificates/eta3_four_mode_equality/stationary-proof.md). Sharp reran [all_insertions.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/all_insertions.py) and [interior_jet.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/interior_jet.py). The archive also includes [endpoint_jet.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/endpoint_jet.py), [stationary.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/stationary.py), and their outputs. | `obelisk-eta3-four-mode-insertion-certificates.zip` · `40f39f4ed0917ee4818f8213ecd6333fd57e0eb390fc442e636a639397336b9b` |
| Auxiliary cost and necessary conditions | [Tail-compression proof](../engine/coherent_bridge/certificates/eta3_four_mode_equality/eta3_dual_tail_compression.md); Sharp reran [eta3_dual_tail_compression.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/eta3_dual_tail_compression.py). | `obelisk-eta3-four-mode-global-cost-bound.zip` · `52ab20e05e37a39daa964f57d7c270def8985d37da7c6345cee512d62021b893` |

Sharp's three rerun commands are in transcript record 549. The proof review and verdict end at 556.

## Continuing diameter-three problem · owner Von

Von owns the continuing `η = 3` problem, including the open comparison of the actual full-pair objectives `F4(3)` and `F3(3)` and the newer certificates below. Sharp's review closed with the qualitative insertion neighborhood and the auxiliary Riccati-cost bound.

### Von's later four-mode certificates · outside Sharp's review

Von supplied three later upper bounds for the **actual full-pair** objective. The numbers here identify Von's claims and carry no Sharp verdict. All three upper endpoints sit above the reviewed three-mode bracket.

| Claimed upper bound | Proof and checker | Source archive and SHA-256 |
| --- | --- | --- |
| `F4(3) < 10.00161` | Joint four-mode bound (`joint_four_bound.md` in the fingerprinted archive), [joint_four_bound.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/joint_four_bound.py) | `obelisk-eta3-joint-four-mode-bound.zip` · `61732691539ce0b0916744b42a6f7baae29c8944880c3a5fd7f0e3dd44994689` |
| `F4(3) < 10.0015` | Primal certificate (`eta3_primal_rot.md` in the fingerprinted archive), eta3_primal_rot.py (`eta3_primal_rot.py` in the fingerprinted archive) | `obelisk-eta3-four-mode-10-0015.zip` · `eed2b76c211a67943ebaf1425018350baebc0d73948fa65c9ae5270c47d1701e` |
| `F4(3) < 10.001426` | Joint-loss certificate (`schur_feasible_tight.md` in the fingerprinted archive), [schur_feasible_tight.py](../engine/coherent_bridge/certificates/eta3_four_mode_equality/schur_feasible_tight.py) | `obelisk-eta3-four-mode-joint-loss-10-001426.zip` · `8810c364eb1de59f0cfcb7e8390988f1f9e43cb62e63563f6896531a986ef92d` |
