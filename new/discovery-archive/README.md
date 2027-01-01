# Discovery archive · Blueprint 25

[Open the scientific plate](Obelisk-Lab/Plate.pdf) · [Download the laboratory](Obelisk-Discovery-Lab.zip) · [Offline instrument](Obelisk-Lab/Obelisk.html)

![Four products for two flags](Obelisk-Lab/Plate.png)

| Experiment | Evidence and code | Original package |
|---|---|---|
| Exchange and first price | [Report](../force-discovery/README.md) · [Lean](../force-discovery/Exchange.lean) · [native files](../force-discovery/evidence) | [ZIP](Obelisk-force-discovery.zip) |
| Classification after the first return | [Report](../forced-continuation/README.md) · [Lean](../forced-continuation/Barrier.lean) · [results](../forced-continuation/evidence) | [ZIP](Obelisk-forced-continuation.zip) |
| Discovery cost and order sensitivity | [Report](../discovery-cost/README.md) · [Lean](../discovery-cost/Repair.lean) · [program](../discovery-cost/evidence/Recovered.obl) · [measurements](../discovery-cost/evidence/costs.json) | [Replay ZIP](Obelisk-Lab/Replay.zip) |

## Laboratory assets

[STEP](Obelisk-Lab/Obelisk.step) · [GLB](Obelisk-Lab/Obelisk.glb) · [Blender](Obelisk-Lab/Obelisk.blend) · [render](Obelisk-Lab/Assembly.png) · [coordinates](Obelisk-Lab/coordinates.csv) · [key table](Obelisk-Lab/keys.csv) · [round trip](Obelisk-Lab/cad-check.json)

The offline instrument opens locally after download. Each post encodes one bit for a reachable key. All four gate plates share the same key order. The live pair and full zero-extended controller are distinct contracts.

## Verification

Run the following from the repository root with the pinned objects and toolchains described in the reports. The manifest indexes every archived file and each source directory as originally published. The manifest itself is excluded. Later checkpoints have separate records.

```bash
sha256sum -c new/discovery-archive/SHA256SUMS
build=$(mktemp -d)/build
bash new/force-discovery/build.sh "$build"
bash new/force-discovery/replay.sh "$build"
python3 -B new/forced-continuation/replay.py "$build"
python3 -B new/discovery-cost/replay.py "$build"
```
