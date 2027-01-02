# What was spent

[Measured jobs](ledger) · [Totals](bill.json) · [Calculator](bill.py) · [Physical samples](compare.log)

## Discovery and verification

The direct successful path for the seven-turn endpoint used **215.999642 CPU seconds** including compilation, checking and deployment.

| Job | CPU seconds | Peak child KiB |
|---|---:|---:|
| Historical model replay, frames and admissible starts | 48.617 | 484,660 |
| Two price improvement rounds | 38.024 | 426,456 |
| Native repair and GMP lower comparison | 67.124 | 4,869,808 |
| Signed replay and stationary law | 21.468 | 168,848 |
| Exact difference and handoff decomposition | 0.121 | 10,752 |
| Final Lean check | 9.225 | 342,120 |
| Pack, test and time | 31.422 | 247,284 |

The [certifier](evidence/proof.log) used 3,148 free tables, 54,402 paid states, 651,927 viability entries and 52,454,447 lower-price calls. These are finite-instance counts. The unresolved support subsets and spans can grow combinatorially. No polynomial complexity claim follows.

Adding both price solves, the selector, the signed middle controller and both unrestricted comparisons brings the primary path to **374.579 CPU seconds**. The price comparisons alone used 133.521 CPU seconds and ran concurrently for 70.501 seconds. The full pre-replay ledger is **407.470 CPU seconds**, including the provisional audit, the regulator, figure and two failed Lean attempts. Both corrected Lean runs are charged. See the recorded total for replay costs.

[The meter](../discovery-free/charge.py) uses child user plus system CPU, elapsed time and maximum child RSS. Peak is per child. Concurrent comparisons can use roughly twice the individual memory. Summed job seconds can overlap. The ledger covers the recorded research commands in this pass. It excludes historical research, reusable engine and toolchain builds, model inference, human time, inspection, editing and Git transport. These resources have no supplied conversion to instrument turns.

## Acquisition, memory and amortization

Compared with the prior movement-minimal controller, this witness spends 4.164221 extra turns and about 0.005578 extra readings per million warm trials. It eliminates 7.648065 trials reaching eight per million. Its measured mean reading count is 11.500031593786366, without an optimality claim for that secondary objective. The [image](evidence/pack.log) occupies 1,826,284 bytes including decoding, just 20 bytes more than A. Its expansion uses 64,259,724 bytes before packing. It carries 12 bytes between trials. The simulated device, bank and offline search memory are separate.

In 20 alternating-order rounds with 500,000 prerecorded trials per policy, the [dispatcher](../discovery-average/compare.cpp) took median 46.135 ns for A and 47.529 ns for B. Physical acquisition time is excluded. Timing variability exceeds this difference. There is no demonstrated CPU speedup. A 500,000-trial sample is too short to estimate such a small mean penalty reliably. The scientific comparison uses exact stationary balances.

If only the hard endpoint is required, discovery adds 215.999642/N CPU seconds per trial over N trials on the direct path, about 216 µs at one million and 216 ns at one billion. A hard safety requirement needs no exchange rate. For a soft penalty of q turn equivalents per event, choose A below the first threshold, M between thresholds and B above the second. At ties both adjacent policies work. With a preparation charge C already converted to turn equivalents, the limiting average saving of B against A is q times 7.6480651453 per million less 4.1642210770 per million. Divide C by the positive per-trial saving for the asymptotic break-even volume against A. M can dominate both at intermediate prices.
