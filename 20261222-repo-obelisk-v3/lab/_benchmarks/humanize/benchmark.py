"""Build, prepare and verify the Humanize coding workload with local Git."""

import argparse
import ast
from contextlib import contextmanager
import datetime as dt
import io
import json
import os
from pathlib import Path
import runpy
import subprocess
import sys
import tarfile
from tempfile import TemporaryDirectory
from unittest.mock import patch

from cases import CASES
import facts

ROOT = Path(__file__).resolve().parent
BUNDLE = ROOT / "upstream.bundle"
TIP = "a95004512dde4e8f0269946bb4af754382347441"
REMOTE = "https://github.com/python-humanize/humanize"
PLACES = ["filesize", "lists", "locale", "number", "time"]
SESSION_LENGTH = 6


def run(*args):
    return subprocess.check_output(args)


def git(repo, *args):
    return run("git", f"--git-dir={repo}", *args)


def write_json(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


@contextmanager
def repository():
    with TemporaryDirectory(prefix="git-", dir=ROOT) as temporary:
        bare = Path(temporary) / "repo.git"
        run("git", "clone", "-q", "--bare", str(BUNDLE), str(bare))
        yield bare


def manifest():
    return json.loads((ROOT / "workload.json").read_text(encoding="utf-8"))


def task_prompt(task):
    keys = ", ".join(fact["id"] for fact in task["facts_needed"])
    return (f"{task['prompt']}\n\nIn observations.json, record the current downstream "
            f"smoke-fixture values under these keys. {keys}.")


def build(repo):
    history = git(repo, "rev-list", "--reverse", "--first-parent", TIP).decode().splitlines()
    by_commit = {git(repo, "rev-parse", case.ref).decode().strip(): case for case in CASES}
    commits = [commit for commit in history if commit in by_commit]
    if len(commits) != 36 or len(by_commit) != len(commits):
        raise ValueError("expected 36 selected first-parent commits")
    tasks = []
    for index, commit in enumerate(commits, 1):
        case = by_commit[commit]
        session = (index - 1) // SESSION_LENGTH + 1
        base, time = git(repo, "show", "-s", "--format=%P %cI", commit).decode().split()
        targets = git(repo, "diff", "--name-only", "--no-renames", "-z", base, commit).decode().split("\0")[:-1]
        needed = sorted(set(targets) | set(case.reads) | {"src/humanize/__init__.py"} |
                        {f"src/humanize/locale/{loc}/LC_MESSAGES/humanize.po" for loc in case.locales})
        needed_facts = [
            {"id": key, "version": 2 if session >= facts.FACTS[key]["session"] else 1,
             "path": facts.source(key, session)}
            for key in facts.required(case.place, case.locales)
        ]
        seed_files = set(git(repo, "ls-tree", "-r", "--name-only", "-z", base).decode().split("\0"))
        tasks.append(dict(id=f"T{index:02d}", session=session, place=case.place,
                          base=base, target=commit, committer_time=time, prompt=case.prompt,
                          files_changed=targets, files_needed=needed, files_created=sorted(set(needed) - seed_files),
                          facts_needed=needed_facts, locales=case.locales,
                          check_kind=case.kind, check=case.check))
    write_json(ROOT / "workload.json", {"upstream": REMOTE, "tip": TIP, "places": PLACES, "facts": facts.FACTS, "tasks": tasks})


def extract(repo, commit, root):
    with tarfile.open(fileobj=io.BytesIO(git(repo, "archive", commit))) as archive:
        archive.extractall(root, filter="data")


def compile_support(task, root):
    package = root / "src/humanize"
    generated = package / "_version.py"
    if not generated.exists():
        generated.write_text('__version__ = "0+benchmark"\n', encoding="utf-8")
    for name in task["locales"]:
        messages = package / "locale" / name / "LC_MESSAGES"
        if (messages / "humanize.po").is_file():
            run("msgfmt", "-o", str(messages / "humanize.mo"), str(messages / "humanize.po"))


def equal(actual, expected):
    if actual != expected:
        raise AssertionError(f"expected {expected!r}, got {actual!r}")


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def contract(task, root):
    import humanize as h

    def text(path):
        return (root / path).read_text(encoding="utf-8")

    def node(module, function=None):
        syntax = ast.parse(text(f"src/humanize/{module}.py"))
        if function is not None:
            return next(child for child in syntax.body if isinstance(child, ast.FunctionDef) and child.name == function)
        return syntax

    def imports(module, function=None):
        scope = node(module, function)
        items = list(ast.walk(scope)) if function is not None else scope.body
        return {part.name for entry in items if isinstance(entry, ast.Import) for part in entry.names} | {
            entry.module for entry in items if isinstance(entry, ast.ImportFrom)
        }

    def called_names(module, function=None):
        return {entry.func.id for entry in ast.walk(node(module, function))
                if isinstance(entry, ast.Call) and isinstance(entry.func, ast.Name)}

    def annotations(module, function):
        entry = node(module, function)
        return {arg.arg: ast.unparse(arg.annotation) if arg.annotation else None for arg in entry.args.args}, ast.unparse(entry.returns)

    def aware_date_results():
        class Clock(dt.datetime):
            @classmethod
            def now(cls, tz=None):
                now = cls(2023, 10, 15, 23, tzinfo=dt.timezone.utc)
                return now.astimezone(tz) if tz else now.replace(tzinfo=None)

        class Calendar(dt.date):
            @classmethod
            def today(cls):
                return cls(2023, 10, 15)

        zones = [dt.timezone.utc, dt.timezone(dt.timedelta(hours=2)), dt.timezone(dt.timedelta(hours=-7))]
        future = Clock(2023, 10, 16, 6, tzinfo=dt.timezone.utc)
        with patch.object(dt, "datetime", Clock), patch.object(dt, "date", Calendar):
            return tuple(h.naturaldate(future.astimezone(zone)) for zone in zones)

    def relative(seconds):
        now = dt.datetime(2020, 3, 1)
        return h.naturaltime(now + dt.timedelta(seconds=seconds), when=now)

    env = dict(h=h, dt=dt, equal=equal, require=require, text=text, imports=imports, called_names=called_names,
               annotations=annotations, aware_date_results=aware_date_results, relative=relative, locale=h.activate)
    try:
        exec(task["check"], env)
    except (AssertionError, AttributeError, FileNotFoundError, IndexError, OverflowError, TypeError, ValueError) as exc:
        return {"passed": False, "reason": f"{type(exc).__name__}: {exc}"}
    return {"passed": True}


def task_in(worker, root, task, observations=None):
    env = dict(os.environ, PYTHONPATH=str(root / "src"), PYTHONDONTWRITEBYTECODE="1", PYTHONUTF8="1", TZ="UTC", LC_ALL="C")
    cmd = [sys.executable, "-B", str(Path(__file__).resolve()), "_probe", task["id"], str(root), worker]
    if observations is not None:
        cmd.append(json.dumps(observations))
    return json.loads(subprocess.check_output(cmd, cwd=root, env=env))


def handoff(task, root, observed):
    keys = [fact["id"] for fact in task["facts_needed"]]
    try:
        facts.check_observations(root, keys, observed)
        api = runpy.run_path(str(root / facts.PREFIX / "preview.py"))
        equal(api[observed["preview_function"]](1234), "1,234")
    except (AssertionError, KeyError, FileNotFoundError) as exc:
        return {"passed": False, "reason": str(exc)}
    return {"passed": True}


def verify(repo):
    workload = manifest()
    for key in facts.FACTS:
        versions = {fact["version"] for task in workload["tasks"]
                    for fact in task["facts_needed"] if fact["id"] == key}
        require(versions == {1, 2}, f"{key} must be required before and after its change")
    checked = []
    stale_controls = {}
    for task in workload["tasks"]:
        results = {}
        for role in ("base", "target"):
            with TemporaryDirectory(prefix="verify-", dir=ROOT) as temporary:
                root = Path(temporary)
                extract(repo, task[role], root)
                compile_support(task, root)
                results[role] = task_in("contract", root, task)
                if role == "target":
                    keys = [item["id"] for item in task["facts_needed"]]
                    facts.materialize(root, task["session"])
                    live = facts.discover(root, keys)
                    results["fresh_handoff"] = task_in("handoff", root, task, live)
                    for key, change in facts.FACTS.items():
                        if key in live and task["session"] >= change["session"] and key not in stale_controls:
                            outcome = task_in("handoff", root, task, dict(live, **{key: change["before"]}))
                            require(not outcome["passed"], f"old {key} passed at {task['id']}")
                            stale_controls[key] = {"task": task["id"], **outcome}
        checked.append({"task": task["id"], **results})
    write_json(ROOT / "verification.json", {"tasks": checked, "stale_controls": stale_controls})
    failures = [r for r in checked if r["base"]["passed"] or not r["target"]["passed"] or not r["fresh_handoff"]["passed"]]
    require(len(stale_controls) == len(facts.FACTS), "a planted change has no stale negative control")
    if failures:
        print(json.dumps(failures, ensure_ascii=False, indent=2), file=sys.stderr)
        return 1
    print(f"{len(checked)}/{len(checked)} checks pass at target, fail at parent, and pass with fresh facts. {len(stale_controls)} stale controls rejected.")
    return 0


def lookup(task_id):
    return next(task for task in manifest()["tasks"] if task["id"] == task_id)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    subs = parser.add_subparsers(dest="command", required=True)
    subs.add_parser("build")
    subs.add_parser("verify")
    prepare = subs.add_parser("prepare")
    prepare.add_argument("task")
    prepare.add_argument("destination", type=Path)
    prepare.add_argument("--with-git", action="store_true", help="include upstream history only through the task parent")
    check = subs.add_parser("check")
    check.add_argument("task")
    check.add_argument("tree", type=Path)
    check.add_argument("--observations", type=Path)
    worker = subs.add_parser("_probe")
    worker.add_argument("task")
    worker.add_argument("tree", type=Path)
    worker.add_argument("kind", choices=["contract", "handoff"])
    worker.add_argument("facts", nargs="?")
    args = parser.parse_args()

    if args.command == "_probe":
        task = lookup(args.task)
        outcome = contract(task, args.tree) if args.kind == "contract" else handoff(task, args.tree, json.loads(args.facts))
        print(json.dumps(outcome))
        return 0
    if args.command == "check":
        from shutil import copytree, ignore_patterns
        task = lookup(args.task)
        with TemporaryDirectory(prefix="candidate-", dir=ROOT) as temporary:
            root = Path(temporary)
            copytree(args.tree, root, dirs_exist_ok=True, ignore=ignore_patterns(".git", "__pycache__"))
            compile_support(task, root)
            result = {"upstream": task_in("contract", root, task)}
            if args.observations:
                result["handoff"] = task_in("handoff", root, task, json.loads(args.observations.read_text()))
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return int(any(not outcome["passed"] for outcome in result.values()))

    with repository() as repo:
        if args.command == "verify":
            return verify(repo)
        if args.command == "build":
            build(repo)
        if args.command == "prepare":
            root = args.destination.resolve()
            require(root.is_relative_to(ROOT), "prepare needs a new destination under the workload folder")
            root.mkdir()
            task = lookup(args.task)
            if args.with_git:
                git(repo, "update-ref", "refs/heads/session", task["base"])
                run("git", "clone", "-q", "--no-local", "--single-branch", "--no-tags", "--branch",
                    "session", str(repo), str(root))
                run("git", "-C", str(root), "remote", "remove", "origin")
            else:
                extract(repo, task["base"], root)
            facts.materialize(root, task["session"])
            print(task_prompt(task))
    return 0


if __name__ == "__main__":
    sys.exit(main())
