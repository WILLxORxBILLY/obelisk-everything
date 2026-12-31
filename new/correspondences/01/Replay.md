# Verification and limits

From an extracted copy run `python3 -I replay.py` with Python 3.10 or newer. This offline step verifies the payload manifest, SVG structure, source inventory and archival Lean output, then runs [our independent exact checks](checks.py) and compares stdout with [expected.txt](expected.txt). It does not install dependencies or recompile Lean. To verify the original 26 downloads as well, give the path to a directory of IDvN.pdf and IDvN.src files as the sole argument. The pinned digests are in [papers.tsv](papers.tsv). The text page digests refer to the original layout extraction and can vary by Poppler version.

Open [atlas.html](atlas.html) locally for three experiments. It has no external dependencies. Download the current vector plate from each view. To test the UI with Playwright for Python and Chromium available run `python3 browser_test.py` from this directory. The recorded browser run used the system Chromium in a disposable environment with inline local content. It tested the default SVG exports, widths 375 and 1060, three detector presets, every threshold for the two-block example, and both dense and edge cases through order eight. Use the browser sandbox appropriate for your own platform.

## Exact finite scope

* B tests the scalar pentagon on the chosen basis monomials at all inputs in dimensions three and four. It exhausts the 128 and 16,384 sign laws there, comparing inversion, successive kernels, direct periods and all continuation rows. The additional B6 test compares six-term and eight-term formulas at all 57,344 basis cases in dimension four.
* S compares breadth-first sums of decomposable wedges with alternating rank on all 64 and 32,768 records in dimensions four and six. It optimizes the two-block decision tree independently. S6 is a mathematical algorithm, with examples checked on the specified central families.
* M computes rational ranks from actual relation matrices at n = 3, 4, 5. It differentiates the monomials at the specified points over the rationals, including all 64 sign choices at n = 3. M5 counts the actual chosen test types through n = 8. No floating-point tolerance is used.
* E checks the classical perturbation on a rational grid and sums Weyl phases on all 256 matrix units at D = 16. Equality for the channel cost uses the proof in E2.

## Separate verification of Lempers v2

[Build output](lean.txt) · [Symbolic output](symbolic.txt) · [Exact arXiv source](https://arxiv.org/src/2612.39306v2)

The author-supplied project and extras manifests passed. A fresh build with three worker slots and two Lean threads per invocation, warnings as errors and trust level zero, exited successfully. All 176 project modules compiled and all three additional audits passed. The transcript contains 51 axiom reports, each contained in propext, Classical.choice and Quot.sound. These are the printed declarations, not a theorem about the toolchain. Mathlib used the pinned clean checkout and compiled dependencies from its official cache. Source and object hashes in the log are archival. Build order and compiled artifact hashes may differ on other machines.

The most direct check is Model24, Split24.finite_spec. Variables are indexed by Fin 3 × Fin 3, the product sum is over permutations, the pencil has independent constant and variable matrices, and the coefficient index includes all exponents of total degree at most six. The conclusion excludes this vector from the zero locus of the vanishing ideal of the size-six image and gives an exact size-seven witness. Degree ≤ 6 captures the full size-six determinant. Smaller pencils pad by identity. GridToPermanent derives a second statement through the grid classification using shared dependencies. The main exports also include Products20.disjoint_products and AllSupports.classification. The formal valuation route differs from the paper's prose in places (§9). These checks apply to the author's Lean propositions. None of B, S, M or E is claimed as a new Lean formalization.

To recompile separately, verify the source archive against the recorded SHA-256, extract to a clean directory and follow anc/Guide.txt with these pins. Review third-party code before running it.

| Component | Exact input |
|---|---|
| Lean | 4.24.0, 797c613eb9b6d4ec95db23e3e00af9ac6657f24b |
| Mathlib | f897ebcf72cd16f89ab4577d0c826cd14afaafc7 |
| Python for symbolic checks | 3.12.14 and SymPy 1.14.0 |

With Lean on PATH, MATHLIB pointing at that prepared checkout, and a fresh output name, run from anc in Bash.

```bash
set -eu
unset LEAN_PATH PYTHONOPTIMIZE
(cd project && python3 -IB check.py --check-only)
(cd extras && sha256sum -c SHA256SUMS)
(cd project && JOBS=3 python3 -IB check.py ../obj)
deps=$(cd "$MATHLIB" && lake env printenv LEAN_PATH)
resolved=$(python3 -c 'import os,sys;print(os.pathsep.join(os.path.abspath(os.path.join(os.environ["MATHLIB"],p)) for p in sys.argv[1].split(os.pathsep)))' "$deps")
export LEAN_PATH="$PWD/obj:$resolved"
(cd extras && for f in AuditChow AuditPoids GridToPermanent; do lean --trust=0 -DwarningAsError=true -j 2 "$f.lean" || exit 1; done)
(cd extras && python3 -I controle_semantique.py && python3 -B crosschecks.py)
```

## Other formalization

Maruyama and Seya cite [10.5281/zenodo.25150978](https://doi.org/10.5281/zenodo.25150978). DataCite metadata identifies this as software for the antecedent paper 2612.00624v1. The Zenodo record and API returned HTTP 403 here. I did not retrieve the software, match an export to 2612.37071v1 independently or rebuild it. The explicit size premise in the printed theorem remains material irrespective of the reported axiom list.
