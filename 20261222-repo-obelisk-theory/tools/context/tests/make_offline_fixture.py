"""Generate inspectable artifacts through all CLI paths using only mocked transports.

Usage: .venv/bin/python tests/make_offline_fixture.py NEW_OUTPUT_DIRECTORY
Never calls a real API or loads a real key. The public repository name is illustrative.
"""
import contextlib
import io
import json
from pathlib import Path
import socket
import sys
from unittest.mock import patch

import httpx
from test_context_tools import ANSWER, SCRAPE, DOCS, GITHUB, KEY, REPO, PUBLIC_DNS
from context_tools.cli import main
from context_tools.safety import write_outputs


def generate(destination):
    requests = []
    def handler(request):
        requests.append({"method": request.method, "url": str(request.url)})
        if request.url.host == "api.github.com":
            return httpx.Response(200, json=GITHUB)
        operation = request.url.path.rsplit("/", 1)[-1]
        body = SCRAPE if operation == "scrape" else (DOCS if "Create draft" in json.loads(request.content)["task"] else ANSWER)
        return httpx.Response(200, json=body, headers={"x-request-id": "offline-fixture-not-live", "x-credits-used": "1" if operation == "scrape" else "10"})
    transport = httpx.MockTransport(handler)
    results = []
    # Every transport is mocked; DNS must not reach the network either.
    with patch("socket.getaddrinfo", return_value=PUBLIC_DNS), patch.dict("os.environ", {}, clear=True):
        for command, value in [("research", "Illustrative public question"), ("ground", "https://example.com/"), ("repo-docs", REPO)]:
            args = [command, value, "--authorize-credits", "10", "--public-inputs-confirmed", "--output-dir", str(destination / command)]
            if command != "ground":
                args += ["--mode", "fast"]
            if command == "repo-docs":
                args += ["--brand", "Context tooling · offline preview", "--title", "Public repository draft docs", "--accent", "#3158a8"]
            output, error = io.StringIO(), io.StringIO()
            with contextlib.redirect_stdout(output), contextlib.redirect_stderr(error):
                status = main(args, _env={"CONTEXT_DEV_API_KEY": KEY}, _env_file=destination / "unused",
                              _transport=transport, _github_transport=transport)
            results.append({"command": command, "exit_code": status, "stdout": json.loads(output.getvalue()) if output.getvalue() else None, "stderr": error.getvalue()})
            if status != 0:
                raise RuntimeError("offline fixture command failed")
    metrics = {"kind": "synthetic offline fixtures, not live research", "live_context_requests": 0,
               "mock_context_requests": sum(x["url"].startswith("https://api.context.dev/") for x in requests),
               "mock_github_requests": sum(x["url"].startswith("https://api.github.com/") for x in requests),
               "requests": requests, "results": results, "credit_metadata": "simulated fixture values, not actual account usage"}
    write_outputs(destination, {"fixture-metrics.json": json.dumps(metrics, indent=2) + "\n"})
    print(json.dumps({"status": "passed", "mock_context_requests": metrics["mock_context_requests"], "mock_github_requests": metrics["mock_github_requests"]}))


if __name__ == "__main__":
    generate(Path(sys.argv[1]))
