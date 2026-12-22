#!/usr/bin/env python3
"""Lightweight mechanical verification gate for Obelisk v3 (competency via tooling, not paralysis by rules).

Modes:
  python3 tools/check.py            # Fast check (a few seconds): auto-syncs INDEX.md, checks canon lock, AGENTS size,
                                    # file hygiene (<=2MB), markdown links, zero-sorry scan, and stdlib tests.
  python3 tools/check.py --strict   # Full check (about 1.5 min measured; dominated by Lean builds): adds Lean builds (Canon+Lenses+Mathlib), Node viewer tests,
                                    # and NumPy/SciPy suites (constraint_field, acquisition, coherent_bridge, learned_map,
                                    # maintained engine/checks_2031 suites), failing on any skip.
"""
from __future__ import annotations

import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
from intake import parse_frontmatter, sync_indices  # noqa: E402

# .arkenos/ and .optimus/ are ArkenOS workspace state (gitignored, never authoritative [R-024]).
SKIP_DIRS = {".lake", "__pycache__", ".git", ".venv", "node_modules", ".letta", ".arkenos", ".optimus", ".pixi"}
FORBIDDEN_NAMES = {"saved-scratch"}
MAX_FILE_BYTES = 2 * 1024 * 1024
CANON_DOCS = ("geometry.md", "fields_and_state.md", "measurement.md")
VALID_THEORY_STATUS = {
    "proved-theorem",
    "conditional-result",
    "candidate-model",
    "lens",
    "dead-end-registry",
    "note",
}


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def find_executable(name: str, extra_paths: Tuple[str, ...]) -> Optional[str]:
    found = shutil.which(name)
    if found:
        return found
    for candidate in extra_paths:
        p = Path(candidate).expanduser()
        if p.is_file() and os.access(str(p), os.X_OK):
            return str(p)
    return None


def gate_1_canon() -> List[str]:
    errors: List[str] = []
    canon_dir = ROOT / "canon"
    lock_file = canon_dir / "LOCK.sha256"
    if not lock_file.is_file():
        return ["canon/LOCK.sha256 is missing (run `python3 tools/seal.py --canon`)"]

    for line in lock_file.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line:
            continue
        parts = line.split()
        if len(parts) != 2:
            errors.append(f"Malformed LOCK.sha256 line: {line}")
            continue
        expected_hash, rel_name = parts
        target = canon_dir / rel_name
        if not target.is_file():
            errors.append(f"Locked canon file missing: canon/{rel_name}")
            continue
        actual_hash = sha256_file(target)
        if actual_hash != expected_hash:
            errors.append(
                f"Canon lock mismatch for canon/{rel_name} (if Will authorized this change, run `python3 tools/seal.py --canon`)"
            )

    ruling_ids: Set[str] = set()
    rulings_path = canon_dir / "rulings.jsonl"
    for lineno, raw in enumerate(rulings_path.read_text(encoding="utf-8").splitlines(), start=1):
        if not raw.strip():
            continue
        try:
            obj = json.loads(raw)
        except json.JSONDecodeError as exc:
            errors.append(f"canon/rulings.jsonl:{lineno}: invalid JSON ({exc})")
            continue
        rid = obj.get("id")
        if not isinstance(rid, str) or not re.match(r"^R-\d{3}$", rid):
            errors.append(f"canon/rulings.jsonl:{lineno}: invalid id {rid!r}")
        elif rid in ruling_ids:
            errors.append(f"canon/rulings.jsonl:{lineno}: duplicate id {rid}")
        else:
            ruling_ids.add(rid)

    for doc in CANON_DOCS:
        text = (canon_dir / doc).read_text(encoding="utf-8")
        if "Explicit Scope Note" in text or "Explicit Scope Exclusion" in text:
            errors.append(f"canon/{doc}: contains Explicit Scope Note/Exclusion bloat (use the Scope Table instead)")
        for lineno, line in enumerate(text.splitlines(), start=1):
            if "`Foundational Stipulation`" in line and not line.startswith("|"):
                cited = re.findall(r"`\[(R-\d{3})\]`", line)
                if not cited:
                    errors.append(f"canon/{doc}:{lineno}: Foundational Stipulation missing `[R-NNN]` citation")
                for cid in cited:
                    if cid not in ruling_ids:
                        errors.append(f"canon/{doc}:{lineno}: unknown ruling ID {cid}")
    return errors


