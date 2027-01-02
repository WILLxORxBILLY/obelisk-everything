# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

"""Command line for lean-vacuity-guard."""

from __future__ import annotations

import argparse
import sys

from lean_vacuity_guard.audit import audit, dumps
from lean_vacuity_guard.comparator import emit
from lean_vacuity_guard.errors import UsageError
from lean_vacuity_guard.version import __version__


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="lean-vacuity-guard",
        description="Audit LLM-produced Lean formalizations for vacuous patterns.",
    )
    parser.add_argument("--version", action="version", version=__version__)
    sub = parser.add_subparsers(dest="cmd", required=True)

    audit_cmd = sub.add_parser("audit", help="scan Lean sources and write JSON to stdout")
    audit_cmd.add_argument("path", help="file or directory of .lean sources and export graphs")
    audit_cmd.add_argument("--baseline", help="axiom-footprint baseline JSON")
    audit_cmd.add_argument(
        "--olean-export",
        action="store_true",
        help="invoke lean --run lean/ExportDecls.lean and consume its stdout",
    )

    comp = sub.add_parser("comparator", help="write a challenge/solution harness")
    comp.add_argument("--out", required=True, help="output directory")
    comp.add_argument("--name", required=True, help="Lean identifier used as the namespace")
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    try:
        args = parser.parse_args(argv)
    except SystemExit as exc:
        code = exc.code
        return code if isinstance(code, int) else 2
    try:
        if args.cmd == "audit":
            report = audit(args.path, baseline=args.baseline, olean_export=args.olean_export)
            sys.stdout.write(dumps(report))
            return 1 if report["findings"] else 0
        if args.cmd == "comparator":
            emit(args.out, args.name)
            return 0
    except UsageError as exc:
        sys.stderr.write(f"error: {exc}\n")
        return 2
    sys.stderr.write("error: unknown command\n")
    return 2
