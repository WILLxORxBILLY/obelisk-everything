"""Command-line entry point. Diagnostics contain static codes, never raw exceptions."""
import argparse
import json
import sys

from .client import prepare, execute
from .render import branding, render_docs
from .safety import ToolError, output_preflight, read_example, write_outputs


class SafeParser(argparse.ArgumentParser):
    def error(self, message):
        # argparse's default message echoes arbitrary arguments, possibly credentials.
        raise ToolError("invalid_arguments_use_help")


def parser():
    root = SafeParser(description="Optional public-source research tooling; not Obelisk theory authority. No account creation or publishing.")
    commands = root.add_subparsers(dest="command", required=True, parser_class=SafeParser)
    for name, help_text in (("research", "Question to structured sourced JSON"), ("ground", "One fresh public page to Markdown evidence"), ("repo-docs", "Public GitHub URL to a local draft documentation site")):
        sub = commands.add_parser(name, help=help_text)
        if name == "research":
            sub.add_argument("task", help="Public question only, at most 2000 characters; never paste private text or secrets")
            sub.add_argument("--example-json", help="Local JSON example object, NOT JSON Schema; this shape is sent to Context")
        else:
            sub.add_argument("url", help="Public HTTP(S) page, or https://github.com/owner/repo; no credentials, query, fragment or IP literals")
        if name != "ground":
            sub.add_argument("--mode", choices=("fast", "ultra"), required=True, help="Explicit choice: 10 or 100 nominal credits")
        sub.add_argument("--authorize-credits", type=float, help="Explicit per-command nominal credit budget; NOT an invoice cap")
        sub.add_argument("--public-inputs-confirmed", action="store_true", help="Confirm the question, URLs and example contain only public information and no secrets")
        sub.add_argument("--dry-run", action="store_true", help="Show request plan and nominal costs; no key needed, no networking or output writes")
        sub.add_argument("--output-dir", help="Local directory for artifacts; required except for dry-run")
        sub.add_argument("--overwrite", action="store_true", help="Explicitly replace existing generated files (never symlinks/secret paths)")
        if name == "repo-docs":
            sub.add_argument("--brand", default="Public repository")
            sub.add_argument("--title", default="Draft documentation")
            sub.add_argument("--accent", default="#3158a8", help="Six-digit hex color, e.g. #3158a8")
    return root


def main(argv=None, *, _env=None, _env_file=None, _transport=None, _github_transport=None):
    try:
        args = parser().parse_args(argv)
        example = read_example(args.example_json) if getattr(args, "example_json", None) else None
        plan = prepare(args.command, task=getattr(args, "task", None), url=getattr(args, "url", None), mode=getattr(args, "mode", None), example=example)
        names = ["source.json", "index.html"] if args.command == "repo-docs" else (["evidence.json", "evidence.md"] if args.command == "ground" else ["answer.json"])
        if args.command == "repo-docs":
            branding(args.brand, args.title, args.accent)
        if not args.dry_run:
            if not args.output_dir:
                raise ToolError("output_directory_required")
            output_preflight(args.output_dir, names, args.overwrite)
        result = execute(plan, authorize_credits=args.authorize_credits, public_inputs_confirmed=args.public_inputs_confirmed,
                         dry_run=args.dry_run, env=_env, env_file=_env_file, _transport=_transport, _github_transport=_github_transport)
        if args.dry_run:
            print(json.dumps(result, ensure_ascii=True, allow_nan=False, indent=2))
            return 0
        files = {names[0]: json.dumps(result, ensure_ascii=True, allow_nan=False, indent=2) + "\n"}
        if args.command == "ground":
            files["evidence.md"] = result["markdown"] if result["markdown"] is not None else ""
        if args.command == "repo-docs":
            files["index.html"] = render_docs(result, brand=args.brand, title=args.title, accent=args.accent)
        write_outputs(args.output_dir, files, args.overwrite)
        print(json.dumps({"status": result["state"], "files": names, "provenance": result["provenance"], "partial": result["partial"]}, ensure_ascii=True, allow_nan=False))
        return 3 if result["state"] == "output_error" else 0
    except ToolError as error:
        print(json.dumps({"error": error.code, **error.metadata}, ensure_ascii=True, allow_nan=False), file=sys.stderr)
        return 2
    except Exception:
        # Includes filesystem, malformed payload and dependency errors. Do not echo exception text.
        print('{"error":"local_or_dependency_failure"}', file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
