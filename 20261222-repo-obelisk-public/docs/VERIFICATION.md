# Executed verification

Publication checks were executed on **2026-10-29**, macOS arm64, Python **3.13.13**, Node **26.12.0**, npm **11.20.0**, Lean **4.34.0**. These are measured local results, not a claim about unexecuted platforms or future CI.

## Python

```sh
.venv/bin/python -m pytest package/tests -q -rs
```

Result: **181 passed, 3 skipped, 38 subtests passed**, in 42.30 seconds. The skips are:

- One historical private approval-ledger assertion: that ledger is deliberately not in the public tree.
- Two expensive synthetic-flow descents enabled only by `OBELISK_LONG=1`.

The separate `OBELISK_LONG=1` run also completed: **183 passed, 1 skipped, 38 subtests passed**, in 502.61 seconds. Its only skip is the private approval-ledger assertion; both expensive descent tests passed. Standard package tests and the installed-resource regression passed. The historical monorepo record-integrity suite imports Canonicle's `oversight` modules; it is retained in the private source record, not represented as runnable standalone software here.

A wheel and source distribution were built with `python -m build package`. Each was installed into a separate clean virtual environment, with no runtime dependencies for the base calculator. Against each installed artifact:

```sh
python -m pytest package/tests/test_installed.py -q
```

Result for each: **10 passed, 5 subtests passed**. `obelisk window --example --output result.json` also ran successfully. The bundled example now physically resides under the installable package; it does not depend on a source-checkout fixture.

## Viewer

```sh
cd package/viewer
PYTHON=../../.venv/bin/python npm test
npm run build
npm run test:browser
npm run test:toolbar
npm run test:production
```

- Pure JavaScript and Python-parity suite: **12 passed**, no failures or skips.
- TypeScript and production build: **passed**. Vite reports a nonfatal Three.js chunk-size warning.
- Browser scenario/branch check: **19**, `errors: []`, `checks: passed`.
- Toolbar check: **19 scenarios**, `errors: []`.
- Built-app check: real pointer selection and saved-file round trip passed; no external network requests or page errors reported.

The inherited browser checker initially expected obsolete generic labels. It was corrected to check all current labels: `tent (shadow) gap`, `sector gap`, `sweep gap`; the real rerun passed. The checker was not replaced by a page-load-only test.

## Formal development

```sh
sh theory/proofs/reproduce.sh
```

Result: **exit 0**, including the preserved root build, explicit builds of later modules and **21 axiom-report invocations**. Lean was 4.34.0; Mathlib revision was `5ed2965256430c3649e86755f9576b54eca72435`. The local dependency source/cache was reused, and `lake exe cache get` found the pinned oleans available. **This was an Obelisk project rebuild, not a cold Mathlib compile or a fresh-network installation.** Local cache symlinks are ignored and are not repository payload.

Inherited Lean deprecation/linter warnings remain; exit 0 does not mean warning-free. Axiom reports expose kernel dependencies, while theorem parameters still carry their mathematical hypotheses. See the [domain guide](../theory/proofs/README.md).

## Limits

No new paid model calls or empirical experiments were run. Software tests do not establish measurement validity, empirical motion laws, theoretical adoption, or lifetime source completeness. GitHub Actions are supplied for repeatability; local results do not assert that a hosted run has completed. Historical failures and unexecuted work are not relabelled as passes.
