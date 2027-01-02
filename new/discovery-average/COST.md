# Resource bill

## Per-object operation accounting

For a uniform fresh stream, the [old compact policy](../discovery-internal/COST.md) averages 11.5 reads and 4.799682130438 turns. The new one reaches 11.5 reads and 3.033081288300 turns under the same simultaneous path guarantees. This saves 1.766600842138 mean turns per object, or 36.8066% of movement and 10.8383% of total operations at equal prices. One-time cold effects disappear in these limiting averages. This does not beat the [398/135 fresh-frame optimum](../discovery-expend/README.md) when resets are supplied without charge.

## Deployed image and CPU

The [new binary](evidence/packed.bin) includes 144 entry bytes, 139,036 node bytes, 427,680 terminal bytes, 414,720 decoder bytes, the group composition and actor tables, and header. Total 984,280 bytes, up 301,992 bytes from 682,288. The [controller](../discovery-internal/dispatch.h) keeps the same 12-byte persistent state on this ABI. The uncompressed table is 25,717,172 bytes. The finite-horizon reference additionally loads the suffix programs, transition indices, geometry and historical bank.

[Paired test](compare.cpp) on an AMD EPYC 9V45, GCC 14, Linux x86-64, two warmup pairs, then 20 pairs in alternating order. Each policy receives exactly the same 500,000 uniformly sampled IDs with a single cold initialization. Both reconstruct every ID. The [sample](evidence/sample.log) contains 2,400,164 versus 1,516,038 turns and 5,748,499 versus 5,750,375 readings. Read totals need not match on a finite sample. [CPU timings](compare.log) exclude the instrument and tape production. The checksum covers all returned IDs.

| Nanoseconds per object | Minimum | Median | Maximum |
|---|---:|---:|---:|
| Previous stream | 41.49 | 47.86 | 58.30 |
| Optimal stream | 37.03 | 48.33 | 57.25 |
| New minus previous, paired | −8.51 | −3.79 | 4.76 |

The new dispatcher wins 17 of 20 pairs. The two separate medians give a small difference in the opposite direction. Host variation, concurrent jobs and the absence of physical device timings preclude a general speed claim. Run [compare_stats.py](compare_stats.py) for the arithmetic. [timing.log](timing.log) separately compares the new program against its own cold reset.

## Up-front and amortized cost

[21 recorded jobs before replay](bill.json) used 288.710 summed elapsed seconds, 288.219 CPU seconds, maximum child RSS 484,820 KiB. The primary chain of reconstruction, exact pricing, paid search, full expansion and deployment took 85.491 job seconds. The independent straightforward 55-layer run took 124.088 seconds. The shared graph including cold starts and suffix generation took 17.011 seconds. Both include compilation and run under differing host load. The graph shares equivalent expressions across horizons and histories. It still requires the discrete geometry. No asymptotic improvement follows from these timings.

The [ledger](ledger) includes an incorrect first argument count in the suffix replay and a failed Lean attempt with an unavailable cast lemma. Both were fixed. Totals sum overlapping jobs and use maximum individual child RSS. They exclude model inference, prior work, the [historical engine build](../discovery-cost/cold.json), code authoring, unmetered diagnostics and exploratory commands, Git access, network and publication. No electrical consumption was measured.

With physical turn time t and added per-object overhead h in seconds, the long-run saving per object is S = 1.766600842138t − h. At positive S a planning estimate for recovering setup C is C/S, up to transient costs. With t = 1 µs and zero added overhead, charging all 288.710 pre-replay seconds would require about 163.4 million objects. This is a hypothetical time conversion. Per-object physical savings and CPU seconds have distinct units until a conversion is specified.

A [separate remote checkout replay](ledger/remote.json) at [b9a9c740](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b9a9c74095b1ec494d38676d5c5995dd7396e110/new/discovery-average) regenerated the optimal and myopic systems, native and Lean checks, physical controller and all horizon certificates. Its 169.825 elapsed seconds include concurrent checks using 264.086 CPU seconds. The final package adds the paired old/new benchmark, countdown interface, figure, documentation and receipts. Total for the 22 recorded jobs including this replay is 458.535 summed seconds.
