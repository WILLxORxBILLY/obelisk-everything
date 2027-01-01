# Report 23 · Verification ledger

[Proof report](REPORT.md) · [Offline explorer](explorer.html) · [Release checksums](SHA256SUMS) · [Study](../../INDEX.md)

Open `explorer.html` directly. **One controller** begins at the original collision. Change the horizon to see the successive splits. **Shared columns** lets you change complete words and commit them, with both gain lists and the binary register update. **Pairs only** replays two pasts using the same separating continuation. **Moving actor** compares the 125-state quotient with the intersection test. The lower-left panel stays at installed root 128. In the chain experiment choose up to six lanes to inspect every class. The four static plates are [controller](atlas/plate.png), [columns](growth.png), [pairs](pairs.png) and [actor](moving.png). These are exact discrete computations. Bar length measures counts on a zero-based linear scale. Identifiers and masks have no distance scale. There are no measured frequencies, uncertainty estimates, physical samples or elapsed-time predictions.

| Evidence | Scope |
|---|---|
| [Pinned inputs](pins.json), [audit](audit.py), [receipt](audit.log) | 26 pinned paths, comparison of both board replay outputs, original edge data and peer sign taps. |
| [Source derivation](SOURCES.md), [native terms](Contacts.obl), [controls](history.log) | All 44 words, 396 controller steps, 3,168 contact bits, seven native judgments. |
| [Finite service](finite/README.md), [first solver](finite/original.log), [root solver](finite/root.log) | Original Swift finite calls, decoding and update programs applied twice. The second run repeats the first as a dependency. 42 native judgments for the first refinement. |
| [Lean](formal/README.md), [build receipt](formal/source.log) | 20 archived modules rebuilt, three new proofs imported together. 19 dependency checks. The scope is the event profiles, one-reading boundary, Force and all-size width lower bound. |
| [Uniform machine](STREAM.md), [checks](check.log), [data](stream.json), [two](Rank2.obl), [three](Rank3.obl) | 13,192 transitions through five variable lanes, packing and recurrence, 28 native judgments and exact reference traces for the two small sizes. |
| [Pair proof](PAIRS.md), [instance](graph.json), [checks](graph.log) | 727 orders through four vertices. Interpolation and exact evaluation on 78 graph instances. The cited hardness theorem is an external mathematical input. |
| [Panel costs](PANEL.md), [native](Joint.obl), [receipt](panel.log) | 14 judgments. The full-width endpoint copies all six bits, with zero encoder products. The runtime decoder still pays three. |
| [Moving and chain proofs](MOVING.md), [contacts](moving.log), [controller](moving_net.log), [chain](flagcheck.log) | 36 native judgments, 256 turning profiles, 625 class transitions, 1,155 prefix offers. Every subspace and ordered-coordinate suffix through six variable lanes. |
| [Individual view](atlas/README.md), [trace checks](atlas/render.log), [combined view](render.py), [checks](render.log) | 440 completions, 1,980 steps, all 2,704 pairs of 52 partitions, 60 gain rows, 256 profiles and 126 chain patterns. Browser rendering and mobile widths checked. |

**127 original native judgments and 127 opposite controls.** Opposites must fail with the same evidence. Machine outputs are checked separately from reference columns. The 99 and 105 product counts include the new gain signal in each whole-service controller. The all-eight extension, structural lower bounds, sharp chain loss, counting and panel cost arguments are written proofs with computational checks. The package does not claim a verified general compiler, physical acquisition or an unrestricted complexity separation.

## Replay

Run here from a checkout or unpack the full study and enter `study/after/dynamic23`. As in [Report 22](../controller22/README.md), supply absolute paths in the environment. `REPO` must contain the pinned Git objects in [pins](pins.json), the original Swift archive at `b2f02922558bfaf4bf1c8ac11f0aa12c6337d578` and the [Lean archive](formal/archive.json) at `f7c6fc1923667eb9f6220ed490b0656221150e32`. `BIN` is the [native CLI](../../native/README.md) used in [22](../controller22/core/core.log), `SWIFTC` is Swift 6.0.3 on Linux, and `M` is built mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Git history and toolchains are external. Use Lean 4.36.0, Python 3.12, Node 24.22.3, g++ C++17, GNU ld.bfd, Playwright and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Pixel hashes depend on renderer and fonts. No network is needed when the inputs are locally available.

```bash
bash replay.sh
python3 -IB stream.py encode 3 3 5 6 | python3 -IB stream.py run
python3 -IB graph.py generate 4 63 2 0 | python3 -IB graph.py C
```

[Replay](replay.sh) checks stored bytes before and after, regenerates outputs in memory and compares logs. The explicit transducers write answers. The old predicate pullback property is never used as evidence of output computability. Earlier study reports and proofs remain in place.
