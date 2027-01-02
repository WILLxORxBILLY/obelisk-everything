# Verified continuation

**Branch** [frontier/quaternionic-descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent) in WILLxORxBILLY/obelisk-everything. **Tested executable revision** [4a520ed79eb502b1dcb12d5c3134ae0fb8d6c075](https://github.com/WILLxORxBILLY/obelisk-everything/commit/4a520ed79eb502b1dcb12d5c3134ae0fb8d6c075). The following handoff commit adds documentation and receipts and trims one trailing blank line in robust.py. Its standalone native check passed again. No merge into an original lane. Changes from 21ee3c6e are confined to this directory.

## Newest results and remote restoration

Start at [MATCHING](MATCHING.md) and [the lab](matching.html). The current original-Rust adaptation of the six upstream files is [CONCORDANCE](CONCORDANCE.md). The exact hidden, noisy, and physical interfaces are [ERASURE](ERASURE.md), [ROBUST](ROBUST.md) and [BYPASS](BYPASS.md). The classification, execution and coherence results are [FLAT](FLAT.md), [ENACT](ENACT.md) and [HIGHER](HIGHER.md). Read [SESSION](SESSION.md) with [SOURCES](SOURCES.md) for the context and retrieval limits.

An independent sparse checkout fetched the published GitHub branch at 004f66e7, 98c3b74c6 and 4a520ed79, each in turn. Each revision passed its full replay with a fresh release build of the Rust compiler, exit 0. No prebuilt executable was supplied to those three runs. Locked crate downloads were already cached. At the last revision the command from this directory was `sh replay.sh /workspace/full-r5` with Cargo in offline mode. [Output](replay.log) SHA-256 `2c6dfd0d70e0e4b65a71841f747c92d5df5d225274b5c6f28f4ec40f3587a410`. It includes all three pinned JavaScript checks, seven Lean files, matching reconstruction, adaptive and fixed searches, all Rust replay equivalences, the controlled junction and the deletion search. No general Rust compiler correctness claim follows.

Test the new HTML without a server using `python3 test_matching.py` with Python Playwright and Chromium installed at /usr/bin/chromium. It passed at 1260 and 375 pixels including all 480 paths on both menus across the four local sign classes. The lab computes real vectors and every sign in the browser. It uses no network or external dataset. For portable viewing download the raw HTML. The HTML SHA-256 is `a6721a4253c750741a6d959cfc6503919d79aeab27225fb06b899d084ff86161`.

## Resume without this machine

In the first pass a separate checkout was fetched from GitHub at 3d1d3a8c and independently replayed, then fast-forwarded to 3c14d742 and fully replayed again with a fresh Rust build. Both exited 0. This tests restoration from the remote. No running session or remembered tool state is necessary.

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
* [New Lean file one](SignedDescent.lean) checks the two concrete signed parity contradictions for arbitrary sign functions. It also passed Lean 4.22.0. [File two](CycleGauge.lean) checks normalized integer gauge cancellation and the local pairing. All seven current Lean files have no sorry, bespoke axiom or native_decide. PairPivot covers the common intermediate bound and Pasch identity, FlatArithmetic and FlatWalsh the dimension and Walsh arithmetic, enact the elementary gates, and higher the mixed test and pentagon. The 4.36.0 axiom outputs list only propext, Quot.sound and Classical.choice. The larger classification, orbit, Smith and information arguments are written mathematics with finite checks where indicated.
* The [historical target selection](historical.sh) built with **257 Lake jobs** and exit 0 in isolation, including QuaternionClass, QuaternionFourClass, QuaternionFiveClass, NappeSpinLift, WilsonLift, QuaternionShaExact and LocalTomography. The [filtered log](historical.log) records selected lines and the four checked axiom outputs. Historical linter and deprecation warnings were left alone. This was neither a whole-library axiom audit nor a build of the Mathlib Analysis layer. [Source ledger](SOURCES.md) records the missing direct conversation and the verified v6 blob identities.
* The index lower bound in [COMMON](COMMON.md) depends on the cited maximal-subgroup classification. Its 61,440-state upper construction is executable without that classification. Reported physical costs are model-specific. We did not establish device occurrence, unrestricted measurement optimality, a scalar action on arbitrary non-pointed defects, an optimal noisy memory curve, or full geometric gluing.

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
| b5eb1066 | Complete flat locus, two shells, scalar restrictions |
| 08df83a6 | Mixed obstruction, scalar threshold and moving covariance |
| eb7e4573 | Reversible charged-register classification and concrete gates |
| 004f66e7 | Imperfect hidden game, exact erasures and balanced order reference |
| 98c3b74c6 | Cancellation-derived matching, four exact query prices and Rust compatibility |
| 4a520ed79 | Common eight-grade fixed optimum for all 1,024 fibers and interactive inversion |

## Cross-session transfers

* **Joint acquisition and language.** The six pinned case files remain byte-identical in cases/. To rerun just the interpreter transfer use `python3 concordance.py "$OBELISK_LANG"`. Respect the one-model rule, binary product grouping and parity composition. The matching addresses use the volume order of §1. Recompute sign conventions on changing the axis ordering.
* **Integration and entropy.** The grade-only challenge supports the explicit loss-to-entropy proof. For T writes the exact integer plateau uses the stated full service and a sufficiently small positive noise bound. The general optimal dimension curve remains open. The erasure results concern surviving equations at zero error.
* **Master, protected realization and observer.** Do not reuse the 30-bit joint price for sharp adjoint histories, coupled price roots or nonorthogonal program states. The 13-turn program exposes one bit in its full hit log. Test visibility after record cleanup. The order test and the identity bypass have different phase freedoms.
* **Higher and geometry.** Test dependent silent menus, including the Master III quartet, against the cocycle and stabilizer obstruction of HIGHER §6. A second target is the minimum moving register for gauge-invariant cycle responses, in place of all fixed-convention mixed scalar values. The scalar extension proof gives no automatic resolution of the unpointed defect theory or physical occurrence.

Keep the free character action, actual nine normalized bars and axis-versus-full-link comparison as falsification controls. No messages or merges to other research lanes were made.
