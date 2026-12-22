# Offline reproduction of the December Pluto runs

This procedure rebuilds the reference and blind-pilot HTML files, regenerates the three prediction streams, and checks the complete 30-passage score file byte for byte. The reference target comes from the [release referee](reference-release.json). The blind HTML, packet and score targets come from the [pilot verification receipt](../../lab/pluto_blind_reading/evidence/final-verification.json). [Reference replay](../../lab/pluto_reference/replay.html) · [Blind pilot](../../lab/pluto_blind_reading/README.md)

## Run from a clean checkout

Retrieve the [capture archive](archive.md) before disabling the network. Use a Python 3.12 environment with the original numerical packages, Pillow, Beautiful Soup and threadpoolctl installed. From the repository root on macOS, run the commands below. Set `archive` to the local copy if its path differs. The output directory must be new.

```sh
digest=$(python3 -c 'import json; print(json.load(open("reviews/pluto-offline/archive.json"))["sha256"])')
archive="$HOME/Developer/obelisk-replay-archives/sha256/$digest.tar.gz"
scratch=$(mktemp -d)
sandbox-exec -p '(version 1)(allow default)(deny network*)' \
  python3 reviews/pluto-offline/verify.py "$archive" "$scratch/rebuilt"
```

The verifier checks operating-system network denial before starting. It exports the committed inputs into scratch, verifies the archive inventory and digests, and applies the historical engine patch there. The December freeze pins two files, `l3_mpc.py` and `state_io.py`, whose bytes differ from the published engine. Both original freeze manifests must pass before scoring. The principal and single-passage-omission simulations start with an empty record directory. The reference HTML is compared to both released copies; the blind pilot uses the two original agent keys.

The pilot's context-only and prior-state readers gave the same labels and confidence scores on all 30 passages. The two agent keys agree on 27. The frozen scores measure agreement with those agent readings. The reference model records the effect of admitting a passage under the declared model.
