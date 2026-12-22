"""Offline contract suite: real SDK serialization, zero live network/credentials."""
import contextlib
import copy
from html.parser import HTMLParser
import io
import json
import logging
import os
from pathlib import Path
import socket
import sys
import tempfile
import unittest
from unittest.mock import patch

import httpx

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from context_tools import ToolError, ground, research, repo_docs, render_docs
from context_tools.cli import main
from context_tools.client import DOCS_EXAMPLE, prepare, github_metadata
from context_tools.safety import (KEY_NAME, load_key, public_url, repo_url, validate_shape,
                                  output_preflight, write_outputs, read_example)

KEY = "offline-test-key-not-a-real-credential"
REPO = "https://github.com/octocat/Hello-World"
PUBLIC_DNS = [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("93.184.216.34", 443))]
ANSWER = {"json_content": {"answer": "Illustrative offline answer", "findings": [], "unknowns": [None]}, "sources": ["https://example.com/"], "partial": False}
SCRAPE = {"url": "https://example.com/", "markdown": {"requested": True, "success": True, "data": "# Offline evidence\n"},
          "metadata": {"title": "Offline fixture", "sourceUrl": "https://example.com/", "finalUrl": "https://example.com/"},
          "cache_metadata": {"status": "miss", "age_ms": 0}, "request_id": "scrape-fixture"}
DOCS = {"json_content": {
    "summary": "Illustrative offline fixture. This is not researched documentation for the named repository.",
    "sections": [{"title": "Getting started", "body": "Read the public project documentation before running any commands. This paragraph demonstrates readable draft prose.",
                  "steps": ["Check the repository README.", "Review requirements and unknowns below."],
                  "code_examples": [{"language": "text (illustrative)", "code": "No installation command was verified."}],
                  "source_urls": [REPO]}],
    "requirements": [None], "limitations": ["Offline fixture only; no live research."], "unknowns": ["Installation and API behavior are not verified."],
    "coverage": {"inspected_public_urls": [], "not_verified": ["All repository source and linked documentation (offline fixture)."]}},
    "sources": [REPO], "partial": True}
GITHUB = {"private": False, "visibility": "public", "full_name": "octocat/Hello-World", "html_url": REPO}


