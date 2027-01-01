# GitHub checkout verification

The clean GitHub clone fetched [ef4064cc](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ef4064ccddfd29ddcc0f64577fa0cea0c3372a2d/new/discovery-demand) on research/force-discovery-d92abba. The detached checkout matched the published commit. All 50 SHA-256 entries passed. The [full replay](../replay.py) exited 0 using the same local prebuilt pinned toolchain and dependencies. All four Lean outputs and all files in the four deterministic evidence directories matched. Git status remained clean. The [log](remote.log) omits the temporary directory line.

| Run | Wall seconds | CPU seconds | Peak child KiB |
|---|---:|---:|---:|
| [Working tree](../timing.json) | 5.792 | 5.842 | 280,672 |
| [GitHub checkout](remote.json) | 6.907 | 5.973 | 280,472 |

Both observations are from the same machine. The resource model and exclusions are in the [research index](../README.md). Verify the separate publication record from new/discovery-demand with the following commands.

```bash
sha256sum --quiet -c verification/SHA256SUMS
sha256sum --quiet -c SHA256SUMS
```
