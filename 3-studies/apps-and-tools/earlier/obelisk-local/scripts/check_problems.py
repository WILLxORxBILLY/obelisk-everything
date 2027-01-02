"""Run every advertised new-input example through the installed MCP endpoint."""

import concurrent.futures
import hashlib
import json
import runpy
import subprocess
import sys
from pathlib import Path

from obelisk_local.native import JOBS
from obelisk_local.problems import routes

ROOT = Path(__file__).resolve().parents[1]


variant = runpy.run_path(str(ROOT / "scripts/check_variants.py"))["variant"]


def execute(ids):
    server = json.loads((ROOT / ".mcp.json").read_text())["mcpServers"]["obelisk"]
    with subprocess.Popen(
        [server["command"], *server["args"]], stdin=subprocess.PIPE, stdout=subprocess.PIPE, cwd="/"
    ) as proc:

        def send(method, params, index):
            request = {"jsonrpc": "2.0", "method": method, "params": params}
            if index is not None:
                request["id"] = index
            proc.stdin.write(json.dumps(request, allow_nan=False).encode() + b"\n")
            proc.stdin.flush()
            if index is None:
                return None
            line = proc.stdout.readline(300000)
            response = json.loads(line)
            if response.get("id") != index:
                raise RuntimeError("Mismatched identifier.")
            return response["result"]

        def call(index, tool, args):
            data = send("tools/call", {"name": tool, "arguments": args}, index)
            if data["isError"]:
                raise ValueError(data["content"][0]["text"])
            parsed = json.loads(data["content"][0]["text"])
            if data["structuredContent"] != parsed:
                raise RuntimeError("Inconsistent MCP encodings.")
            return parsed

        send(
            "initialize",
            {
                "protocolVersion": "2025-11-25",
                "capabilities": {},
                "clientInfo": {"name": "coverage", "version": "1"},
            },
            0,
        )
        send("notifications/initialized", {}, None)
        errors = 0
        for i, job in enumerate(ids):
            try:
                description = call(3 * i + 1, "problem_schema", {"job": job})
                args = description["example"]
                if args["job"] != job or not args["data"] or args["data"] != routes()[job][-1]:
                    raise RuntimeError("Missing or inconsistent example data.")
                out = call(3 * i + 2, "problem_run", args)
                result = out["result"]
                if not result or "unresolved" in result or out["job"] != job:
                    raise RuntimeError("Unresolved example.")
                digest = hashlib.sha256(json.dumps(args, sort_keys=True).encode()).hexdigest()
                changed = variant(job)
                if changed == args:
                    raise RuntimeError("No changed input.")
                other = call(3 * i + 3, "problem_run", changed)
                if (
                    other["job"] != job
                    or not other["result"]
                    or "unresolved" in other["result"]
                    or result == other["result"]
                ):
                    raise RuntimeError("Second result unchanged or unresolved.")
                other_digest = hashlib.sha256(json.dumps(changed, sort_keys=True).encode()).hexdigest()
                print(
                    job,
                    description["method"],
                    "completed",
                    digest,
                    "changed",
                    other_digest,
                    JOBS[job][0],
                    sep="\t",
                    flush=True,
                )
            except (ValueError, RuntimeError, KeyError) as e:
                errors += 1
                print(job, "error", str(e), sep="\t", flush=True)
        proc.stdin.close()
        if proc.wait(timeout=10):
            raise RuntimeError("MCP process error.")
    return errors


if __name__ == "__main__":
    names = sys.argv[1:] or sorted(JOBS)
    if set(names) - JOBS.keys():
        raise SystemExit("Unknown job.")
    print(
        "job",
        "method",
        "example_status",
        "input_sha256",
        "second_result",
        "variant_input_sha256",
        "source",
        sep="\t",
        flush=True,
    )
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        count = sum(pool.map(execute, [names[i::4] for i in range(4)]))
    raise SystemExit(int(count != 0))
