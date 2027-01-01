# Equivariant discovery under a change of presentation

[Frontier at 9dff1df1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dff1df1ab758f7c2b6c8bfb2c9f16c28e07a55c/new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md) · [Proof](THEOREM.md) · [Lean](Restriction.lean) · [Quadratic experiment](QUADRATIC.md) · [Controller code](controller.py) · [Earlier experiments and CAD](../discovery-archive/README.md)

**The demand can determine an optimal orbit while leaving its representative undetermined.** In the quadratic family the orbit is exactly the set of planes whose dual pairing is one. In the measured controller bank the apparent ties disappear when we use information already present in the answer columns.

## Policy

For a finite state I, include the allowed transformations, current readings, answer contract, paid operations and history. Require transport to preserve price and admissibility. Fix one representative J per isomorphism class and solve once there for an optimal next expenditure c. Return

    D(I) = { f⁻¹(c) | f is an allowed isomorphism I → J }.

Given one such f, the others are f composed with automorphisms of I. Hence D(I) is one stabilizer orbit. For any h from I to I′, precomposition by h bijects the two sets of isomorphisms and D(I′) = h D(I). Repeat at the new state if acting sequentially. Several inequivalent optimal orbits can require a convention to choose between them. This construction does not supply an optimizer or an efficient general isomorphism test.

For q on 2m raw bits modulo free affine corrections, [the exact first-grant formula](THEOREM.md) removes the optimizer from this step. A nondegenerate plane costs m products including the first. An isotropic one costs m+1 even with cascades. For M=2^(2m) the single optimal orbit has M(M−1)/12 elements. The sharp anchor size is this many **transported** symbols. Invariant labels cannot distinguish them. [The audit](QUADRATIC.md) tests all 11,481 planes at m=2,3,4, with 2,794,263 plane transports.

![Two orbits of first purchases](quadratic/planes.png)

## Why the controller has a singleton orbit

The measured task exposes all 47 answer columns and ten binary inputs plus one on 231 live rows. The output contract for the emitted circuit is the recovered pair. Allowed changes permute rows, permute and independently complement inputs, and permute outputs. This is a smaller transformation class than arbitrary invertible linear mixing. The following proof applies to the whole declared class. The 128 archived seeds are regression tests.

1. Orient each input to its minority side. The odd row count makes this unique. Its weight leaves three tied pairs. For each answer weight s define F_s(x) as the sum of the intersection sizes of x with all outputs of weight s. These numbers survive every declared change.
2. Feed the ten weights as records to Swift minimum repair. Targets express only that ten identities must be distinguished. Offer aggregate probes by increasing s. Weight 16 fails. The single probe at 23 succeeds. The sorted (weight, F₂₃) fingerprints are (35,9), (71,13), (82,7), (82,8), (91,9), (104,7), (105,11), (105,12), (113,12), (113,16).
3. Treat the eight residual orderings as **discovery cases**. For the supplied convention of increasing fingerprint, [native change](controller/FrameChoice.obl) computes admissibility from the three within-pair comparisons. Force reports freedom on the constant record. Covers refutes each two-reading projection. Derive produces a law, evaluated on every frame, with a single true row. [Native repair](controller/core.json) needs all three comparison bits in this probe language. One multivalued feature for axis separation and three binary comparisons for frame acceptance measure different tasks.
4. Order rows by packed oriented keys and answers by packed truth columns. Both have distinct values. Every automorphism must therefore fix all oriented axes, then all rows and all answer columns. The stabilizer is trivial. The same deterministic solver sees identical data. Inverting the map, including affine corrections, gives a singleton orbit requiring **zero external bits** for this bank.

The feature family, increasing convention, native search kernel and cost model are supplied. Force alone does not invent the convention. Rigidity of the full bank does not establish rigidity with only two answers exposed. The test harness keeps the generating permutation outside discovery and uses it to check the pullback.

![Paired seed outcomes, fingerprints and measured costs](controller/trials.png)

## Controller evidence

[Seed records](controller/trials.json) · [Canonical witness](controller/canonical.json) · [Frame receipt](controller/FrameChoice.receipt.json) · [Unpermuted trace](program/trace.json) · [Program](program/Recovered.obl) · [Certificate](program/certificate.json) · [Earlier lower bound](../discovery-cost/README.md)

Given order recovered the pair 94 times, one flag 28 times and neither six times. Canonical order recovered both 128 times with four products each. All 128 presented banks have distinct hashes. The canonical data, synthesis trace and transported moves have one joint digest. Seed zero has full native receipts, the others have receipt hashes and Swift records. The transported result file has no search events. Its search history lives in trace.json.

With + denoting XOR and juxtaposition denoting product, the emitted gates in original coordinates are

    g1 = r9 (1 + r0 + r2 + r8)
    g2 = (1 + r6 + r8 + r9) (r5 + r8)
    g3 = (r1 + r2 + r3 + r7 + r8) (g2 + r6 + r8)
    g4 = (1 + r0 + r2 + r9) (g3 + r7 + r8)
    negative = g1      terminal = g4 + g1

The independent checker compares all 231 keys. There are 404 off-bank disagreements with the zero extension. The exchange argument and cubic obstruction certify the four-product price for the live pair only.

## What the improvement costs

[Paired samples](controller/timing.json) · [Process, compiler and CPU samples](bill.json) · [Replay](replay.py)

| Measurement | Given order | Canonical order |
|---|---:|---:|
| Mean discovery per attempt, ms | 30.096 | 3.966 normalization + 24.009 synthesis |
| Total discovery divided by pairs recovered, ms | 40.981 | 27.975 |
| Complete discovery process on the original bank, median ms | 86.913 | 98.449 |

Alternating the paired legs gives a median difference of −3.005 ms including normalization. The first two rows include failed attempts and exclude independent validation, launch and compilation. The second is an aggregate across the seed set. It cannot guarantee success by retrying a fixed failing presentation. The last row includes reading, transport where needed and certification. The already successful original presentation pays extra for canonicalization.

For deployment against a ready 16-product pair slice, charge 98.449 ms + 42.283 ms independent checking + 49.586 ms compilation = **190.318 ms**. Median times were 2.79821 and 2.08547 ns/key, a 25.47% reduction on this CPU. Dividing setup by the unrounded saving and rounding up yields **267,022,903 calls**. This compares against the original slice. It establishes no speed advantage over an existing four-product solution. Five builds each used 31 alternating batches of 65,536 pseudorandom live keys repeated 64 times. Timings depend on the compiler, processor and workload.

The entire recorded replication took 17.160 s with dependencies prepared, including four Lean checks, quadratic audits, all paired trials and benchmark repetitions. Charging that whole replication instead gives about 24.1 billion calls. The earlier dependency build, toolchain provisioning, human research, figure production and publication are outside both totals. A cold build adds its measured duration to the numerator. No amortization estimate prices the invention of the search language.

## Replay from a Git checkout

Use the [archive prerequisites](../force-discovery/README.md) including the three historical Git objects named in build.sh. From this directory run

```bash
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
```

The replay prints a fresh scratch directory and compares deterministic files byte for byte. Timings are remeasured. To redraw both vector and raster figures from recorded data use Matplotlib 3.10.8 with `MPLBACKEND=Agg python3 -B polar_plot.py` and `MPLBACKEND=Agg python3 -B controller_plot.py`.
