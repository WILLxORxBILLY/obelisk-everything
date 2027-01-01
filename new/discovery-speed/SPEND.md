# The 185th product can pay for itself in XORs

[Search](spend.py) · [Costs of all 65 alternatives](spend/choices.json) · [Full 185-product circuit](spend/net.json)

Take the [184-product controller](PRUNE.md) and a budget of one additional product. Recover every paired term from the circuit. Each can be replaced by two ordinary products, avoiding the two crossed inputs and the overlap penalty. The old pure correction is accounted for at the interface to its consumers. Recompile all linear expressions after each possible replacement. Evaluate every response bit for every candidate. Pick the lowest XOR count before the final deletion pass, then run that pass once. This is a finite selection rule, without a guarantee about applying the pass to all candidates.

The winning index is 38 in zero-based mixture order. It uses 1241 XORs before deletion. The closure found 1433 triangles, tested 662 deletions and removed 29 wires. **185 products and 1212 XORs** remain. This saves 1023 XORs against the initial 185. It still needs 152 more than the original 238-product circuit. The recompiled bank plus the readout fits the same ten-state-bit contract.

[The new scheduler](fuse.py) extracts six common-factor restorations from the later products. A first packed trial on the earlier pruned nets produced [these results](fuse-test.json). The 184 program won by the two overall medians against this lowering of 238. The higher-XOR 185 lost on mixed requests. A [comparison with the earlier scheduler](early-test.json) demonstrates the sensitivity of small gaps. The 34-product tail of the low-XOR circuits exceeds that scheduler's 32 available positions. Use the separate final benchmark for the new program.

```bash
tmp=$(mktemp -d)
export PYTHONPATH=../discovery-compact
OUT="$tmp" python3 -B spend.py ../discovery-marker/machine/raw.bin derive/min.json
diff -r spend "$tmp"
OUT="$tmp/test" python3 -B fuse.py derive
```

Python 3.12.14 and the same [packed execution requirements](PACKED.md). Both exited 0.
