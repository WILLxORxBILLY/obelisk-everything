# Replaying Correspondences 02

From the extracted Obelisk-02 directory run the following with Python 3.10 or newer.

```sh
python3 -I replay.py
```

This uses only the standard library. It verifies the manifest, checks the Lean and native receipt structure, parses the five SVGs, reproduces all 28 weighted handle increments embedded in the interactive plate and regenerates [the exact transcript](tests.txt). It runs the following programs anew.

| Program | Scope |
|---|---|
| tests.py | All 256 launches, positive closure, binary frames and all alternating perturbations in dimensions 3–6, 4,489 subspace pairs, circuit controls, matching supports, spin sign budgets |
| reuse.py | Exact minima for common lanes through dimension five with fixed identity diagonal |
| moravec.py | Order-64 multiplication, normalized bar elimination, torus and genus-two counts, all 1,024 update products |
| native.py | Regenerate the native source and expected outputs in memory |
| joint.py | Exhaustive patch handle supports and all 67 + 2,825 flux subspaces in the two tariff examples |

## Additional checks used for this release

Set any combination of these environment variables to **absolute** paths before running replay.py. Unset variables skip only that external check. The offline run alone does not invoke Lean, compile Rust, execute the native interpreter or download source material.

* LEAN points to the Lean 4.24.0 executable. Coherence.lean imports Std only. Replay uses `--trust=0 -DwarningAsError=true` and compares [the axiom report](kernel.txt) for eleven results. These cover the selector, simultaneous equations, product identities, three-line counterexample, nonsplitting and binary carry cost, four-direction relation and invisible diagonals. The higher cohomology calculations, quantitative channel theorem and general completion arguments are prose proofs with separate finite controls.
* OBELISK points to obelisk-lang. With a clone containing the pinned Git objects, Rust and Cargo 1.90.0 and access to the locked crates or their cache, run `bash native-build.sh /absolute/fresh/directory /absolute/repository`. Use the printed B path. The script, copied unchanged from 1de3bbdb, verifies both trees at d92abba4, extracts them separately and uses the repository's **stand-in core**. Native replay checks all 18 judgments, 240 positions, program digest and a deliberately reversed demand. See [the receipt](native.txt). This is a finite controlled native experiment.
* REPO points to a Git clone with the commits and files in inputs.tsv. This checks the 41 primary Git inputs by object name and file hash. PAPERS points to the thirteen versioned pairs named ID.pdf and ID.src in papers.tsv. PRIOR points to the five PDFs named in prior.tsv. Source material is not redistributed here. The previous checkpoint provides the page and source navigation indexes.
* With Playwright for Python and Chromium on PATH run `python3 -B browser_test.py` in an isolated environment. It loads only the bundled HTML and checks two widths, all plane sizes and triple choices, the carry sequence, channel optima, joint costs, and serialized vector plates. The export comparison was made with Chromium. Other engines may serialize SVG differently. Open atlas.html locally for interactive use. The five SVG files are the default views.

The archive integrity list covers all packaged payload files except itself. Compare the archive digest to the independently supplied digest before unpacking. Receipt verification tests reproducibility for these inputs. It does not authenticate a physical sender or certify a mathematical proof outside the stated checks.
