# Reverse the linear demand graph

[Source](dual.cpp) · [Best of four short runs](reverse/3/net.json) · [Every improvement](reverse/3/trace.json)

Expose each product result as a fresh input and both its operands as outputs. The affine network becomes a binary linear map after granting a unit input. Every input-to-output coefficient is the parity of directed paths. This follows by induction on the receiving vertex, since a path ends with exactly one incoming edge. Reverse every edge and swap inputs with outputs. Reversal bijects the paths, so the map transposes. Optimize the reversed map with the [same identity and sharing moves](FIRST.md) and transpose back. Charge forward XORs after reconversion. This is an application of the linear circuit transposition principle.

**The extra constraint here is causality.** The affine map alone does not require the physical computation to stop before a later product result is read. Two appearances of that result might cancel in a required operand. When reconnecting the products we recursively demand both of their inputs before publishing the new result. Reject a plan if that trace requests an unavailable product. Check the serialized result independently by operand matching and the entire truth table. The emitted programs have no additional inputs.

| Seed | Rounds | Products | XORs |
|---|---:|---:|---:|
| 1 | 12000 | 185 | 1005 |
| 2 | 12000 | 185 | 1014 |
| 3 | 12000 | 185 | 1004 |
| 4 | 12000 | 185 | 1014 |

These start from [1048](BEYOND.md). The four concurrent jobs took 13.34–13.49 seconds each, excluding compilation and separate symbolic verification. The fourth summary field counts causality rejections among proposals reaching that check. The previous forward-only attempts to restart from 1048 for 25000 rounds with seeds 8–11 reached 1047, 1047, 1048, 1048 in some order after roughly 24.5 seconds each. That comparison is exploratory. No uniform advantage follows.

```bash
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
g++ -std=c++20 -O3 dual.cpp -o "$tmp/dual"
for i in 1 2 3 4; do
  OUT="$tmp/$i" python3 -B edit.py beyond/3/net.json ../discovery-marker/machine/raw.bin "$tmp/dual" "$i" 12000
done
OUT="$tmp" python3 -B certify.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp"/{1,2,3,4}
```

g++ 14.2.0 and CPython 3.12.14, exit 0.
