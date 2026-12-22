import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from jsonschema import Draft202012Validator

from obelisk_local.boundary import MAX_REQUEST, Invalid, decode
from obelisk_local.isolate import isolated
from obelisk_local.registry import TOOLS, dispatch
from obelisk_local.server import Session

ROOT = Path(__file__).resolve().parents[1]


def config():
    return json.loads((ROOT / ".mcp.json").read_text())["mcpServers"]["obelisk"]


class BoundaryTests(unittest.TestCase):
    def test_registered_schemas(self):
        for _, schema, _ in TOOLS.values():
            Draft202012Validator.check_schema(schema)
            self.assertIs(schema["additionalProperties"], False)

    def test_rejections(self):
        invalid = [
            b'{"x":1,"x":0}',
            b"NaN",
            b"Infinity",
            b"1e9999",
            b"1e-9999",
            b"9007199254740992",
            b"\xff",
            b"[" * 80 + b"]" * 80,
            b"0" * MAX_REQUEST + b"0",
            b'"\\ud800"',
            b"[" + b"[], " * 24999 + b"[]]",
        ]
        for raw in invalid:
            with self.assertRaises(Invalid):
                decode(raw)
        for name, params in [
            ("missing", {}),
            ("recovery", {"records": [], "targets": [], "script": "x"}),
            ("memory", {"actions": [[1.0]], "observations": [0]}),
            ("analyze", {"targets": [0]}),
            ("charges", {"comparison": ["01", "00"]}),
        ]:
            with self.assertRaises(Invalid):
                dispatch(name, params)

    def test_budget_and_failure_redaction(self):
        with (
            patch("subprocess.run", side_effect=subprocess.TimeoutExpired("private", 15)),
            self.assertRaisesRegex(Invalid, "15 seconds"),
        ):
            isolated("recovery", {})
        for msg in [b"null", b'{"ok":true}', b'{"ok":false}', b'{"error":"secret"}', b"not JSON"]:
            with patch("subprocess.run", return_value=subprocess.CompletedProcess([], 0, msg)):
                with self.assertRaises(Invalid) as err:
                    isolated("test", {})
                self.assertNotIn("secret", str(err.exception))

    def test_no_ambient_methods(self):
        s = Session()

        def send(method, params=None):
            return s.handle({"method": method, "jsonrpc": "2.0", "id": 1, "params": params or {}})

        self.assertIn("error", send("tools/list"))
        res = send("initialize", {"protocolVersion": "2025-11-25"})
        self.assertEqual(set(res["result"]["capabilities"]), {"tools"})
        self.assertIsNone(s.handle({"method": "notifications/initialized", "jsonrpc": "2.0"}))
        for method in ("resources/read", "prompts/get", "run", "sampling/createMessage", "roots/list"):
            self.assertEqual(send(method)["error"]["code"], -32601)
        self.assertIn("error", send("tools/call", {"name": "unknown", "arguments": {}}))
        self.assertIn("error", send("tools/call", {"name": "quantum", "arguments": []}))
        self.assertTrue(all(t["annotations"]["readOnlyHint"] for t in send("tools/list")["result"]["tools"]))

    def test_malformed_pipeline(self):
        c = config()
        payload = (
            b'{"bad":1,"bad":2}\n'
            + b'{"jsonrpc":"2.0","id":1,"method":"ping"}\n'
            + b" " * (MAX_REQUEST + 1)
            + b"\n"
        )
        proc = subprocess.run(
            [c["command"], *c["args"]], input=payload, capture_output=True, timeout=15, check=False
        )
        self.assertEqual(proc.returncode, 2)
        replies = [json.loads(line) for line in proc.stdout.splitlines()]
        self.assertEqual([m.get("error", {}).get("code") for m in replies], [-32700, None, -32600])
        self.assertEqual(proc.stderr, b"")

    @unittest.skipUnless(sys.platform == "darwin", "macOS sandbox")
    def test_installed_profile(self):
        c = config()
        # Test the exact command launched by the broker, using its own installed interpreter.
        from obelisk_local.isolate import ENV

        argv = json.loads(
            subprocess.check_output(
                [
                    str(ROOT / ".runtime/bin/python"),
                    "-I",
                    "-B",
                    "-c",
                    "import json;from obelisk_local.launcher import server_argv; print(json.dumps(server_argv()))",
                ]
            )
        )

        self.assertEqual(c["args"][-3:], ["-m", "obelisk_local.launcher", "serve"])
        code = """
import os, socket, subprocess, sys
assert not os.environ.get('OBELISK_TEST_SECRET')
assert sys.flags.isolated and sys.dont_write_bytecode
def denied(fn):
    try: fn()
    except PermissionError: return
    raise AssertionError('Operation was not denied')
denied(lambda:open(sys.argv[1],'rb'))
denied(lambda:open(sys.argv[2],'wb'))
denied(lambda:subprocess.run(['/usr/bin/true'],check=True))
def listen():
    with socket.socket() as s: s.bind(('127.0.0.1',0))
denied(listen)
print('denied')
"""
        with tempfile.TemporaryDirectory() as d:
            target = Path(d) / "denied"
            p = subprocess.run(
                [*argv, "-c", code, str(ROOT / "README.md"), str(target)],
                env=ENV,
                capture_output=True,
                timeout=10,
                check=False,
            )
            self.assertEqual(p.returncode, 0, p.stderr)
            self.assertEqual(p.stdout, b"denied\n")
            self.assertFalse(target.exists())


