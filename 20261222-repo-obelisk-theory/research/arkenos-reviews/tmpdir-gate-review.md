# Independent TMPDIR gate review — 2026-11-05

**Verdict: a clean-TMPDIR rerun is legitimate, not concealment of a managed-content-scanning defect.** The test has an absolute-path sensitivity; that test portability limitation remains real and unmodified. Confidence: high for this workspace and Python environment.

## Exact gate and original evidence

`tests/test_research.py:136–147`, `test_research.RepositoryTests.test_explicit_managed_artifact_exists_without_content_scan`, patches `Path.read_bytes` with:

```python
def canonical_read(path):
    self.assertNotIn('.arkenos', path.parts)
    return original(path)
```

Its intended property is **no content reads of managed artifacts**: it creates deliberately invalid `.arkenos` content and expects existence-only verification to pass. Its actual assertion checks **path location only**, across every component of the absolute filename, not contents or location relative to the synthetic repository. `TemporaryDirectory()` places that repository under TMPDIR. Thus even the canonical synthetic `README.md` trips the assertion when an ancestor is `.arkenos`; this is not evidence that managed content was read.

Ratchet's [repository-check.log](../runs/20261105-original-source-audit/repositories/repository-check.log) reports repository `passed`, no errors, tests return code 1, overall failed. Its linked [tests.log](../runs/20261105-original-source-audit/repositories/repository-check-runs/research-20261105T073024132568Z-bc914277/tests.log) explicitly records 42 tests, one failure (41 passes), at this exact assertion while reading synthetic `README.md`. The failing TMPDIR ancestor is `repositories/tmp`. His [helper](../runs/20261105-original-source-audit/repositories/run_repository_check.py) redirects only `runner.run_root`, not ROOT, verifier, or tests.

## Controlled reproductions

Evidence directory: [20261105-tmpdir-gate-review](../runs/20261105-tmpdir-gate-review/). Run from `/Users/will/obelisk-meridian-corral` using `/usr/bin/python3`:

```sh
base="$PWD/.arkenos/runs/20261105-tmpdir-gate-review"
TMPDIR="$base/scratch" python3 -B -m unittest discover -s tests -v > "$base/arkenos-tests.log" 2>&1
TMPDIR="$(getconf DARWIN_USER_TEMP_DIR)" python3 -B -m unittest discover -s tests -v > "$base/clean-tests.log" 2>&1
```

| Receipt arrangement | `.arkenos` scratch TMPDIR | macOS default TMPDIR |
|---|---|---|
| Direct suite logs | exit 1; 41 pass, 1 fail | exit 0; 42 pass |
| Same suite, stdout logs in own `repositories/` | exit 1; 41 pass, 1 fail | exit 0; 42 pass |
| Canonical check, receipt root redirected into own `repositories/check-runs/` | exit 1; 41 pass, 1 fail; repository passed | exit 0; 42 pass; repository passed |

The default macOS TMPDIR is `/var/folders/jw/shzwbz7172s02vdbtd1tnnyc0000gn/T/`, also the inherited TMPDIR. Every failure names the same test and `.arkenos` ancestor of synthetic `README.md`. All other tests pass. [Exact expanded commands](../runs/20261105-tmpdir-gate-review/commands.tsv), [exit codes/counts](../runs/20261105-tmpdir-gate-review/outcomes.tsv), [reproduction script](../runs/20261105-tmpdir-gate-review/reproduce.sh), and [receipt-redirect helper](../runs/20261105-tmpdir-gate-review/check_redirected.py) preserve the experiment. Source/test/verifier SHA-256 files before and after the four direct runs match (`source_diff_exit=0`).

**Causal scope:** changing TMPDIR alone flips the outcome at either fixed log location and with the receipt-root redirect held fixed. Redirecting stdout or runner receipts into `repositories/` does not independently cause the failure. Random temporary names and timing naturally differ; no source/test changes were made. Clean TMPDIR retains the test's protection against reads of the fixture's actual `.arkenos` subtree; it removes only the unrelated ancestor-name collision. This does not establish portability to arbitrary TMPDIR paths, broader theory validity, or inspection of optional external roots.

## Independent final check

`python3 tools/research.py check` ran under the inherited default macOS TMPDIR, without receipt-root redirection: **exit 0; 42 passed, 0 failed; repository passed, no errors**. [Final stdout](../runs/20261105-tmpdir-gate-review/final-check.log), [exit receipt](../runs/20261105-tmpdir-gate-review/final-check-exit.txt), and [sealed test log](../runs/research-20261105T073531482056Z-bbdf3c73/tests.log) provide the evidence. Final source/test/verifier hashes still match the pre-run hashes. Three optional external source roots remain explicitly uninspected; this check does not certify their contents.