class Harness(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        # /var is a platform symlink: resolve the trusted temporary base, not user output paths.
        self.base = Path(self.temp.name).resolve()
        self.calls = []
        self.github_calls = []
        self.dns = patch("socket.getaddrinfo", return_value=PUBLIC_DNS).start()
        self.addCleanup(patch.stopall)
        self.options = {"authorize_credits": 100, "public_inputs_confirmed": True, "env": {KEY_NAME: KEY}, "env_file": self.base / "missing"}
        self.transport = self.mock(ANSWER)

    def mock(self, body, status=200, headers=None, content=None, exception=None):
        def handler(request):
            self.calls.append(request)
            if exception:
                raise exception
            kwargs = {"content": content} if content is not None else {"json": body}
            return httpx.Response(status, headers={"x-request-id": "fixture-request", **(headers or {})}, **kwargs)
        return httpx.MockTransport(handler)

    def github(self, body=None, status=200, content=None):
        def handler(request):
            self.github_calls.append(request)
            return httpx.Response(status, **({"content": content} if content is not None else {"json": GITHUB if body is None else body}))
        return httpx.MockTransport(handler)

    def run_cli(self, args, *, body=ANSWER, status=200, headers=None, env=None, **kwargs):
        out, err = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            code = main(args, _env={KEY_NAME: KEY} if env is None else env,
                        _env_file=self.base / "missing", _transport=self.mock(body, status, headers),
                        _github_transport=self.github(), **kwargs)
        return code, out.getvalue(), err.getvalue()

    def live_args(self, command, directory=None):
        arg = "What does the public documentation say?" if command == "research" else (REPO if command == "repo-docs" else "https://example.com/")
        args = [command, arg, "--authorize-credits", "100", "--public-inputs-confirmed", "--output-dir", str(directory or self.base / command)]
        if command != "ground":
            args += ["--mode", "fast"]
        return args


class ValidationTests(Harness):
    def test_public_url_rejections(self):
        bad = ["file:///etc/passwd", "ftp://example.com/a", "http://localhost/", "http://localhost.localdomain/", "http://127.0.0.1/", "http://[::1]/", "http://10.0.0.1/", "http://2130706433/", "http://0177.0.0.1/", "http://0x7f000001/", "https://user:password@example.com/", "https://user@example.com/", "https://example.com/?token=secret", "https://example.com/#secret", "https://example.com:8080/", "https://printer.local/", "https://service.internal/", "https://a.test/", "https://example.com./", "https://example.com\\@other.com", "https://example.com/\n", "https://x..com/", "https://-x.com/", "https://éxample.com/", "javascript:alert(1)"]
        for value in bad:
            with self.subTest(url=value), self.assertRaises(ToolError):
                public_url(value)
        self.assertEqual(public_url("https://example.com/path"), "https://example.com/path")
        self.dns.assert_not_called()

    def test_dns_private_or_mixed_rejected(self):
        for ip in ["127.0.0.1", "10.0.0.2", "169.254.169.254", "192.168.1.1", "::1", "100.64.0.1"]:
            self.dns.return_value = PUBLIC_DNS + [(socket.AF_INET, socket.SOCK_STREAM, 6, "", (ip, 443))]
            with self.subTest(ip=ip), self.assertRaises(ToolError):
                ground("https://example.com/", _transport=self.transport, **self.options)
        self.assertEqual(self.calls, [])

    def test_all_explicit_task_and_example_urls_are_checked(self):
        for task in ["Read HTTP://10.0.0.1/", "Read gopher://example.com/", "Read SMB://example.com/"]:
            with self.subTest(task=task), self.assertRaises(ToolError):
                research(task, mode="fast", _transport=self.transport, **self.options)
        self.dns.return_value = [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("10.0.0.1", 443))]
        with self.assertRaises(ToolError):
            research("Public question", mode="fast", example={"source": "https://private.example.com/"}, _transport=self.transport, **self.options)
        self.assertEqual(self.calls, [])

    def test_repo_url(self):
        self.assertEqual(repo_url(REPO + ".git"), REPO)
        for value in [REPO + "/tree/main", "http://github.com/a/b", "https://github.com:443/a/b", "https://example.com/a/b", "https://github.com/a/..", "https://github.com/a"]:
            with self.subTest(value=value), self.assertRaises(ToolError):
                repo_url(value)

    def test_task_and_shape_limits(self):
        for task in ["", "x" * 2001, "api_key=secret", "Bearer secret", "Read http://localhost/", "Read file:///private/data", "ghp_123456789abcdef"]:
            with self.subTest(task=task[:40]), self.assertRaises(ToolError):
                research(task, mode="fast", dry_run=True)
        deep = {"x": ""}
        for _ in range(8):
            deep = {"x": deep}
        for shape in [[], {}, {"$schema": "a"}, {"type": "object", "properties": {}}, deep, {"x": [0] * 501}, {"x": "x" * 16001}, {"x": float("nan")}, {1: "x"}]:
            with self.subTest(shape=str(shape)[:50]), self.assertRaises(ToolError):
                validate_shape(shape)
        self.assertEqual(validate_shape({"x": None, "items": [""]}), {"x": None, "items": [""]})
        self.assertEqual(self.calls, [])

    def test_no_network_for_missing_gates_all_commands(self):
        for command in ["research", "ground", "repo-docs"]:
            for missing in ["approval", "key", "public"]:
                args = self.live_args(command)
                env = {KEY_NAME: KEY}
                if missing == "approval":
                    index = args.index("--authorize-credits")
                    del args[index:index+2]
                elif missing == "public":
                    args.remove("--public-inputs-confirmed")
                else:
                    env = {}
                code, out, err = self.run_cli(args, env=env)
                with self.subTest(command=command, missing=missing):
                    self.assertEqual(code, 2)
                    self.assertEqual(out, "")
                    self.assertNotIn(KEY, err)
        self.dns.assert_not_called()
        self.assertEqual(self.calls, [])
        self.assertEqual(self.github_calls, [])

    def test_invalid_budgets_and_explicit_mode(self):
        for budget in [None, -1, 0, 9, "nan", "inf", True]:
            with self.subTest(budget=budget), self.assertRaises(ToolError):
                research("Public question", mode="fast", authorize_credits=budget, env={KEY_NAME: KEY}, public_inputs_confirmed=True)
        with self.assertRaises(ToolError):
            research("Public question", mode="default", dry_run=True)
        self.dns.assert_not_called()

    def test_key_file_permissions_and_nonexecution(self):
        path = self.base / ".env.local"
        original = "OTHER_SETTING=keep me\n# comment\n" + KEY_NAME + "=" + KEY + "\nIGNORED=$(echo never execute)\n"
        path.write_text(original)
        path.chmod(0o644)
        with self.assertRaises(ToolError):
            load_key({}, path)
        path.chmod(0o600)
        self.assertEqual(load_key({}, path), KEY)
        self.assertEqual(path.read_text(), original)
        env = {KEY_NAME: "precedence-test-key", "OTHER": "unchanged"}
        self.assertEqual(load_key(env, path), "precedence-test-key")
        self.assertEqual(env["OTHER"], "unchanged")
        for content in [KEY_NAME + "=$(touch should-not-exist)", KEY_NAME + "=" + KEY + "\n" + KEY_NAME + "=" + KEY]:
            path.write_text(content)
            with self.assertRaises(ToolError):
                load_key({}, path)
        alias = self.base / ".env.alias"
        alias.symlink_to(path)
        with self.assertRaises(ToolError):
            load_key({}, alias)
        path.write_text(original)
        hardlink = self.base / ".env.hardlink"
        os.link(path, hardlink)
        with self.assertRaises(ToolError):
            load_key({}, hardlink)

    def test_custom_headers_and_secret_task_no_network(self):
        with patch.dict(os.environ, {"CONTEXT_DEV_CUSTOM_HEADERS": "Authorization: unexpected"}):
            with self.assertRaises(ToolError):
                research("Public question", mode="fast", _transport=self.transport, **self.options)
        with self.assertRaises(ToolError):
            research("Question includes " + KEY, mode="fast", _transport=self.transport, **self.options)
        self.dns.assert_not_called()
        self.assertEqual(self.calls, [])

    def test_output_safety(self):
        destination = self.base / "out"
        write_outputs(destination, {"answer.json": "original"})
        with self.assertRaises(ToolError):
            write_outputs(destination, {"answer.json": "replacement"})
        self.assertEqual((destination / "answer.json").read_text(), "original")
        write_outputs(destination, {"answer.json": "replacement"}, overwrite=True)
        self.assertEqual((destination / "answer.json").read_text(), "replacement")
        for name in [".env.local", "secrets", "private.key", "private.pem", "../escape.json"]:
            with self.subTest(name=name), self.assertRaises(ToolError):
                write_outputs(destination, {name: "no"}, overwrite=True)
        link = self.base / "alias"
        link.symlink_to(destination, target_is_directory=True)
        with self.assertRaises(ToolError):
            output_preflight(link, ["answer.json"], True)
        (destination / "symlink.json").symlink_to(destination / "answer.json")
        with self.assertRaises(ToolError):
            output_preflight(destination, ["symlink.json"], True)
        os.link(destination / "answer.json", destination / "hardlink.json")
        with self.assertRaises(ToolError):
            output_preflight(destination, ["hardlink.json"], True)

    def test_output_collision_before_network(self):
        directory = self.base / "out"
        write_outputs(directory, {"answer.json": "existing"})
        code, _, _ = self.run_cli(self.live_args("research", directory))
        self.assertEqual(code, 2)
        self.assertEqual(self.calls, [])
        self.dns.assert_not_called()


