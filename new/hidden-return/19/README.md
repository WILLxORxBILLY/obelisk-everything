# Hidden return 19 · Which history returned?

[29-page report](Report-19.pdf) · [Overview and contract](REPORT-19.md) · [Interactive atlas](atlas/index.html) · [Six plates](atlas/Atlas-19.pdf) · [Evidence](LEDGER.md) · [Series](../README.md)

A first encounter on input 1 sends both transports to 96. Reusing that signal sends it to 1 or 589. The next clean numerical query after two advances is 9. At what price can a single reversible controller meet all three obligations?

| Proof | Sharp distinction | Offline experiment |
|---|---|---|
| [A · Live transport](TRANSPORT.md) | 348 physical points, 1,300 reachable pairs, four alternatives at a single point | Compare the two lifts at 1. Scrub the same call through its inverse. |
| [B · What the public sees](DISCLOSURE.md) | All 17 repaired labels lift. No blind projection after two full steps passes. | Compare disclosure on record 10 with one advancing source slide. |
| [C · Actual service](SERVICE.md) | A promised nine-event cap costs 256 states. Enforcing it costs 448. | Compare a missing role, a blocked event and a complete roster four extra ticks later. |
| [D · Actual order](HISTORY.md) | Exact phase plus history costs 15 times the largest history class modulo two or eight. | In Chronology, set the attempt cap to three. Compare the signals held at the cut. |

Open `atlas/index.html` directly. Its six views share the installed data and controls. Private values and playback time are exposed to the experimenter. The physical controller receives only declared signals. These diagrams use register and sequence coordinates. No spatial embedding or physical attachment is inferred.

The native mounted read restores its ingress. The continuing task separately commands an advance on success. With no such command one cannot infer that time, movement or a further visit occurred. See the [evidence boundary](LEDGER.md) for capture, custody and authority assumptions.

## Complete replay

Extract in a clean directory and work in the extracted `Obelisk-19`. Pass a fresh absolute scratch path outside that directory.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 19
sha256sum --quiet -c SHA256SUMS
CARGO_NET_OFFLINE=true sh replay.sh "$PWD/../../fresh-19"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Replay](replay.sh) · [Packaging](../checks/package19.py) · [Pinned commits and blobs](checks/sources.log). Linux with Python 3.12.14, [common requirements](../requirements.txt), [SymPy](../16/requirements.txt), Chromium 156, Node 24.22.3, Rust and Cargo 1.91.1, Lean 4.36.0, Pandoc, XeLaTeX with Latin Modern and [these packages](checks/report.sh), Poppler and shell tools. The archive supplies project sources, pinned historical compiler and Lean inputs. It does not bundle system toolchains or the locked Cargo cache needed for offline builds. Binary fonts, renderer versions and Lean installation paths in raw diagnostics can affect byte equality. The [ledger](LEDGER.md) distinguishes the archived certifier failure and successful separate checks. No prior study is edited by replay.
