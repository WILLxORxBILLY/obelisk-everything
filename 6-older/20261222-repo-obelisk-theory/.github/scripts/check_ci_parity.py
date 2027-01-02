#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""What GitHub checks on a push that the local checks did not (tracker #236, 2026-11-14).

On 2026-11-14 nine pushes to main passed `make check` and `check_all.py` here and failed on GitHub,
each sending a failure email, for reasons the local checks never looked at. This check looks at them
before the push:

  whitespace   the Architecture workflow's last step is `git diff --check <before> HEAD` over the
               pushed commits. This runs the same command over the commits not yet on the remote's
               main, and over the working tree. Paths marked `-whitespace` in .gitattributes
               (verbatim evidence) are skipped by git itself, there as here.
  separators   the Package workflow runs package/tests on Windows, where str(path) uses backslashes.
               A test under package/tests that builds text from `str(<path>.relative_to(...))`
               compares differently there. Use `.as_posix()`.

  workflows    every workflow cancels its older run when a newer push arrives and gives every job a time
               limit (on 2026-11-14 ten Proof runs compiled Mathlib from source at once, for hours); the
               Proof workflow provisions the pinned packages on the runner before reproduce.sh, which
               runs no download command itself and stops when they are absent.

This is three things GitHub checks, not everything it checks. The package build, install and tests on
Linux, macOS and Windows under Python 3.12 to 3.14 (it needs downloads this machine does not make) and
the Lean build on a fresh runner cannot be run here; they are seen only by waiting for GitHub's result
after the push, which push_main.sh does.