def gate_2_spatial_maps() -> List[str]:
    errors: List[str] = []
    root_agents = ROOT / "AGENTS.md"
    if not root_agents.is_file():
        errors.append("Root AGENTS.md missing")
    elif root_agents.stat().st_size > 4096:
        errors.append(f"Root AGENTS.md exceeds 4096 bytes ({root_agents.stat().st_size} B)")

    for sub in ("canon", "theory", "engine", "lab"):
        sub_agents = ROOT / sub / "AGENTS.md"
        if not sub_agents.is_file():
            errors.append(f"{sub}/AGENTS.md missing")
        elif sub_agents.stat().st_size > 2048:
            errors.append(f"{sub}/AGENTS.md exceeds 2048 bytes ({sub_agents.stat().st_size} B)")

    skills_link = ROOT / ".claude" / "skills"
    if not skills_link.is_symlink():
        errors.append(".claude/skills must be a symlink to ../.agents/skills")
    elif not skills_link.resolve().is_dir():
        errors.append(".claude/skills symlink is broken")
    return errors


def gate_3_hygiene() -> List[str]:
    errors: List[str] = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        rel_dir = Path(dirpath).relative_to(ROOT)
        for d in list(dirnames):
            if d in FORBIDDEN_NAMES:
                errors.append(f"Forbidden directory present: {(rel_dir / d).as_posix()}")
            if d in SKIP_DIRS:
                dirnames.remove(d)
                continue
            if " " in d:
                errors.append(f"Space in directory name: {(rel_dir / d).as_posix()}")
        for fn in filenames:
            if fn in FORBIDDEN_NAMES:
                errors.append(f"Forbidden file present: {(rel_dir / fn).as_posix()}")
            if " " in fn:
                errors.append(f"Space in filename: {(rel_dir / fn).as_posix()}")
            fpath = Path(dirpath) / fn
            if not fpath.is_symlink():
                sz = fpath.stat().st_size
                if sz > MAX_FILE_BYTES:
                    errors.append(f"File exceeds 2 MB limit ({sz} B): {(rel_dir / fn).as_posix()}")
    return errors