class MCPTests(unittest.IsolatedAsyncioTestCase):
    async def test_examples_against_installed_mcp(self):
        # The SDK is a test client only. The installed server has no HTTP stack.
        from mcp import ClientSession
        from mcp.client.stdio import StdioServerParameters, stdio_client

        c = config()
        server = StdioServerParameters(command=c["command"], args=c["args"], cwd="/")
        async with stdio_client(server) as streams, ClientSession(*streams) as client:
            handshake = await client.initialize()
            self.assertEqual(handshake.serverInfo.name, "obelisk-local")
            await client.send_ping()
            listing = await client.list_tools()
            self.assertEqual({t.name for t in listing.tools}, set(TOOLS))
            seen = set()
            for path in sorted((ROOT / "examples").glob("*.json")):
                example = json.loads(path.read_text())
                name, args = example["tool"], example["input"]
                seen.add(name)
                reply = await client.call_tool(name, args)
                self.assertFalse(reply.isError, (path.name, reply.content))
                self.assertEqual(reply.meta["obelisk/runs"], 2)
                self.assertRegex(reply.meta["obelisk/sha256"], r"^[a-f0-9]{64}$")
                data = json.loads(reply.content[0].text)
                self.assertEqual(data, reply.structuredContent)
                if name == "native_replay":
                    self.assertEqual(data["status"], "completed")
                    self.assertGreater(data["output_bytes"], 0)
                if name == "lean_trials":
                    self.assertEqual(data["count"], len(args["cases"]) if "cases" in args else 44)
                if name == "analyze":
                    self.assertEqual(data["current"]["collision"], [0, 1])
                    self.assertEqual(data["dynamics"]["min_entry"], "-1")
                if name == "recovery" and path.stem != "decoder":
                    self.assertEqual(data["verdict"], "collision")
            self.assertEqual(seen, set(TOOLS))
            for capability, arguments in [
                (
                    "problem_run",
                    {
                        "job": "otherness_trials",
                        "data": {"records": [1], "targets": [2], "source": "OTHER_SECRET"},
                    },
                ),
                ("problem_flow", {"steps": [{"tool": "native_replay", "input": {"job": "games"}}]}),
                ("lean_trials", {"cases": [{"tool": "native_replay", "input": {"job": "games"}}]}),
            ]:
                blocked = await client.call_tool(capability, arguments)
                self.assertTrue(blocked.isError)
                self.assertNotIn("OTHER_SECRET", str(blocked.content))
            rejected = await client.call_tool(
                "recovery", {"records": [], "targets": [], "OTHER_SECRET": True}
            )
            self.assertTrue(rejected.isError)
            self.assertNotIn("OTHER_SECRET", str(rejected.content))
            harmless = await client.call_tool(
                "recovery", {"records": ["SECRET_LABEL", "SECRET_LABEL"], "targets": [1, 2]}
            )
            self.assertNotIn("SECRET_LABEL", str(harmless.content))
            self.assertEqual(harmless.structuredContent["collision"], [0, 1])
