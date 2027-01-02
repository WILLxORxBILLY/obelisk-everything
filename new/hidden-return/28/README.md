# 28 · What a second gate costs

[29-page report](Report-28.pdf) · [Offline laboratory](atlas/index.html) · [Mathematical plates](atlas/Atlas-28.pdf) · [Evidence](LEDGER.md) · [Handoff](HANDOFF.md) · [27](../27/README.md)

**120 quantum dimensions, 512 classical points with a paid seed, 768 with a deterministic start.** These minima refer to exactly one charged write, all shared turns and the original panel or one late asymmetric BM-010 alternative, with closed dynamics before the one terminal read. Open dynamics after switching change the price. The additional menu forces a triple-incidence obstruction on classical carriers and fits inside the quantum writer.

![Closed one-write prices](atlas/01.png)

[Contract and actual repair](REPORT-28.md) · [Forced Gram and exact aperture](FRAME.md) · [Price proof](PRICE.md) · [Endpoint rigidity](PORTS.md) · [BM-010 and rational height](DESIGN.md) · [Execution and Integration 30](AUDIT.md).

For every fixed $k$, the damped reflection problem at integer $m\ge k$ now reduces to finitely many algebraic decisions. The v6 rule is necessary near both ends. No universal middle classification is claimed. At the asymmetric design the two one-letter centers both fail at length two, with the exact all-word peak at ABAB or BABA. The continuing optimum and the general rational Fibonacci height remain open.

## Using the viewer

Open `atlas/index.html` locally. The previous laboratory is embedded and uses DecompressionStream. The viewer opens on the Z witness. Scrub, append gates or reverse the word, then rotate the plot. The first two coordinates are mean responses and the third is the number of commands. “All words” loads each extremizing history with its witness axis. The charged frame tab tests feasibility at the identity cut. Polygon controls are independent angle experiments. The browser uses floating point for display. Use [frame data](data/frame.json) and [integer envelopes](data/design.json) to audit the plotted claims.

| Plate | Files |
|---|---|
| One-write cost | [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| Fourier aperture | [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| Triple obstruction | [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| All words | [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| Regular placements | [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| Sector comparison | [PNG](atlas/06.png) · [SVG](atlas/06.svg) |

## Replay

The release ZIP root contains Reports 01–28, pinned engine and support sources under `inputs`, `PUBLICATION.txt` and `BUNDLE.sha256`. Extract it and from its root run the following in a disposable copy with a fresh absolute scratch path.

    sha256sum --quiet -c BUNDLE.sha256
    sha256sum --quiet -c SHA256SUMS
    cd 28
    CARGO_NET_OFFLINE=true sh replay.sh /tmp/obelisk-28-run
    cd ..
    sha256sum --quiet -c BUNDLE.sha256

The checked environment uses Lean 4.36.0, Rust and Cargo with the locked crates cached, Python 3 with NumPy, Matplotlib and Playwright, Chromium, Node, Pandoc, XeLaTeX, Latin Modern, DejaVu and Poppler. See [tool versions](checks/versions.txt). Offline HTML does not require these build dependencies. Graphics, PDF, logs and their bytes may vary by tool version. The script checks the original manifest before and after regeneration. It also runs the Report 27 core in scratch. Sources for older reports remain unchanged.

From a repository checkout with all pinned commits, optionally run `python3 checks/pins.py` in this folder. Package from its parent with `python3 checks/package28.py /tmp/Obelisk-28.zip`. The ZIP does not vendor external toolchains or crates. The [native adaptation](checks/cert.sh) preserves two raw failures and checks separate copies with one import removed.
