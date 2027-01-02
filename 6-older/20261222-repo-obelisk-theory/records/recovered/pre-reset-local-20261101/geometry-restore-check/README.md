# Obelisk

A private, provisional workspace for continuing Obelisk. It contains the initial scaffold and one small, independently implemented geometric example. It does not replace the legacy project, adopt theory claims, or import its full implementation, proofs, private records or Git history.

## Status

- Working branch: `setup/bootstrap`; there is no authoritative successor branch yet.
- Reference source: `f76ab3482cea0d3ac1419cf6d18f64fcbe52a43b`, recorded with its limits in [BASELINE.json](BASELINE.json).
- Selected remote: [canonicle-group/obelisk](https://gitlab.com/canonicle-group/obelisk). Its URL is configured locally; no push or Git transport authentication test has been performed.
- The existing project remains authoritative until Will explicitly approves a cutover. Setup ownership is not a transfer of theoretical authority.

Old private history, personal notes, application sessions and credentials are not an automatic import or upload. No earlier instructions, permissions or task queues have been copied into this workspace.

## Where work belongs

- [theory/](theory/README.md): selected definitions, claims and proof sources, with provenance.
- [software/](software/README.md): implementation and tests.
- [research/](research/README.md): questions, declared protocols, results and limitations.
- [sources/](sources/README.md): permitted supporting material and source locators, distinct from private archives.
- `tools/`: bootstrap checks and the local geometry-example runner.

The first slice is [Two positions, two distances](research/examples/radial-clearance/README.md): a declared synthetic pair with tested arithmetic and an offline comparison. It computes neither a motion law nor activation, an exterior drawing or L3.

## Run local checks and the example

Python 3.9 or later and its standard library are sufficient for these bootstrap checks. No package installation, network access, old checkout, application memory or ignored local record is required.

```bash
python3 -I -B tools/verify_bootstrap.py
python3 -I -B -m unittest discover -s tools -p 'test_*.py' -v
python3 -I -B tools/run_geometry_example.py
```

These commands verify the scaffold and this slice only. They do not test the legacy Obelisk package, browser or Lean proofs. Those toolchain requirements remain separate; the legacy package requires Python 3.12 or later.

Local source locations and setup receipts are kept under ignored `.local/`. They help this machine find the preserved original, but are not needed to verify a copied checkout. A successful local reconstruction is not an off-machine backup test.

## Rights and publication

[LICENSE.md](LICENSE.md) scopes the notice for original software in this workspace. No permission to publish referenced private or third-party material is supplied by this setup. Before the first remote write, inspect the exact tracked contents and recheck the destination and visibility. Do not mirror the legacy repository or push its old refs/history.
