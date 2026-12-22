# Obelisk development targets.
#
# Both test suites use unittest, not pytest. tests/ is standard-library only;
# package/tests/ needs the project virtualenv because those tests import
# `obelisk`. See TESTING.md.

PY := package/.venv/bin/python3
SYS := python3

.PHONY: check test test-tools test-package verify lean pins

check: test verify

test: test-tools test-package

test-tools:
	$(SYS) -m unittest discover -s tests -p 'test_*.py'

test-package:
	cd package && PYTHONPATH="$(CURDIR)/package/src" ../$(PY) -m unittest discover -s tests -p 'test_*.py'

# tracker #214: check_governance.py fails when the approved text (CURRENT-POSITION, THEORY, RULES, APPROVALS) changed
# since the merge-base with main and no change record (theory/changes/TC-*) or new APPROVALS row changed with it.
# tracker #220: check_state_law.py fails when a State Law formula (V, its range, L3, its range, L2's range, V = 0 iff
# L3 = 0) in a companion document differs from theory/CURRENT-POSITION.md's; no pin, read from the approved text.
# tracker #236: check_ci_parity.py looks at three things GitHub checks on a push that these checks did not: whitespace
# in the commits not yet on the remote's main (the Architecture workflow's last step), platform path text in
# package/tests (the Package workflow also runs on Windows) and the workflow files themselves. It is not everything
# GitHub runs: the rest is seen only by waiting for GitHub after the push, which push_main.sh does (and is tested for).
verify:
	$(SYS) tools/verify_repository.py
	$(SYS) tools/operating_state.py check
	$(SYS) .github/scripts/check_governance.py
	$(SYS) -m unittest discover -s .github/scripts -p 'test_check_state_law.py'
	$(SYS) .github/scripts/check_state_law.py
	$(SYS) -m unittest discover -s .github/scripts -p 'test_check_baseline.py'
	$(SYS) -m unittest discover -s .github/scripts -p 'test_check_ci_parity.py'
	$(SYS) -m unittest discover -s .github/scripts -p 'test_push_main.py'
	$(SYS) .github/scripts/check_ci_parity.py

lean:
	@echo "Lean build is separate; see theory/proofs/REPRODUCTION.md"

# tracker #214: the one regenerate command. After an approved edit (theory text, an APPROVALS row, a new C- or TC-
# record, a new run folder), the files derived from them are brought up to date here and nowhere by hand: the
# missing index rows of the record READMEs, the claims register (theory/CLAIMS.jsonl, and theory/CLAIMS-refused.jsonl,
# the lines it will not register, by their words) and records/runs/INDEX.md.
# Deterministic; a second run changes nothing. It reads what git tracks, so `git add` new files first; the last step
# warns about the untracked files under theory/ and records/runs/ that it ignored.
pins:
	$(SYS) .github/scripts/record_indexes.py
	$(SYS) .github/scripts/claims_register.py build
	$(SYS) .github/scripts/records_index.py
	$(SYS) .github/scripts/untracked_warning.py

# tracker #229: the baseline check. Its tests run in `make check` (verify, last line); the check itself runs here and in
# check_all.py's `baseline` lane: a page that states the current model may not state a picture a ruling has ended
# (theory/superseded-pictures.json; records/HISTORY-CONVENTION.md says how history is kept); entry pages point to
# theory/current.md and theory/CURRENT-POSITION.md; CURRENT.md and STATUS.md's top are not older than the newest approval.
.PHONY: baseline
baseline:
	$(SYS) .github/scripts/check_baseline.py
