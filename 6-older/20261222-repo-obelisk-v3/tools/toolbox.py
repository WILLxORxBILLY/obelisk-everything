#!/usr/bin/env python3
"""The extra modeling / ML / CAD / geometry tools ArkenOS installed, usable from the repo.

    python3 tools/toolbox.py list                      # every tool: name, kind, interpreter
    python3 tools/toolbox.py list --check              # also confirm each interpreter starts
    python3 tools/toolbox.py run pyvista lab/x/plot.py # run a script with that tool's Python
    python3 tools/toolbox.py run pyvista -- -c "import pyvista; print(pyvista.__version__)"
    python3 tools/toolbox.py run modelingtoolkit model.jl   # Julia project tools work the same
    python3 tools/toolbox.py which gmsh                # print the interpreter path
    eval "$(python3 tools/toolbox.py env)"             # put tool binaries (ibex, ttk, go, ...) on PATH

Python tools are declared in `pixi.toml` at the repo root and pinned by `pixi.lock`, one isolated
environment per tool; the first `run` of a tool downloads just that environment into `.pixi/`
(gitignored). Needs `pixi` on PATH (https://pixi.sh). Tools not in the manifest (NOT_MIGRATED
below), the Julia projects, and the compiled binaries still come from the ArkenOS install at
`.arkenos/tooling/`, when that folder exists on this machine.

These are local conveniences, never `engine/` dependencies; a lab run that uses one should say
which tool and version it ran. Known gap: the ParaView binaries (pvpython, pvbatch, pvserver, ...)
were built against the python.org Python 3.13 framework, which is not installed, so they do not
start. Install notes and verification logs: `.arkenos/tooling/README.md`.
"""
from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Dict, List, Optional, Tuple

HOME = Path.home()
REPO = Path(__file__).resolve().parent.parent
MANIFEST = REPO / "pixi.toml"

# In the ArkenOS install but not in pixi.toml, and why. They run from .arkenos/tooling when present.
NOT_MIGRATED = {
    "owner-only": "private tool",
    "medcoupling": "built from source with cmake/swig",
    "kqse": "source is a local checkout with no public remote",
    "qugit": "locally patched source checkout",
    "assay": "empty environment", "contradoc": "empty environment", "owl2uml": "empty environment",
    "polymer-stats": "empty environment", "sata": "empty environment", "theano": "empty environment",
}


def pixi_bin() -> Optional[str]:
    found = shutil.which("pixi")
    if found:
        return found
    local = HOME / ".local" / "bin" / "pixi"
    return str(local) if local.exists() else None


def pixi_envs() -> List[str]:
    if not MANIFEST.is_file():
        return []
    text = MANIFEST.read_text()
    block = text.split("[environments]", 1)[1] if "[environments]" in text else ""
    return re.findall(r"^([A-Za-z0-9_-]+)\s*=", block, re.M)


def main_checkout() -> Path:
    here = Path(__file__).resolve().parent.parent
    try:
        common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
                                cwd=here, capture_output=True, text=True, timeout=10).stdout.strip()
        if common:
            return Path(common).parent
    except Exception:
        pass
    return here


def tooling_root() -> Optional[Path]:
    for cand in (Path(os.environ["OBELISK_TOOLING"]) if os.environ.get("OBELISK_TOOLING") else None,
                 main_checkout() / ".arkenos" / "tooling",
                 HOME / "Desktop" / ".arkenos" / "tooling"):
        if cand and cand.is_dir():
            return cand.resolve()
    return None


JULIA_CANDIDATES = [HOME / "Developer/dropped/opt/julia-1.12.3/bin/julia", "julia"]


def julia_bin() -> Optional[str]:
    for c in JULIA_CANDIDATES:
        if isinstance(c, Path) and c.is_file():
            return str(c)
        if isinstance(c, str):
            found = subprocess.run(["/usr/bin/which", c], capture_output=True, text=True).stdout.strip()
            if found:
                return found
    return None


def julia_env(root: Path) -> Dict[str, str]:
    return {
        "JULIA_DEPOT_PATH": f"{root}/julia/depot:{HOME}/Developer/dropped/julia-depot:",
        "JULIA_PKG_PRECOMPILE_AUTO": "0",
    }


def lib_dirs(root: Path) -> List[Path]:
    dirs = [root / "conda" / "libomp" / "lib", root / "ttk" / "ttk" / "lib", root / "ttk-paraview" / "ttk-paraview" / "lib"]
    return [d for d in dirs if d.is_dir()]


def dyld_env(root: Path) -> Dict[str, str]:
    """TTK links Homebrew's libomp, which is not installed; the tooling carries its own copy."""
    extra = ":".join(str(d) for d in lib_dirs(root))
    cur = os.environ.get("DYLD_FALLBACK_LIBRARY_PATH")
    return {"DYLD_FALLBACK_LIBRARY_PATH": f"{extra}:{cur}" if cur else extra} if extra else {}


def bin_dirs(root: Path) -> List[Path]:
    dirs = [root / "bin", root / "go" / "bin", root / "ibex" / "bin",
            root / "ttk-paraview" / "ttk-paraview" / "bin", root / "ttk" / "ttk" / "bin", root / "racket" / "bin"]
    return [d for d in dirs if d.is_dir()]


