# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Auditor for vacuous patterns in LLM-produced Lean formalizations."""

from lean_vacuity_guard.audit import audit
from lean_vacuity_guard.errors import UsageError
from lean_vacuity_guard.version import __version__

__all__ = ["UsageError", "__version__", "audit"]
