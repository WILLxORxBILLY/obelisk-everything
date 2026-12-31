# Replay and evidence boundaries

[Overview](README.md) · [Recorded run](evidence/replay.txt) · [New axioms report](data/axioms.txt) · [Carried axioms report](data/parent.txt) · [Inventory](SHA256SUMS)

## Replay from the standalone archive

Extract the ZIP and enter `Obelisk-binding`. Open `index.html` locally for the laboratory. There are no external page resources. For the full check run

```bash
set -euo pipefail
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --locked)
export B="$PWD/compiler/w/fundamental/rust/target/debug/obelisk-lang"
tmp=$(mktemp -d)
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
```

The archive contains the research files, compiler source trees, lock file and commit ID. Rust, cached or downloadable Cargo dependencies, Python, Lean, the browser and third-party Python libraries remain external. The reference machine can build with `cargo build --offline --locked` from its populated Cargo cache.

## Replay from the full Git repository

Enter `new/site-binding`. Use a fresh build destination outside the checkout.

```bash
set -euo pipefail
sha256sum --quiet -c SHA256SUMS
tmp=$(mktemp -d)
bash native-build.sh "$tmp/build" "$(git rev-parse --show-toplevel)"
export B="$tmp/build/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > "$tmp/run"
diff -u evidence/replay.txt "$tmp/run"
python3 bundle.py "$tmp/Obelisk-binding.zip"
```

Use the published checkout for `bundle.py`. It archives the committed research directory at HEAD and two pinned trees. The reference local replay, including browser tests, exited 0. The recorded run uses x86-64 Linux, rustc and cargo 1.90.0, Lean 4.36.0 (Std), Python 3.12.14 with assertions enabled, NumPy 2.3.5, Matplotlib 3.10.8 with bundled DejaVu fonts, Playwright 1.62.0 and Chromium 156.0.8078.79 at `/usr/bin/chromium`. `CHROMIUM` can select a different executable. Versions affect the textual ledger and plotting bytes. `CHECK_UI=0` omits the final UI check for a headless numerical run. The reference run includes it.

## What each command establishes

* `lean -o "$tmp/Operational.olean" Operational.lean` and `LEAN_PATH="$tmp" lean Binding.lean` print 13 carried and 12 new theorem dependency reports. No proof holes, added axioms or native decision shortcuts. The only reported axioms are `propext`, `Quot.sound` and `Classical.choice`. The five-call sufficiency and detector checks use kernel reduction. The abstract sparse lemma assumes the stated cancellation property. Actual finite multiplication and the lower bounds are checked separately. Lean does not verify the compiler, issuer hardware, search programs or measurement premises.
* `python3 experiment.py "$B"` verifies the interpreter dictionary, two intended semantic errors, seven small fixtures including every judgment inverted separately, native source digests, 15 instrumented consumer executions and their 15 corresponding named replays. Each Contact source is regenerated and compared byte-for-byte after decompression. The two variants reuse the same Bound03 fixture. For an individual run use `xz -dc native/Contact03live.obl.xz > "$tmp/One.obl"` followed by `"$B" run "$tmp/One.obl"`. The optional `--write` flag on the Python driver regenerates fixtures. It is excluded from verification.
* `python3 audit.py` checks the isometry and all lifted turns, odd signature fibres, field codes including wrong-multiplicity controls, physical columns of actual completions, closure and ranks, hidden edge alternatives and exact separating panels. `python3 sweep.py` separately reinterprets masks as Gram tables, intersects response bitsets and prices per-lane tests by subspace. The support is common. The lower-bound algorithms differ. The kernel sufficiency proofs do not assume support enumeration.
* `python3 plates.py` rebuilds static PNG/SVG plates and standalone HTML from checked data. `python3 browser_check.py` runs offline at four widths and both light and dark preferences, checks rotation, sample changes, all actor menus against the data, three event histories, all 63 single codes, wrong-multiplicity examples and four hidden graphs. `replay.sh` executes all of the above, regenerating tables, plots and the laboratory in scratch and comparing bytes.

## Source pins

* [Operational geometry](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry) supplies `core.py`, `source/model.py`, `source/pins.tsv`, `Operational.lean` and `native-build.sh`. The graph masks use lexicographic pairs among eight indices, least significant first. [Network holonomy](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2f48b453/new/network-holonomy) requires persistent incidence identities before taking cycle signatures. This experiment tests the earlier identification step.
* [Ellis, sixty-first controls](https://github.com/WILLxORxBILLY/obelisk-everything/tree/720a5ae973593896881da964d0a1f45afcbed51c/framework-20261223/checks/ellis/obl/sixtyfirst) supply `S1_two_choices.obl`, `S2_cube_to_row.obl`, `S3_goes_in.obl`. [Entropy 28](https://github.com/WILLxORxBILLY/obelisk-everything/tree/89bbc4144e756157d0945c633e8afc4508d3f894/new/entropy-geometric-frontier-20261228/glue/native) supplies `Incidence.obl`. All four are byte-preserved.
* [Blueprint 13](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference) supplies the exact consumer emitter and `consumer/Cast.obl.reject`. The experiment appends instrumentation to unchanged live bodies. Only the two explicitly labelled negative controls replace the selected activation and restoration.
* [Interpreter base](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf) supplies the language tree `fb4005dcd47245e9395014c049f1dfdba70d6698` and the **stand-in core** `d3fa6b7f50383c662c439463be8903eea9ac8aa5`. The findings are interpreter-level witnesses on that pairing of sources. No hardware execution is represented.
* [Origin 24–27 and 38–39](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0d07df444ced0ffaed3a8c97741df224624d0d4d/new/relational-origin), [Observer 36](https://github.com/WILLxORxBILLY/obelisk-everything/tree/af835edcd5d77c8f40b5e3aa55c6f3404bbc94cd/new/observer-composition) and [entropy 29](https://github.com/WILLxORxBILLY/obelisk-everything/tree/eb7f28180f018e5e8b059053a69194e41912d9c4/new/entropy-geometric-frontier-20261228/receipt) inform the interpretation. Their complete proof suites are outside this replay.
