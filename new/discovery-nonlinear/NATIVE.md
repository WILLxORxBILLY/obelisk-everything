# Machine output and native checks

[Verifier](verify_native.py) • [Obelisk readout](native/Readout.obl) • [Native receipt](native/Readout.receipt.json) • [Coordinates](native/transports.json) • [Cost](ledger/native.json)

Compile [tree.h](final/tree.h) through the public ABI and compare every 64-bit answer against the raw oracle. For the emitted eight-bit class and request, prove covers of the actual compiled residual response. The native program reads 90 nonzero lookup columns and zero. It uses a binary other/change multiplexer for request bits, XORs the base, then asks force for a zero mismatch on each residual bit over all 8192 calls. These 65 judgments certify the class interface and bit routing. The generation of the class label and the contents of the register lookup columns are checked externally. Native force does not discover SIMD instructions or verify the C compiler.

The [archived family](../discovery-orbits/controller.py) changes rows and input and output wiring. Recover the reference frame using [normalization](../discovery-marker/presentations.py), construct the output transport, then compare input inversion and all output bits against the generator permutation. The check uses a single exhaustive compiled response vector and 128 distinct wiring transports. It verifies 67,108,864 bits. This is not 128 independent synthesis or timing runs. The prefix split itself uses the original pin order.

Replay with the [pilot path](PILOT.md), pinned OBL and CORE as for [width](WIDTH.md), and Git objects for the earlier archived case bank. CPython 3.12.14 and GCC 14.2, exit 0.

```bash
OUT=$(mktemp -d)
export OUT
python3 -B verify_native.py
diff -qr native "$OUT"
```
