# Let new parities compete with old ones

[Editor](edit.cpp) · [Emitter](edit.py) · [Symbolic and truth checks](certify.py) · [First four runs](first/)

The [earlier deletion procedure](../discovery-speed/PRUNE.md) fixes a vocabulary. A parity absent from the initial circuit can replace two or more old signals even when no individual deletion is feasible. Relax the vocabulary while preserving each product and every response as an affine demand.

Start with the [185-product, 1194-XOR program](../discovery-speed/audit/net.json). Collapse a parity used once into its consumer if that consumer is linear. Charge a row with k inputs k−1 binary XORs. Consider a definition t = sum S. Its relation R = {t} ∪ S sums to zero. Replacing row B by the symmetric difference B △ R preserves its value and saves

    2 |B ∩ R| − |R|

input occurrences. Only allow dependencies that remain acyclic. A previously absent pair used in m different rows saves m−1 XORs after paying one to introduce it. Randomly undo selected shared definitions to expose new overlaps. Reapply these moves and occasionally accept cost increases to explore other programs. The search parameters, acceptance function and ordering are supplied. The saved plan is a list of rows beginning with 15 input and constant positions. Tags 0, 1, 2, 3 mean input, parity, output and product. Emission balances each parity and can share repeated subexpressions.

The checker gives each product a distinct formal variable. Label an emitted product only if both operand parities match an unused original product up to commutation, using already matched variables. Require all products matched once and all response forms identical. Induction then proves equivalence even if the program schedules independent products in another order. Also evaluate 524,288 bits directly. The first version of this checker required identical scheduling, which rejected seed 1. Matching by operands removes that unnecessary requirement.

| Seed | Products | XORs after 9,000 rounds |
|---|---:|---:|
| 1 | 185 | 1102 |
| 2 | 185 | 1092 |
| 3 | 185 | 1063 |
| 4 | 185 | 1081 |

From new/discovery-care with g++ 14.2.0 and CPython 3.12.14, exit 0

```bash
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
g++ -std=c++20 -O3 edit.cpp -o "$tmp/edit"
for seed in 1 2 3 4; do
  OUT="$tmp/$seed" python3 -B edit.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp/edit" "$seed" 9000
done
OUT="$tmp" python3 -B certify.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp"/{1,2,3,4}
```
