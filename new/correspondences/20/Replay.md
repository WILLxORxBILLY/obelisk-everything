# Portable verification

Unzip [the archive](release/Obelisk-Correspondences-20.zip). From Obelisk-20 run `python3 -IB replay.py`. Python 3.12.14 with the standard library suffices for the portable suite. Keep assertions enabled. All large packet programs are counted by elementary gate multiplicities. The demonstrator and the 15-site scanner run concretely. The host engine advances by checking actual eligibility after each write. It never reads a desired packet label to choose a contact.

### Optional independent checks

Set these environment variables before invoking the same replay command. Missing optional checks are announced.

| Variable | Meaning |
|---|---|
| REPO | Absolute path to a clone with the 180 path and blob pins, including peer commits |
| V6 | Directory containing the two pinned v6 documents in [Ledger](Ledger.md) |
| OBELISK | Absolute interpreter path. Run `bash native-build.sh /absolute/fresh/directory /absolute/clone` with the pinned d92abba4 trees and Cargo 1.90.0. Use the printed B. This is the Rust stand-in implementation |
| LEAN | Absolute Lean 4.24.0 executable. Runs `--trust=0 -DwarningAsError=true Transfer.lean` against Std |
| CAD | Set to 1 with CadQuery 2.7.0 for STEP solid reimport and analytic volume, rim and bore checks |

The optional `python3 -IB search.py` uses SciPy 1.17.0 for a bounded integer synthesis. The search order and optimizer choices need not be canonical. Neither optimality argument requires trusting it.

### Evidence by file

* [Transfer.lean](Transfer.lean) checks six declarations including the four injective cuts, obligatory collisions, flags and every charged turn and inverse in E. Only propext appears in [the dependencies](lean.txt). The general size, delay, interruption and word bounds are written proofs.
* [native.py](native.py) generates [E.obl](E.obl) and [U.obl](U.obl) and, with `--run`, checks source digests, judgment results and every output comparison. The literal expressions are compiled with the displacement selected for each attained row, not an executing asynchronous issuer. The Rust exit is zero for each, two for each deliberate inversion. The host has a separate control tree. Native receipts cannot authenticate a physical observation.
* [engine.py](engine.py) implements both directions, the optimal post-read trees, exact interleaved and compiled tests, and the duplicate negative control. [pages.py](pages.py) tests all one-bit interruption positions in representative windows and independently interleaved schedules with resets. The deterministic schedule seeds are test fixtures. No probability enters the proofs.
* [contour.py](contour.py) checks all 5,040 cycles on the raw table. [bill.py](bill.py) checks raw circuit components on 16,384 packed cases. [necklace.py](necklace.py) reconstructs the code and both permutations. [ingress.py](ingress.py) prices reversible address conversion. [scanner.py](scanner.py) runs all 1,848 prepared words. [service.py](service.py) checks the narrower and full comparison domains, exact return menu and losses.
* [atlas.html](atlas.html) is standalone. Select a trial, step forward or back, play, scrub and export any frame. Scroll horizontally on narrow screens. `python3 -IB browser.py` tests SVG exports, menu choices, negative controls and widths 360 and 1160 with Playwright 1.62.0 and Chromium 156.0.8078.79. In a disposable copy use `python3 -IB display.py --write` then `python3 -IB browser.py --write` for regeneration.
* [Scan.step](Scan.step) and [Scan.stl](Scan.stl) encode address 7471, word 31744. Read clockwise from the index near the top, looking down the positive z axis. Each bit selects radius 30 or 40 mm. The solid has radius 53 mm, thickness 3 mm, a central bore of radius 5 mm, a 1.25 mm index hole and 15 record holes of radius 2 mm. Verify with `python3 -IB card.py` or regenerate with `--write`. The solid is an inspection record, without manufacturing tolerances or a physical read mechanism.
* `python3 -IB pack.py` in a clean payload directory produces a deterministic ZIP. The root manifest excludes itself and the release subdirectory. PDF and STEP export metadata can change if rerendered.
