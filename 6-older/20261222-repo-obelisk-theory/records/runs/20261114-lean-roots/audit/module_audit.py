# SPDX-License-Identifier: MIT
"""Dependency audit of every Lean module under theory/proofs/lean/Obelisk/ (tracker #222).

Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). Read-only: it reads the Lean
sources, the axiom reports under check/, theory/proofs/reproduce.sh, theory/CLAIMS.jsonl,
theory/proofs/claim-map.json and the candidate records theory/conjectures/C-*.md, and writes
audit.json and audit.md next to itself. It compiles nothing and changes nothing.

For each module it gives: direct imports (the header import block, comments stripped), the
transitive closure over Obelisk modules, the modules that import it, which root files and which
axiom reports (check/*.lean) build it through their import closure, whether reproduce.sh names it
in a `lake build Obelisk.<M>` step, the claim-map claims whose declarations are in it (with the
status of every theory/CLAIMS.jsonl row that cites the claim, by its claim_map field), the
CLAIMS.jsonl rows that name the module in their text (with status), and the candidate records whose
`lean:` line lists it.

Run from the repository root:  python3 records/runs/20261114-lean-roots/audit/module_audit.py
Optional argument: a git revision; the sources are then read with `git show <rev>:<path>` instead
of from the working tree (used to audit main at 5b0c7141 before anything changed).
"""

from __future__ import annotations

import json
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
HERE = Path(__file__).resolve().parent
LEAN = "theory/proofs/lean"
REV = sys.argv[1] if len(sys.argv) > 1 else None


def git_ls(prefix: str) -> list[str]:
    if REV:
        out = subprocess.run(["git", "-C", str(ROOT), "ls-tree", "-r", "--name-only", REV, prefix],
                             capture_output=True, text=True, check=True).stdout
    else:
        out = subprocess.run(["git", "-C", str(ROOT), "ls-files", prefix],
                             capture_output=True, text=True, check=True).stdout
    return [line for line in out.splitlines() if line]


def read(path: str) -> str:
    if REV:
        return subprocess.run(["git", "-C", str(ROOT), "show", f"{REV}:{path}"],
                              capture_output=True, text=True, check=True).stdout
    return (ROOT / path).read_text(encoding="utf-8")


def strip_comments(text: str) -> str:
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth and text.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth:
            if text[i] == "\n":
                out.append("\n")
            i += 1
            continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


def header_imports(text: str) -> list[str]:
    """The `import` lines of the header: Lean 4 allows imports only before any other command."""
    found = []
    for line in strip_comments(text).splitlines():
        s = line.strip()
        if not s:
            continue
        if s.startswith("import "):
            found.extend(s[len("import "):].split())
            continue
        if s == "module" or s.startswith("prelude"):
            continue
        break
    return found


files = git_ls(LEAN)
modules = sorted(p[len(LEAN) + len("/Obelisk/"):-len(".lean")] for p in files
                 if p.startswith(f"{LEAN}/Obelisk/") and p.endswith(".lean") and p.count("/") == LEAN.count("/") + 2)
roots = sorted(p[len(LEAN) + 1:-len(".lean")] for p in files
               if p.startswith(f"{LEAN}/") and p.endswith(".lean") and p.count("/") == LEAN.count("/") + 1)
checks = sorted(p[len(LEAN) + len("/check/"):] for p in files if p.startswith(f"{LEAN}/check/") and p.endswith(".lean"))

direct: dict[str, list[str]] = {}
for m in modules:
    imps = header_imports(read(f"{LEAN}/Obelisk/{m}.lean"))
    direct[m] = sorted(i[len("Obelisk."):] for i in imps if i.startswith("Obelisk."))


def closure_of(names: list[str]) -> set[str]:
    seen: set[str] = set()
    stack = list(names)
    while stack:
        x = stack.pop()
        if x in seen or x not in direct:
            continue
        seen.add(x)
        stack.extend(direct[x])
    return seen


closure = {m: sorted(closure_of(direct[m])) for m in modules}
importers = defaultdict(list)
for m in modules:
    for d in direct[m]:
        importers[d].append(m)


def file_closure(path: str) -> set[str]:
    imps = header_imports(read(path))
    out: set[str] = set()
    for i in imps:
        if i == "Obelisk":
            for r in root_direct["Obelisk"]:
                out |= {r} | closure_of([r])
        elif i.startswith("Obelisk.") and i[len("Obelisk."):] in direct:
            m = i[len("Obelisk."):]
            out |= {m} | closure_of([m])
        elif i.startswith("Obelisk") and i in root_direct:
            for r in root_direct[i]:
                out |= {r} | closure_of([r])
    return out


root_direct = {}
for r in roots:
    imps = header_imports(read(f"{LEAN}/{r}.lean"))
    root_direct[r] = sorted(i[len("Obelisk."):] for i in imps if i.startswith("Obelisk."))
root_built = {r: file_closure(f"{LEAN}/{r}.lean") for r in roots}
check_built = {c: file_closure(f"{LEAN}/check/{c}") for c in checks}

