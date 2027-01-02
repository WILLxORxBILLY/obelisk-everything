"""Maintainer-only. Generate the pinned dependency and hypothesis index from a staged, checked v6 cache."""

import gzip
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

from obelisk_local.snapshot import REVISION, archive

sys.path.insert(0, str(Path(__file__).resolve().parent))
from prepare_lean import CACHE, DEPS, LEAN, LEAN_SHA, ROOT, current_repo, lock, sha


def build():
    if not sys.flags.isolated or Path(sys.prefix).resolve() != ROOT / ".runtime":
        raise SystemExit("Use .runtime/bin/python -I -B scripts/build_graph.py")
    if not current_repo() or sha(LEAN.read_bytes()) != LEAN_SHA or (CACHE / "staged").read_text() != REVISION:
        raise SystemExit("Pinned Lean, build stamp and cache required.")
    env = {
        "PATH": str(LEAN.parent) + ":/usr/bin:/bin",
        "LANG": "C",
        "LEAN_PATH": os.pathsep.join(str(CACHE / p) for p in ("live", *DEPS)),
    }
    with tempfile.TemporaryDirectory() as tmp, archive() as z:
        work = Path(tmp)
        for name in (
            "depgraph/DepGraph.lean",
            "depgraph/analyze.py",
            "depgraph/joins.py",
            "hypotheses/Sat.lean",
        ):
            data = z.read("obelisk-v6/tools/" + name).decode()
            if name.endswith("Sat.lean"):
                # Log the unchanged bounded classifier result as well as the upstream aggregate.
                marker = "      match status with"
                assert data.count(marker) == 1
                data = data.replace(marker, '      IO.println s!"row {status} {n}"\n' + marker)
                # Budget the whole enumeration separately from each bounded per-theorem test.
                data = data.replace('fileName := "sat",', 'fileName := "sat", maxHeartbeats := 4000000000,')
                data = data.replace(
                    '| .error _ => IO.eprintln "sat: the pass stopped"',
                    "| .error e => IO.eprintln (← e.toMessageData.toString)",
                )
            (work / Path(name).name).write_text(data)

        def run(name, cmd):
            with (work / name).open("wb") as out:
                subprocess.run(
                    cmd, stdout=out, env=env, cwd=work, check=True, timeout=600, stdin=subprocess.DEVNULL
                )

        run("decls.jsonl", [str(LEAN), "-j1", "--run", "DepGraph.lean", "Obelisk", "ObeliskV6"])
        run(
            "graph.log",
            [
                sys.executable,
                "-I",
                "-B",
                "analyze.py",
                "decls.jsonl",
                "graph.json",
                json.dumps({"commit": REVISION}),
            ],
        )
        run("joins.log", [sys.executable, "-I", "-B", "joins.py", "decls.jsonl", "--json", "joins.json"])
        run("status.txt", [str(LEAN), "-j1", "--run", "Sat.lean"])
        status = {}
        for line in (work / "status.txt").read_text().splitlines():
            if line.startswith("row "):
                _, result, name = line.split(" ", 2)
                status[name] = result
        if not line.startswith("sat:") or "theorems=" + str(len(status)) not in line:
            raise RuntimeError("Incomplete hypothesis audit")
        graph = json.loads((work / "graph.json").read_text())
        joins = json.loads((work / "joins.json").read_text())
        rows = {}
        for row in map(json.loads, (work / "decls.jsonl").read_text().splitlines()):
            name = row["n"]
            rows[name] = [
                row["m"],
                row["k"],
                row["line"],
                status.get(name),
                sorted(row["ty"]),
                sorted(row["pf"]),
            ]
        payload = {
            "rows": rows,
            "joins": joins,
            "summary": graph["summary"],
            "meta": graph["meta"],
            "audit": line,
        }
        print(graph["meta"], line, "classified", len(rows.keys() & status.keys()))
        blob = gzip.compress(
            json.dumps(payload, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode(), mtime=0
        )
        print("SHA256", sha(blob))
        (ROOT / "src/obelisk_local/_graph.json.gz").write_bytes(blob)


if __name__ == "__main__":
    os.umask(0o077)
    with lock():
        build()
