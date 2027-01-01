# Remote replication and timing sensitivity

A separate sparse GitHub clone fetched [b9c253c4](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b9c253c447803cfc5cb671a354928e6223ff29ed). FETCH_HEAD and the detached checkout matched the published hash. All 71 original hashes passed before and after generation, including both figure files. Git status stayed clean. The [log](remote.log) omits the temporary path. The [timing](timing.json) reports 14.142 s wall, 14.125 CPU seconds, peak child RSS 275,860 KiB. All 43 artifacts and C checksums matched using the same pinned tool build on the same machine.

## Timing reversal

The [fresh checkout](bench.json) measured the compact circuit at 675.48 and 674.33 ns, slower than the previous circuit at 423.22 and 414.00 ns. This run is retained. It invalidates an unconditional speed claim. The dense table was faster in both streams at 1.50 and 1.49 ns versus 2.06 and 1.90 for direct addressing.

To test repeatability, [stability.py](../stability.py) compiled one executable, recorded its digest and ran it three times on each of CPUs 0 through 4, reversing order on the middle pass. All verification checks ran again before each measurement. [All 1,650 timed samples](../stability.json) are included. This adds 19.996 seconds including compilation.

| Method | Returns and pops, median [min, max] | Mixed, median [min, max] |
|---|---:|---:|
| Previous split | 428.98 [410.32, 454.54] | 433.54 [411.01, 468.18] |
| Slice rank | 126.10 [121.69, 142.22] | 126.25 [123.10, 136.42] |
| Wide | 1642.80 [1555.43, 1734.35] | 1616.35 [1548.38, 1772.83] |
| Raw lookup | 2.04 [1.97, 2.19] | 1.92 [1.84, 2.09] |
| Dense lookup | 1.52 [1.45, 1.60] | 1.53 [1.46, 1.59] |

These are summaries of 15 per-process medians, in ns per request. All 15 favoured slice rank over the prior split. The earlier slow run remains unexplained. These are repeated processes on one host and are not independent hardware replications. From new/discovery-marker run

```bash
python3 -B stability.py "$(mktemp)"
```

This verification checkpoint adds the extra measurements to the plot and updates the manifest. The original figures and manifest remain at the linked commit. The source for all functional experiments is unchanged.
