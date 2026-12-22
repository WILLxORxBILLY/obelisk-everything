"""Claude-backed stand-in for LLM-ACES's local completions server.

LLM-ACES (external/LLM-ACES) in local mode POSTs to http://127.0.0.1:5000/completions:
    {"prompt": str, "repeat_prompt": int, "params": {"temperature": ..., ...}}
and expects back:
    {"content": [str, ...]}   # one completion per repeat_prompt

This server answers that protocol with the Claude Messages API, so LLM-ACES runs
with Claude without patching the submodule.

Usage:
    uv run python tools/claude_completions_server.py            # needs Anthropic credentials
    uv run python tools/claude_completions_server.py --dry-run  # wiring test, no API calls

Env: CLAUDE_MODEL (default claude-opus-5-5), CLAUDE_EFFORT (default medium),
     PORT (default 5000). The request's `temperature` is ignored: current Claude
     models reject sampling parameters; diversity comes from independent samples.
"""
from __future__ import annotations

import argparse
import json
import os
from concurrent.futures import ThreadPoolExecutor
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

MODEL = os.environ.get("CLAUDE_MODEL", "claude-opus-5-5")
EFFORT = os.environ.get("CLAUDE_EFFORT", "medium")
SYSTEM = (
    "You generate candidate scientific hypotheses (equation skeletons, operator sets) "
    "for symbolic-regression search. Follow the requested output format exactly and "
    "return only the requested content."
)

_client = None


def _complete(prompt: str) -> str:
    resp = _client.beta.messages.create(
        model=MODEL,
        max_tokens=16000,
        system=SYSTEM,
        output_config={"effort": EFFORT},
        betas=["server-side-fallback-2026-07-01"],
        fallbacks="default",
        messages=[{"role": "user", "content": prompt}],
    )
    if resp.stop_reason == "refusal":
        return ""
    return "".join(b.text for b in resp.content if b.type == "text")


def complete_n(prompt: str, n: int, dry_run: bool) -> list[str]:
    if dry_run:
        return [f"# dry-run sample {i}\n" for i in range(n)]
    with ThreadPoolExecutor(max_workers=min(n, 8)) as pool:
        return list(pool.map(_complete, [prompt] * n))


class Handler(BaseHTTPRequestHandler):
    dry_run = False

    def do_POST(self):  # noqa: N802
        if self.path.rstrip("/") != "/completions":
            self.send_error(404)
            return
        body = json.loads(self.rfile.read(int(self.headers.get("Content-Length", 0))) or b"{}")
        n = max(1, int(body.get("repeat_prompt", 1)))
        try:
            content = complete_n(body.get("prompt", ""), n, self.dry_run)
            status, payload = 200, {"content": content}
        except Exception as e:  # surface API errors to the caller
            status, payload = 502, {"error": f"{type(e).__name__}: {e}"}
        data = json.dumps(payload).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)


def main() -> None:
    global _client
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--port", type=int, default=int(os.environ.get("PORT", 5000)))
    args = ap.parse_args()
    if not args.dry_run:
        import anthropic

        _client = anthropic.Anthropic()
    Handler.dry_run = args.dry_run
    print(f"serving /completions on 127.0.0.1:{args.port} (model={MODEL}, dry_run={args.dry_run})")
    ThreadingHTTPServer(("127.0.0.1", args.port), Handler).serve_forever()


if __name__ == "__main__":
    main()
