# Reducibility · the cost of keeping silent inputs

[Routing item 6, reducibility](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/new/joint-acquisition-frontier/FULL-RESEARCH-ROUTING-20270102-0204.md) · [Starting point](https://github.com/WILLxORxBILLY/obelisk-everything/tree/91ec46e864a437b9aa4f0e34488dee221bdc8b91/new/discovery-nonlinear) · research/force-discovery-d92abba · [Handoffs](HANDOFF.md) · [Deployment](deploy/README.md) · [Detached replay](repeat/README.md)

**One binary product suffices to send all 231 live keys in eight bits. At least six products are necessary to send enough information for all future residual answers in those same eight bits when inactive inputs must also be handled.** The full-domain lower bound even permits arbitrary decoding, arbitrary wire reuse and multiple labels for inactivity. The only state information reaching the residual decoder is the message. The ten-bit state itself stays available for the final identity XOR. This distinction explains why a fast live code still needs an explicit admission test.

The [proof](PACKING.md) extracts a common partition into eight-point blocks from a hypothetical five-product program. It would require at least 21 dense blocks under the necessary bounds on full blocks. Two independent counts give at most 19. The C++ count checks all 6,347,715 directions. The [Python count](flats.py) starts with the admitted keys. Six-product sufficiency is open. At six, only two affine prefix bits are guaranteed and the argument forcing a common three-dimensional direction breaks down.

![Packing obstruction](packing.png)

## Results by contract

| Resource | Result | Evidence |
|---|---|---|
| F08 width versus depth | Common encoder equality degree D satisfies D−m ≤ 2k−ceil(k/2^(d−1)). At depth two, saving s=3q+r costs exactly ceil(2s/3) products when the extra width c ≥ 2q + [r>0]. | [Proof and 112 cases](DEPTH.md) |
| Live record | Eight bits at one product, eleven with request included. Zero products impossible. Blueprint 33 independently classifies senders and the best inverse degree. | [Construction](ONE.md) · [Peer](HANDOFF.md) |
| All 512 residuals | 159 products live and 165 with inactive extension, previously 220 and 291. Lower bounds 50 and 57. | [Shared construction](BANK.md) |
| Complete reply plus reverse edge | Product optimum exactly equal to the original 64-bit optimum. 216 from the shared bank, 179 by lifting an older optimized net, versus 381 in the peer implementation. | [Proof and checks](BANK.md) |
| Acquiring one live key | Worst-case 10 raw pins, 9 fixed parities or 8 adaptive parities. Least peak component prime 7753 with three rounds, 7793 with two, 8513 with the specified affine selector. | [Native turn and conditional arithmetic model](ACCESS.md) |

[Methods, original foundations, resource models and prior art](METHODS.md) · [Source pins](sources/README.md) · [Admission argument before the geometric refinement](PROJECTION.md)

![Address occupancy and acquisition](acquisition.png)

## What to run

The [matched trial](RESULTS.md) checks every one of the 8192 requests, including silence and denial, against both words of the 77-bit answer. For independent throughput on this host the 5572-byte dictionary wins all 80 cells across [both runs](repeat/README.md) against the 65536-byte raw reply table. It loses every chained comparison. For fixed data addresses the one-product implementation with separate guard takes 14.107/14.138 ns on the two dependent streams and 14.330/14.321 on repeat. It wins 134/160 matched cells against the prefix tree. It uses 3968 bytes of vector constants, including 325 bytes of column padding. An indexed table is much faster for serial queries here.

![First trial, all 40 cells per comparison](latency.png)

## Cost of finding and deploying the method

[25 subprocess receipts](ledger/) · [Bill calculator](bill.py) · [All paired deltas and thresholds](bill.json) · [Build trials](preparation.json)

Logged jobs total **478.487 wall seconds, 478.807 CPU seconds**, largest recorded child peak 1542492 KiB. This sums distinct runs including the 118.358 s rejected search, wrong input order, log comparison failure, original build trials, native and Lean checks, exploratory alternatives, independent census, local and detached replays. The first log check included an extra timing line. The regenerated wire file was identical. The failed-search template is archived, excluded from routine replay and proves no bound. Lean checks stated identities and arithmetic. The global structural proofs are written arguments and the finite counts are executable certificates.

Charge the candidate alone with the comparator already installed. For the independent dictionary the paired savings are 0.896 and 0.277 ns. Using the same original median preparation cost for both projections gives the following first profitable call counts, rounded here. The formula is floor(seconds × 10⁹ / paired saving in ns) + 1. No chained time payoff exists versus raw64 on either trial.

| Starting point | Wall charge | Original | Detached rate |
|---|---:|---:|---:|
| Relation ready, search, emit, compile and verify dictionary | 0.228 s | 255 M | 824 M |
| Also reconstruct the grammar demand | 3.239 s | 3.61 B | 11.69 B |
| Charge every logged job to the dictionary | 478.487 s | 534 B | 1.727 trillion |

The logged subtotal leaves out unmetered design and exploratory probes, model inference, hydration, networking, publication, graphics outside replay and old research. The [cold engine build](../discovery-cost/cold.json) separately cost 250.509 s. The [earlier scalar net](../discovery-free/REBUILD.md) separately costs 188.917 s to resynthesize on the selected path, with 882.369 CPU seconds of overlapping historical search. The dictionary does not require that net. No all-time total, physical actuation cost or cross-platform speedup is inferred.

## Reproduce

Use the [pinned toolchain](../discovery-speed/README.md#replay) with Git history, Cargo, Swift, Lean 4.15, CPython 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, GCC and g++ 14.2, GNU binutils and taskset on Linux x86-64 with BMI2, AVX-512 BW/DQ/VBMI and GFNI. Leave assertions enabled. From repository root run

```bash
cd new/discovery-uniform
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
bash verify.sh "$build"
```

[Replay](verify.sh) prints its scratch path, compares deterministic outputs and leaves fresh timing measurements there. Rendering hashes assume the pinned plotting environment and fonts. To check just the packing count, run `bash flats.sh | diff -u flats.txt -`. For a standalone build with no earlier research checkout follow [the two-file recipe](deploy/README.md).
