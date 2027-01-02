"""Run every pinned source example through the installed MCP endpoint."""

import concurrent.futures
import hashlib
import json
import subprocess
import sys
from pathlib import Path

from obelisk_local.native import JOBS
from obelisk_local.problems import routes
from obelisk_local.study import catalogue

ROOT = Path(__file__).resolve().parents[1]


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
                description = call(3 * i + 1, "study_schema", {"job": job})
                args = description["example"]
                if args["job"] != job or not args["values"] or args["values"] != catalogue()[job]["example"]:
                    raise RuntimeError("Example mismatch.")
                out = call(3 * i + 2, "study_run", args)
                if (
                    out["job"] != job
                    or out.get("source") != JOBS[job][0]
                    or out.get("applied") != sorted(args["values"])
                    or out.get("unapplied")
                ):
                    raise RuntimeError("Data missing or unused. Status " + out.get("status", "unknown"))
                if out["status"] not in {"failed", "completed"}:
                    raise RuntimeError("No exit status.")
                tail = out["output_tail"]
                if any(v in json.dumps(out) for v in ["/Users/", "/private/var/folders/", "/home/"]):
                    raise RuntimeError("Unsanitized output.")
                print(
                    job,
                    routes()[job][0],
                    out["status"],
                    out["exit_code"],
                    ",".join(out["applied"]),
                    len(description["inputs"]),
                    len(out["measurements"]),
                    out["input_sha256"],
                    hashlib.sha256(tail.encode()).hexdigest(),
                    out["source"],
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
        "related_method",
        "process",
        "exit",
        "applied",
        "available_fields",
        "readouts",
        "input_sha256",
        "tail_sha256",
        "source",
        sep="\t",
        flush=True,
    )
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        count = sum(pool.map(execute, [names[i::4] for i in range(4)]))
    raise SystemExit(int(count != 0))