Usage: check_ci_parity.py [ROOT] [--remote NAME]. Without --remote the range is measured against the
push remote's main (neworigin), else the closest remote main HEAD descends from, else local main.
Exit 0 when clean, 1 with one line per finding, 2 when there is no main to measure against.
No hash, count or line number is kept here.
"""
from __future__ import annotations

import ast
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PUSH_REMOTE = "neworigin"  # where main is pushed (CLAUDE.md); used when the caller names no remote
# What may be done with the result of <path>.relative_to(...) without turning it into platform text.
PATH_USES = {"as_posix", "parts", "name", "stem", "suffix", "suffixes", "parent", "parents", "joinpath",
             "with_suffix", "with_name", "exists", "is_file", "is_dir", "read_text", "read_bytes", "open",
             "match", "relative_to", "resolve"}


def git(root: Path, *args: str) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "-C", str(root), *args], capture_output=True, text=True)


def remote_main(root: Path, remote: str | None = None) -> str | None:
    """The ref the push is measured against. A named remote's main, exactly (None if it has none); else
    the push remote's main (PUSH_REMOTE) if it exists; else, of the other remotes' main branches that HEAD
    descends from, the one with the fewest commits between it and HEAD; else local main."""
    def exists(ref: str) -> bool:
        return git(root, "rev-parse", "-q", "--verify", ref).returncode == 0
    if remote is not None:
        ref = f"refs/remotes/{remote}/main"
        return ref if exists(ref) else None
    if exists(f"refs/remotes/{PUSH_REMOTE}/main"):
        return f"refs/remotes/{PUSH_REMOTE}/main"
    refs = git(root, "for-each-ref", "--format=%(refname)", "refs/remotes").stdout.split()
    best = None
    for ref in sorted(r for r in refs if r.endswith("/main")):
        if git(root, "merge-base", "--is-ancestor", ref, "HEAD").returncode != 0:
            continue
        ahead = int(git(root, "rev-list", "--count", f"{ref}..HEAD").stdout.strip() or 0)
        if best is None or ahead < best[0]:
            best = (ahead, ref)
    if best:
        return best[1]
    return "refs/heads/main" if exists("refs/heads/main") else None


def whitespace(root: Path, remote: str | None = None) -> tuple[list[str], str | None]:
    ref = remote_main(root, remote)
    if ref is None:
        return [], None
    base = git(root, "merge-base", "HEAD", ref).stdout.strip()
    if not base:
        return [], None
    found = []
    for label, args in (("in the commits not yet on " + ref, ["diff", "--check", base, "HEAD"]),
                        ("in the working tree", ["diff", "--check", "HEAD"])):
        out = git(root, *args)
        if out.returncode != 0:
            lines = [l for l in out.stdout.splitlines() if re.match(r"^[^+\-\s].*:\d+: ", l)]
            found += [f"WHITESPACE {label}: {l}" for l in lines] or [f"WHITESPACE {label}: git diff --check failed"]
    return found, ref


def separators(root: Path) -> list[str]:
    """In package/tests (the only tests GitHub also runs on Windows): the result of <path>.relative_to(...)
    used as text, and os.sep / os.path.relpath. A relative path may be used as a path (`/`, .parts, .name,
    ...) or turned into text with .as_posix(); anything else gives backslashes on Windows."""
    found = []
    tests = root / "package" / "tests"
    for path in sorted(tests.rglob("*.py")) if tests.is_dir() else []:
        name = path.relative_to(root).as_posix()
        try:
            tree = ast.parse(path.read_text(encoding="utf-8"))
        except SyntaxError as error:
            found.append(f"SEPARATOR {name}:{error.lineno}: cannot be parsed, so it was not checked")
            continue
        parents = {child: node for node in ast.walk(tree) for child in ast.iter_child_nodes(node)}
        text_of = "as text it has backslashes on Windows, where the Package workflow also runs: use .as_posix()"

        def is_relative(node: ast.AST) -> bool:
            return isinstance(node, ast.Call) and isinstance(node.func, ast.Attribute) and node.func.attr == "relative_to"

        # Names a relative path was stored under: `rel = p.relative_to(root)`.
        stored = {t.id for n in ast.walk(tree) if isinstance(n, ast.Assign) and is_relative(n.value)
                  for t in n.targets if isinstance(t, ast.Name)}

        def as_text(node: ast.AST) -> bool:
            """Is this relative path (the call, or a name it was stored under) being turned into text here?"""
            parent = parents.get(node)
            if isinstance(parent, ast.Call) and isinstance(parent.func, ast.Name) and parent.func.id in ("str", "repr", "print"):
                return True
            if isinstance(parent, ast.FormattedValue):
                return True
            if isinstance(parent, ast.BinOp) and isinstance(parent.op, (ast.Mod, ast.Add)):
                return True
            if isinstance(parent, ast.Tuple) and isinstance(parents.get(parent), ast.BinOp) and isinstance(parents[parent].op, ast.Mod):
                return True
            return False

        for node in ast.walk(tree):
            if isinstance(node, ast.Attribute) and isinstance(node.value, ast.Name) and node.value.id == "os" and node.attr == "sep":
                found.append(f"SEPARATOR {name}:{node.lineno}: os.sep is a backslash on Windows, where the Package workflow also runs")
            elif (isinstance(node, ast.Call) and isinstance(node.func, ast.Attribute) and node.func.attr == "relpath"
                    and isinstance(node.func.value, ast.Attribute) and node.func.value.attr == "path"):
                found.append(f"SEPARATOR {name}:{node.lineno}: os.path.relpath gives backslashes on Windows; use Path(...).relative_to(...).as_posix()")
            elif is_relative(node):
                parent = parents.get(node)
                as_path = (isinstance(parent, ast.Attribute) and parent.attr in PATH_USES) or \
                          (isinstance(parent, ast.BinOp) and isinstance(parent.op, ast.Div)) or \
                          (isinstance(parent, ast.Assign) and all(isinstance(t, ast.Name) for t in parent.targets))
                if as_text(node) or not as_path:
                    found.append(f"SEPARATOR {name}:{node.lineno}: the result of .relative_to(...) is used as it is; {text_of}")
            elif isinstance(node, ast.Name) and node.id in stored and isinstance(node.ctx, ast.Load) and as_text(node):
                found.append(f"SEPARATOR {name}:{node.lineno}: `{node.id}` holds a relative path and is turned into text here; {text_of}")
    return found


def workflows(root: Path) -> list[str]:
    found = []
    folder = root / ".github" / "workflows"
    for path in sorted(list(folder.glob("*.yml")) + list(folder.glob("*.yaml"))) if folder.is_dir() else []:
        text = "\n".join(l for l in path.read_text(encoding="utf-8").splitlines() if not l.lstrip().startswith("#")) + "\n"
        name = path.relative_to(root).as_posix()
        if not re.search(r"^concurrency:\n(?:  .*\n)*?  cancel-in-progress: true$", text, re.MULTILINE):
            found.append(f"WORKFLOW {name}: no `concurrency:` block with `cancel-in-progress: true`; older runs would pile up")
        jobs, limits = len(re.findall(r"^    runs-on:", text, re.MULTILINE)), len(re.findall(r"^    timeout-minutes:", text, re.MULTILINE))
        if limits < jobs:
            found.append(f"WORKFLOW {name}: {jobs} job(s) but {limits} `timeout-minutes:`; a job without a limit can run for hours")
        if "reproduce.sh" in text:
            fetch, build = text.find("run: lake exe cache get"), text.find("run: sh theory/proofs/reproduce.sh")
            if fetch < 0 or build < 0 or fetch > build:
                found.append(f"WORKFLOW {name}: reproduce.sh stops on a runner without the pinned packages; "
                             "provision them first with a `lake exe cache get` step")
    return found


def main(argv: list[str]) -> int:
    args = argv[1:]
    remote = None
    if "--remote" in args:
        i = args.index("--remote")
        if i + 1 >= len(args):
            print("check_ci_parity: --remote needs a name", file=sys.stderr)
            return 2
        remote = args[i + 1]
        del args[i:i + 2]
    root = Path(args[0]).resolve() if args else ROOT
    ws, ref = whitespace(root, remote)
    if ref is None:
        what = f"remote {remote} has no main" if remote else "no remote main and no local main"
        print(f"check_ci_parity: STOPPED: {what} to measure the push against", file=sys.stderr)
        return 2
    found = ws + separators(root) + workflows(root)
    for line in found:
        print(line)
    if found:
        print(f"check_ci_parity: {len(found)} finding(s), measured against {ref}. GitHub would fail this push. Fix each "
              "line: strip the trailing whitespace (or, for verbatim evidence, keep the file under records/runs/, "
              "research/handoffs/ or theory/history/, which .gitattributes exempts); use .as_posix() in the test; "
              "give the workflow what the line names.")
        return 1
    print(f"check_ci_parity: clean against {ref}: whitespace in the commits not yet there and in the working tree; "
          "platform path text in package/tests; the workflow files. NOT covered here, and seen only by waiting for "
          "GitHub after the push (push_main.sh does): the package build and install on Linux, macOS and Windows "
          "under Python 3.12 to 3.14, and the Lean build on a fresh runner.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
