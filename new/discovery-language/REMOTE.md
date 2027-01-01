# GitHub replication

The clean verification clone fetched ce2c107044b9a0c4ec7cdf4023c171bb07e0afdc from research/force-discovery-d92abba, checked out the detached commit and verified the original, orbit, supplement and 65-entry discovery-language manifests. The core [replay](replay.py) ran with the previously built pinned executables. Exit 0, clean checkout, all deterministic files matched. [Log](remote.log) omits the scratch path. [Second measurement series](remote-bill.json) includes every sample.

| Series | Deployment cost | Original ns/key | Selected ns/key | Break-even calls | Core replay |
|---|---:|---:|---:|---:|---:|
| Local | 265.83 ms | 2.8541 | 2.3874 | 569,637,211 | 54.679 s |
| GitHub checkout | 264.11 ms | 2.8661 | 2.3912 | 556,061,844 | 54.670 s |

These observations reuse one machine and one prepared dependency build. The [probe experiment](PROBES.md) is a later supplement with separate replay instructions. The latest SHA256SUMS covers the original replay files, updated report, remote logs and supplement.
