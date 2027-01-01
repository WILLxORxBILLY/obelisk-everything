# What recovery of the winning controller costs

[Direct ledger](ledger/direct.json) · [Direct CPU trials](ledger/direct-cpu.json) · [Archive ledger](ledger/full.json) · [Archive CPU trials](ledger/full-cpu.json)

The direct path reuses the decoded point bank and packed truth columns across the 65 alternatives. It runs the joint direction, boundary and deletion passes, then the simultaneous screen for each alternative. It chooses the first under-budget point on the missing-span path to make room for a product. The verified source must reach 184. This path is a specialization developed after exploring both families. It prices every candidate, and gives the identical 185-product winner, prices and screening counts as the longer search.

| Cost charged only to the new program | Wall seconds | Returns, billion requests | Mixed, billion requests |
|---|---:|---:|---:|
| Direct discovery + compilation + exhaustive C check | 15.547 | 11.92 | 13.28 |
| Direct replay with native checks, Lean and CPU trials | 32.887 | 25.21 | 28.10 |
| Archive replay with exploratory alternatives | 148.586 | 113.92 | 126.96 |
| Archive plus estimated cold dependencies | 399.095 | 305.97 | 341.01 |

These are alternative bills. Divide seconds by the [first five-build comparison's paired median saving](TIMING.md) in nanoseconds to obtain billions of dependent requests. The 238 direct comparator starts ready at zero charge. If the target machine has no advantage the threshold is infinite. The break-even volumes are projections, not measured long runs.

Direct synthesis alone used 15.157 s. Copy and input verification used 0.004 s and [standalone compilation and full ABI verification](deploy.py) took 0.386 s. The direct prepared replay used 32.869 CPU seconds with 1,622,112 KiB peak child RSS. The archive replay used 148.348 CPU seconds with 1,622,236 KiB peak child RSS. The latter replays the slower two-family plan, the screen, the complete unshared audit and alternative CPU trials. The two runs overlapped during part of the archive audit. Process times include Python startup within child commands. The reported parent timer starts after imports.

The archive replay preceded the addition of the direct shortcut to the driver. Use --archive for its execution path. The [earlier cold rebuild](../discovery-cost/cold.json) added 250.509 s with toolchains installed. The new run reuses those tools and prepared engines. The input truth bank, prior work to produce it, model inference, all historical development and failed runs, original hypothesis formation, tooling installation, figure, network and publication have no complete meter. There is no whole-project price or energy estimate.

## Replication and variation

In the archive run the packed comparator was at 29.25 / 28.93 ns, and 185 was at 27.33 / 27.40 ns. In the direct replay the comparator was at 29.80 / 29.60 ns and 185 was at 28.41 / 27.78 ns. Each pair lists returns and mixed requests. The scalar order reversed in the direct replay. All five binary hashes matched across runs. The scalar timing is particularly unstable on this host. There is no portable advantage claim.
