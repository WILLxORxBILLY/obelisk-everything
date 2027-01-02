# 31 · The price of a joint answer

[24-page report](Report-31.pdf) · [Interactive 3D atlas](atlas/index.html) · [Five plates](atlas/Atlas-31.pdf) · [Ledger](LEDGER.md) · [Handoff](HANDOFF.md)

![Exclusion for the proposed preparation family](atlas/05.png)

**The minimum with unrestricted private history is still open at 13–50 levels** for the 135 singular positions, one charged address, two separately addressed releases of contrast 1/15 and a budget of six total turns. The next obstruction is physical positivity. A width-35 model fits the entire tree linearly. Twenty-three prefixes force a hidden component of the product measurement that no physical instrument can deliver with these preparations at this contrast.

At weaker contrasts the same private history mechanism is a genuine mathematical quantum realization. The return probability stays 1/225 and no clock is added.

| First contrast | Second contrast | Result |
|---:|---:|---|
| 1/15 | 1/15 | Exact linear fit at 35, impossible on this family for every instrument |
| 1/3200 | 1/3200 | Both releases on 35 levels |
| 1/15 | 1/20000000 | Both releases on 35 levels |
| 1/6000000 | 1/15 | Both releases on 35 levels |

Read [protocol](REPORT-31.md), [interpolation](INTERPOLATE.md), [channel synthesis](POSITIVE.md), [norm certificates and obstruction](BOUNDS.md), [completion criterion](RELEASE.md), [verification and limits](AUDIT.md), [sharp seventh-turn obstruction](SEVENTH.md).

The offline atlas includes Report 30. Drag the projected frame, change the position or prefix, compare the arriving private matrix with a new write and inspect all nine joint probabilities. Try the requested contrast and both weak-answer alternatives. The rank tab opens each of the 23 prefixes. The matrix display uses rounded coordinates. The proof uses rational bounds.

## Replay

From the extracted ZIP root with a fresh absolute scratch directory run

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 31
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-31-run
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

The ZIP contains studies 01–31 and the pinned engine and module inputs. Use [these tool versions](checks/versions.txt) with GNU tools, a cached locked Cargo dependency set, TeX Live with XeLaTeX and Latin Modern, Pandoc, Poppler, NumPy, Matplotlib and Playwright with system Chromium. Exact figure bytes depend on the toolchain. The clean replay rebuilds the standalone engine, the preceding core and all new controls. To check just the mathematics run `python3 solver.py`, `python3 channel.py` and `python3 tomography.py` here. The archived certifier's missing import is preserved and tested. A separate copy with only that line removed is checked by Lean. See [audit](AUDIT.md), [core output](checks/core.log) and [browser output](checks/browser.log).

In a checkout containing the pinned commits run `python3 checks/pins.py` here. Build a complete archive from the clean study parent with `python3 checks/package31.py /tmp/Obelisk-31.zip`. Its publication file records the Git commit.