script = read("theory/proofs/reproduce.sh")
script_builds = set(re.findall(r"lake build Obelisk\.([A-Za-z0-9]+)", script))
script_reports = set(re.findall(r"lake env lean check/([A-Za-z0-9]+\.lean)", script))

claim_rows = [json.loads(l) for l in read("theory/CLAIMS.jsonl").splitlines() if l.strip()]
claim_map = json.loads(read("theory/proofs/claim-map.json"))
by_claim_map = defaultdict(list)
for row in claim_rows:
    for cid in row.get("claim_map") or []:
        by_claim_map[cid].append((row["id"], row["status"]))
cm_by_module = defaultdict(list)
for c in claim_map["claims"]:
    for f in sorted({d["file"] for d in c.get("declarations", [])}):
        if f.startswith("Obelisk/"):
            cm_by_module[f[len("Obelisk/"):-len(".lean")]].append(
                {"claim": c["id"], "status": c["status"], "cited_by": by_claim_map.get(c["id"], [])})
name_re = {m: re.compile(rf"(?<![A-Za-z0-9])(?:Obelisk[./]{m}(?:\.lean)?|{m}\.lean)(?![A-Za-z0-9])") for m in modules}
rows_by_module = defaultdict(list)
for row in claim_rows:
    text = json.dumps(row, ensure_ascii=False)
    for m in modules:
        if name_re[m].search(text):
            rows_by_module[m].append((row["id"], row["status"]))

records = defaultdict(list)
for p in git_ls("theory/conjectures"):
    name = p.rsplit("/", 1)[-1]
    if not re.match(r"C-\d{3}", name):
        continue
    text = read(p)
    lean_line = re.search(r"^lean:\s*\[(.*?)\]", text, re.MULTILINE)
    status = re.search(r"^status:\s*(\S+)", text, re.MULTILINE)
    if lean_line:
        for item in lean_line.group(1).split(","):
            item = item.strip()
            if item.startswith("Obelisk/") and item.endswith(".lean"):
                records[item[len("Obelisk/"):-len(".lean")]].append(
                    (name[:5], status.group(1) if status else "?", "first" if lean_line.group(1).split(",")[0].strip() == item else "listed"))

report = {}
for m in modules:
    report[m] = {
        "direct_imports": direct[m],
        "closure": closure[m],
        "imported_by": sorted(importers[m]),
        "roots_listing": [r for r in roots if m in root_direct[r]],
        "roots_building": [r for r in roots if m in root_built[r]],
        "axiom_reports_building": sorted(c for c in checks if m in check_built[c]),
        "own_report": f"{m}Axioms.lean" if f"{m}Axioms.lean" in checks else None,
        "own_report_run_by_reproduce": f"{m}Axioms.lean" in script_reports,
        "reproduce_builds": m in script_builds,
        "claim_map": cm_by_module.get(m, []),
        "claims_rows_naming": rows_by_module.get(m, []),
        "candidate_records": records.get(m, []),
    }

out = {"revision": REV or "working tree", "modules": len(modules), "roots": {r: root_direct[r] for r in roots},
       "axiom_reports": checks, "report": report}
suffix = f"-{REV[:8]}" if REV else ""
(HERE / f"audit{suffix}.json").write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")

lines = [f"# Module dependency audit ({out['revision']}; tracker #222)", "",
         "Generated by `module_audit.py` (agent-written). One row per module under `theory/proofs/lean/Obelisk/`.",
         f"Modules: {len(modules)}. Root files: {', '.join(roots)}. Axiom reports: {len(checks)}.", "",
         "Columns: direct Obelisk imports; size of the transitive closure; root files that list it; root files whose "
         "import closure builds it; axiom reports (check/) whose closure builds it (count) and its own report; "
         "claim-map claims with declarations in it (status; CLAIMS.jsonl rows citing the claim, with their status); "
         "other CLAIMS.jsonl rows naming the module; candidate records listing it (`*` = first-listed, the record's own module).", "",
         "| module | direct imports | closure | listed by root | built by root | reports | claim map | CLAIMS rows naming it | candidate records |",
         "|---|---|---|---|---|---|---|---|---|"]
for m in modules:
    r = report[m]
    cm = "; ".join(f"{c['claim']} ({c['status']}: " + ", ".join(f"{i} {s}" for i, s in c["cited_by"]) + ")" for c in r["claim_map"]) or "-"
    rows = ", ".join(f"{i} {s}" for i, s in r["claims_rows_naming"]) or "-"
    recs = ", ".join(f"{c}{'*' if f == 'first' else ''} {s}" for c, s, f in r["candidate_records"]) or "-"
    own = r["own_report"] or "none"
    if r["own_report"] and not r["own_report_run_by_reproduce"]:
        own += " (NOT run by reproduce.sh)"
    lines.append(f"| {m} | {', '.join(r['direct_imports']) or '-'} | {len(r['closure'])} | {', '.join(r['roots_listing']) or '-'} | "
                 f"{', '.join(r['roots_building']) or '-'} | {len(r['axiom_reports_building'])}; own: {own} | {cm} | {rows} | {recs} |")
(HERE / f"audit{suffix}.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"{len(modules)} modules, {len(roots)} roots, {len(checks)} axiom reports -> {HERE / ('audit' + suffix + '.md')}")
