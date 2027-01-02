# 33 · How much history can hide?

[19-page report](Report-33.pdf) · [Offline 3D atlas](atlas/index.html) · [Five plates](atlas/Atlas-33.pdf) · [Evidence](LEDGER.md) · [Handoff](HANDOFF.md)

**The unrestricted minimum remains 13–50.** The same detector on 135 singular differences is requested twice at contrast 1/15, through six total turns. A displacement is an actual arrival minus a fresh write at the correct destination.

| First step | Result |
|---|---|
| Pure writes with at most three incorrect destinations | [50 is exact](RAYS.md) even with arbitrary private gates. |
| Pure with displacement dimension at most one | Equality forces the original rays and gates, up to basis and phases. |
| Pure with dimension two | [Any cheaper solution needs four to seven incorrect destinations](AUDIT.md). |
| Mixed with blind displacement rank at most one and the restricted equations | [50 is exact](LOCAL.md). Only selected equations on the encoded blind image are needed. |
| Mixed with blind rank one and arbitrary gates | Below 50 some nontrivial spectral cut must leave at least 47 blind directions block diagonal. |

![Private correction carried under command 32 compared with a fresh write](atlas/01.png)

[The contract](REPORT-33.md) fixes stage choice, conditional delivery and acquisition resources. [Two explicit instruments](READER.md) achieve all horizons at 50 levels with nonzero private history. In the atlas inspect **Private history** after command 32 on position 6. Select **Undo pair** to restore the private density. Compare the all-word growth with the single trajectory. In **Local equations** choose a row of nullity three and see why it still fails. The last tab embeds Report 32 offline.

## Replay

In a complete extracted bundle enter `Obelisk-33` and run with a fresh absolute scratch path.

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 33
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-33-run
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

Studies 01–33 and pinned engine and Lean sources are included. Supply [the listed toolchain](checks/versions.txt), GNU tools, g++ with OpenMP, locked Cargo dependencies in cache, TeX Live with XeLaTeX, Latin Modern, Pandoc, Poppler, system Chromium, Playwright, NumPy, SymPy and Matplotlib. Rendering is toolchain-sensitive. The replay also runs Report 32 core in scratch. The historical missing import and isolated correction are documented in [33.18](AUDIT.md). See [core](checks/core.log) and [browser](checks/browser.log).

For the new numerical and graph proofs alone, run inside 33.

    export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
    python3 geometry.py && python3 sieve.py && python3 reader.py && python3 orbit.py
    g++ -O3 -std=c++17 -fopenmp checks/holes.cpp -o /tmp/holes33
    OMP_NUM_THREADS=4 /tmp/holes33
    rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/direct.rs -o /tmp/direct33
    /tmp/direct33
    lean -j1 -DwarningAsError=true proof/Slow.lean
