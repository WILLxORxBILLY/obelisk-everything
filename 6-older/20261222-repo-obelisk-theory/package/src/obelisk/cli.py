# SPDX-License-Identifier: MIT
"""ERA: current. Implements what the approved text states today: the State Law over one window, read from JSON,
theory/CURRENT-POSITION.md section 4, the State Law (lines 166 to 189, as of main 5b0c7141) and line 126.
Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. Citations below to theory/THEORY.md
are to it as it stood when the module was written; the approved text is theory/CURRENT-POSITION.md. The
current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this
module's group and evidence are in package/ERAS.json.

Command-line entry point for explicit-window calculations."""
from __future__ import annotations

import argparse
from collections.abc import Sequence
import json
from importlib.metadata import version
from importlib.resources import files
from pathlib import Path
import sys

from obelisk.window import InputError, assess

SCOPE = (
    "It calculates only from the values you supply. It does not read or measure text, "
    "select an axiom, or choose a normalization."
)


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="obelisk",
        description=(
            "Calculate one Obelisk window from explicitly supplied observations. "
            "The window command reads JSON input and writes a JSON result."
        ),
        epilog=SCOPE,
    )
    parser.add_argument("--version", action="version", version=f"%(prog)s {version('obelisk')}")
    commands = parser.add_subparsers(dest="command")
    window = commands.add_parser(
        "window",
        help="Calculate one window from explicit JSON observations.",
        description="Calculate one window from the explicit observations in a JSON file.",
        epilog=SCOPE,
    )
    source = window.add_mutually_exclusive_group(required=True)
    source.add_argument("--input", type=Path, help="JSON file of one explicit window.")
    source.add_argument(
        "--example",
        action="store_true",
        help="Use the packaged synthetic window fixture.",
    )
    window.add_argument("--output", type=Path, required=True, help="Where to write the JSON result.")
    args = parser.parse_args(argv)
    if args.command is None:
        parser.print_help()
        return 0
    return _run_window(args)


def _run_window(args: argparse.Namespace) -> int:
    try:
        text = _packaged_example() if args.example else args.input.read_text(encoding="utf-8")
        result = assess(json.loads(text))
        rendered = json.dumps(result, indent=2, allow_nan=False, ensure_ascii=False) + "\n"
        args.output.write_text(rendered, encoding="utf-8")
    except InputError as exc:
        return _invalid(exc.errors)
    except json.JSONDecodeError:
        return _invalid(["Input is not valid JSON."])
    except OSError as exc:
        return _invalid([f"Cannot read or write the window file: {exc.strerror or exc}"])
    return 0


def _packaged_example() -> str:
    return files("obelisk").joinpath("examples", "synthetic-window.json").read_text(encoding="utf-8")


def _invalid(errors: list[str]) -> int:
    print(json.dumps({"status": "invalid", "errors": errors}, indent=2), file=sys.stderr)
    return 1
