# Proof status, provenance and replay

[Overview](README.md) · [Exact run log](evidence/replay.txt) · [Digests](SHA256SUMS)

## Scope

* [Split](Split.md) and [Noise](Noise.md) are written proofs. [Grid.lean](Grid.lean) checks the general odd-translation collapse used in the two-grid proof, the terminal numerical amortization inequality and two bit identities. The inverse injection, product encoding and probabilistic stack analysis are written steps. [checks.py](checks.py) runs the exact recurrences to rank 64, tests all 4,936 unordered frames in ranks 4–8, larger examples, all odd 4 by 4 arrays and 18 bounded-error scenarios. The latter are controls. Error exponents come from the proof.
* [Excess](Excess.md) separates three scalar models. [excess.py](excess.py) computes the full native menu and exact decision-tree minima. [Contact](Contact.md) specifies the supply assumptions. [drift.py](drift.py) recomputes the full positive orbit, 37 forced alternatives and the three remaining covers, then checks all ordered pairs. [active.py](active.py) compares the current tagged data to independent arithmetic.
* [native.py](native.py) uses the interpreter's returned comparison bits for the next choice. It checks source hashes, replays all shots of each experiment together in a single expression program, and verifies every clean bit externally after the policy ends. The 16 programs are read fixtures without theorem judgments. Passing status means exact checked reads and expected control outcomes. It does not assert that a physical device executed them. No native compiler change, guessed port identity, or decoder access to hidden actor lists is involved.
* [browser.py](browser.py) runs headless Chromium offline, including each of the 40 essential examples and width checks in both themes. [render.py](render.py) regenerates the five PNG and SVG pairs and embeds all six JSON tables into [the explorer](index.html). The positions in the two contact graphs are a drawing convention.
* The Lean builds printed in [the log](evidence/replay.txt) use no admissions. Printed dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`. The OBL file verifies its abstract centre, collision and counting claims. Neither the full noisy theorem nor all of the finite enumerations have been formalized.

## Inputs

The source folder contains selected exact files from the following pinned revisions. Sibling links inside imported reports refer to their original directories.

| Upstream | Replayed material |
|---|---|
| [6908bc54](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier) | Quadratic-acquisition.md, original quadratic-check.mjs and output |
| [1cb81ff8](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier) | Certification-gap.md, original certification-check.mjs and output |
| [c8ae8895](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse) | SHARP.md, ACQUIRE.md, STRUCTURE.md, FOUR.md, Audit.lean, gap.py, helpers, JSON and log |
| [2f48a454](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2f48a454d78be135d4ee97a03005bf77e42b0e82/new/correspondences/05) | Product-code implementation `codes.py` |
| [1b55ff4a](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1b55ff4aff1cacda7c334b8e086d3852c6af5b1e/new/relational-origin/resident) | Contact.lean |
| [6f95c3d9](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity) | Parent Reuse.lean and source/model.py |

The native sources are the unchanged interpreter and core stand-in at `d92abba426b55635cc47e15e88d22c280556e9bf`. [native-build.sh](native-build.sh) checks the exact two tree IDs. The standalone ZIP includes both source trees. The archive and research subtree have separate SHA-256 manifests. External compilers, Cargo registry dependencies, Mathlib, fonts and Python packages are dependencies of replay.

## Environment and commands

Tested on Linux x86-64, Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Cargo and Rust 1.90.0, Node 24.22.3, Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8 with DejaVu fonts, Playwright 1.62.0 and Chromium 156.0.8078.79. Keep assertions enabled. Set `CHROMIUM` for an executable other than `/usr/bin/chromium`. Matching versions matter for byte-identical graphics and run logs.

Run from this directory. If the pinned Mathlib tree and its imported modules are already built, export its absolute path as `M` and skip the two Mathlib lines. [mathlib.sh](mathlib.sh) uses a new checkout and the official cache for just the imports in Audit.lean.

```bash
set -euo pipefail
tmp=$(mktemp -d)
sha256sum --quiet -c SHA256SUMS
bash mathlib.sh "$tmp/mathlib"
export M="$tmp/mathlib"
if test -f BUNDLE.sha256; then
    sha256sum --quiet -c BUNDLE.sha256
    (cd compiler/w/fundamental/rust && cargo build --release --locked)
    export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
else
    bash native-build.sh "$tmp/engine"
    export B="$tmp/engine/w/fundamental/rust/target/release/obelisk-lang"
fi
bash replay.sh > "$tmp/log"
diff -u evidence/replay.txt "$tmp/log"
```

A full pass exits zero and ends with `Replay complete`. The two fast upstream checks need only Node.

```bash
node source/packet/quadratic-check.mjs | diff -u source/packet/quadratic-checks.json -
node source/packet/certification-check.mjs | diff -u source/packet/certification-checks.json -
```

For a standalone archive from a repository with both pinned native trees available, run `python3 bundle.py "$tmp/Obelisk-quadratic.zip"`. The archive is built from committed HEAD. The source file regenerators accept `--write` for explicit fixture updates. The ordinary replay compares the committed programs and uses temporary outputs.
