#!/usr/bin/env python3
"""Compare source-level '#print axioms' outputs to the compiled-object inventory."""
import argparse, collections, csv, hashlib, json, os, re, subprocess, tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("--checks", type=Path, default=here.parent)
cli.add_argument("--output", type=Path, default=here)
args = cli.parse_args()
out, checks = args.output.resolve(), args.checks.resolve()
def rows(p):
    with p.open() as fp:
        yield from csv.DictReader(fp, delimiter="\t")
plan = json.loads((checks / "plan.json").read_text())
audit = json.loads((out / "summary.json").read_text())
if audit["plan_sha256"] != hashlib.sha256((checks / "plan.json").read_bytes()).hexdigest():
    raise ValueError("plan changed")
passed = {r["key"] for r in rows(out / "modules.tsv") if r["result"] == "pass"}
data = {(r["key"], r["name"]): r for r in rows(out / "constants.tsv")}
logs = {(r["sha256"], r["file"]): r for r in rows(checks / "replay.tsv")}
pattern = re.compile(r"^'(.+?)' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])", re.M)
closure, counts, warnings = {}, collections.Counter(), []
source_prints, bad, total, short_choice = 0, 0, 0, 0
# Some study logs explicitly ask about constants from the underlying v6 checkout.
# Import just those v6 dependencies and query their names without abbreviation.
outside, imports, external = set(), set(), {}
guarded = 0
def guarded_prints(key):
    text = (checks / "input" / key).read_text()
    matches = re.findall(r"^info: ('.+?' (?:depends on axioms: \[[^\]]*\]|does not depend on any axioms))\s*-/\s*#guard_msgs in\s*#print axioms ([^\s]+)", text, re.M)
    for line, name in matches:
        if not line.startswith("'" + name + "' "):
            raise ValueError("unexpected guard name " + key)
    return [line for line, _ in matches]

for key, row in plan.items():
    closure[key] = list(dict.fromkeys([key] + [a for b in row["deps"] for a in closure[b]]))
    if key not in passed:
        continue
    rec = logs[row["sha256"], row["original"]]
    combined = (checks / rec["log"]).read_text() + "\n" + "\n".join(guarded_prints(key))
    for match in pattern.finditer(combined):
        name = match[1]
        if not any((d, name) in data for d in closure[key]):
            outside.add(name)
            for d in closure[key]:
                imports.update(re.findall(r"^import +(Obelisk(?:V6)?\.[\w.]+)", (checks / "input" / d).read_text(), re.M))
if outside:
    repo = Path(os.environ.get("V6", Path.home() / "Developer/obelisk-v6")).resolve()
    if subprocess.check_output(["git","-C",repo,"rev-parse","HEAD"], text=True).strip() != audit["git"]:
        raise ValueError("v6 checkout changed")
    base = [repo / ".lake/build/lib/lean", *sorted(repo.glob(".lake/packages/*/.lake/build/lib/lean"))]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, base)))
    names = ", ".join(json.dumps(n, ensure_ascii=False) for n in sorted(outside))
    code = "import Lean\n" + "".join("import " + d + "\n" for d in sorted(imports))
    code += """open Lean
run_cmd do
  let env ← getEnv
  for text in (#[NAMES] : Array String) do
    let n := text.toName
    let some i := env.getModuleIdxFor? n | throwError "missing external constant {n}"
    let axs ← Lean.collectAxioms n
    IO.println ("EXT!" ++ (toJson ([text, env.header.moduleNames[i.toNat]!.toString] ++ axs.toList.map (·.toString))).compress)
""".replace("NAMES", names)
    with tempfile.TemporaryDirectory(prefix="external-",dir=out) as tmp:
        probe = Path(tmp) / "ObeliskExternalAudit.lean"
        probe.write_text(code)
        proc = subprocess.run(["lean", "-j1", "-DwarningAsError=true", probe], text=True, env=env, cwd=checks,
                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=100)
    if proc.returncode:
        raise ValueError(proc.stdout[:1600])
    for line in proc.stdout.splitlines():
        if not line.startswith("EXT!"):
            raise ValueError("unexpected Lean output " + line)
        name, owner, *axs = json.loads(line[4:])
        external[name] = dict(key=owner, lean_axioms=",".join(sorted(axs)))
    if set(external) != outside:
        raise ValueError("did not resolve every external name")
with (out / "external.tsv").open("w", newline="") as fp:
    writer = csv.writer(fp, delimiter="\t", lineterminator="\n")
    writer.writerow(["module", "name", "lean_axioms"])
    for name, item in sorted(external.items()):
        writer.writerow([item["key"], name, item["lean_axioms"]])
for key, row in plan.items():
    closure[key] = list(dict.fromkeys([key] + [a for b in row["deps"] for a in closure[b]]))
    if key not in passed:
        continue
    rec = logs[row["sha256"], row["original"]]
    if rec["result"] != "pass":
        raise ValueError("replay changed " + key)
    guard = guarded_prints(key)
    guarded += len(guard)
    text = (checks / rec["log"]).read_text() + "\n" + "\n".join(guard)
    source = (checks / "input" / key).read_text()
    source_prints += len(re.findall(r"^#print\s+axioms\b", source, re.M))
    for match in pattern.finditer(text):
        total += 1
        name, raw = match.groups()
        axs = sorted(x.strip() for x in (raw or "").split(",") if x.strip())
        matched = [data[d, name] for d in closure[key] if (d, name) in data]
        matches = matched or [external[name]]
        # Lean can abbreviate Classical.choice under an open namespace. Confirm
        # the fully qualified constant against each matching compiler export.
        if ("choice" in axs and matches and re.search(r"\bopen\b[^\n]*\bClassical\b", source)
                and all("Classical.choice" in r["lean_axioms"].split(",") for r in matches)):
            axs = sorted("Classical.choice" if x == "choice" else x for x in axs)
            short_choice += 1
        extra = set(axs) - {"propext", "Quot.sound", "Classical.choice"}
        if extra:
            result = "flagged"; bad += 1
        elif not matched:
            if external[name]["lean_axioms"] == ",".join(axs):
                result = "external_agrees"
            else:
                result = "external_difference"; bad += 1
        elif all(x["lean_axioms"] == x["closure_axioms"] == ",".join(axs) for x in matched):
            result = "agrees"
        elif all(x["closure_axioms"] == ",".join(axs) for x in matched):
            result = "closure_only"
        elif all(x["lean_axioms"] == ",".join(axs) for x in matched):
            result = "export_only"
        else:
            result = "different"; bad += 1
        counts[result] += 1
        if result not in {"agrees", "external_agrees"}:
            warnings.append([result, key, name, ",".join(axs), "|".join(r["key"] for r in matches)])
with (out / "log-exceptions.tsv").open("w", newline="") as fp:
    writer = csv.writer(fp, delimiter="\t", lineterminator="\n")
    writer.writerow(["status", "key", "name", "printed_axioms", "matching_modules"])
    writer.writerows(warnings)
report = dict(passed_modules=len(passed), source_print_lines=source_prints, parsed_outputs=total - guarded, guarded_outputs=guarded, abbreviated_choice=short_choice, statuses=dict(counts), failures=bad)
(out / "log-summary.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
print(report)
if bad or source_prints != total:
    raise SystemExit(1)
