"""Check coverage and patch targets without executing anything from the archive."""

import ast
import hashlib
import re
import runpy
import zipfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "src" / "obelisk_local"


def literal(module, name):
    """Read a trusted constant without importing executable dependencies."""
    for node in ast.parse((SRC / module).read_text(encoding="utf8")).body:
        if isinstance(node, ast.Assign) and any(
            isinstance(target, ast.Name) and target.id == name for target in node.targets
        ):
            return ast.literal_eval(node.value)
    raise ValueError(f"Expected {module} to define {name}")


def require(check, message):
    if not check:
        raise ValueError(message)


def main():
    config = runpy.run_path(str(SRC / "presets.py"))
    direct = config["PRESETS"]
    suites = literal("native.py", "BUILTINS")
    require(not direct.keys() & suites.keys(), "Duplicate job ID")
    jobs = {job: (path, ()) for job, path in suites.items()} | direct
    require(config["NOTES"].keys() <= jobs.keys(), "Unknown annotated job")
    expected = literal("snapshot.py", "SHA256")
    archive = ROOT / "research" / "obelisk-v6-source.zip"
    for path in (archive, SRC / "_source.zip"):
        require(hashlib.sha256(path.read_bytes()).hexdigest() == expected, f"Digest mismatch in {path.name}")
    with zipfile.ZipFile(archive) as z:
        sources = {
            p.removeprefix("obelisk-v6/"): z.read(p).decode("utf8")
            for p in z.namelist()
            if p.endswith(".py") and p.startswith(("obelisk-v6/engine/", "obelisk-v6/research/"))
        }
        for job, (path, args) in jobs.items():
            require(re.fullmatch("[a-z0-9_]{1,120}", job), f"Invalid job ID {job}")
            require(path in sources or path in z.namelist(), f"Missing target {path}")
            require(
                isinstance(args, tuple)
                and all(
                    isinstance(arg, str) and "\x00" not in arg and "/" not in arg and "\\" not in arg
                    for arg in args
                ),
                f"Invalid fixed args for {job}",
            )
    for job, cwd in config["CWD"].items():
        require(Path(cwd) in Path(jobs[job][0]).parents, f"Invalid CWD for {job}")
    for path, module in config["MODULES"].items():
        require(path in sources and module.replace(".", "/") + ".py" == path, f"Invalid module {module}")
    for job, (path, _) in jobs.items():
        if path in config["PATCHES"]:
            require(job in config["NOTES"], f"Missing scope for adjusted job {job}")
    for path, changes in config["PATCHES"].items():
        text = sources[path]
        for original, replacement in changes:
            require(text.count(original) == 1, f"Ambiguous patch in {path}")
            text = text.replace(original, replacement)
        ast.parse(text, filename=path)

    paths = {p for p, _ in jobs.values() if p in sources}
    related, excluded = config["COVERED"], config["EXCLUDED"]
    for path, refs in related.items():
        require(refs and set(refs) <= jobs.keys(), f"Unknown related preset for {path}")
    require(all(excluded.values()), "Missing exclusion reason")
    require(not ((paths | related.keys()) & excluded.keys()), "Overlapping exclusions")
    inventory = paths | related.keys() | excluded.keys()
    require(inventory == sources.keys(), f"Unmapped or stale paths {inventory ^ sources.keys()}")
    totals = Counter()
    areas = {}
    for path in sorted(sources):
        area = "/".join(path.split("/")[:2]) if path.count("/") > 1 else "engine"
        status = "direct" if path in paths else "excluded" if path in excluded else "related"
        totals[status] += 1
        areas.setdefault(area, Counter())[status] += 1
    print("Area                                 Direct Related Excluded")
    for area, stats in (*areas.items(), ("All engine and research Python files", totals)):
        print(f"{area:<36} {stats['direct']:>6} {stats['related']:>7} {stats['excluded']:>8}")
    print("Static inventory only. A related file may be a dependency or package marker.")


if __name__ == "__main__":
    main()