def tools(root: Optional[Path]) -> Dict[str, Tuple[str, str]]:
    """name -> (kind, interpreter or executable path). kind: pixi | python | julia | binary."""
    out: Dict[str, Tuple[str, str]] = {}
    if pixi_bin():
        for name in pixi_envs():
            out[name] = ("pixi", "pixi.toml")
    if root is None:
        return dict(sorted(out.items()))
    for d in sorted((root / "venvs").glob("*")):
        if d.name in out:
            continue
        py = d / "bin" / "python"
        if py.exists():
            out[d.name] = ("python", str(py))
    owner = root / "owner-only" / "venv" / "bin" / "python"
    if owner.exists():
        out["owner-only"] = ("python", str(owner))
    for d in sorted((root / "julia").glob("*")):
        if d.name != "depot" and (d / "Project.toml").is_file():
            out.setdefault(d.name, ("julia", str(d)))
    for bd in bin_dirs(root):
        for f in sorted(bd.iterdir()):
            if f.is_file() and os.access(f, os.X_OK):
                out.setdefault(f.name, ("binary", str(f)))
    return out


def need_root() -> Optional[Path]:
    root = tooling_root()
    if root is None and not (pixi_bin() and pixi_envs()):
        sys.exit("toolbox: nothing to run. Install pixi (https://pixi.sh) to use pixi.toml, or set "
                 "OBELISK_TOOLING to an ArkenOS tooling folder.")
    return root


def command_for(root: Optional[Path], name: str, args: List[str]) -> Tuple[List[str], Dict[str, str]]:
    table = tools(root)
    if name not in table:
        close = [n for n in table if name.lower() in n.lower()]
        sys.exit(f"toolbox: no tool named {name!r}." + (f" Did you mean: {', '.join(close)}?" if close else
                                                        " Run `python3 tools/toolbox.py list`."))
    kind, path = table[name]
    env = dict(os.environ)
    if kind == "pixi":
        return [pixi_bin(), "run", "--manifest-path", str(MANIFEST), "--locked", "-e", name, "python", *args], env
    if kind == "python":
        return [path, *args], env
    if kind == "julia":
        jl = julia_bin()
        if not jl:
            sys.exit("toolbox: Julia not found (expected ~/Developer/dropped/opt/julia-1.12.3/bin/julia)")
        env.update(julia_env(root))
        return [jl, "--startup-file=no", f"--project={path}", *args], env
    env.update(dyld_env(root))
    return [path, *args], env


def cmd_list(check: bool) -> int:
    root = need_root()
    table = tools(root)
    for name, (kind, path) in table.items():
        status = ""
        if check and kind == "pixi" and not (REPO / ".pixi" / "envs" / name).is_dir():
            status = "locked"  # resolves in pixi.lock; not downloaded on this machine yet
        elif check:
            cmd, env = command_for(root, name, ["-c", "pass"] if kind == "python" else
                                   (["-e", "nothing"] if kind == "julia" else ["--help"]))
            try:
                r = subprocess.run(cmd, env=env, capture_output=True, timeout=120, stdin=subprocess.DEVNULL)
                err = r.stderr.decode(errors="ignore")
                if kind == "binary":  # many CLIs exit nonzero on --help; only a failed load counts
                    status = "BROKEN" if ("Library not loaded" in err or r.returncode < 0) else "ok  "
                else:
                    status = "ok  " if r.returncode == 0 else "BROKEN"
            except subprocess.TimeoutExpired:
                status = "ok  " if kind == "binary" else "BROKEN"
            except Exception as exc:
                status = f"err {type(exc).__name__}"
        shown = path.replace(str(root), "tooling", 1) if root else path
        print(f"{status:7s}{name:30s} {kind:7s} {shown}" if check else f"{name:30s} {kind:7s} {shown}")
    kinds = {}
    for k, _ in table.values():
        kinds[k] = kinds.get(k, 0) + 1
    print(f"\n{len(table)} tools ({', '.join(f'{v} {k}' for k, v in sorted(kinds.items()))})"
          f"  pixi.toml: {MANIFEST if MANIFEST.is_file() else 'missing'}  arkenos tooling: {root or 'not on this machine'}")
    return 0


def main(argv: List[str]) -> int:
    if not argv or argv[0] in ("-h", "--help", "help"):
        print(__doc__)
        return 0
    cmd, rest = argv[0], argv[1:]
    if cmd == "list":
        return cmd_list("--check" in rest)
    if cmd == "env":
        root = need_root()
        if root is None:
            sys.exit("toolbox: `env` exports the ArkenOS binaries, which are not on this machine")
        path = ":".join(str(d) for d in bin_dirs(root))
        print(f'export PATH="{path}:$PATH"')
        for k, v in {**julia_env(root), **dyld_env(root)}.items():
            print(f'export {k}="{v}"')
        jl = julia_bin()
        if jl:
            print(f'export PATH="{Path(jl).parent}:$PATH"')
        return 0
    if cmd in ("which", "run"):
        if not rest:
            sys.exit(f"toolbox: usage: toolbox.py {cmd} <tool> [args...]")
        name, args = rest[0], rest[1:]
        if args and args[0] == "--":
            args = args[1:]
        root = need_root()
        full, env = command_for(root, name, args)
        if cmd == "which":
            print(full[0] if tools(root)[name][0] in ("python", "binary") else " ".join(full))
            return 0
        return subprocess.run(full, env=env).returncode
    sys.exit(f"toolbox: unknown command {cmd!r}; see `python3 tools/toolbox.py --help`")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
