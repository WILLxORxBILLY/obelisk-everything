# Who holds the record?

[Interactive laboratory](Lab.html) · [Download the replay archive](Obelisk-Custody.zip) · [Exact sources](SOURCES.md) · [Resource and verification audit](AUDIT.md) · [Handoffs](HANDOFF.md)

A resident initially holds any nonzero grade x. Another holds the prepared home grade 6. Transfer from (x,6) to (6,x) by changing **one resident per positive turn**. After an interruption, recover x and determine the next hit or release from the present grades alone. No separate stage counter or historical instruction list is read.

**On the original eight ports, 14 fixed bits using one charge correction suffice for every shortest transfer, and fewer cannot do so in this class.** The same record identifies which of 242 productive side/actor events occurred from the XOR of consecutive samples, provided at most one write occurred. A linear record with the combined guarantee needs 16 bits. Adaptive joint comparisons can instead extract the current cut answer in exactly 11 worst-case bits, without the fixed event signature.

| Result | Eight-port consequence |
|---|---|
| [Fixed-panel theorem](THEOREM.md) | Across the 255 inputs, a 15-bit linear record needs at least 1,001 writes to preserve the input, or 1,128 to resume without a counter. Both are sharp. |
| [Adaptive theorem](ADAPTIVE.md) | Eleven joint or fifteen local binary readings recover the shortest 1,000-write schedule. The fixed and adaptive theorems hold in every even dimension from eight. |
| [Charge and event theorem](RECORD.md) | Ten bits identify an isolated event. The primitive charge law supplies the nonlinear correction for the combined 14-bit recorder. |
| [Boundary](HANDOFF.md) | Two-charge optimum is 13 or 14. Stable samples, grants, actuator installation and a clean receiving slot remain assumptions. |

**Try grade 39.** The source-only 15-bit reader sees the same record at (39,6) and (33,39). Both come from grade 39. One needs a right write and the other a left write. This is exactly where remembering the answer fails to tell the machine how to continue. Switch to the charge-corrected trace to see both jobs performed together.

![Laboratory preview](Preview.png)

## Replay

Download and extract the ZIP, then open compact-return/Lab.html locally. The lab uses no network. From the extracted compact-return directory run

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
```

Python 3.12, Lean 4.15, Swift 6.0.3 and Rust 1.90 were used. Set SWIFTC if needed. The archive includes the pinned Swift Core and native engine sources. Cargo needs its locked dependencies cached or available. Keep Python assertions enabled. The temporary rebuild compares generated native files and receipts, Lean declarations and logs, Core witnesses, data and the laboratory. Reversed native runs intentionally emit judgment mismatch notices. [Clean engine and proof replay](Replay.txt). The browser test uses Python Playwright with Chromium and regenerates the screenshot via python3 ui_test.py. The optional python3 bundle.py recreates the distribution from the project checkout. SHA256SUMS additionally covers the ZIP itself.

[Routes.lean](Routes.lean) checks every route for the fast, source, resume and adaptive banks. [Record.lean](Record.lean) checks the charge encoder against all cut and event values. The all-size optimality arguments are written proofs. [Independent controls](independent.py) reconstruct the contact rule from the primitive form and run the interruption and lower-bound tests.

[First checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/commit/dfdd04d0132df132760dfd4181ccab570d26b06f) · [Acquisition and event checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/commit/a097ed5235a393a235f3dfabea2d453aa0e84afa)

This is a conditional statement about grade transport. It recovers neither a hidden physical identity nor the fact that a silent request was attempted. It does not force an opportunity to occur.
