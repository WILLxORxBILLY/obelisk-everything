# The exact information lost between two endpoints

[Relation check and reversible code](path.py) · [Powers](paths.json) · [Dominance test](center.py) · [Certificate](center.json) · [Lean implication](Dominance.lean) · [Minimum recurrence](recurrence.json)

**For every length t, the worst number of different full response histories between known endpoints is the number of t-step returns to raw key 11.** This integer sequence has minimum rational linear recurrence order **79**. Its asymptotic information cost is about **1.882712559 bits per step**. This is a worst-case fixed-length repair problem given both endpoints and the length. It is distinct from the [global command-map question](HORIZON.md), online memory, average entropy, physical energy or time.

## Why counting walks is exact

Test all 8192 requests. On each ordered state edge the full 64-bit response is constant. Conversely a response exposes the next state. For a fixed start, any two different state walks give different response sequences at their first divergent state. Every walk can be realized by selecting a command on each edge. Request aliases therefore count only once. In particular the silent marker still contributes a transition.

The 231 active states form an undirected tree with one loop at every vertex after removing duplicate commands. All other states are isolated loops. Let B be the active binary adjacency including loops. The entry (Bᵗ)ᵢⱼ counts the response histories by the walk bijection. For a fixed known endpoint pair with a nonempty fibre, the exact number of supplementary bits is the ceiling of its base-two logarithm. Necessity is injectivity. For sufficiency order the neighbors, assign consecutive intervals of ranks to possible next states, with interval widths given by suffix walk counts to the target. Recurse inside the indicated interval. This is both an encoder and decoder. The order chooses names for the ranks and does not determine the count.

For t=2, the 231² ordered active endpoint pairs have 52116 impossible fibres, 554 singleton fibres, 504 of size two, 151 of size three, 30 of size four and six of size five. The worst case needs three bits, even though a global feedback *map* needed just one additional derived bit to recover its full response map. All 2165 distinct active paths of length two pass rank/unrank. The code checks 286 additional ranks across lengths 1 through 96.

## Reduce the infinite maximum to one diagonal entry

Rows indexed by a=11 and b=510 start the two isomorphic branches meeting at vertex 5. The [certificate](center.json) contains a checked adjacency-preserving involution interchanging these branches and fixing 5. The diagonal counts agree for every length. A walk from a to b must hit 5. Reflect the suffix after its first visit to 5 to obtain an a-to-a walk. Reflection is reversible on that subset, so the cross count never exceeds the diagonal.

Direct arbitrary-precision comparison checks every matrix entry at powers 0 through 74. The diagonal at a attains the maximum each time. At 74 the stronger condition holds

    rowᵢ(B⁷⁴) ≤ rowₐ(B⁷⁴) componentwise for every i except b.

The condition fails at each earlier power. Right multiplication by B preserves it because every coefficient is nonnegative. For later powers, reduce the first index to a unless it is b. By symmetry of the matrix reduce the other index in the same way. Only the two diagonals and the cross counts remain. Reflection completes the proof. The inactive loops contribute one and cannot raise this maximum.

[Lean](Dominance.lean) proves propagation and the final implication given the initial bounds, order-preserving step, reversal, mirror and reflection hypotheses. [Its axiom report](Dominance.log) lists propext, Classical.choice and Quot.sound for the final implication. No sorry. The finite certificates are executable and the walk argument is written mathematics.

| Length | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 1024 | 4096 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Worst bits | 0 | 3 | 6 | 13 | 28 | 58 | 118 | 238 | 479 | 1925 | 7709 |

## Why 79 is sharp

Start with the singleton a distinguished and repeatedly split by the multiset of neighboring colors, including the loop. The stable partition has 81 cells. The checker verifies equal counts into each target cell for every member of a source cell. Let Q be this integer transition-count matrix. Since a is a singleton, multiplying the cell vector starting from its indicator gives the exact full return sequence at a. These 81 cells are for counting. They are not interchangeable controller states.

[Exact calculation](recurrence.py) finds a monic degree-79 polynomial P with P(Q−I)eₐ=0 over the integers. With c the low-to-high coefficients of P(x−1), this gives

    sum_{j=0}^79 c[j] M[t+j] = 0,   c[79] = 1,

where M[t] is the maximum. The first 79 values, coefficients and exact 235-digit determinant are in [recurrence.json](recurrence.json). The leading 79×79 Hankel matrix Hᵢⱼ=M[i+j] has nonzero integer determinant. Any homogeneous constant-coefficient linear recurrence of smaller order valid from the beginning would make those columns dependent. This proves minimality in that model, including for any smaller rational linear state realization with fixed linear readout. It does not lower-bound arbitrary programs. The recurrence reproduces the finite checks and the table through 4096.

## Limit

B is symmetric, connected and has loops. By Perron–Frobenius the positive leading eigenvalue dominates and its eigenvector has nonzero coordinate at a. Thus M[t] grows as a positive constant times ρᵗ and the worst fixed-width rate tends to log₂ ρ. Using the positive vector v=B²¹³ 1, the [integer check](paths.json) bounds all coordinate ratios (Bv)ᵢ/vᵢ between **3.6876776696 and 3.6876776698**. Multiplication by a positive left eigenvector proves the same bracket for ρ. No floating eigensolver enters the bound.

## Reproduce

```bash
tmp=$(mktemp -d)
F=../discovery-marker/machine/raw.bin
python3 -B path.py "$F" "$tmp/paths.json"
python3 -B center.py "$F" "$tmp/center.json"
python3 -B recurrence.py "$tmp/center.json" "$tmp/recurrence.json"
for f in paths center recurrence; do cmp "$f.json" "$tmp/$f.json"; done
lean Dominance.lean | diff -u Dominance.log -
```

CPython 3.12.14, SymPy 1.14.0, Lean 4.15.0, exit 0.
