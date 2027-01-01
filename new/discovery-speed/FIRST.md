# A full indicator bank was unnecessary

[Source](search.py) · [Search receipts](initial/search.json) · [185 products](initial/pulse3.json) · [182 products](initial/pulse5.json)

The [previous basis change](../discovery-compact/REBASE.md) required an indicator for every possible mask. In fact take any prepared disjoint indicators h₁,…,hₙ. For any linear combinations a and b of them their product is just the sum over indices occurring in both. This follows by distributing and using idempotence on the diagonal and exclusion elsewhere. The identity holds even on the omitted inputs, where both sides are zero. Thus arbitrary invertible row operations on the occupied slices admit the same overlap repair. No signal for an unoccupied slice is needed.

Starting with the [packed response](../discovery-marker/machine/raw.bin), recover the partition by equal answers, extract repeated fields and score cuts via [shared search](../discovery-compact/DISCOVERY.md). The winning unpaired split 527 has only 13 occupied masks out of 32. Use it directly instead of switching to a complete bank. Search elementary changes of basis as before on two sets of additional requirements. The first completes the missing state readings by elimination against the first unaugmented circuit. This minimum applies to its span only. Recheck after each reconstruction. The second requires sparse request predicates and their pair intersections. All ten resulting programs pass every output on all 8,192 inputs.

| Auxiliary constraints | Products / binary XORs along descent |
|---|---|
| Complete missing span | 192 / 1286 → 186 / 1453 → 184 / 1510 → 183 / 1551 |
| Sparse pulses | 197 / 1183 → 190 / 1425 → 187 / 1581 → **185 / 1612** → 184 / 1712 → **182 / 1739** |

At equal product count this removes 623 of 2,235 XORs. The lowest product count still has high linear cost. Both the search family and tie order are supplied. Packed programs use request-low order. No CPU inference from gate counts.

From this directory, CPython 3.12.14, exit 0

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B search.py ../discovery-marker/machine/raw.bin
diff -r initial "$tmp"
```