class SDKTests(Harness):
    def test_answers_serialization_modes_and_usage(self):
        for mode, milliseconds, cost in [("fast", 30000, 10), ("ultra", 50000, 100)]:
            result = research("Public question", mode=mode, _transport=self.mock(ANSWER, headers={"x-credits-used": str(cost)}), **self.options)
            request = self.calls[-1]
            payload = json.loads(request.content)
            self.assertEqual(str(request.url), "https://api.context.dev/v1/web/answers")
            self.assertEqual(request.method, "POST")
            self.assertEqual(payload["mode"], mode)
            self.assertEqual(payload["timeoutOpts"], {"milliseconds": milliseconds, "behavior": "return-partial"})
            self.assertNotIn("timeout_opts", payload)
            self.assertIn("json_format", payload)
            self.assertGreater(request.extensions["timeout"]["read"], milliseconds / 1000)
            self.assertEqual(result["provenance"]["usage"]["credits_used"], cost)
        self.assertEqual(len(self.calls), 2)

    def test_api_host_override_ignored(self):
        with patch.dict(os.environ, {"CONTEXT_DEV_BASE_URL": "https://not-the-api.example.org"}):
            research("Public question", mode="fast", _transport=self.transport, **self.options)
        self.assertEqual(self.calls[0].url.host, "api.context.dev")

    def test_fresh_scrape_serialization(self):
        result = ground("https://example.com/", _transport=self.mock(SCRAPE), **self.options)
        self.assertEqual(len(self.calls), 1)
        payload = json.loads(self.calls[0].content)
        self.assertEqual(payload["formats"], {"markdown": True})
        self.assertEqual(payload["maxAgeMs"], 0)
        self.assertEqual(payload["sharedParams"], {"mainContentOnly": True, "parsers": {"pdf": {"ocr": "off"}}})
        self.assertNotIn("actions", payload["sharedParams"])
        self.assertEqual(payload["timeoutOpts"]["milliseconds"], 30000)
        self.assertGreater(self.calls[0].extensions["timeout"]["read"], 30)
        self.assertEqual(result["markdown"], SCRAPE["markdown"]["data"])
        self.assertEqual(result["cache_metadata"], SCRAPE["cache_metadata"])
        self.assertIsNone(result["provenance"]["usage"]["credits_used"])

    def test_partial_missing_null_and_empty_answers(self):
        for content in [{}, {"answer": None, "unknowns": None}, {"findings": [None, {"claim": None, "source_urls": None}]}]:
            for partial in ["absent", None, False, True]:
                body = {"json_content": content, "sources": []}
                if partial != "absent":
                    body["partial"] = partial
                result = research("Public question", mode="fast", _transport=self.mock(body), **self.options)
                self.assertEqual(result["json_content"], content)
                self.assertEqual(result["partial_field_present"], partial != "absent")
                self.assertEqual(result["partial"], None if partial == "absent" else partial)
                self.assertEqual(result["state"], "empty" if content == {} else "evidence")

    def test_credit_metadata_unknown_zero_body_and_conflict(self):
        for body_value, header, expected in [(None, None, None), (0, None, 0), (10, None, 10), (10, "12", 12), (5, "not-a-number", 5), (None, "NaN", None)]:
            body = copy.deepcopy(ANSWER)
            body["key_metadata"] = {"credits_consumed": body_value, "credits_remaining": 123}
            result = research("Public question", mode="fast", _transport=self.mock(body, headers={} if header is None else {"x-credits-used": header}), **self.options)
            usage = result["provenance"]["usage"]
            self.assertEqual(usage["credits_used"], expected)
            self.assertEqual(usage["credits_remaining"], 123)
            self.assertEqual(usage["usage_conflict"], header == "12")

    def test_http_errors_are_safe_and_not_retried(self):
        for status in [400, 401, 402, 403, 408, 429, 500, 504, 302]:
            body = {"error_code": "RATE_LIMITED", "message": KEY, "request_id": "fixture-id", "key_metadata": {"credits_consumed": 0}}
            before = len(self.calls)
            with self.assertRaises(ToolError) as raised:
                research("Public question", mode="fast", _transport=self.mock(body, status, {"retry-after": "4"}), **self.options)
            self.assertEqual(len(self.calls) - before, 1)
            self.assertEqual(raised.exception.code, "context_http_error")
            self.assertEqual(raised.exception.metadata["http_status"], status)
            self.assertEqual(raised.exception.metadata["retry_after_seconds"], 4)
            self.assertNotIn(KEY, str(raised.exception.metadata))

    def test_transport_errors_not_retried(self):
        for exception in [httpx.ReadTimeout(KEY), httpx.ConnectError(KEY)]:
            before = len(self.calls)
            with self.assertRaises(ToolError) as raised:
                research("Public question", mode="fast", _transport=self.mock(None, exception=exception), **self.options)
            self.assertEqual(len(self.calls) - before, 1)
            self.assertNotIn(KEY, str(raised.exception))

    def test_malformed_answers(self):
        for body in [[], None, {}, {"json_content": None, "sources": []}, {"json_content": {}, "sources": [1]}, {"json_content": {"findings": "wrong"}, "sources": []}, {"json_content": {}, "sources": [], "partial": "true"}, {"json_content": {"unexpected": float("nan")}, "sources": []}]:
            with self.subTest(body=body), self.assertRaises(ToolError):
                research("Public question", mode="fast", _transport=self.mock(body), **self.options)
        for raw in [("not JSON " + KEY).encode(), b'{"json_content":{"unexpected":NaN},"sources":[]}']:
            with self.assertRaises(ToolError):
                research("Public question", mode="fast", _transport=self.mock(None, content=raw), **self.options)

    def test_scrape_empty_partial_failed_and_malformed(self):
        for value in ["", "content"]:
            body = copy.deepcopy(SCRAPE)
            body["markdown"]["data"] = value
            body["isPartial"] = True
            result = ground("https://example.com/", _transport=self.mock(body), **self.options)
            self.assertTrue(result["partial"])
            self.assertEqual(result["state"], "empty" if not value else "evidence")
        body["markdown"] = {"requested": True, "success": False, "data": None, "error_code": "WEBSITE_BLOCKED", "message": KEY}
        result = ground("https://example.com/", _transport=self.mock(body), **self.options)
        self.assertEqual(result["state"], "output_error")
        self.assertEqual(result["output_error_code"], "WEBSITE_BLOCKED")
        self.assertNotIn(KEY, json.dumps(result))
        for markdown in [None, {}, {"requested": True, "success": None}, {"requested": True, "success": True, "data": None}, {"requested": True, "success": False, "data": "bad"}]:
            body["markdown"] = markdown
            with self.assertRaises(ToolError):
                ground("https://example.com/", _transport=self.mock(body), **self.options)

    def test_response_key_redaction(self):
        body = {"json_content": {"answer": KEY}, "sources": ["https://example.com/" + KEY], "request_id": KEY}
        result = research("Public question", mode="fast", _transport=self.mock(body, headers={"x-request-id": KEY}), **self.options)
        self.assertNotIn(KEY, json.dumps(result))
        self.assertIn("[REDACTED]", json.dumps(result))

    def test_no_secret_in_cli_errors_even_invalid_arguments(self):
        args = self.live_args("research")
        for extra in [["--api-key", KEY], ["--authorize-credits", KEY]]:
            code, out, err = self.run_cli(args + extra)
            self.assertEqual(code, 2)
            self.assertNotIn(KEY, out + err)
        code, out, err = self.run_cli(args, body={"message": KEY, "error_code": KEY}, status=401)
        self.assertEqual(code, 2)
        self.assertNotIn(KEY, out + err)
        self.assertFalse((self.base / "research").exists())

    def test_sdk_debug_logs_do_not_leak(self):
        stream = io.StringIO()
        handler = logging.StreamHandler(stream)
        root = logging.getLogger()
        previous = root.level
        root.addHandler(handler)
        root.setLevel(logging.DEBUG)
        self.addCleanup(root.removeHandler, handler)
        self.addCleanup(root.setLevel, previous)
        for transport in [self.mock({"message": KEY}, status=401), self.mock(None, exception=httpx.ConnectError(KEY)), self.mock(None, exception=httpx.ReadTimeout(KEY))]:
            with self.assertRaises(ToolError):
                research("Public question", mode="fast", _transport=transport, **self.options)
        self.assertNotIn(KEY, stream.getvalue())


