# Does a return carry evidence of an act?
**Two visits can identify both a pulse and how many laps it has made.** For a specified 16-channel linear circuit and a discrete family of 4,320 signed launches, five local energy ratios on two successive visits suffice for every positive lap given exact readings. For the first 32 laps a 41-bit record separates all 138,240 possibilities. Allow arbitrary initial directions and the lap becomes ambiguous even with perfect normalized readings.

[Physical realization and obstruction](PHYSICS.md) · [Clock proof](CLOCK.md) · [Offline lab](Lab.html) · [Sources](SOURCES.md) · [Cross-session handoff](HANDOFF.md)

![Interactive return decoder and circuit experiment](Preview.png)


Use the fixed ten-case witness from [Core concordance](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md). Interpret its signed grades as operations on sixteen real wave amplitudes. There is a sharp change from two equal-strength banks to three. The same eight actors can be completely silent on an input in one device and leave an unambiguous trace in another.

## Exact result

In the real basis constructed by [bridge.py](bridge.py), write C(K) = (2I − K)⁻¹(2I + K) for a skew sum of the eight charged matrices. Split the eight positive unit contributions among banks, each used once per circuit. Observe ten local normalized energies at one cross-section each lap. A frame has ten real values. No within-bank or intermediate measurements.

* For two banks A,B, (2I−B)(C(B)C(A)−I)(2I−A) = 4(A+B). The equal sum has rank ten, so every split fixes a six-plane. On symmetric matrices this gives 21 fixed directions plus at least five more from orthogonal planes on the complement. Removing trace gives at least 25. Ten readings leave at least 15 stationary directions hidden forever. The split (1,8) then the rest attains rank 120 of 135 after twelve frames. Its eleven successive differences have rank 110, hence capture all change.
* Partition into sizes 2,3,3 with exactly one interacting pair per bank. The first route is (1,2) → (4,32,64) → (8,16,128). Every one of 48 ordered routes reaches 135 in fourteen frames including launch. The first thirteen have rank 130. Differences reach 128, the maximum since an orthogonal map in SO(16) preserves at least eight plane weights including total trace. Thus a flat fourteen-frame record certifies stationary covariance. Thirteen cannot in general, since twelve differences carry at most 120 numbers. The trace-one positive cone has interior, so the linear ambiguities occur in physical covariances by small perturbations of I/16.
* These are conditional statements about a specified passive linear device. They supply neither the hardware nor the initial pulse, and a static covariance can conceal moving amplitudes.

Run source.py with OBL set to the historical Rust obelisk-lang executable, then run exact.py. The native force outcomes and evaluated native charge formula feed the construction. [Certificate](data/certificate.json) gives exact modular lower bounds, rational controls and finite-state separations. Native Ask intentionally contains failed judgments for zero contacts.

## Reproduce

[Distribution with engine sources](Obelisk-Echo.zip) · [Clean rebuild log](Replay.txt) · [Checksums](SHA256SUMS)

Open Lab.html locally from the extracted archive. The decoder runs entirely in the browser. For a complete clean rebuild run the following from physical-bridge within the checkout or distribution.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 ui_test.py
```

The build uses the sibling observable-act/Atlas/src/{engine,core} sources. Use Python 3.12, NumPy 2.3.5, SymPy 1.14, SciPy 1.17, Swift 6.0.3, Cargo/Rust 1.90 with locked dependencies available, Lean 4.15 and ngspice 44.2. SWIFTC and NGSPICE may specify executable paths. Keep assertions enabled. The optional layout test uses Playwright with Chromium. The large peer block can take several minutes on the debug engine. The replay writes to a temporary build directory, prints its location and compares all generated evidence with the distribution. [Proof scope](HANDOFF.md) explains the Rust compatibility changes.
