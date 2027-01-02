"""Check pinned extension modules using inferred local imports and a write-scoped sandbox."""

import argparse
import csv
import hashlib
import json
import os
import re
import subprocess
import tempfile
from collections import defaultdict
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from pathlib import Path
from threading import Lock

from obelisk_local.kernel import _BINARY, _CACHE, _DEPS, _LEAN_SHA
from obelisk_local.snapshot import extensions

ROOT = Path(__file__).resolve().parents[1]
IMPORT = re.compile(r"(?m)^\s*(?:public |private )?(?:meta )?import\s+([^\n]+)")
# Proof jobs are isolated even for documents whose tokens pass this filter.
UNSAFE = re.compile(
    r"(?m)^\s*(?:#(?:eval!?|run|compile|reduce!|exit)|run_(?:cmd|tac)|unsafe\b|elab\b|syntax\b|macro\b|axiom\b|opaque\b|initialize\b)|\b(?:sorry|admit|native_decide|sorryAx|ofReduceBool|ofReduceNat)\b"
)
SANDBOX = """(version 1)
(allow default)
(deny network*)
(deny file-write* (require-not (subpath (param "WORK"))))
(deny file-read-data (require-not (require-any
  (subpath (param "WORK")) (subpath (param "CACHE")) (subpath (param "LEAN"))
  (literal "/") (subpath "/System") (subpath "/usr/lib") (subpath "/usr/share")
  (subpath "/private/var/db/dyld") (literal "/dev/null") (literal "/dev/urandom") (literal "/dev/random"))))
(deny process-exec (require-not (literal (param "BIN"))))
"""


