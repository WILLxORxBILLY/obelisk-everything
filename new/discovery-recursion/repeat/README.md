# Detached checkout and cost audit

The [bill](../bill.json) sums individually metered subprocesses including repeats. The same EPYC 9V45 Linux machine and prepared engines were reused in a distinct sparse clone. Each detached checkout verified the branch tip against GitHub, checked every manifest entry before and after running [verify.sh](../verify.sh) and checked for local changes. The pinned bank lives on a separate research commit. Fetch it explicitly as in the [instructions](../README.md).

| GitHub tree | Coverage | Seconds |
|---|---|---:|
| [bdc63a17](https://github.com/WILLxORxBILLY/obelisk-everything/tree/bdc63a175137d62b1e2b1844d17420406d9f9777/new/discovery-recursion) | Controller, inverse, primitive compiler, chain, two figures | 64.105 |
| [909655f7](https://github.com/WILLxORxBILLY/obelisk-everything/tree/909655f787b586f99abfa85bc90968bf0f46e441/new/discovery-recursion) | Also the state geometry, adaptive proof components and third figure | 75.824 |
| [562388ea](https://github.com/WILLxORxBILLY/obelisk-everything/tree/562388eac17271dccf7e89da4cf2cecb475c362e/new/discovery-recursion) | Also exclusion at 36, fixed synthesis and deletion checks | 94.937 |

## Work and memory

* [Port](../ledger/replayport.json) took 6.203 s and 484684 KiB peak child RSS to check the historical bank with the compatibility pass. [Adaptive](../ledger/state2.json) took 0.676 s and 68724 KiB including parsing, incidence and sign audits, search, all transcripts and native replay. [Exclusion](../ledger/obs.json) took 0.924 s. [Fixed](../ledger/fixed.json) cost 20.499 s and 137148 KiB including search and native replay. These are preparation and verification costs. Query and turn counts are in [State](../STATE.md). No timed device readings were available.
* [Controller discovery](../ledger/joint.json) took 2.690 s and 208000 KiB for the successful deterministic route. First-build code bytes were 469 → 524 for the controller and 1227 → 1614 for the two arms. A product must cost over five XORs for the controller change or over four for the cascade to have a positive linear gate saving. For a positive per-use saving d, a same-unit preparation premium C needs ceil(C/d) uses to break even.
* The [failed receipts](../ledger/) include both unmodified geometry files, the original Swift row limit and the rejected irredundancy test at 39. The failed terminal and truncated transcripts are expected negatives in successful checks. Unmetered shell work, incomplete tree searches stopped by timeouts, research design, model computation, network transfer, publication and rendering outside replay are excluded. Prior work including the [250.509 s cold build](../../discovery-cost/cold.json) is separate. The bill is a measured subtotal. Peak child RSS is the largest single recorded peak, not whole-system memory.

## Timing

[Code](../price.py) · [Timer](../timer.c) · [First](../bench/samples.json) · [Detached 1](samples.json) · [Detached 2](statefinal.json) · [Detached 3](finalfixed.json)

GCC 14.2, O3, native instructions, aligned functions. Four builds rotating source order, five pinned CPUs per build. Two warmup rounds then twelve timed rounds per cell with 262144 calls per function and rotating order. Median of cell medians in nanoseconds per call on **64 bit-sliced lanes together**, 32 hot records. Encoding only. Input packing, decoder, physical acquisition, and constructing a complete 77-bit answer are excluded.

| Run | Controller 16 | Controller 15 | Blocks 15 | Cascade 10 |
|---|---:|---:|---:|---:|
| Initial | 6.310 | 7.180 | 12.795 | 15.791 |
| Detached 1 | 6.218 | 7.043 | 12.358 | 15.209 |
| Detached 2 | 6.353 | 7.206 | 12.629 | 15.697 |
| Detached 3 | 6.321 | 7.181 | 12.499 | 15.500 |

Both reduced-product circuits won zero of 80 paired cells each across the four runs. There is no measured CPU amortization for these implementations. The cells share one host, so they cannot establish a cross-platform ranking. The last replay verified all 126 listed artifacts at 562388ea. Subsequent packaging adds its samples and receipt, updates accounting and documentation, and leaves the tested synthesis, verifier, proofs and figures unchanged.
