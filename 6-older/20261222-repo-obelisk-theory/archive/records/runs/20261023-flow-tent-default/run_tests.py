# SPDX-License-Identifier: MIT
"""Run package tests with the standard library only, against this checkout's package/src.

    python3 records/runs/20261023-flow-tent-default/run_tests.py [test_module ...]

With no arguments: the three new modules (test_regions, test_flow, test_flow_world).
``all`` runs every package/tests/test_*.py that can import without the install
(numpy/scipy-dependent and installed-package tests fail or skip as they do).
Set OBELISK_LONG=1 for the full-resolution checks.
"""
import os
import sys
import unittest

import _load  # noqa: F401  (registers package/src/obelisk without its __init__)

TESTS = os.path.abspath(os.path.join(_load.HERE, "..", "..", "..", "package", "tests"))
sys.path.insert(0, TESTS)
names = sys.argv[1:] or ["test_regions", "test_flow", "test_flow_world"]
if names == ["all"]:
    names = sorted(f[:-3] for f in os.listdir(TESTS) if f.startswith("test_") and f.endswith(".py"))
suite = unittest.TestSuite()
loader = unittest.TestLoader()
for name in names:
    try:
        suite.addTests(loader.loadTestsFromName(name))
    except Exception as exc:  # report an import failure as a failure, not a crash
        suite.addTest(unittest.FunctionTestCase(lambda exc=exc: (_ for _ in ()).throw(exc), description=f"import {name}"))
result = unittest.TextTestRunner(verbosity=2).run(suite)
sys.exit(0 if result.wasSuccessful() else 1)
