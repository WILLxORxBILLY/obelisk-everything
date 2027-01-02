# Vacuum, Thermodynamics and Continuum

**An integer scan with exact interior derivatives after deterministic averaging.** The [animated atlas](atlas.html) runs offline in a browser. Download [the complete ZIP](vacuum-continuum.zip) for the sources, receipts, plates and pinned inputs.

For the declared mirror interface, cut $m$ separates $m(n-m)$ partner orbits. Three one-bin averages of the nearest held count divided by $n^2$ give $x(1-x)-1/(3n^2)$ on the interior. One missed pair can change the curvature at the stationary center from $-2$ to $0$. For a count error bounded by $E$, three boxes $r$ bins wide give sharp worst-case curvature error $4E/r^2$. A vanishing-width robust detector of this type exists exactly when $E=o(n^2)$.

![A missed pair and the two detectors](defect.svg)

1. [Crossings and convergence](CROSSINGS.md) derives the count, minimum repair, spline moment criterion, exact derivative bounds, countermodels and a measured generator contrast.
2. [Aperture, measure and dimensional ledgers](LEDGERS.md) gives a finite deterministic implementation and conditions for equal dwell. The finite staircase never acquires an ordinary nonzero slope between jumps.
3. [Conditional physics](PHYSICS.md) distinguishes positive energy from a modular state. It gives the support test, time and signal envelope, and an independently falsifiable null power balance. No hardware actuation, vacuum selection or gravitational dynamics is established.
4. [Source and claim ledger](SOURCES.md) and [sibling handoff](HANDOFF.md) record the version boundaries.

![Two different transport laws and state-dependent slopes](calibration.svg)

## Reproduction

Run from the extracted ZIP. The code replay uses Python 3.12.14 (standard library), Rust/Cargo 1.85.1 with locked dependencies, Bash, GNU coreutils and Lean 4.19.0 with Std. Cargo needs a registry connection or cached crates. The atlas itself has no external assets. To reproduce the visual tests use NumPy 2.3.5, Matplotlib 3.10.8, Playwright 1.62.0 and system Chromium (tested with 156). On installations where file navigation is blocked the headless test loads the same HTML string.

```sh
sha256sum -c MANIFEST.sha256
bash check.sh inputs check-out
python3 plates.py check-out
cmp defect.svg check-out/defect.svg
cmp calibration.svg check-out/calibration.svg
python3 test_atlas.py
python3 bundle.py inputs check-out/rebuilt.zip
```

From a repository checkout with the paid-return and entropy pins available, first run `bash stage.sh /path/to/empty-directory`. Use that directory in place of `inputs`. The stage script checks Rust source tree identity. `MANIFEST.sha256` is generated within the ZIP. The ZIP does not include itself. `bundle.py` uses a fixed file list and deterministic metadata.

[Replay.txt](Replay.txt) records the full gate, [Atlas-check.txt](Atlas-check.txt) the scripted viewport and animation tests. The two diagnostics about unmatched judgments are expected for `Broken.obl`, twice with exit 2. The positive run and gate exit 0. The 32-word Rust interpreter uses the archive's explicitly labeled compatibility crate for the missing original v8 dependency. The analytic results are hand proofs. [Cut.lean](Cut.lean) proves the F19 identity, three-cycle, signed increment, second difference, defect and one-bit separation without admitted goals.
