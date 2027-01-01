# Reproduce Correspondences 13

Enter the directory `Obelisk-13` from the ZIP or `new/correspondences/13` from Git. Use Python 3.10+ with assertions enabled. The portable core has no network or repository requirements.

```sh
sha256sum --quiet -c SHA256SUMS
python3 -IB replay.py
```

The core verifies the manifest, compares the stored exact logs, reconstructs the atlas inputs, parses the vector plates, regenerates all 14 native source examples, and checks the source corpus digests. The additional checks below are opt-in and reported as skipped when absent. Use absolute paths. For a fresh interpreter build use [native-build.sh](native-build.sh) and the pinned d92abba source trees with Cargo dependencies. The archived core stand-in is explicit in that build.

```sh
export REPO=/absolute/path/to/obelisk-everything
bash native-build.sh /tmp/obelisk13-fresh "$REPO"
export OBELISK=/tmp/obelisk13-fresh/w/fundamental/rust/target/debug/obelisk-lang
export LEAN=/absolute/path/to/lean-4.24.0-linux/bin/lean
export NODE="$(command -v node)"
python3 -IB replay.py
python3 -IB atlas.py --browser
```

REPO requires all pinned history and blobs. BLOBS optionally names a separate bare repository holding the peer blobs. The input TSV records key, store, commit, path, Git blob and SHA-256. The Node checks reproduce the upstream eight-role entry JSON, terminal signed census and reference-fault JS output. The embedded JS is copied from g27 lines 34–55. The last command requires Python Playwright with Chromium available on PATH. It verifies the local HTML at two widths, 704 timing cases, 64 diagnostic outputs and 120 carrier paths, and matches the three SVG serializations. No hosted service is used. For deterministic re-packaging from clean sources use `python3 -IB package.py /tmp/Obelisk-Correspondences-13.zip`. The flat source directory and its generated manifest are included, excluding the release subdirectory.

## Verification coverage

| File | Coverage |
|---|---|
| [compose.py](compose.py) | 90,112 combinations of bank, eight initial signs, history and faults on either side of the read. Each runs five protocols. Two-block persistence, 2,112 actor substitutions and the 176 complete signed joint-carrier runs |
| [interval.py](interval.py) | 90,112 borrowed-axis cases, early versus last-transition faults, guarded-close finite controls |
| [repair.py](repair.py) | Both 16-role panels, 16,384 root-orientation and fault cases, the three-child alias, all histories factored through net sign |
| [carrier.py](carrier.py) | All 16 signed child choices, closed masks, shortest positive resets, adaptive trees and signed inverse checks |
| [native.py](native.py) | 352 ordinary and 352 opposite-judgment invocations. Actual `produce`, silent `turn` and `other`, guarded comparison, `read` selected signed inverses, original grade and sign checks |
| [borrow.py](borrow.py) | 352 ordinary and 352 inverted programs. Borrowed E after seven, late versus earlier intervention and the 212-crossing raw profile action |
| [decoder.py](decoder.py) | 64 ordinary and 64 inverted programs. Five measured product signs, binary diagnosis, selected repairs and inverse teardown. Covers all 32 syndromes per bank. The gate products here are unrolled from known valid words. Its `alias` pair tests the separate three-child control |
| [Return.lean](Return.lean) | 16 kernel statements on binary binding, calibration drift, alignment, residuals, repeats, guard bounds, incidence arithmetic and locator labels. The full operational and graph arguments are written proofs with separate exhaustive checks |

The language driver checks the exact source hash returned by the interpreter. It swaps every prove/refute judgment and requires every reversed claim to fail. The programs are value expressions. They retain diagnostics, evaluate alternative continuations, use signed input sections, and test the silent addition numerically. Their leaf occurrences are not physical role counts. In particular, `read([inverse,forward],bit)` selects a supplied word in the evaluator. It does not issue a physical command. The profile F19 action and the signed Python lift have separate checks. Scripts do not claim a native mutable junction, an automatic authenticated refusal, or a hardware read.

The Lean command is `lean --trust=0 -DwarningAsError=true Return.lean`. [kernel.txt](kernel.txt) records the exact axiom reports including propext, Quot.sound and Classical.choice where used. No admissions, external proof oracle or native reduction tactic is required.
