# 32 · Can one level be removed?

[19-page report](Report-32.pdf) · [Offline 3D atlas](atlas/index.html) · [Five plates](atlas/Atlas-32.pdf) · [Evidence](LEDGER.md) · [Handoff](HANDOFF.md)

![One exact turn and the first incorrect response](atlas/03.png)

**The minimum at six total turns with unrestricted private history remains 13–50.** The fixed detector is actor 1 on 135 singular differences. Both noisy releases have contrast 1/15 and return probability 1/225. The staged contract is unchanged.

| Design | Proved at that contrast |
|---|---|
| Arbitrary private device | Any physically invariant write mixture must have uniform weights at six. Any cheaper solution must grow its private differences through five layers. |
| Real one-dimensional deletion of the 50-frame | Impossible already at five, even with arbitrary new turn unitaries. |
| Specific balanced complex deletion with eight independent phase completions | Exact through one turn with two staged releases. Impossible through two turns for even the first answer. |
| Generic pure writes and gates in widths 13–49 | Two turns already span all traceless differences. This excludes a full-measure set while leaving exceptional designs open. |

Read [the contract](REPORT-32.md), [fixed mixtures, real exclusion and generic ranks](BALANCE.md), [the sharp complex example](COMPLEX.md) and [the verification limits](AUDIT.md). Drag the frame, vary the phase per command and use **Two answers → See a two-turn failure** to follow position 66 through 98 to 106. The archive tab includes Report 31.

## Exact replay

In an extraction of the complete ZIP enter the `Obelisk-32` folder. Use a fresh absolute scratch directory.

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 32
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-32-run
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

The ZIP contains studies 01–32 and pinned engine and Lean inputs. External [tool versions](checks/versions.txt), GNU tools, the locked Cargo dependencies in cache, TeX Live with XeLaTeX, Latin Modern, Pandoc, Poppler, system Chromium, Playwright, NumPy, SymPy and Matplotlib are required. Rendering is toolchain-sensitive. The script reruns Report 31's core and all new controls. The historical missing import is preserved and separately tested. See [core output](checks/core.log) and [browser log](checks/browser.log).

From this directory the mathematical checks alone are

    export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
    python3 balance.py
    python3 pencil.py
    python3 displace.py
    python3 one.py
    python3 generic.py
    rustc --edition 2021 -D warnings -C overflow-checks=yes -O checks/direct.rs -o /tmp/direct32
    /tmp/direct32

The checked-in rational solution is validated by direct integer products. Optional regeneration uses `python3 one.py --solve`. In a checkout containing the pinned commits run `python3 checks/pins.py` here. To package a clean publication commit run `python3 checks/package32.py /tmp/Obelisk-32.zip` from the parent directory.
