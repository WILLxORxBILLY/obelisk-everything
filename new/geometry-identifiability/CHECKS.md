# Verification and replay

[Proof](README.md) · [Run ledger](evidence/replay.txt) · [Full catalogue search](evidence/atlas.txt) · [Adaptive lower-bound search](evidence/search.txt) · [Project digests](SHA256SUMS)

## Reproduce

Use Python 3.12.14 with asserts enabled, NumPy 2.3.5, Lean 4.36.0, Rust and Cargo 1.90.0. The plot and browser passes used Matplotlib 3.10.8 with DejaVu Sans, Playwright 1.62.0 and Chromium 156.0.8078.79 at `/usr/bin/chromium`. Override `CHROMIUM` as needed. Full search additionally used NetworkX 3.5 and pynauty 2.8.8.1. The bundle includes the project and the two compiler source trees, with Cargo's lockfile. Toolchains, third-party packages and browser are external.

From the extracted `Obelisk-geometry` directory run

```bash
set -euo pipefail
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
(cd compiler/w/fundamental/rust && cargo build --locked)
export B="$PWD/compiler/w/fundamental/rust/target/debug/obelisk-lang"
work=$(mktemp -d)
bash replay.sh > "$work/run.txt"
diff -u evidence/replay.txt "$work/run.txt"
```

For repository checkout instead, from `new/geometry-identifiability` run

```bash
set -euo pipefail
sha256sum --quiet -c SHA256SUMS
work=$(mktemp -d)
bash native-build.sh "$work/build" "$(git rev-parse --show-toplevel)"
export B="$work/build/w/fundamental/rust/target/debug/obelisk-lang"
bash replay.sh > "$work/run.txt"
diff -u evidence/replay.txt "$work/run.txt"
```

`FULL=1 bash replay.sh` also reruns the catalogue generator and adaptive lower-bound search, comparing both search ledgers, the tables and the decision trees. It prints one additional success line. The equivalent individual commands for these slower searches are `python3 atlas.py` and `python3 -u adaptive.py` in a scratch copy. Version-dependent representative ordering and figure rendering can change bytes. `CHECK_UI=0 CHECK_PLATES=0 bash replay.sh` omits the browser and artwork passes only. The laboratory is a standalone offline HTML file. Open the downloaded file directly.

## What the checks establish

All listed proofs, searches and controls completed locally with exit 0. Flipped controls deliberately fail their first judgment. See the logs above for the exact counts, versions and axiom output.

* `lean Geometry.lean` uses Std. Thirteen printed results cover transport of positive closure, reversible replacement, separation, conditional edge coverage, support locality, quadratic transport and uniqueness, deterministic aliasing, release, cancellation of endpoint flips, the five-site radical, its concrete sum and the missing-center obstruction. Seven have no axioms, three use `propext` and `Quot.sound` and three also use `Classical.choice`. There are no placeholders, project axioms or Mathlib imports. This formalizes the logical and algebraic steps. The geometry classifications, longer proofs, prices and finite searches are written or executable results with their assumptions given separately.
* `python3 native_gen.py` regenerates in memory. `python3 native_check.py "$B"` calls `check` and `run` for each source, checks source digests, verdict sequence and outcomes, then flips an actual first judgment and checks its failure. There are 78 judgments across three new trials and 26 across four source controls. Frames verifies the three tables, an alternate generating branch, a dual cube and two preparations of the path sum. Transport tests the two matching products, moving and frozen references, blank information and the pure braid. EvenRow tests the two directions of synthesis on a core with four pendants. Locality, graph enumeration, routing and restoration of profile identities beyond the tested reads have separate proofs. No physical sensor is furnished by the interpreter.
* `python3 check.py` independently checks the census by color-preserving permutations, labelled mass and seed orbits. It also constructs the shared frames, audits all 12,870 subsets of the cube-local axes, tests 130,560 quadratic updates, and checks $A^2=I$ for odd cubes through dimension seven. `python3 growth.py` tests even-row families through sixteen sites and the full-fibre pair obstruction.
* `python3 pins.py` checks all remaining triples at the five authentic sites, every retained lift, local-axis certificates and the 90 token tables. `python3 probes.py` optimizes fixed mixed panels. The default replay also follows both adaptive policies on every one of the 51,240 numbered trials. Rechecking successful policies alone gives upper bounds. The slower search excludes the next smaller depths. Symmetry reductions use actual permutations, with no probabilistic fingerprinting.
* `python3 plates.py` rebuilds both PNG and SVG pairs and `index.html` from exact records. `python3 browser_check.py` loads this file offline, checks 40 viewport/theme/panel combinations, SVG text extents, all 25 shared-site probes, 120 filtered arrangements, all single-link filters, policy paths, prices and page errors. The full Python policy replay is independent of these sample browser paths.

## Source boundary

Continuation of [2f48b453](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2f48b453b4edbb04413d2e150b329df182f49ff0/new/network-holonomy). The four original native controls are byte copies of [ELLIS sixtyfirst](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ee46176c8ecbf04edf3984860e5762fbcd5de1ec/framework-20261223/checks/ellis/obl/sixtyfirst) and [Pasting Orbit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b210aa4890974013868f12fdad27beca30f28cc6/new/paper-frontier/02/Orbit.obl). The original ELLIS note, its reviewed line-1 correction, Pasting B1–B3, Origin 31 and Observer 31–32 are linked where used. No wholesale verification of those other papers is claimed.

The interpreter is the [collected language source](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust) at tree `fb4005dcd47245e9395014c049f1dfdba70d6698` with the archive's [stand-in for the unavailable original core](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/obl-20261223/obl/obelisk-core-stand-in) at tree `d3fa6b7f50383c662c439463be8903eea9ac8aa5`. Both are pinned at `d92abba426b55635cc47e15e88d22c280556e9bf`. No changes to the foundations or historical files are required. No external priority claim is made.
