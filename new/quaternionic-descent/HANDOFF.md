# Verified continuation

**Branch** [frontier/quaternionic-descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent) in WILLxORxBILLY/obelisk-everything. **Tested executable revision** [3c14d74243d2a9e253a36c446c40af64906e4ca6](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3c14d74243d2a9e253a36c446c40af64906e4ca6). The following handoff commit adds documentation and receipts. No merge into an original lane. Changes from 21ee3c6e are confined to this directory.

## Resume without this machine

A separate checkout was fetched from GitHub at 3d1d3a8c and independently replayed, then fast-forwarded to 3c14d742 and fully replayed again with a fresh Rust build. Both exited 0. This tests restoration from the remote. No running session or remembered tool state is necessary.

For a minimal checkout with all executable inputs, use an unused destination.

```sh
git clone --no-checkout --filter=blob:none --depth=1 --single-branch \
  --branch frontier/quaternionic-descent \
  https://github.com/WILLxORxBILLY/obelisk-everything.git quaternion-replay
cd quaternion-replay
git sparse-checkout set --no-cone '/AGENTS.md' '/START-HERE.md' '/FRONTIER.md' '/provenance/' \
  '/new/quaternionic-descent/' '/new/joint-acquisition-frontier/quaternionic*.js' \
  '/new/joint-acquisition-frontier/QUATERNIONIC*.md' \
  '/new/joint-acquisition-frontier/algorithm-derived-controller.cjs' \
  '/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/' \
  '/obl-20261223/obl/obelisk-core-stand-in/' '/2-core-and-proofs/20261222-repo-obelisk-v6/core/'
git checkout
git rev-parse HEAD
cd new/quaternionic-descent
work=$(mktemp -d)
sh replay.sh "$work/current"
cmp acquisition.json "$work/current/generated/receipts.json"
sh historical.sh "$work/historical"
```

Use Python 3.12 with SymPy 1.14, Node 24, Lean and Lake 4.36.0, a C++17 compiler and Rust/Cargo with access to the locked dependencies. The tested versions are in [replay.log](replay.log). The copied historical Cargo manifest is pointed at the supplied v8 stand-in in scratch. Set OBELISK_LANG to an already built compatible executable to skip that build. [historical.sh](historical.sh) copies the v6 core into the requested scratch path. For the full source and Analysis links use a full checkout. Before future commits follow the repository identity preflight.

[atlas.html](atlas.html) is self-contained. Download the raw HTML and open locally. Optional regression check on Linux with Python Playwright and Chromium at /usr/bin/chromium runs as `python3 test_atlas.py acquisition.json`. It exercises desktop and 375-pixel controls, checks both double turns and the return after four, changes the cycle gauge and bypass, and compares every acquisition witness. It passed here. No network is used by the atlas.

## Evidence and limits

* [Pinned outputs](pinned.log) and [native manifest](native-replay.json) compare byte-for-byte. The 54 native judgments in native.py are separate from the batch cycle checks. [acquisition.json](acquisition.json) contains all 160 signed pulls, with 72 minus signs. The additional compulsory tests include every single missing bar and every deleted actor from the twelve-label query design.
* [New Lean file one](SignedDescent.lean) checks the two concrete signed parity contradictions for arbitrary sign functions. It also passed Lean 4.22.0. [File two](CycleGauge.lean) checks normalized integer gauge cancellation and the local pairing. The new Lean files have no sorry, bespoke axiom or native_decide. The 4.36.0 axiom outputs list only propext, Quot.sound and in one case Classical.choice. The larger classification, orbit, Smith and information arguments are written mathematics with finite checks where indicated.
* The [historical target selection](historical.sh) built with **257 Lake jobs** and exit 0 in isolation, including QuaternionClass, QuaternionFourClass, QuaternionFiveClass, NappeSpinLift, WilsonLift, QuaternionShaExact and LocalTomography. The [filtered log](historical.log) records selected lines and the four checked axiom outputs. Historical linter and deprecation warnings were left alone. This was neither a whole-library axiom audit nor a build of the Mathlib Analysis layer. [Source ledger](SOURCES.md) records the missing direct conversation and the verified v6 blob identities.
* The index lower bound in [COMMON](COMMON.md) depends on the cited maximal-subgroup classification. Its 61,440-state upper construction is executable without that classification. Reported physical costs are model-specific. We did not establish device occurrence, unrestricted measurement optimality, cochain covariance under every lift, arithmetic inflation, or full geometric gluing.

## Checkpoints

| Revision | Recoverable milestone |
|---|---|
| 108cb936 | Inputs, actual closure and pinned results |
| 102a4038 | Full H³ blindness, twisted obstruction and Lean parity proof |
| 0d37e63c | Relative Smith calculations, fourth and fifth degree, phase tables and calibration |
| b9a7f362 | Native executable bank, sign algorithm and manifest |
| 3befb170 | Real memory, full normal link and normalized cycle oracle |
| 3d1d3a8c | Replay harness, atlas and Lean gauge certificate |
| 3c14d742 | Sharp common reference, pure states, historical checks and fourth atlas panel |

The [next test](README.md#minimum-repairs-remaining-limits-and-next-test) requires a higher covariance law or a specified source interface. Keep the common controller's free K-action, the actual nine normalized bars and the axis-versus-full-link comparison as falsification controls.
