# 27 · Where the ceiling breaks

[25-page report](Report-27.pdf) · [Offline atlas](atlas/index.html) · [Six plates](atlas/Atlas-27.pdf) · [Proof ledger](LEDGER.md) · [Previous result](../26/README.md)

**The arithmetic test now rules out every contracting signed reciprocal-integer scalar coding with finite local memory.** Two exact transcendental coefficients control the limiting errors of the target's palindromic approximations. They rule out the critical exponential rate as well as a band of competing rational updates with numerator growth. Rational scalar maps outside that band and general matrix series still require separate analysis.

![Forbidden intervals and two unresolved controls](atlas/01.png)

**A sharp size law for the location of the maximum.** With commuting linear parts on differences, rational spectra and exponential fading, a transcendental late maximum at the Fibonacci history requires four difference coordinates. Five classical states or three quantum levels suffice. Two explicit controls give a joint existence proof. Their peak heights both miss the required midpoint. Neither the existence nor the minimum dimension of a rational optimum is claimed.

**If there is any rational optimum**, a fixed-dimensional classical one can use a common replacement probability arbitrarily close to one. Complete replacement fails. The extra cost of turning a stable arithmetic witness into a positive classical optimizer is at most ten classical states above its coordinate count.

[Results and contract](REPORT-27.md) · [Contact proof](CONTACT.md) · [Sharp peak theorem](PEAK.md) · [Common refresh](COMPILER.md) · [Dimension and replay](AUDIT.md)

## Explore the atlas

Download the [single HTML file](atlas/index.html) and open it with a browser supporting DecompressionStream and BigInt. No network assets are needed. The displayed word cap is 48. The same prefix and cut drive all panels. The previous viewer is embedded.

| View | Try | Static reference |
|---|---|---|
| 3D switch | Load the extreme suffix, rotate and change one wait. The vertical coordinate is the signed quadratic, with the zero line in gold. | [PNG](atlas/03.png) · [SVG](atlas/03.svg) |
| Rational rates | Compare cancellation, height loss, phase gap and slow discounts. | [PNG](atlas/01.png) · [SVG](atlas/01.svg) |
| Two limits | Compare alternating subsequences and inspect their unreduced fractions. | [PNG](atlas/02.png) · [SVG](atlas/02.svg) |
| Smoothing | Change the reported branch, issue a move, try a wait and repair. | [PNG](atlas/05.png) · [SVG](atlas/05.svg) |
| Carriers | Toggle the reward offset and reverse the word to test order sensitivity. | [PNG](atlas/04.png) · [SVG](atlas/04.svg) |
| Proof overview | Contrast peak location with arithmetic calibration. | [PNG](atlas/06.png) · [SVG](atlas/06.svg) |

[Exact data](data/results.json) · [Contacts](data/contacts.csv) · [Switches](data/switch.csv) · [Browser checks](checks/browser.log)

## Replay

From the extracted Obelisk-27 directory, choose a fresh absolute scratch path.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 27
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-27"
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) builds the pinned engine and Lean inputs, reruns the previous core on scratch copies, then rebuilds this report's data, native certificates, plates, atlas and article. See [core log](checks/core.log) and [axiom inventory](proof/Contact.log). Both raw certification failures on the unavailable StandardComplexity import and one-import-adapted outputs are preserved.

For arithmetic alone use `python3 contact.py && python3 checks/independent.py`. In a checkout containing the source commits, `python3 checks/pins.py` checks the Git evidence. In the parent directory use `python3 checks/package27.py /absolute/path.zip` to regenerate the ZIP.

The toolchain matches [26](../26/README.md), including Lean 4.36.0, Rust 1.91.1 with a locked Cargo cache, Python 3.12 and [study packages](../requirements.txt), Node 24, Chromium, Pandoc, XeLaTeX, Latin Modern and Poppler. The bundle includes pinned project inputs. System packages, runtimes, browser and language caches are external. Exact render and compiler diagnostic hashes depend on matching versions and paths.
