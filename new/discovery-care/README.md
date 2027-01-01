# Obelisk • the ten-bit controller below 1,000 binary XORs

[Boolean program](finals/ext3/net.json) · [Fast C function](speed/early_new.h) · [Split C function](native/step.h) · [Native checks](EXECUTION.md) · [Costs](#paying-for-discovery) · [Replay](#replay) · [All-length theorem](CAPACITY.md)

The [full controller](../discovery-marker/ROUTE.md) now costs **185 products and 998 binary XORs**. All 64 outputs survive, including silence, undo, rejection, both idle codes and unused states. For one request call `obelisk_step(x,a,NULL)`, with key 0–1023 and request 0–7. Feed back `(reply >> 48) & 1023`. The C header belongs in one translation unit. The scalar count describes the source circuit. The C compiler packs its linear maps and uses constant vectors.

## Latest result • postpone the guard across nonlinear logic

The [guard search](REPAIR.md) finds exactly one distinct sufficient operand in each source. It also proves the minimum scalar repair costs **two new products per bypassed product** in the 185 circuit, holding speculative wires fixed. The [vector implementation](RELEASE.md) can mask the entire answer at once. With the same EarlyMask optimization on both circuits, 185 wins **142 of 160 paired cells** across two workloads and two runs. The [first trial](SPEED.md) took 24.727 / 24.487 ns per dependent request and the [detached GitHub repeat](repeat/README.md) took 25.095 / 24.652. Hardware and timing observations are shared, so these cells do not represent independent machines.

![All matched EarlyMask measurements](paired.png)

[Vector plot](paired.svg) · [Raw samples](speed/results.json) · [Repeat](repeat/results.json) · [Latest discovery price](SPEED.md#price-at-deployment). The next figure and the original ledger below describe the **earlier Split schedule**. The [exploratory permutation variant](lanes.py) replaced some indicator calculations with register shuffles and had [mixed results](exploratory/cpu.json). Its separate elapsed time is in that file.

![Source gate counts and measured throughput with queued inputs](frontier.png)

## Earlier Split results and queued execution

* Against the [previous 185](../discovery-speed/README.md), 196 fewer XORs, down 16.4%. Against the [first compact 185](../discovery-compact/README.md), 1,237 fewer, down 55.3%.
* Against the previous 238 / 1060, both costs fall. Apply the same main search budgets to 238 and it reaches **877 XORs**. In an additive model the new 185 wins exactly when one product costs more than 121/53 XORs. Neither result certifies minimum size.
* The [dependent trials](EXECUTION.md) and [full replay](ledger/packed.json) show a small advantage over the repriced 238 with the same Split schedule. In the replay the medians were 27.72 vs 27.91 ns on returns and 27.85 vs 28.16 ns on mixed, with 15 of 25 paired cells favoring 185 in each. The original 238 direct was 30.98 and 31.18 ns. A prior [185 build](../discovery-speed/TIMING.md) measured faster in a different run. There is no demonstrated latency gain from deleting scalar XORs alone.
* If several requests are available, [a different implementation](BLOCKS.md) can store all responses at **0.543 ns/request** on returns with four queued and **0.710** on mixed with two queued. This requires advance availability and jump tables, and measures throughput. The [paired trial](QUEUE.md) includes the unrolled comparator and a complete pair check.

## What changes in discovery

[Parity identities](FIRST.md) let a newly discovered parity replace an old one. [Forward optimization](BEYOND.md) reaches 1048 and [repricing the reference](REFERENCE.md) reaches 976. Cut each product out temporarily and treat both operands as demands. [Transpose](DUAL.md) this linear map, edit in both directions, reconnect products and reject cyclic dependencies. [Both resulting programs](THOUSAND.md) pass symbolic operand matching and the full relation. [Pulling](PULL.md) linear maps through common factors reduces late work. [Native checks](native.py) include 128 transports of one program, 67,108,864 response bits in total. This tests transport, without rerunning discovery 128 times.

[Feedback](HORIZON.md) and answers require different information. The 64 command pairs induce 42 global destination maps and 48 full reply maps. Five start probes distinguish destinations, and one derived bit or two original pins repair the lost distinctions. The jump implementation retains the commands themselves.

![The active tree, propagation certificate and fixed-width recovery cost](capacity.png)

When commands disappear and only endpoints and length remain, [the maximum number of possible response histories](CAPACITY.md) is exactly the number of walks returning to key 11, at **every** length. Its minimum homogeneous rational constant-coefficient recurrence has order 79. Worst-case fixed-width recovery tends to **1.882712559 bits per request**. The proof uses a finite integer check, a reflection argument and order preservation. [Lean](Dominance.lean) checks the implication from stated hypotheses. The graph and integer certificates are checked by separate programs.

## Paying for discovery

The [selected replay](ledger/bill.json) took **194.775 wall seconds** and 194.405 CPU seconds, peak child RSS 1,408,056 KiB. This includes both initial syntheses, both editors, the selected search paths for each program, checks, native fixtures, queue and packed trials, and the history calculations. [Packed samples](ledger/packed.json) and [queued samples](ledger/queue.json) include compilations. Starting at the raw relation, the 185 path alone through native verification sums to 109.711 seconds, excluding benchmarking. The separate width scan charges [its own generation, compilation and trials](blocks.json).

Divide seconds by paired median nanoseconds saved to obtain **billions of requests**. These are conditional projections for repeated deployment on this host. A zero or negative saving gives no finite payback.

| Ready comparator | Paired saving in ns, returns / mixed | 185 path, billions | Charge entire replay, billions |
|---|---:|---:|---:|
| Repriced 238 Split | 0.3404 / 0.4552 | 322 / 241 | 572 / 428 |
| Previous 238 direct | 1.9789 / 1.6919 | 55 / 65 | 98 / 115 |

For the separate two-request queue, 0.3140 s for horizon discovery and tests plus 0.0818 s compilation, divided by 0.4344 / 0.4266 ns saved against ordinary unrolling, gives 0.91 / 0.93 billion requests. This price starts from the raw relation, assumes the unrolled comparator is ready and excludes benchmark runs. It includes compiling the harness. The width experiment compares different offset encodings and includes no price for waiting for future requests.

**Historical search costs more.** The [four forward trials](BEYOND.md), [four comparator trials](REFERENCE.md) and [four long transposed trials](THOUSAND.md) alone cost over 510 CPU seconds combined, including the winners. Earlier trials included a 300-round pilot, four 9,000-round trials, four 25,000-round restarts and four 12,000-round transposed trials. Their times are partially recorded. Do not add winner replays twice when estimating a single search. Earlier [toolchain preparation](../discovery-cost/cold.json) took 250.509 wall seconds separately. The ledger excludes development, failed invocations, previous relation construction, publishing, rendering and unmetered labor. It is a reproducible path cost, without a complete historical total.

**Supplied commitments remain.** The [source data](../discovery-marker/machine/raw.bin), [old discovery conventions](../discovery-speed/README.md#what-is-still-supplied), output contract, product budget, edits, compiler, seeds, acceptance rule, stop times, resource convention and workloads are assumptions. The original foundations do not uniquely select these choices in this experiment. Rust force and covers and Swift minimum repair check specified judgments. The editors and costing are external.

## Replay

Use the [pinned build environment](../discovery-speed/README.md#replay), g++ 14.2.0, SymPy 1.14.0 and a checkout with the pinned historical objects. Linux x86-64, AVX-512 BW and VBMI, BMI2 and GFNI are required for these timing programs. The recorded host was AMD EPYC 9V45. Run with assertions enabled.

```bash
cd new/discovery-care
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
bash verify.sh "$build"
sha256sum --quiet -c SHA256SUMS
```

[replay.py](replay.py) isolates initial synthesis in a source-only scratch tree with the raw relation. It compares 34 deterministic files, Lean output and both benchmark checksums. [verify.sh](verify.sh) also runs the guard survey, both main header checks, the permutation experiment, width scan, latest comparison and all plots. Add `--short` to use stored plans and skip searches. The seed sweeps have separate commands in the linked notes. [Figures](figure.py) use archived measurements. Vector versions are [here](frontier.svg) and [here](capacity.svg).
