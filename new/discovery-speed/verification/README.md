# Replication from the published branch

Fetched research/force-discovery-d92abba into a separate clone, detached at a108b9d4e7950a85e84f1f019b69e9880d32580e. All 83 main file hashes passed before and after the direct replay and figure regeneration. The worktree remained clean. The pinned native build was already prepared on this host.

[Steps](timing.json) · [Replay output excluding scratch location](replay.log) · [Timing samples](results.json)

The isolated search regenerated the program and all candidate prices. The direct replay checked 13 file comparisons, generated benchmark source hashes and the compiled response and stream checksums. The standalone shared library returned the full packed result on every input. Native Rust force, Swift repair, Lean and all 128 presentation transports reproduced.

| Stream | Packed 238 direct ns | Packed 185 slim ns | Cells faster with 185 |
|---|---:|---:|---:|
| Returns and pops | 28.64 | 26.81 | 25 / 25 |
| Mixed requests | 28.42 | 27.11 | 25 / 25 |

Repeat on one machine with the [preselected comparison](../TIMING.md). Wall time was 31.641 s including 15.072 s isolated discovery and 0.319 s standalone compilation and all-key verification. The scalar result flipped relative to the original timing trial again. Paired differences vary. No independent hardware sample is implied.

From new/discovery-speed run `sha256sum --quiet -c verification/SHA256SUMS && sha256sum --quiet -c SHA256SUMS`. For the regeneration commands see [the index](../README.md#replay).
