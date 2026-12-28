# SPDX-License-Identifier: MIT
"""Generate the four Lean root files and theory/proofs/reproduce.sh from theory/proofs/lean/ROOTS.json (tracker #222).

Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). ROOTS.json says which root lists which module;
this file turns it into text, so that the roots and the reproduction script can be checked byte for byte against it
(check_proofs.py, `roots_errors`): a root or a script edited by hand, neutralised (`exit 0`, `|| true`, a build inside
`if false`) or out of date fails the check. It changes no Lean module.

    python3 .github/scripts/lean_roots.py --write   # rewrite the four roots and reproduce.sh from ROOTS.json
    python3 .github/scripts/lean_roots.py --check   # exit 1 and name the first differing line if any file differs
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "theory" / "proofs" / "lean"
SCRIPT = ROOT / "theory" / "proofs" / "reproduce.sh"
GROUPS = ("core", "instrument", "candidate", "history")

REPRODUCE_HEAD = """#!/bin/sh
# SPDX-License-Identifier: MIT
# Reproduce the Obelisk Lean build from theory/proofs/lean (tracker #222 layout, 2026-11-14).
#
# GENERATED from theory/proofs/lean/ROOTS.json by .github/scripts/lean_roots.py; do not edit by hand.
# .github/scripts/check_proofs.py regenerates this file and fails if it differs by one byte.
#
# Four roots, one per group of ROOTS.json: Obelisk.lean (core, the default target `lake build`),
# ObeliskInstrument.lean, ObeliskCandidates.lean and ObeliskHistory.lean. Every module under Obelisk/
# is listed in exactly one root. The preserved lakefile.toml (hash-pinned) declares only the library
# Obelisk, so for the other three roots this script builds the group's modules with one
# `lake build Obelisk.<M> ...` and then checks the root file with `lake env lean <root>`. Then it runs
# every module's axiom report, grouped and labelled by group, then the dependency audit, and last the
# axiom gate: it fails if any report names an axiom other than propext, Classical.choice and
# Quot.sound, or names sorryAx. Being built here means compiled and axiom-checked; it adopts nothing.
#
# Downloads: this script runs no download command. It never runs `lake exe cache get` (that downloads
# prebuilt Mathlib oleans; it is not a cold compile of Mathlib) or `lake update`. Before any build it
# checks that every package pinned in lake-manifest.json is present under .lake/packages and, where git
# metadata exists, checked out at the pinned revision, and stops with a message otherwise. It cannot
# otherwise constrain what Lake does. A cold dependency rebuild is `lake build` with the pinned package
# sources present and no prebuilt oleans; it takes hours.

set -eu
cd "$(dirname "$0")/lean"

for tool in lake lean python3 git; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "$tool must be on PATH. The Lean pin is lean-toolchain." >&2
    exit 1
  fi
done

echo "lean: $(lean --version)"
echo "lake: $(lake --version)"
echo "commit: $(git rev-parse HEAD)"
echo "worktree status (git status --porcelain, empty when clean):"
git status --porcelain
echo "end of worktree status"
if [ -n "${OBELISK_FETCH_CACHE:-}" ]; then
  echo "olean-cache: OBELISK_FETCH_CACHE is set and ignored; this script never runs lake exe cache get."
else
  echo "olean-cache: not fetched. lake exe cache get is never run here; lake build uses the oleans already in .lake, or compiles from source."
fi
python3 - <<'PINS'
import json, os, subprocess, sys
manifest = json.load(open("lake-manifest.json", encoding="utf-8"))
base = manifest.get("packagesDir", ".lake/packages")
bad = []
for package in manifest.get("packages", []):
    name, rev = package["name"], package.get("rev", "")
    path = os.path.join(base, package.get("dir") or name) if package.get("type") != "path" else package.get("dir", "")
    if not os.path.isdir(path):
        bad.append(f"{name}: absent ({path})")
        continue
    if os.path.exists(os.path.join(path, ".git")):
        head = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        if head != rev:
            bad.append(f"{name}: at {head or 'unknown'}, pinned {rev}")
            continue
        print(f"package {name}: present at the pinned revision {rev}")
    else:
        print(f"package {name}: present; no git metadata, lake-manifest.json remains the pin ({rev})")
if bad:
    print("package-tree: a pinned package is missing or at another revision. This script does not download; "
          "put the packages of lake-manifest.json at their pinned revisions in .lake/packages first.", file=sys.stderr)
    for line in bad:
        print("  " + line, file=sys.stderr)
    sys.exit(1)
PINS

