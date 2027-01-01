# Replication from GitHub

Fetched research/force-discovery-d92abba into a separate clone and checked out edace103f2c23d3da91bb5c077e4a09fa9847745 detached. The checkout passed all 82 file hashes before and after the [full replay and plot regeneration](../README.md#reproduce). Git reported a clean worktree. The replay used the prepared pinned native dependencies on the same host.

[Output excluding scratch path](remote.log) · [Times](timing.json) · [All CPU samples](cpu.json)

Both Lean logs, the isolated programs, all partition scores, the Rust and Swift fixtures, the alternative implementations and the presentation checks reproduced. There were 51 byte matches. Generated C source and both execution checksums matched.

| Dependent stream | Prior 257 ns | New 238 ns | New 185 ns | Calls to pay for 30.732 s with 238 |
|---|---:|---:|---:|---:|
| Returns and pops | 225.94 | 121.96 | 789.01 | 296 million |
| Mixed requests | 222.51 | 122.13 | 778.46 | 306 million |

The full replay took 30.732 s wall, 30.806 CPU seconds and peak child RSS 2,755,416 KiB. The isolated 185 synthesis took 3.536 s. Sharing the search for the 238 circuit cut its isolated time from 1.540 s to 0.340 s. The table charges all replay work to the 238 implementation with the baseline already available. The same [cost exclusions](../README.md#charge-discovery-to-the-new-circuit) apply. The CPU trial replicates the direction of the earlier gap. It is a repeat on one host.

From new/discovery-compact, verify the replication files and the main manifest with `sha256sum --quiet -c verification/SHA256SUMS && sha256sum --quiet -c SHA256SUMS`.
