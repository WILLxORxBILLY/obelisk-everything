# Which side of the interface has to be nonlinear?

On active keys only, with **no raw side channel** to the delta decoder and the request given separately, the sender needs exactly **9 affine bits** even if the receiver can perform arbitrary computation. An unrestricted sender needs exactly **8**. These minima count the entire message, unlike the [additional-bit bounds](WIDTH.md).

Let G be the nonzero ten-bit differences that never occur between live keys with unequal residual rows. By [D4](WIDTH.md), an affine sender is valid iff every nonzero vector in the kernel of its linear part belongs to G. Constants cancel. [The audit](challenge.py) exhausts every live pair, finding [104 safe differences](audit.json). All 104² ordered XORs fall outside G. Any map to eight bits has a kernel of dimension at least two, so two distinct nonzero kernel vectors and their sum would all have to be safe. Impossible. Conversely quotient by any one safe vector v. Choose a set bit j of v, replace x by x XOR v when bit j is set and delete bit j. That operation is linear and has exactly the desired kernel.

For example, v = 772 has set bits 2, 8, 9. Keep the six pins of mask 243 and transmit bit 3 and the XORs of bit 2 with bits 8 and 9. This attains the three-extra-bit live minimum with only two XORs and no change at the sender. The decoder bears the nonlinear cost. In contrast, on **all** keys every nonzero difference is forbidden (one can check this against zero-padded residuals). The nine-bit construction requires a live guard. [The exact prefix implementation](EXACT.md) instead computes an eight-bit class with nonlinear addressing.

## Charge in binary product depth

With free constants and other, unrestricted reuse and binary change, the following minima apply to the whole parallel output, with no derived inputs given.

| Domain | Minimum multilinear degree | Minimum change depth |
|---|---:|---:|
| Live states, all request slices as outputs | 6 | 3 |
| All states, all request slices as outputs | 10 | 4 |
| All states and request pins as inputs | 12 | 4 |

On live states the ranks of raw monomials through degrees zero to six are 1, 11, 53, 132, 201, 227, 231. Appending the demand adds 53, 47, 46, 46, 30, 4, 0 directions respectively. These deficits only price extra columns added linearly **after** the degree filter. Degree six interpolates every live function. For a short lower witness take the 64 states 16t + u for 0 ≤ t < 32 and u in {5,14}. This is a six-dimensional affine cube. Bit 2 of request 0 has odd parity there. Every degree-five polynomial restricts to degree at most five, hence cancels on that cube. On full cubes the Boolean Möbius transform gives the unique multilinear expansion. At depth h the degree is at most 2^h by induction. Conversely balance each monomial's products and XOR the results. No gate-count or CPU-time optimum follows from depth.

[Lean 4.15](Boundary.lean) checks the abstract collision, reconstruction, nonzero kernel and mux steps. The dimensions, truth table and degree numbers use [executable checks](challenge.py). Replay under CPython 3.12.14, both exit 0. [Audit cost](ledger/challenge.json) and [Lean cost](ledger/lean.json).

```bash
d=$(mktemp -d)
python3 -B challenge.py ../discovery-marker/machine/raw.bin "$d/audit.json"
cmp audit.json "$d/audit.json"
lean Boundary.lean | diff -u Boundary.log -
```
