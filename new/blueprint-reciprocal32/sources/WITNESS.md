# Four keys identify the missing direction

[Independent checker](witness.py) · [Certificate](witness/ranks.json) · [Rust force judgments](witness/Readout.obl) · [Receipt](witness/Readout.receipt.json)

Take the XOR over keys **67, 76, 115 and 124**. Every pin, the constant and every idle response bit have parity zero. Their linear combinations must also have parity zero. On command **5** the outputs at bit positions **48–51 and 58–61** instead have parity one. All other command/output parities vanish, with positions counted from zero. This is a concrete counterexample to recovering every answer from the idle bits and free pins by command-dependent linear maps.

Four is a minimum support for such a witness. The constant excludes odd sizes. Two different keys must differ on at least one pin. An independent row elimination on the uncompressed live words verifies ranks 57 and 58 before and after adding all command responses to the pins and idle columns. Thus any one of these eight bits suffices to close the gap. Every other single delta column fails. The checker tests all 512 choices separately. This is a linear obstruction. It does not prohibit recovering the same information by nonlinear processing.

The 47-bit and 53-bit files are decoded independently on all 8192 calls. For 47 the native checker tests all 512 conditional bit maps on all 231 active states. The supplied inputs to these native checks are the coordinate values and original six high pins. The engine checks the linear expressions using other and force. It does not choose the cost model or execute the vector shuffles.

## Charging a fresh deployment

[Driver](deploy.py) · [Stages](deployment/stages.json) · [Outer measurement](deployment.json)

The direct path took **0.5182 seconds** from a fresh Python process through loading, deriving 47 features, emitting the header, GCC compilation, dynamic loading and exhaustive ABI validation on the raw relation. The driver measured 0.0595 s loading, 0.1529 s deriving and emitting, 0.2818 s compiling and 0.0031 s checking and teardown. The outer timing includes startup and shutdown. The shared library is temporary. The header matches [the timed program](direct47/direct.h).

Against an already available 185 EarlyMask, the [paired median savings](race/results.json) of 8.696 / 8.463 ns give **59.6 / 61.2 million requests** for payback, returns then mixed. Against a ready 181 Cut, the 2.103 / 1.959 ns gains give 246 / 264 million. Charging the additional 0.721 s independent and native proof plus the 8.772 s full comparison to the 47 implementation gives 10.012 s in all, or 1.15 / 1.18 billion calls versus the old 185. These costs apply when the supplied compiler and raw relation are available. They exclude historical work, installation and development. They do not include the separately priced scalar discovery.

```bash
export PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact:../discovery-marker:../force-discovery:../discovery-self
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
d=$(mktemp -d)
OUT="$d/check" python3 -B witness.py
diff -qr witness "$d/check"
OUT="$d/build" python3 -B charge.py "$d/bill.json" python3 -S -B deploy.py ../discovery-marker/machine/raw.bin
cmp "$d/build/direct.h" direct47/direct.h
```

CPython 3.12.14, GCC 14.2 -O3 -march=native -std=gnu11 -shared -fPIC, exit 0.