REPORTS="$(mktemp "${TMPDIR:-/tmp}/obelisk-axiom-reports.XXXXXX")"
trap 'rm -f "$REPORTS"' EXIT
report() {
  out="$(lake env lean "$1" 2>&1)" || { printf '%s\\n' "$out"; echo "axiom-report failed: $1" >&2; exit 1; }
  printf '%s\\n' "$out"
  printf '%s\\n' "$out" >> "$REPORTS"
}
"""

GATE_PY = r"""import re, sys
text = open(sys.argv[1], encoding="utf-8").read()
flat = re.sub(r"\s+", " ", text)
standard = {"propext", "Classical.choice", "Quot.sound"}
results = re.findall(r"depends on axioms: \[([^\]]*)\]", flat)
none = len(re.findall(r"does not depend on any axioms", flat))
bad = sorted({a.strip() for r in results for a in r.split(",") if a.strip()} - standard)
if "sorryAx" in text:
    bad.append("sorryAx")
print(f"axiom-gate: {len(results) + none} results ({len(results)} with axioms, {none} with none); other axioms: {bad or 'none'}")
sys.exit(1 if bad or not (results or none) else 0)
"""

GATE = ('\necho "axiom-gate: every #print axioms result above names only propext, Classical.choice and Quot.sound, '
        'and none names sorryAx"\npython3 - "$REPORTS" <<\'GATE\'\n' + GATE_PY + 'GATE\necho "reproduce: done"\n')


def load(path: Path = LEAN / "ROOTS.json") -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def root_text(roots: dict, group: str) -> str:
    meta = roots["groups"][group]
    mods = sorted(roots["modules"][group])
    head = "".join(("-- " + line).rstrip() + "\n" for line in meta["header"])
    return head.replace("{n}", str(len(mods))) + "".join(f"import Obelisk.{m}\n" for m in mods)


def reproduce_text(roots: dict) -> str:
    out = [REPRODUCE_HEAD.rstrip("\n"), "", 'echo "== roots: building the four roots (ROOTS.json) =="']
    for group in GROUPS:
        meta = roots["groups"][group]
        n = len(roots["modules"][group])
        if meta["root"] == "Obelisk.lean":
            out.append(f'echo "project-build [{group}]: lake build (the default target, root Obelisk.lean, {n} modules listed)"')
            out.append("lake build")
        else:
            mods = " ".join(f"Obelisk.{m}" for m in sorted(roots["modules"][group]))
            out.append(f'echo "project-build [{group}]: lake build of the {n} modules listed in {meta["root"]}"')
            out.append(f"lake build {mods}")
            out.append(f'echo "root-check [{group}]: lake env lean {meta["root"]}"')
            out.append(f"lake env lean {meta['root']}")
    seen: set[str] = set()
    notes = {
        "check/CellEraUpdateAxioms.lean": " (every declaration of the seven original modules, TC-030; Interior among them is in the history group)",
        "check/Axioms.lean": " (preserved upstream report; imports Obelisk)",
        "check/InteriorAxioms.lean": " (preserved upstream report; imports Obelisk, whose import closure must contain Interior)",
        "check/TrunkAxioms.lean": " (also checks by rfl that the trunk's restated definitions equal their originals; it imports Obelisk.ArrowRate)",
    }
    for group in GROUPS:
        out.append("")
        out.append(f'echo "== group {group}: axiom reports of the {len(roots["modules"][group])} modules listed in {roots["groups"][group]["root"]} =="')
        for module in sorted(roots["modules"][group]):
            for rep in roots.get("reports", {}).get(module, [f"check/{module}Axioms.lean"]):
                if rep in seen:
                    continue
                seen.add(rep)
                out.append(f'echo "axiom-report [{group}] {module}: {rep}{notes.get(rep, "")}"')
                out.append(f"report {rep}")
    out.append("")
    out.append('echo "dependency-audit: check/RuledOutBasesAudit.lean (tracker #144): the modules it lists rest on no basis since ruled out"')
    out.append("lake env lean check/RuledOutBasesAudit.lean")
    return "\n".join(out) + "\n" + GATE


def expected_files(roots: dict) -> dict[Path, str]:
    files = {LEAN / roots["groups"][g]["root"]: root_text(roots, g) for g in GROUPS}
    files[SCRIPT] = reproduce_text(roots)
    return files


def first_difference(actual: str, expected: str) -> int:
    a, e = actual.splitlines(), expected.splitlines()
    for i, (x, y) in enumerate(zip(a, e), 1):
        if x != y:
            return i
    return min(len(a), len(e)) + 1


def main(argv: list[str]) -> int:
    roots = load()
    status = 0
    for path, text in expected_files(roots).items():
        if argv[1:] == ["--write"]:
            path.write_text(text, encoding="utf-8")
        elif not path.is_file() or path.read_text(encoding="utf-8") != text:
            line = first_difference(path.read_text(encoding="utf-8") if path.is_file() else "", text)
            print(f"{path.relative_to(ROOT)} differs from what ROOTS.json generates (first at line {line})")
            status = 1
    return status


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
