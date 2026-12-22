import hashlib
import json
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from obelisk_local import broker, graph, native, snapshot
from obelisk_local.boundary import Invalid
from obelisk_local.isolate import ENV
from obelisk_local.registry import dispatch

ROOT = Path(__file__).resolve().parents[1]


class ResearchTests(unittest.TestCase):
    def test_every_source_available_and_mapped(self):
        with snapshot.archive() as z:
            names = sorted(z.namelist())
            self.assertEqual(len(names), 2346)
            self.assertEqual(len(set(names)), len(names))
            self.assertEqual(sum(k.endswith(".lean") for k in names), 1597)
            self.assertEqual(sum(k.endswith(".py") for k in names), 268)
            self.assertTrue(all(z.read(k).decode() is not None for k in names))
        mapped = [
            snapshot.access(k)
            for k in names
            if k.endswith(".py") and k.startswith(("obelisk-v6/engine/", "obelisk-v6/research/"))
        ]
        self.assertEqual(len(mapped), 234)
        self.assertEqual(sum("direct_jobs" in m for m in mapped), 183)
        self.assertEqual(sum("related_jobs" in m and "direct_jobs" not in m for m in mapped), 45)
        self.assertEqual(sum("offline_tool" in m for m in mapped), 6)
        self.assertTrue(all(m for m in mapped))
        self.assertEqual(
            hashlib.sha256((ROOT / "research/obelisk-v6-source.zip").read_bytes()).hexdigest(),
            snapshot.SHA256,
        )
        index = 0
        seen = []
        while index is not None:
            page = dispatch("research_search", {"cursor": index, "limit": 40})
            seen.extend(row["name"] for row in page["matches"])
            index = page["next_cursor"]
        self.assertEqual(seen, names)

    def test_paging_and_privacy(self):
        first = dispatch("research_search", {"name": "engine/information/check.py", "contains": "import"})[
            "matches"
        ][0]
        self.assertIn("information", first["direct_jobs"])
        data = dispatch("research_read", {"id": first["id"], "offset": first["offset"], "length": 6})
        self.assertEqual(data["source_text"], "import")
        self.assertEqual(data["next_offset"], first["offset"] + 6)
        self.assertEqual(dispatch("research_search", {"name": "../../"})["matches"], [])
        self.assertEqual(snapshot.sanitized("/Users/username/p\x00\u202e test@example.org"), "~/p <email>")
        for name in ["_source.zip", "_graph.json.gz"]:
            with tempfile.TemporaryDirectory() as d:
                (Path(d) / name).write_bytes(b"changed")
                module, tool = (
                    (snapshot, "research_search") if name.endswith(".zip") else (graph, "lean_graph")
                )
                with patch.object(module, "ROOT", Path(d)), self.assertRaisesRegex(Invalid, "integrity"):
                    dispatch(tool, {})

    def test_job_ids_and_no_dynamic_arguments(self):
        names = []
        start = 0
        while start is not None:
            page = dispatch("native_jobs", {"cursor": start})
            names.extend(row["job"] for row in page["jobs"])
            start = page["next_cursor"]
        self.assertEqual(names, sorted(native.JOBS))
        self.assertEqual(len(names), 184)
        self.assertTrue(all(re.fullmatch(r"[a-z0-9_]{1,120}", name) for name in names))
        with patch.object(broker, "execute") as run:
            for tool, data in [
                ("native_replay", {"job": "../engine/arena"}),
                ("native_replay", {"job": "arena\ngames"}),
                ("native_replay", {"job": "push"}),
                ("native_replay", {"job": "information", "args": []}),
                ("lean_declaration", {"source_id": 0}),
                ("lean_declaration", {"source_id": "../../example.lean"}),
                ("lean_declaration", {"source_id": 774, "name": "x"}),
                ("research_read", {"id": True}),
                ("research_read", {"id": 2346}),
                ("research_read", {"id": 1, "path": "secret"}),
                ("research_search", {"regex": "*"}),
                ("lean_graph", {"view": "path", "name": "bad", "target": "bad"}),
            ]:
                with self.subTest(tool=tool, data=data), self.assertRaises(Invalid):
                    dispatch(tool, data)
            run.assert_not_called()

    def test_live_dependency_queries(self):
        bridges = dispatch("lean_graph", {"view": "bridges", "hypotheses": "open"})
        self.assertEqual(bridges["theorems"], 3665)
        self.assertEqual(bridges["matches"], 2738)
        overview = dispatch("lean_graph", {})
        self.assertEqual(overview["graph"]["commit"], snapshot.REVISION)
        self.assertEqual(overview["graph"]["decls"], 16877)
        self.assertEqual(overview["area_pairs"]["formal_joins"], 158)
        self.assertEqual(len(overview["area_pairs"]["joined"]), 45)
        self.assertEqual(dispatch("lean_graph", {"view": "search", "hypotheses": "sat"})["matches"], 2006)
        a, b = "Obelisk.Ceiling.intertwined_recovers", "Obelisk.recovery_iff_constant_on_fibres"
        self.assertIn(["proof_or_body", b], dispatch("lean_graph", {"view": "direct", "name": a})["links"])
        self.assertIn(["proof_or_body", a], dispatch("lean_graph", {"view": "users", "name": b})["links"])
        self.assertEqual(dispatch("lean_graph", {"view": "path", "name": a, "target": b})["path"], [a, b])
        self.assertFalse(
            dispatch("lean_graph", {"view": "path", "name": b, "target": a})["depends_on_target"]
        )

    @unittest.skipUnless(sys.platform == "darwin", "macOS sandbox")
    def test_private_workspace_boundaries(self):
        code = """
from pathlib import Path
import socket,subprocess,sys
def deny(f):
    try: f()
    except PermissionError: return
    raise AssertionError("unexpected permission")
scratch=Path('probe')
scratch.write_text('ok')
assert scratch.read_text()=='ok'
deny(lambda:Path(sys.argv[1]).read_bytes())
deny(lambda:Path(sys.argv[2]).write_text('no'))
deny(lambda:subprocess.run(['/usr/bin/true'],check=True))
with socket.socket() as s:
    deny(lambda:s.bind(('127.0.0.1',0)))
"""
        with tempfile.TemporaryDirectory() as base:
            folder = Path(base).resolve()
            work = folder / "scratch"
            work.mkdir()
            target = folder / "denied"
            argv = json.loads(
                subprocess.check_output(
                    [
                        str(ROOT / ".runtime/bin/python"),
                        "-I",
                        "-B",
                        "-c",
                        "import sys,json;from obelisk_local.broker import profile;print(json.dumps(profile('native',JOB=sys.argv[1])))",
                        str(work),
                    ]
                )
            )
            p = subprocess.run(
                [*argv, "-c", code, str(ROOT / "README.md"), str(target)],
                cwd=work,
                capture_output=True,
                env=ENV,
                timeout=8,
                check=False,
            )
            self.assertEqual(p.returncode, 0, p.stderr)
            self.assertFalse(target.exists())
        self.assertFalse(folder.exists())

    def test_known_failure_reported(self):
        request = json.dumps({"job": "memory_bm010_certify_image_box"})
        result = subprocess.run(
            [str(ROOT / "obelisk"), "run", "native_replay"],
            cwd="/",
            input=request,
            text=True,
            capture_output=True,
            timeout=20,
            check=True,
        )
        data = json.loads(result.stdout)
        self.assertEqual(data["status"], "failed")
        self.assertIn("AssertionError", data["output_tail"])
        self.assertNotIn("/Users/", result.stdout)
        self.assertNotIn("/var/folders/", result.stdout)
        self.assertIn("unsuccessful", data["preset_note"])
