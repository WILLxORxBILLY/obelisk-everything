# Replaying Blueprint 14

From the extracted archive root verify `sha256sum -c --quiet SHA256SUMS`, then enter `new/blueprint-sparse`. An ordinary branch checkout with earlier studies also works. The bundle includes the frozen sources and archive receipts. Python 3.12 with assertions, Rust and Cargo 1.90, rustfmt, the pinned Rust dependencies, Lean 4.36.0, Bash and xz are external. The optional headless checks use Python Playwright and Chromium.

## Full native replay

```sh
set -eu
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
python3 -B ../blueprint-dec21/replay.py "$d/engine" > "$d/archive.tsv"
diff -u ../blueprint-dec21/evidence/archive.tsv "$d/archive.tsv"
python3 -Bu verify.py --engine "$d/engine" --browser
```

Omit `--browser` to skip browser checks. Use `--jobs 3` to run independent native samples concurrently if memory permits. The two bridge files are checked serially. [The interpreter log](evidence/recomputed.log) records all 24 runs and all 52 individually inverted assertions. The additional register-placement check has [a separate log](evidence/installed.log) and is now included by the combined verifier. The small programs are plain text. Decompress the larger programs before invoking the historical binary. For example,

```sh
exe="$d/engine/target/release/obelisk-lang"
"$exe" run native/Stop.obl
"$exe" run native/Act.obl
xz -dc native/Twin1.obl.xz > "$d/Twin1.obl"
"$exe" run "$d/Twin1.obl" > "$d/Twin1.json"
python3 -B placement.py "$d/linked.bin"
```

Each positive run requires exit 0, an exact input SHA-256, all judgments satisfied and equality of all scored readings. Replacing a single `prove` by `refute` must return 2 with precisely the corresponding judgment index rejected. The checker also verifies the readings on the inverted runs. Aggregate expected-word judgments use Force on a constant-zero case domain, so agreement means every residual bit is zero. This is a test of the observations. Force supplies no gate activation.

## Source and independent checks

```sh
python3 -Bu verify.py --receipts-only --browser
bash lean/verify.sh
bash moments/verify.sh
python3 -B visual/check.py --browser --snapshots "$d/screens"
```

Receipt mode rebuilds the tapes and programs byte for byte, checks stored fixtures, runs the Rust register tests, placement, Lean checks and visual tests. It does not invoke the historical interpreter. [The Lean index](lean/README.md) names the formal hypotheses and scope. The finite-field proof of uniqueness is parameterized. The native linker, type checker and physical trust boundary are not formalized in Lean.

## Evidence map

* [Single-contact log](evidence/native.log) gives sample, request, actor, observed site, receipt, private answer, next address, second changed site, second receipt, source bytes, scored bits, judgments, source digest, post-load instruction digest, expected-reading digest, peak slots, instructions and turns. The two twins, Wide, Off, Silent and Singular share the same executable instruction body.
* [Cut log](evidence/cuts.log) gives sample, bytes, turn and other word occurrences including tests, scored bits, judgments and source digest. [Generator](cuts.py) checks the stopping prefixes directly.
* [Other native programs](evidence/extra.log) give name, slots, commands, turns, paths, bytes, scored bits, judgments, source digest, post-delimiter digest, expected-reading digest and cumulative phase table. The paired terminal comparison cross-check is outside the profile commands.
* [Bridge log](evidence/bridge.log) gives private input, both receipts, bytes, scored bits, judgments, local slots, local directed paths, source digest, inserted-body digest and phase table. Both sources extend the pinned Blueprint 13 programs. Original inputs remain independent of the new checks.
* [Rust](evidence/rust.log) includes the 35,479-instruction decoder test over every promised two-site assignment. [Moment results](moments/checks.log) use an independent mathematical implementation. [Exact ranks](moments/ranks.tsv) give each support budget. [The schedule](evidence/ledger.json) records the sites' intermediate tap locations. [The atlas guide](visual/README.md) separates actual instruction replay from analytical counterfactuals.