def gate_4_theory_and_lab() -> List[str]:
    errors: List[str] = []

    # Lightweight theory frontmatter check: only require title and status
    theory_dir = ROOT / "theory"
    for path in sorted(theory_dir.rglob("*.md")):
        rel = path.relative_to(theory_dir).as_posix()
        if rel in ("AGENTS.md", "INDEX.md"):
            continue
        fm = parse_frontmatter(path.read_text(encoding="utf-8"))
        for k in ("title", "status"):
            if k not in fm:
                errors.append(f"theory/{rel}: missing frontmatter key '{k}'")
        st = fm.get("status")
        if st and st not in VALID_THEORY_STATUS:
            errors.append(f"theory/{rel}: invalid status '{st}'")

    # Lightweight lab check: exploratory folders need zero ceremony;
    # sealed folders verify seal.sha256; completed folders verify 3D Hilbert replay ([R-028]).
    lab_dir = ROOT / "lab"
    exp_pattern = re.compile(r"^[a-z0-9][a-z0-9_-]*$")
    for entry in sorted(lab_dir.iterdir()):
        if not entry.is_dir() or entry.name.startswith("_"):
            continue
        if not exp_pattern.match(entry.name):
            errors.append(f"lab/{entry.name}: directory name must be lowercase alphanumeric/Slug")
            continue
        mf = entry / "manifest.json"
        if not mf.is_file():
            # Exploratory folder without manifest.json is allowed during rapid probing
            continue
        try:
            m = json.loads(mf.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            errors.append(f"lab/{entry.name}/manifest.json: invalid JSON ({exc})")
            continue
        for req in ("id", "title", "status", "verdict"):
            if req not in m:
                errors.append(f"lab/{entry.name}/manifest.json: missing '{req}'")
        status = m.get("status", "explore")
        if status == "sealed":
            seal_path = entry / "seal.sha256"
            if not seal_path.is_file():
                errors.append(f"lab/{entry.name}: status is 'sealed' but seal.sha256 is missing")
            else:
                for line in seal_path.read_text(encoding="utf-8").splitlines():
                    if not line.strip():
                        continue
                    exp_hash, fname = line.split(None, 1)
                    f_target = entry / fname.strip()
                    if not f_target.is_file() or sha256_file(f_target) != exp_hash:
                        errors.append(f"lab/{entry.name}: seal.sha256 mismatch on {fname.strip()}")
        if status == "completed":
            replay = entry / str(m.get("replay_html", "replay.html"))
            if not replay.is_file():
                errors.append(
                    f"lab/{entry.name}: completed experiment missing 3D Hilbert replay {replay.name} ([R-028])"
                )
    errors.extend(gate_4b_obelisk_arms(lab_dir))
    errors.extend(gate_4c_invalid_quarantine(lab_dir))
    return errors


# Obelisk arms must be built through engine.coherent_bridge.obelisk_system.ObeliskSystem.
# A lab experiment is an Obelisk arm if any of its .py files imports one of these construction modules.
CONSTRUCTION_MODULES = {
    f"engine.coherent_bridge.{name}"
    for name in ("obelisk_system", "smooth_profiles", "roughness", "reciprocal", "code_interface", "bridge")
}
OBELISK_SYSTEM_MODULE = "engine.coherent_bridge.obelisk_system"
# Builders that ObeliskSystem wraps. Calling them from lab code rebuilds the construction by hand.
FORBIDDEN_BUILDERS = {
    "engine.coherent_bridge.smooth_profiles": {"smooth_operators"},
    "engine.coherent_bridge.roughness": {"roughness"},
    "engine.coherent_bridge.reciprocal": {"ReciprocalObserver"},
}
# Experiments that predate ObeliskSystem (commit caafebe) and are not INVALID. Frozen: never add to this set.
# Their results are not evidence about the full construction.
LEGACY_LAB_EXPERIMENTS = frozenset({"native_cell_rival_geometry"})
# INVALID (not a test of Obelisk) experiments live here, kept as a record and never reused
# (registered-report quality checks: Chambers 2013; retraction marking: COPE, Wager et al. 2009).
INVALID_DIR = "_invalid"


def _engine_imports(path: Path) -> Tuple[List[Tuple[str, Set[str], int]], Optional[str]]:
    """Return (module, imported names, line) for every engine.* import in a Python file."""
    import ast

    try:
        tree = ast.parse(path.read_text(encoding="utf-8"), filename=str(path))
    except (SyntaxError, UnicodeDecodeError) as exc:
        return [], f"cannot parse ({exc})"
    found: List[Tuple[str, Set[str], int]] = []
    for node in ast.walk(tree):
        if isinstance(node, ast.ImportFrom) and node.module and node.level == 0:
            if node.module == "engine" or node.module.startswith("engine."):
                found.append((node.module, {a.name for a in node.names}, node.lineno))
        elif isinstance(node, ast.Import):
            for alias in node.names:
                if alias.name.startswith("engine."):
                    found.append((alias.name, {"*module*"}, node.lineno))
    return found, None


def _has_invalid_component(text: str, names: frozenset = frozenset()) -> bool:
    """True if a path/module-like string has `_invalid` as a whole component ('lab/_invalid/x', '../_invalid',
    'lab._invalid.mod', r'lab\\_invalid'). Substrings such as 'is_invalid' or 'x_invalid_y' do not count."""
    parts = re.split(r"[/\\.]", text)
    return INVALID_DIR in parts or any(p in names for p in parts)


def _invalid_reuse_findings(tree, in_lab: bool, names: frozenset = frozenset()) -> List[Tuple[int, str]]:
    """(line, message) for every way code outside lab/_invalid can reuse a quarantined experiment.
    Imports (any form, incl. `from lab import _invalid`, relative) are flagged everywhere; string constants naming a
    `_invalid` path component (importlib.import_module, spec_from_file_location, runpy.run_path, exec(open(..)),
    Path(...) / "_invalid", '../_invalid/') and sys.path edits are flagged in lab/ code. `names` are the
    quarantined experiment directory names: a path component equal to one (e.g. ROOT / "lab" / "<name>" / "run.py",
    a stale pre-quarantine path) is flagged too. Docstrings and bare string statements are exempt (documentation); comments never reach the AST."""
    import ast

    out: List[Tuple[int, str]] = []
    doc_consts = {
        id(n.value)
        for n in ast.walk(tree)
        if isinstance(n, ast.Expr) and isinstance(n.value, ast.Constant) and isinstance(n.value.value, str)
    }
    for node in ast.walk(tree):
        if isinstance(node, ast.ImportFrom):
            cands = [node.module or ""] + [f"{node.module or ''}.{a.name}" for a in node.names]
            if any(_has_invalid_component(n) for n in cands):
                out.append((node.lineno, f"imports from lab/{INVALID_DIR}"))
        elif isinstance(node, ast.Import):
            if any(_has_invalid_component(a.name) for a in node.names):
                out.append((node.lineno, f"imports from lab/{INVALID_DIR}"))
        elif in_lab and isinstance(node, ast.Call) and getattr(node.func, "attr", "") in ("insert", "append"):
            if "sys.path" in ast.unparse(node.func) and INVALID_DIR in ast.unparse(node):
                out.append((node.lineno, f"puts lab/{INVALID_DIR} on sys.path"))
        elif (
            in_lab
            and isinstance(node, ast.Constant)
            and isinstance(node.value, str)
            and id(node) not in doc_consts
            and _has_invalid_component(node.value, names)
        ):
            out.append((node.lineno, f"string references a lab/{INVALID_DIR} path ({node.value[:60]!r})"))
    return sorted(set(out))


def gate_4c_invalid_quarantine(lab_dir: Path, root: Optional[Path] = None) -> List[str]:
    """INVALID experiments must sit in lab/_invalid/ with a reason and an authority; nothing else may
    import them, put them on sys.path, or cite them without saying INVALID on the same line."""
    import ast

    root = root or ROOT
    errors: List[str] = []
    inv = lab_dir / INVALID_DIR
    for entry in sorted(lab_dir.iterdir()):
        mf = entry / "manifest.json"
        if not entry.is_dir() or entry.name == INVALID_DIR or not mf.is_file():
            continue
        try:
            if json.loads(mf.read_text(encoding="utf-8")).get("verdict") == "INVALID":
                errors.append(f"lab/{entry.name}: verdict INVALID must live under lab/{INVALID_DIR}/")
        except json.JSONDecodeError:
            pass
    if inv.is_dir():
        for entry in sorted(inv.iterdir()):
            if not entry.is_dir() or entry.name.startswith((".", "_")):
                continue
            mf = entry / "manifest.json"
            try:
                m = json.loads(mf.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                errors.append(f"lab/{INVALID_DIR}/{entry.name}: missing or invalid manifest.json")
                continue
            if m.get("verdict") != "INVALID":
                errors.append(f"lab/{INVALID_DIR}/{entry.name}: verdict must be INVALID")
            for req in ("invalid_reason", "invalidated_by"):
                if not str(m.get(req, "")).strip():
                    errors.append(f"lab/{INVALID_DIR}/{entry.name}/manifest.json: missing '{req}'")
            if m.get("status") in ("completed", "sealed"):
                errors.append(f"lab/{INVALID_DIR}/{entry.name}: an INVALID experiment cannot be {m['status']}")
    inv_names = frozenset(
        e.name for e in inv.iterdir() if e.is_dir() and not e.name.startswith((".", "_"))
    ) if inv.is_dir() else frozenset()
    # No reuse: Python imports / sys.path / path-string references into lab/_invalid from outside it.
    for py in sorted(root.rglob("*.py")):
        rel_parts = py.relative_to(root).parts
        if any(part in SKIP_DIRS for part in rel_parts) or rel_parts[:2] == ("lab", INVALID_DIR):
            continue
        try:
            tree = ast.parse(py.read_text(encoding="utf-8"))
        except (SyntaxError, UnicodeDecodeError):
            continue
        in_lab = rel_parts[:1] == ("lab",)
        for lineno, what in _invalid_reuse_findings(tree, in_lab, inv_names):
            errors.append(f"{py.relative_to(root).as_posix()}:{lineno}: {what}")
    # Citations: a markdown line linking into lab/_invalid must say INVALID.
    for md in sorted(root.rglob("*.md")):
        rel_parts = md.relative_to(root).parts
        if any(part in SKIP_DIRS for part in rel_parts) or rel_parts[:2] == ("lab", INVALID_DIR) or md.name == "INDEX.md":
            continue
        for lineno, line in enumerate(md.read_text(encoding="utf-8").splitlines(), start=1):
            if f"{INVALID_DIR}/" in line and "](" in line and "INVALID" not in line.replace(f"{INVALID_DIR}/", ""):
                errors.append(f"{md.relative_to(root).as_posix()}:{lineno}: links into lab/{INVALID_DIR} without saying INVALID")
    return errors


def gate_4b_obelisk_arms(lab_dir: Path) -> List[str]:
    errors: List[str] = []
    for entry in sorted(lab_dir.iterdir()):
        if not entry.is_dir() or entry.name.startswith("_") or entry.name in LEGACY_LAB_EXPERIMENTS:
            continue
        is_arm = False
        has_system = False
        for py in sorted(entry.rglob("*.py")):
            if any(part in SKIP_DIRS for part in py.relative_to(entry).parts):
                continue
            rel = py.relative_to(ROOT).as_posix()
            imports, parse_err = _engine_imports(py)
            if parse_err:
                errors.append(f"{rel}: {parse_err}")
                continue
            for module, names, lineno in imports:
                if module == "engine.coherent_bridge":
                    # `from engine.coherent_bridge import smooth_profiles` reaches the internals unchecked.
                    hidden = names & {m.rsplit(".", 1)[1] for m in CONSTRUCTION_MODULES} - {"obelisk_system"}
                    if hidden:
                        errors.append(
                            f"{rel}:{lineno}: imports construction module(s) {sorted(hidden)} wholesale; "
                            "build Obelisk arms through ObeliskSystem"
                        )
                    if "obelisk_system" in names:
                        is_arm = has_system = True
                    if hidden:
                        is_arm = True
                    continue
                if module not in CONSTRUCTION_MODULES:
                    continue
                is_arm = True
                if module == OBELISK_SYSTEM_MODULE and ("ObeliskSystem" in names or "*module*" in names):
                    has_system = True
                if "*module*" in names and module != OBELISK_SYSTEM_MODULE:
                    errors.append(
                        f"{rel}:{lineno}: `import {module}` reaches construction internals unchecked; "
                        "import named helpers or use ObeliskSystem"
                    )
                bad = names & FORBIDDEN_BUILDERS.get(module, set())
                if bad:
                    errors.append(
                        f"{rel}:{lineno}: imports {sorted(bad)} from {module}; this rebuilds the construction "
                        "by hand. Use ObeliskSystem (its .ops, .G, .A, .L, .reciprocal_update) instead"
                    )
        if is_arm and not has_system:
            errors.append(
                f"lab/{entry.name}: uses Obelisk construction modules but never imports ObeliskSystem "
                f"from {OBELISK_SYSTEM_MODULE}; every Obelisk arm must be built through it"
            )
    return errors


def gate_5_links_and_indices() -> List[str]:
    errors: List[str] = []
    # Auto-sync indices in place so agents never get blocked by a stale INDEX.md
    sync_indices(ROOT)

    link_re = re.compile(r"\[[^\]]+\]\(([^)\n]+)\)")
    for md in sorted(ROOT.rglob("*.md")):
        if any(part in SKIP_DIRS for part in md.parts) or md.name == "20261124-72h-turn-ledger.md":
            continue
        text = md.read_text(encoding="utf-8")
        cleaned = re.sub(r"```.*?```", "", text, flags=re.DOTALL)
        for match in link_re.finditer(cleaned):
            raw_target = match.group(1).strip()
            if raw_target.startswith(("http://", "https://", "mailto:", "file://", "#")):
                continue
            target_no_anchor = raw_target.split("#", 1)[0]
            if not target_no_anchor:
                continue
            resolved = (md.parent / target_no_anchor).resolve()
            if not resolved.exists():
                rel_md = md.relative_to(ROOT).as_posix()
                errors.append(f"Broken markdown link in {rel_md}: ({raw_target})")
    return errors


def _run_cmd(cmd: List[str], cwd: Path, env: Optional[Dict[str, str]] = None) -> Tuple[int, str]:
    proc = subprocess.run(
        cmd,
        cwd=str(cwd),
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    return proc.returncode, proc.stdout


def _resolve_numeric_python(lab_python: Optional[str]) -> Tuple[Optional[str], List[str]]:
    """Find an interpreter with numpy+scipy for the strict-mode numeric suites. Returns (path, errors);
    errors is non-empty (and path None) when none is usable, so --strict can never silently skip them."""
    errors: List[str] = []
    py_num = lab_python
    if py_num:
        py_path = Path(py_num).expanduser()
        if not (py_path.is_file() and os.access(py_path, os.X_OK)):
            errors.append(f"--lab-python {py_num!r} is not an executable file")
            py_num = None
        else:
            py_num = str(py_path)
            rc_np, _ = _run_cmd([py_num, "-c", "import numpy, scipy"], ROOT)
            if rc_np != 0:
                errors.append(f"--lab-python {py_num!r} cannot import numpy and scipy")
                py_num = None
    else:
        local_venv = ROOT / ".venv" / "bin" / "python"  # gitignored; build with `uv venv .venv`
        default_venv = Path("/Users/will/Developer/obelisk-v2/lab/.venv-lab/bin/python")
        rc_np, _ = _run_cmd([sys.executable, "-c", "import numpy, scipy"], ROOT)
        if rc_np == 0:
            py_num = sys.executable
        elif local_venv.is_file():
            py_num = str(local_venv)
        elif default_venv.is_file():
            py_num = str(default_venv)
        if not py_num:
            errors.append(
                "NumPy/SciPy suites cannot run: no interpreter with numpy+scipy found. Fix: pass "
                "--lab-python /path/to/python (with numpy and scipy), or create ROOT/.venv "
                "(`uv venv .venv && uv pip install numpy scipy`)."
            )
    return py_num, errors


def gate_6_executable_suites(strict: bool, lab_python: Optional[str]) -> List[str]:
    errors: List[str] = []

    # 6a. Always check zero-sorry across lean/
    for lean_file in sorted((ROOT / "lean").rglob("*.lean")):
        if any(part in SKIP_DIRS for part in lean_file.parts):
            continue
        text = lean_file.read_text(encoding="utf-8")
        no_block = re.sub(r"/-.*?-/", "", text, flags=re.DOTALL)
        for lineno, line in enumerate(no_block.splitlines(), start=1):
            code = line.split("--", 1)[0]
            if re.search(r"\bsorry\b", code):
                rel = lean_file.relative_to(ROOT).as_posix()
                errors.append(f"Lean sorry found in {rel}:{lineno}")

    # 6b. Always run fast Python stdlib tests (~1s): canon_geom, quantum, coherent_bridge
    env_cg = os.environ.copy()
    env_cg["PYTHONPATH"] = str(ROOT / "engine" / "canon_geom")
    rc, out = _run_cmd(
        [sys.executable, "-m", "unittest", "discover", "-s", str(ROOT / "engine" / "canon_geom" / "tests")],
        ROOT,
        env=env_cg,
    )
    if rc != 0:
        errors.append(f"engine/canon_geom tests failed:\n{out[-800:]}")

    env_q = os.environ.copy()
    env_q["PYTHONPATH"] = str(ROOT)
    # These suites import NumPy at module scope. The system interpreter often does not
    # have it; the repo venv does. canon_geom above stays on the stdlib interpreter.
    fast_py = sys.executable
    rc_np, _ = _run_cmd([sys.executable, "-c", "import numpy"], ROOT)
    local_venv = ROOT / ".venv" / "bin" / "python"
    if rc_np != 0 and local_venv.is_file():
        fast_py = str(local_venv)
    for mod_dir in ("quantum", "coherent_bridge", "learned_map"):
        rc, out = _run_cmd(
            [fast_py, "-m", "unittest", "discover", "-s", str(ROOT / "engine" / mod_dir)],
            ROOT,
            env=env_q,
        )
        if rc != 0:
            errors.append(f"engine/{mod_dir} tests failed:\n{out[-800:]}")

    if not strict:
        return errors

    # 6c. In --strict mode, build Lean Canon+Lenses (+ Mathlib if cache linked)
    lake = find_executable("lake", ("~/.elan/bin/lake",))
    if not lake:
        errors.append("lake executable not found (checked PATH and ~/.elan/bin/lake)")
    else:
        env = os.environ.copy()
        env["PATH"] = f"{Path(lake).parent}:{env.get('PATH', '')}"
        rc, out = _run_cmd([lake, "build"], ROOT / "lean" / "Canon", env=env)
        if rc != 0:
            errors.append(f"Lean Canon+Lenses lake build failed:\n{out[-800:]}")
        if (ROOT / "lean" / "Mathlib" / ".lake" / "packages").exists():
            rc_m, out_m = _run_cmd([lake, "build"], ROOT / "lean" / "Mathlib", env=env)
            if rc_m != 0:
                errors.append(f"Lean Mathlib lake build failed:\n{out_m[-800:]}")

    # 6d. In --strict mode, run Node hilbert_viewer tests
    node = find_executable("node", ("/opt/homebrew/bin/node", "/usr/local/bin/node"))
    if not node:
        errors.append("node executable not found (checked PATH, /opt/homebrew/bin/node, /usr/local/bin/node)")
    else:
        rc, out = _run_cmd(
            [
                node,
                "--test",
                "cell-configuration.test.mjs",
                "neighbor-folds.test.mjs",
                "quantum-state.test.mjs",
                "projective-geometry.test.mjs",
            ],
            ROOT / "engine" / "hilbert_viewer",
        )
        if rc != 0:
            errors.append(f"engine/hilbert_viewer Node tests failed:\n{out[-800:]}")

    # 6e. In --strict mode, run NumPy/SciPy numerical suites; a missing interpreter is an error, not a skip
    py_num, py_errs = _resolve_numeric_python(lab_python)
    errors.extend(py_errs)
    if not py_num:
        return errors

    rc, out = _run_cmd([py_num, str(ROOT / "engine" / "constraint_field" / "verify.py")], ROOT)
    if rc != 0:
        errors.append(f"engine/constraint_field/verify.py failed:\n{out[-800:]}")
    env_acq = os.environ.copy()
    acq_dir = ROOT / 'engine' / 'acquisition'
    env_acq["PYTHONPATH"] = f"{ROOT}:{acq_dir}"
    num_runs: List[Tuple[str, List[str]]] = [
        (f"engine/{s}", ["-m", "unittest", "discover", "-s", str(ROOT / "engine" / s)])
        for s in ("acquisition", "coherent_bridge", "learned_map")
    ]
    # Maintained theory checks in engine/checks_2031/ (the other scripts there are archived v2 copies).
    num_runs += [
        (f"engine/checks_2031/{m}.py", ["-m", "unittest", f"engine.checks_2031.{m}"]) for m in MAINTAINED_CHECKS
    ]
    for label, args in num_runs:
        rc, out = _run_cmd([py_num, *args], ROOT, env=env_acq)
        if rc != 0:
            errors.append(f"{label} (NumPy) tests failed:\n{out[-800:]}")
        elif re.search(r"skipped=\d+", out) or not re.search(r"Ran [1-9]\d* tests?", out):
            # Under the NumPy interpreter no test may skip for a missing feature, and a suite must run something.
            errors.append(f"{label} (NumPy) ran with skips or no tests:\n{out[-400:]}")

    return errors


# Theory verification suites in engine/checks_2031/ that are maintained in v3 and must run under --strict.
MAINTAINED_CHECKS = (
    "check_missing_history_identities",
    "check_mediated_acquisition_and_reflection",
    "check_fringe_backflow",
    "check_turn_master_bucket2",
    "check_turn_master_crypt",
)


def main(argv: List[str]) -> int:
    strict = "--strict" in argv
    lab_python: Optional[str] = None
    if "--lab-python" in argv:
        idx = argv.index("--lab-python")
        if idx + 1 >= len(argv) or argv[idx + 1].startswith("--"):
            print("error: --lab-python requires a path to a Python interpreter with numpy and scipy")
            return 2
        lab_python = argv[idx + 1]
        if not Path(lab_python).expanduser().is_file():
            print(f"error: --lab-python path does not exist: {lab_python}")
            return 2

    mode_str = "STRICT" if strict else "FAST"
    # Refresh Will's verbatim archive (inbox/will-said/, gitignored). Retrieval aid, never a gate.
    try:
        sys.path.insert(0, str(ROOT / "tools"))
        import will_said
        will_said.harvest(quiet=True)
    except Exception as exc:  # unreadable transcript stores in a sandbox must not block the check
        print(f"[note] will_said harvest skipped: {exc}")
    # Regenerate the ledger of what is established (inbox/ledger/, gitignored). Never a gate.
    try:
        import ledger
        ledger.build(quiet=True)
    except Exception as exc:
        print(f"[note] ledger build skipped: {exc}")
    gates = [
        ("Gate 1: Canon Lock & Ruling Provenance", lambda: gate_1_canon()),
        ("Gate 2: Spatial Map Budget & Skills Link", lambda: gate_2_spatial_maps()),
        ("Gate 3: Repo Hygiene (<=2MB, no spaces)", lambda: gate_3_hygiene()),
        ("Gate 4: Theory & Lab Metadata (Lightweight)", lambda: gate_4_theory_and_lab()),
        ("Gate 5: Auto-Sync Indices & Markdown Links", lambda: gate_5_links_and_indices()),
        (f"Gate 6: Proof & Test Suites ({mode_str})", lambda: gate_6_executable_suites(strict, lab_python)),
    ]

    failed = False
    for label, fn in gates:
        errs = fn()
        if errs:
            failed = True
            print(f"[FAIL] {label}")
            for e in errs:
                print(f"  - {e}")
        else:
            print(f"[PASS] {label}")

    if failed:
        print(f"\nOVERALL ({mode_str}): FAIL")
        return 1
    print(f"\nOVERALL ({mode_str}): PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
