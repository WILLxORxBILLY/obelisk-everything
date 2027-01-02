# 29 · Six turns to see the missing fifty

[Report, 39 pages](Report-29.pdf) · [Offline atlas](atlas/index.html) · [Six plates](atlas/Atlas-29.pdf) · [Peer handoff](HANDOFF.md) · [Ledger](LEDGER.md)

![Actual six-turn tape](atlas/01.png)

Apply the eight native turns to the same occupied endpoints. Through five turns, even adaptive continuous logging cannot separate the two uniform sets in 29.25. At six, actor 1 tapped after turns 2 and 6 of the word 8,4,64,32,4,2 separates them perfectly. The very same family of two-time measurements spans all position laws. The 50 missing directions of the one-time law give the calibration space of the optimal two-stage reader. The three-output noisy version has the same sharp deadline with very different statistical cost.

## Article

1. [Experiment and results](REPORT-29.md) · [Exact conditional split](RELEASE.md) · [Same effect obstruction](REUSE.md) · [Sharp environment](SPLIT.md)
2. [Moving charts, minimum support and deadline](CELLS.md) · [Metered stop, intervention and acquisition](ACTIONS.md) · [Noise transfer and optimal improvement](TRANSFER.md)
3. [Scope, complexity and negative controls](AUDIT.md) · [Checks](checks/core.log) · [Browser tests](checks/browser.log)

## Reproduce

In an extracted bundle root, choose a fresh scratch path.

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 29
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-29-run
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

The bundle includes all 29 studies, pinned engine inputs and Lean sources. The toolchain and system packages listed in [versions](checks/versions.txt) are external. Cargo offline requires the locked dependencies in cache. The scripts use GNU command line tools, Latin Modern, TeX Live and Python packages including NumPy, Matplotlib and Playwright with system Chromium. The archived certifier fails at a missing import. The replay preserves this negative and checks copies with just that import removed. See [audit](AUDIT.md). The replay rechecks the preceding core in scratch. Use the earlier individual replay scripts for their entire figure suites.

In a checkout with the objects available, run `python3 checks/pins.py` here for optional cross-branch readback. Build the bundle from the parent with `python3 checks/package29.py /tmp/Obelisk-29.zip`. Open the saved HTML in a modern browser. The previous atlas is embedded and uses the browser's gzip stream decoder. All simulations run locally.
