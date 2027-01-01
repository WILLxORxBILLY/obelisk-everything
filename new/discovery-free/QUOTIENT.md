# Exactly 47 additional bits for all commands

[Raw synthesizer](quotient.py) · [47 coordinates](direct47/coordinates.json) · [53 coordinates](direct53/coordinates.json) · [Fast header](direct47/direct.h) · [Comparison](race/results.json)

**An entire response for any requested command can be reconstructed linearly from 47 derived state bits and the original pins on the active domain. No smaller number of arbitrary additional state functions suffices for this linear interface.** The 47 are transient features. The persistent register is still ten bits. If no pins are available for the delta readout the homogeneous linear minimum is 53. These statements are independent of all the previously synthesized product programs.

## Start with the relation alone

Group identical 64-bit answers and take the XOR differences of their input addresses within each class. The complete difference set is the three-bit request cube. Find the repeated request slice. Detect exactly where every state is copied back. XOR that shifted input word from each reply. A key is active when some resulting delta is nonzero. No supplied active labels, static indices, command dispatch rules, product plan, feature list, seed, XOR price or latency model enters this procedure. The wire format, finite binary algebra, linear reconstruction question, prefix search, register architecture and execution cost convention remain supplied.

Stack all 8 × 64 delta columns on the active keys. Call the resulting column space U. Its rank is 53. The unchanged slice alone spans 47 directions. Command differences span 45. The reduced basis and 53 pivot keys in the file give checkable witnesses. Reconstruction uses coordinates of every requested bit, verified by XOR equality. Inactive keys must return the unchanged key and a zero delta. The activity test is separate and charged at execution.

Let P be the span of the ten raw pins and the constant on active keys. Gaussian elimination gives

    dim P = 11                    dim(U + P) = 58
    dim(idle + P) = 57            dim(U ∩ P) = 6.

With P available, each extra binary feature contributes at most one dimension to the quotient by P. The lower bound is therefore 47. Raw pins 4 through 9 belong to U and are independent. Extend them to a basis using 47 of the reduced directions of U. The coefficient routine solves for every command and output. This attains the bound. The old idle features plus the raw pins are still **one direction short**. Reusing the existing six pins in the full basis saves a byte column compared to 53. These are minima for conditional linear readout. The arbitrary nonlinear encoder has real cost. No 47-bit information lower bound applies to arbitrary nonlinear decoding.

A useful counterexample appeared in the first test. The 231 active keys have only 230 distinct 53-coordinate words. Keys 278 and 284 give the same delta on every command. The identity word restores their difference. An earlier assertion of injectivity was false. The feature word alone cannot serve as a replacement state.

## Execution without a synthesized circuit as input

All six byte columns are selected by register permutation using the prefix index. They occupy 1536 bytes after padding. Six raw bits fill another lane input. Matrices evaluate the idle contribution and all eight command corrections, one command per 64-bit lane. Select the requested correction and restore the identity. All coefficient loads have fixed addresses in the generated expressions. This uses state-indexed register tables. It is a different machine realization from the counted binary product program.

| Program | Returns ns | Mixed ns |
|---|---:|---:|
| 185 / 998 EarlyMask | 24.957 | 24.930 |
| 181 / 989 Cut | 18.306 | 18.365 |
| 179 / 1101 Cut | 17.959 | 17.968 |
| 53 directions | 16.346 | **16.333** |
| 47 plus pins | **16.118** | 16.420 |

The 47 version won every one of the 40 cells on each stream against all six circuit-derived entries, and 32 / 22 against 53. On mixed, the difference of overall medians and the median paired difference have opposite signs for 47 versus 53. No stable lead between those two is established. [Timing driver](race.py) uses the same methodology and host as [the matched test](MATCH.md), with all 8192 calls checked through the two standalone ABIs as well. Total timing-driver wall time 8.772 s. From the relation, header generation including interpreter startup took 0.227 s for 47, 0.218 s for 53. The earlier [181 build](ledger/bill.json) took 188.917 s before native verification and benchmarking. There is no need to pay that circuit search for a deployment requiring only the direct executable.

```bash
export PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact
d=$(mktemp -d)
F=../discovery-marker/machine/raw.bin
OUT="$d/47" python3 -S -B quotient.py "$F" --free
OUT="$d/53" python3 -S -B quotient.py "$F"
for n in 47 53; do diff -qr "direct$n" "$d/$n"; done
OUT="$d/race" python3 -B race.py
cmp race/logic.h "$d/race/logic.h"
```

CPython 3.12.14, GCC 14.2, exit 0. [Lean](Interface.lean) checks the Boolean alias criterion, the helper correction and one propagation step in the decoder proof without axioms. All concrete dimensions and upper bounds use executable checks and written arguments.
