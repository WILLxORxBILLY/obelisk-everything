# Test all single failures at once

[Source](accelerate.py) · [Every retained count](fast/choices.json) · [Result](fast/net.json)

Give each candidate parity a bit position. Position i represents the experiment in which candidate i is absent. Propagate a bitset of reachable experiments for every wire. Each triangle takes the intersection of the two known endpoints and the complement of the third endpoint's exclusion bit, then unions the result into the third endpoint. Saturate before each product. Intersect the success set with both operands' availability before adding the product variable. Failed experiments never reenter the success set.

Projecting any bit gives the ordinary single-deletion closure. By monotonicity a failure cannot turn into a success when more wires are removed. Thus only initially viable single deletions require the sequential test that accounts for earlier choices. This removes **40106 of 43334** sequential probes. It adds 65 bitset closures and simultaneous storage of hundreds of bits per signal. Every original price, probe count before screening, winner and final wire matches the [unshared audit](AUDIT.md).

Measured wall time fell from 60.370 s to 32.225 s on the same host in separate invocations, including reassembly and validation. These are not randomized timing trials. CPython 3.12.14, exit 0.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B accelerate.py ../discovery-marker/machine/raw.bin derive/min.json
diff -r fast "$tmp"
cmp fast/net.json audit/net.json
```