class RepoAndCLITests(Harness):
    def test_public_repo_verification_and_scope(self):
        result = repo_docs(REPO, mode="fast", _transport=self.mock(DOCS), _github_transport=self.github(), **self.options)
        self.assertEqual(len(self.github_calls), 1)
        self.assertEqual(len(self.calls), 1)
        self.assertNotIn("authorization", self.github_calls[0].headers)
        self.assertEqual(str(self.github_calls[0].url), "https://api.github.com/repos/octocat/Hello-World")
        self.assertTrue(result["repository"]["public"])
        task = json.loads(self.calls[0].content)["task"]
        self.assertIn(REPO, task)
        self.assertIn("linked public docs", task)
        self.assertIn("Do not claim exhaustive", task)

    def test_private_invalid_redirect_or_oversized_repo_stops_context(self):
        for body in [{**GITHUB, "private": True}, {**GITHUB, "visibility": "private"}, {**GITHUB, "full_name": "other/repo"}, {}, []]:
            with self.assertRaises(ToolError):
                repo_docs(REPO, mode="fast", _transport=self.transport, _github_transport=self.github(body), **self.options)
        for status in [301, 302, 404, 429, 500]:
            with self.assertRaises(ToolError):
                repo_docs(REPO, mode="fast", _transport=self.transport, _github_transport=self.github(status=status), **self.options)
        with self.assertRaises(ToolError):
            github_metadata(REPO, transport=self.github(content=b"x" * (1048576 + 1)))
        self.assertEqual(self.calls, [])

    def test_cli_all_commands_write_expected_outputs(self):
        for command, body, names in [("research", ANSWER, ["answer.json"]), ("ground", SCRAPE, ["evidence.json", "evidence.md"]), ("repo-docs", DOCS, ["source.json", "index.html"])]:
            before = len(self.calls)
            code, out, err = self.run_cli(self.live_args(command), body=body)
            self.assertEqual((code, err), (0, ""))
            self.assertEqual(len(self.calls) - before, 1)
            self.assertEqual(sorted(p.name for p in (self.base / command).iterdir()), sorted(names))
            saved = json.loads((self.base / command / names[0]).read_text())
            self.assertEqual(saved["operation"], command)
            self.assertEqual(saved["provenance"]["request_id"], "fixture-request")
            self.assertNotIn(KEY, out + err + json.dumps(saved))
        self.assertEqual((self.base / "ground/evidence.md").read_text(), SCRAPE["markdown"]["data"])
        site = (self.base / "repo-docs/index.html").read_text()
        self.assertIn("Getting started", site)
        self.assertIn('href="#section-1"', site)
        self.assertIn('href="source.json"', site)
        self.assertNotIn(KEY, site)

    def test_cli_scrape_failed_output_saves_metadata_and_exit_three(self):
        body = copy.deepcopy(SCRAPE)
        body["markdown"] = {"requested": True, "success": False, "data": None, "error_code": "NOT_FOUND", "message": KEY}
        code, out, err = self.run_cli(self.live_args("ground"), body=body)
        self.assertEqual(code, 3)
        self.assertEqual((self.base / "ground/evidence.md").read_text(), "")
        saved = json.loads((self.base / "ground/evidence.json").read_text())
        self.assertFalse(saved["output_success"])
        self.assertEqual(saved["state"], "output_error")
        self.assertNotIn(KEY, out + err + json.dumps(saved))

    def test_dry_run_and_help_all_entry_points(self):
        for command in ["research", "ground", "repo-docs"]:
            args = self.live_args(command) + ["--dry-run"]
            code, out, err = self.run_cli(args, env={})
            self.assertEqual((code, err), (0, ""))
            plan = json.loads(out)
            self.assertEqual(plan["network_requests_executed"], 0)
            self.assertEqual(plan["plan"]["context_requests"], 1)
            self.assertFalse((self.base / command).exists())
            with contextlib.redirect_stdout(io.StringIO()), self.assertRaises(SystemExit) as raised:
                main([command, "--help"])
            self.assertEqual(raised.exception.code, 0)
        self.dns.assert_not_called()
        self.assertEqual(self.calls, [])
        self.assertEqual(self.github_calls, [])

    def test_cli_caller_example_and_invalid_file(self):
        path = self.base / "shape.json"
        path.write_text('{"answer":"","count":0}')
        args = self.live_args("research") + ["--example-json", str(path)]
        code, out, err = self.run_cli(args, body={"json_content": {"answer": None, "count": 2}, "sources": []})
        self.assertEqual((code, err), (0, ""))
        self.assertEqual(json.loads(self.calls[0].content)["json_format"], {"answer": "", "count": 0})
        path.write_text("not JSON")
        with self.assertRaises(ToolError):
            read_example(path)

    def test_renderer_xss_safe_links_and_nulls(self):
        result = repo_docs(REPO, mode="fast", _transport=self.mock(DOCS), _github_transport=self.github(), **self.options)
        result["json_content"]["summary"] = '<script>alert(1)</script><img src="https://evil.com/x" onerror="alert(1)">'
        result["json_content"]["sections"][0]["title"] = '</a><script>alert(1)</script>'
        result["json_content"]["sections"][0]["code_examples"][0]["code"] = '</code><script>alert(1)</script>'
        result["json_content"]["sections"][0]["source_urls"] = ["javascript:alert(1)", "https://user:pass@example.com", "http://127.0.0.1", REPO]
        result["json_content"]["sections"].append(None)
        result["sources"].append('https://evil.com/" onclick="alert(1)')
        page = render_docs(result, brand='<img src="x">', title='<script>Title</script>', accent="#123456")
        class Inspector(HTMLParser):
            def __init__(self):
                super().__init__()
                self.tags = []
                self.attrs = []
            def handle_starttag(self, tag, attrs):
                self.tags.append(tag)
                self.attrs.extend(attrs)
        dom = Inspector()
        dom.feed(page)
        self.assertFalse(set(dom.tags) & {"script", "img", "iframe", "object", "embed", "link", "form"})
        self.assertFalse(any(k.startswith("on") for k, v in dom.attrs))
        for key, value in dom.attrs:
            if key == "href":
                self.assertTrue(value.startswith("#") or value in [REPO, "source.json"])
        self.assertIn("&lt;script&gt;", page)
        self.assertIn("Unknown / not established", page)
        self.assertIn("Partial", page)
        self.assertIn("#123456", page)
        with self.assertRaises(ToolError):
            render_docs(result, accent='red; background:url(https://evil.com)')


if __name__ == "__main__":
    unittest.main()
