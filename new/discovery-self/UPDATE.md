# One product to carry the exchange bit

[Exact search](update.py) · [Active moves](update/move.json) · [With marker](update/pause.json) · [Native one-product circuit](update/Move.obl) · [Native two-product circuit](update/Pause.obl)

The [ordered-point interpretation](TRANSPORT.md) permits changing the reference order separately at each of ten grades. This gives an actual reduction of an online subproblem.

## Explicit interface

Let x_A through x_D be the current occupied leaf bits. Let u_A through u_D be a one-hot active command, or all zeros for the silent E marker. A productive move toggles the commanded leaf, so x′ = x + u. Only permitted moves are input cases. There are 24 active directed edges and six silent marker cases. A bit s stores orientation relative to a reference order for the current pair. The output is the next stored bit. The command, current grade and s are supplied. XOR and a unit are free as in F9. No test of legality, terminal status, pop, inverse traversal or conversion from the ten raw input pins is included.

Take the centre first and then A,B,C,D as the standard order. Let x=x_A, y=x_B, b=u_B, c=u_C, d=u_D, and use + for XOR. In that order, the flip bit is also given on the domain by

    x + d + xy + (x+c)(x+y+b).

Thus two products suffice including silent marker cases. Now reverse the reference order only for the pair {centre,B}. When given an active move, the exact update becomes

    s′ = s + x + d + (x+y+c)(x+y+b).

**One change instead of two.** The changed bit convention is maintained across steps. The initial pair A,C needs no conversion. Every terminal returns there. With external permission to skip the update on E, both implementations agree on every archived terminal. The changed convention cannot be used with this formula on all silent steps. When commands are individually dispatched as part of the implementation, the original per-letter linear update already needs zero products. These are different input contracts.

## Lower bounds and measurement of discovery work

Any two encodings of a two-valued orientation relative to a fixed grade differ by a local complement g(x). The change in the flip is g(x)+g(x′). Global complementation cancels, so fix one grade and check all 2^9 = 512 assignments. Zero products would require an affine flip. With one product, restricting the arbitrary prior stored bit to zero leaves a product of two affine forms plus an affine correction. This necessity is sufficient too because the stored bit can be XORed back. The lower bound includes both prior bit values even where a limited history may reach only one.

Constants in either factor can be absorbed into the free correction. For each domain the script evaluates 32,640 unordered distinct pairs of the 256 linear masks. Equal factors are already free. A second check compares all 65,536 ordered pairs with explicit complete affine cosets of the target columns. Both methods agree for every reference system.

| Input cases | Residues with at most one change | Zero-change encodings | Exactly one change | Minimum with standard order | Best |
|---|---:|---:|---:|---:|---:|
| 24 active moves | 1,446 | 0 | 192 | 2 | 1 |
| 24 plus six silent markers | 5,191 | 0 | 0 | 2 | 2 |

The standard-order witness with two changes also proves the upper bound for the second task. The remaining two-change classification for arbitrary encodings is not needed or claimed. Both circuits are checked by native force against both prior bits on all domain rows. The verifier then propagates the stored bit through all 231 prefixes with the appropriate E convention. Each of the 44 terminal replies matches. The preceding orientation audit placed the centre last, so the prefix comparison accounts for the resulting change of coordinates.

This is a reduction in paid products in the stipulated model. It is not a measured processor speedup or a replacement for the earlier static four-gate computation of two flags. No physical conversion between gate count and discovery seconds has been assumed.

From this directory with [the pinned tools](REUSE.md#native-replay) and [orientation output](TRANSPORT.md#replay)

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B update.py orient
diff -r update "$tmp"
```

CPython 3.12.14, exit 0. The first representative in enumeration order illustrates the optimum. The rank and existence boundaries do not depend on which optimum is displayed.
