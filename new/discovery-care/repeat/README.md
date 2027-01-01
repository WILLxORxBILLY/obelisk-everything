# Repeating the execution result from GitHub

Fetched [377e0921](https://github.com/WILLxORxBILLY/obelisk-everything/tree/377e092181e2cc2b5d9ba1c351591c52662e46a7/new/discovery-care) into the separate checkout. Verified the five manifests, reproduced both guard surveys and their native receipts byte for byte, checked the Lean log and compared every header in the pilot and main comparisons. The build source hashes and workload checksums agreed. Git status remained clean.

[All eight-build samples](results.json) · [Summary](comparison) · [Pilot](cpu.json) · [Sweep](sweep)

| Dependent ns per request | Returns | Mixed |
|---|---:|---:|
| Previous 185 slim | 27.748 | 27.893 |
| 238 Tail | 25.822 | 26.130 |
| 185 Tail | 25.124 | 25.231 |
| 238 EarlyMask | 25.929 | 25.834 |
| 185 EarlyMask | **25.095** | **24.652** |

The 185 EarlyMask wins 33 and 37 of 40 cells against 238 EarlyMask, with paired median savings of 1.001 and 0.968 ns per request. The corresponding gains against 238 Tail are 0.820 and 1.367 ns, 32 and 39 wins. Native guard survey 3.320 s, pilot 1.727 s and comparison 9.820 s. Both runs use the same physical host.

![Paired differences on both runs](../paired.png)
