"""Read one JSON object from stdin or serve MCP through stdio."""

import argparse
import sys

from .boundary import MAX_REQUEST, Invalid, decode, encode, request
from .isolate import isolated


def main():
    parser = argparse.ArgumentParser(prog="obelisk-local")
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("serve", help="MCP on stdin/stdout")
    sub.add_parser("list", help="Show installed tool names and purposes")
    sub.add_parser("schema", help="Show JSON input schema").add_argument("tool")
    sub.add_parser("run", help='Read {"tool":..., "input":...} from stdin').add_argument(
        "tool", nargs="?", help="Optionally name a tool and put just its arguments on stdin"
    )
    sub.choices["run"].add_argument("--receipt", action="store_true")
    sub.choices["run"].add_argument("--expect", help="Require a matching replay SHA-256")
    args = parser.parse_args()
    try:
        if args.command == "serve":
            from .server import serve

            return serve()
        if args.command == "run":
            obj = decode(sys.stdin.buffer.read(MAX_REQUEST + 1))
            name, data = request(obj) if not args.tool else (args.tool, obj)
            output = isolated(name, data)
            from .repeat import digest

            stamp = digest(name, data, output)
            if args.expect is not None and args.expect != stamp:
                raise Invalid("Replay receipt mismatch.")
            if args.receipt:
                output = {"sha256": stamp, "runs": 2, "result": output}
        else:
            from .registry import TOOLS

            if args.command == "schema":
                if args.tool not in TOOLS:
                    raise Invalid("Unknown tool.")
                output = TOOLS[args.tool][1]
            else:
                output = {k: v[0] for k, v in TOOLS.items()}
        sys.stdout.buffer.write(encode(output) + b"\n")
    except Invalid as err:
        sys.stderr.buffer.write(encode({"error": str(err)}) + b"\n")
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