def uncomment(source):
    """Remove nested Lean comments and string payloads for a lexical import scan."""

    def tokens():
        i = 0
        depth = 0
        while i < len(source):
            if source.startswith("/-", i):
                depth += 1
                i += 2
            elif depth and source.startswith("-/", i):
                depth -= 1
                i += 2
            elif depth:
                if source[i] == "\n":
                    yield "\n"
                i += 1
            elif source.startswith("--", i):
                i = source.find("\n", i)
                if i < 0:
                    return
            elif source[i] == '"':
                i += 1
                while i < len(source):
                    c = source[i]
                    i += 1
                    if c == '"':
                        break
                    if c == "\\":
                        i += 1
                yield " "
            else:
                yield source[i]
                i += 1

    return "".join(tokens())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--retry", action="store_true", help="Prefer nearest or unique source candidates")
    retry = parser.parse_args().retry
    if hashlib.sha256(Path(_BINARY).read_bytes()).hexdigest() != _LEAN_SHA:
        raise SystemExit("Pinned compiler digest mismatch")
    rows = list(csv.DictReader((ROOT / "docs/extension-access.tsv").open(), delimiter="\t"))
    selected = {
        r["canonical_source"]: int(r["id"])
        for r in rows
        if r["direct_access"] == "source only" and r["canonical_source"].endswith(".lean")
    }
    roots = [str(_CACHE / p) for p in _DEPS]
    library = [Path(x) for x in roots] + [Path(_BINARY).parents[1] / "lib/lean"]
    with extensions() as archive, tempfile.TemporaryDirectory(prefix="obelisk-lean-corpus-") as tmp:
        work = Path(tmp).resolve()
        profile = work / "lean.sb"
        profile.write_text(SANDBOX)
        command = [
            "/usr/bin/sandbox-exec",
            "-f",
            str(profile),
            "-D",
            f"WORK={work}",
            "-D",
            f"CACHE={_CACHE.resolve()}",
            "-D",
            f"LEAN={Path(_BINARY).parents[1]}",
            "-D",
            f"BIN={_BINARY}",
            _BINARY,
            "-j1",
            "-DwarningAsError=true",
        ]
        base_env = {"PATH": "/usr/bin:/bin", "LANG": "C", "TMPDIR": str(work), "HOME": str(work)}
        subprocess.run(command + ["--version"], cwd=work, env=base_env, check=True)
        files = {p: archive.read(p) for p in selected}
        candidates = defaultdict(list)
        for name in selected:
            candidates[Path(name).name].append(name)

        def resolve(name, module):
            rel = Path(*module.split(".")).with_suffix(".lean")
            parent = Path(name).parent
            # The nearest enclosing source directory takes precedence over the cache.
            for directory in (parent, *parent.parents):
                if str(candidate := directory / rel) in files:
                    return str(candidate), ""
            if not retry:
                if any((root / rel.with_suffix(".olean")).is_file() for root in library):
                    return None, ""
                candidates_in_group = [
                    m
                    for m in candidates[rel.name]
                    if m.endswith(str(rel)) and m.split("/")[0] == name.split("/")[0]
                ]
                return (candidates_in_group[0], "") if len(candidates_in_group) == 1 else (None, module)
            matches = [
                match
                for match in candidates[rel.name]
                if (match == str(rel) or match.endswith("/" + str(rel))) and match != name
            ]
            same_group = [match for match in matches if match.split("/")[0] == name.split("/")[0]]
            if same_group:
                score = lambda p: len(os.path.commonpath([p, name]).split("/"))
                best = max(map(score, same_group))
                peers = [m for m in same_group if score(m) == best]
                if len({files[m] for m in peers}) == 1:
                    return min(peers), ""
            if any((root / rel.with_suffix(".olean")).is_file() for root in library):
                return None, ""
            if matches and len({files[m] for m in matches}) == 1:
                return min(matches), ""
            return None, module

        # Every command writes only inside this run. Pinned variants stay distinct.
        dependencies = {}
        status = {}
        for name, raw in files.items():
            clean = uncomment(raw.decode())
            modules = tuple(
                dict.fromkeys(m for line in IMPORT.findall(clean) for m in line.split() if m != "all")
            )
            deps = [resolve(name, m) for m in modules]
            if UNSAFE.search(clean) or any(not re.fullmatch(r"[\w.'«»]+", m) for m in modules):
                status[name] = {"status": "requires_review"}
            elif missing := [m for _, m in deps if m]:
                status[name] = {"status": "unresolved_imports", "imports": missing}
            dependencies[name] = [(m, p) for m, (p, _) in zip(modules, deps) if p]

        lock = Lock()

        def build(name):
            dirs = {}
            todo = list(dependencies[name])
            while todo:
                mod, path = todo.pop()
                directory = work / str(selected[path])
                if mod in dirs:
                    if dirs[mod] != directory:
                        return {"status": "conflicting_imports", "imports": [mod]}
                    continue
                # Place aliases in a private import directory for this invocation.
                dirs[mod] = directory
                todo.extend(dependencies[path])
            own = work / str(selected[name])
            own.mkdir(exist_ok=True)
            depdir = own / "imports"
            depdir.mkdir(exist_ok=True)
            for mod, directory in dirs.items():
                leaf = Path(*mod.split(".")).with_suffix(".olean")
                dst = depdir / leaf
                dst.parent.mkdir(parents=True, exist_ok=True)
                with lock:
                    os.link(directory / leaf.name, dst)
            source = own / Path(name).name
            source.write_bytes(files[name])
            env = {**base_env, "LEAN_PATH": os.pathsep.join([str(depdir), *roots])}
            try:
                result = subprocess.run(
                    command + ["-o", source.with_suffix(".olean").name, source.name],
                    cwd=own,
                    env=env,
                    capture_output=True,
                    timeout=36,
                    check=False,
                )
            except subprocess.TimeoutExpired:
                return {"status": "resource_limit"}
            if result.returncode or re.search(rb"\b(sorryAx|ofReduceBool|ofReduceNat)\b", result.stdout):
                diagnostics = (
                    (result.stdout + result.stderr).decode(errors="replace").replace(str(work), "<build>")
                )
                return {
                    "status": "compilation_failed",
                    "diagnostic": diagnostics[:420],
                    "code": result.returncode,
                }
            return {"status": "compiled", "report_sha256": hashlib.sha256(result.stdout).hexdigest()}

        done = set(status)
        pending = set(files) - done
        active = {}
        with ThreadPoolExecutor(max_workers=5) as pool:
            while pending or active:
                for name in sorted(pending):
                    req = {p for _, p in dependencies[name]}
                    if not req <= done:
                        continue
                    pending.remove(name)
                    if failed := sorted(p for p in req if status[p]["status"] != "compiled"):
                        status[name] = {"status": "blocked_dependency", "dependencies": failed}
                        done.add(name)
                    else:
                        active[pool.submit(build, name)] = name
                    if len(active) >= 8:
                        break
                if not active:
                    if any({p for _, p in dependencies[name]} <= done for name in pending):
                        continue
                    break
                finished, _ = wait(active, return_when=FIRST_COMPLETED)
                for future in finished:
                    name = active.pop(future)
                    status[name] = future.result()
                    done.add(name)
                if len(done) // 25 != (len(done) - len(finished)) // 25:
                    print(len(done), "resolved", flush=True)
        for name in pending:
            status[name] = {"status": "cyclic_or_blocked_import"}
        result = {
            str(selected[name]): {**status[name], "dependencies_pinned": dependencies[name]}
            for name in sorted(selected)
        }
        print(str(len(result)) + " statuses", flush=True)
        staging = ROOT / ".validation"
        staging.mkdir(exist_ok=True)
        output = staging / ("lean-corpus-retry.json" if retry else "lean-corpus.json")
        output.write_text(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
